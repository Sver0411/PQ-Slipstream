//! Inspect the masks emitted by the production encoder without a diagnostic API.
use pq_slipstream::wire::{
    Admission, Guard, Route, FIRST_REPAIR, OFFER, OFFER_LEN, REPAIR_ROWS, REPLY, REPLY_LEN,
};

fn check_rank(basis: &mut [u32; 31], mut mask: u32) -> bool {
    while mask != 0 {
        let i = mask.trailing_zeros() as usize;
        if basis[i] == 0 {
            basis[i] = mask;
            return true;
        }
        mask ^= basis[i];
    }
    false
}

fn main() {
    const CONTEXTS: u32 = 512;
    println!("mtu,flight,contexts,k,burst_loss,cases,deficient_after_loss_plus_four,deficient_after_all_rows");
    for mtu in [64, 128, 256] {
        for (name, kind, len) in [("offer", OFFER, OFFER_LEN), ("reply", REPLY, REPLY_LEN)] {
            let width = mtu - 37;
            let k = len.div_ceil(width);
            let mut data = [0; OFFER_LEN];
            for i in 0..k {
                data[i * width..i * width + 4].copy_from_slice(&(1u32 << i).to_be_bytes());
            }
            let mut limited = [0; 6];
            let mut full = [0; 6];
            for context in 0..CONTEXTS {
                let mut nonce = [0; 16];
                nonce[..4].copy_from_slice(&context.to_be_bytes());
                let route = Route::new(mtu, nonce).unwrap();
                let psk = [8; 32];
                let mut guard = Guard::new([2; 32]);
                let challenge = guard.challenge(&[7; 16], 1, &route.hello()).unwrap();
                let (_, admission) = Admission::make_open(route, &psk, &challenge, 0).unwrap();
                let mut masks = [0; REPAIR_ROWS as usize];
                for (i, mask) in masks.iter_mut().enumerate() {
                    let mut frame = [0; 256];
                    assert_eq!(
                        admission.fragment(kind, &data[..len], FIRST_REPAIR + i as u8, &mut frame),
                        Ok(mtu)
                    );
                    *mask = u32::from_be_bytes(frame[21..25].try_into().unwrap());
                    assert!(*mask > 0 && *mask < 1 << k);
                }
                for loss in 1..=k.min(6) {
                    for start in 0..k {
                        let mut basis = [0; 31];
                        for i in 0..k {
                            if (i + k - start) % k >= loss {
                                assert!(check_rank(&mut basis, 1 << i));
                            }
                        }
                        let mut rank = k - loss;
                        for (i, &mask) in masks.iter().enumerate() {
                            rank += usize::from(check_rank(&mut basis, mask));
                            if i + 1 == loss + 4 {
                                limited[loss - 1] += usize::from(rank < k);
                            }
                        }
                        full[loss - 1] += usize::from(rank < k);
                    }
                }
            }
            for loss in 1..=k.min(6) {
                println!(
                    "{mtu},{name},{CONTEXTS},{k},{loss},{},{},{}",
                    CONTEXTS as usize * k,
                    limited[loss - 1],
                    full[loss - 1]
                );
            }
        }
    }
}
