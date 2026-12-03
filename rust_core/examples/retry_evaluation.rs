//! Evaluate the optional authenticated RETRY envelope before any wire change.
#[allow(dead_code)]
#[path = "support/transport.rs"]
mod transport;

use pq_slipstream::{
    handshake::Client,
    wire::{Guard, Route},
};
use transport::{authenticate_retry, verify_retry};

fn main() {
    let key = [13; 32];
    let peer = [14; 16];
    let mut guard = Guard::new([15; 32]);
    let mut vulnerable = 0;
    let mut rejected = 0;
    let mut legitimate = 0;
    let mut wrong_source = 0;
    for sequence in 0..256u32 {
        let mut nonce = [0; 16];
        nonce[..4].copy_from_slice(&sequence.to_be_bytes());
        let route = Route::new(64, nonce).unwrap();
        let retry = guard.challenge(&peer, 1, &route.hello()).unwrap();
        let signed = authenticate_retry(&key, &retry);
        let mut fabricated = signed;
        fabricated[25] ^= 1;
        let mut baseline = Client::new(route);
        let mut candidate = Client::new(route);
        let (open, _) = baseline.open_bounded(&key, &fabricated[..41]).unwrap();
        if guard.verify(&peer, 1, &key, &open).is_err()
            && baseline.open_bounded(&key, &retry).is_err()
        {
            vulnerable += 1;
        }
        if !verify_retry(&key, &fabricated) {
            rejected += 1;
        }
        assert!(verify_retry(&key, &signed));
        let (open, _) = candidate.open_bounded(&key, &signed[..41]).unwrap();
        if guard.verify(&peer, 1, &key, &open).is_ok() {
            legitimate += 1;
        }
        if guard.verify(&[99; 16], 1, &key, &open).is_err() {
            wrong_source += 1;
        }
        assert!(!verify_retry(&[99; 32], &signed));
    }
    assert_eq!(
        (vulnerable, rejected, legitimate, wrong_source),
        (256, 256, 256, 256)
    );
    println!("trials,puzzle_free_retry_bytes,authenticated_retry_bytes,blocked_baseline,forged_candidate_rejected,candidate_legitimate,candidate_wrong_source_rejected,extra_server_hmac_per_addressed_hello,extra_client_hmac_per_candidate");
    println!("256,41,57,{vulnerable},{rejected},{legitimate},{wrong_source},1,1");
}
