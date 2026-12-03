//! In-process admission service test. The scheduler supplies one legitimate
//! poll per burst, independently of the bounded synthetic background queue.
use pq_slipstream::{
    admission::{Gateway, Ingress},
    handshake::Client,
    wire::{Admission, Error, Route, FIRST_REPAIR, OFFER_LEN, REPLY_LEN},
};

const TICK: u32 = 17;
const PSK: [u8; 32] = [35; 32];
const BURSTS: u32 = 200;
const QUEUE: u32 = 50;

fn source(id: u32) -> [u8; 16] {
    let mut peer = [0; 16];
    peer[..4].copy_from_slice(&id.to_be_bytes());
    peer
}

fn exchange(
    gateway: &mut Gateway<3>,
    peer: &[u8; 16],
    tick: u32,
    client: &mut Client,
    route: Route,
    frame: &mut [u8; 256],
    stale: Option<[u8; 256]>,
) -> [u8; 256] {
    let server = gateway.session(tick, peer).unwrap();
    for (is_reply, object) in [(false, OFFER_LEN), (true, REPLY_LEN)] {
        let k = route.count(object) as u8;
        for i in (2..k).chain(FIRST_REPAIR..FIRST_REPAIR + 32) {
            let n = if is_reply {
                server.reply(i, frame)
            } else {
                client.offer(i, frame)
            }
            .unwrap();
            frame[n - 1] ^= 1;
            let bad = if is_reply {
                client.accept_reply(&frame[..n])
            } else {
                server.accept_offer(&frame[..n], &[55; 32], &[56; 32])
            };
            assert_eq!(bad, Err(Error::Auth));
            frame[n - 1] ^= 1;
            let done = if is_reply {
                client.accept_reply(&frame[..n])
            } else {
                server.accept_offer(&frame[..n], &[55; 32], &[56; 32])
            }
            .unwrap();
            assert_eq!(
                if is_reply {
                    client.accept_reply(&frame[..n])
                } else {
                    server.accept_offer(&frame[..n], &[55; 32], &[56; 32])
                },
                Ok(done)
            );
            if done {
                assert!(i >= FIRST_REPAIR);
                let n = if is_reply {
                    client.reply_rank(frame)
                } else {
                    server.offer_rank(frame)
                }
                .unwrap();
                frame[n - 1] ^= 1;
                assert_eq!(
                    if is_reply {
                        server.reply_rank(&frame[..n])
                    } else {
                        client.offer_rank(&frame[..n])
                    },
                    Err(Error::Auth)
                );
                frame[n - 1] ^= 1;
                assert_eq!(
                    if is_reply {
                        server.reply_rank(&frame[..n])
                    } else {
                        client.offer_rank(&frame[..n])
                    },
                    Ok(0)
                );
                if !is_reply {
                    let mut turn = [0; 256];
                    let t = client.turn(&frame[..n], &mut turn).unwrap();
                    let m = server.accept_turn(&turn[..t], frame).unwrap();
                    client.accept_turn_ack(&frame[..m]).unwrap();
                }
                break;
            }
        }
    }
    let finish = client.finish().unwrap();
    let done = server.accept_finish(&finish).unwrap();
    assert!(client.channel().is_err());
    assert_eq!(server.accept_finish(&finish).unwrap(), done);
    client.accept_done(&done).unwrap();
    if let Some(mut old) = stale {
        assert_eq!(
            server.channel().unwrap().open(&mut old[..33]),
            Err(Error::Auth)
        );
    }
    let n = client.channel().unwrap().seal(b"live", frame).unwrap();
    let saved = *frame;
    assert_eq!(
        server.channel().unwrap().open(&mut frame[..n]).unwrap(),
        b"live"
    );
    saved
}

fn run(puzzles: bool) {
    let mut gateway = Gateway::<3>::new([8; 32], puzzles);
    let mut frame = [0; 256];
    let mut retry_bytes = 0;
    let mut wrong_psk = 0;
    let mut wrong_cookie = 0;
    let mut completed = 0;
    let mut attempts = 0;
    let mut credentialed = 0;
    let mut cross_peer_rejections = 0;
    let mut rejected_proofs = 0;
    let mut service_hellos = 0;
    let mut drops = 0;
    let mut ingress = Ingress::<u32, { QUEUE as usize }>::default();
    let mut first_open = None;
    let mut first_record = None;
    let peers = [source(u32::MAX), source(u32::MAX - 1), source(u32::MAX - 2)];
    let device_keys = [[35; 32], [36; 32], [37; 32]];
    let routes = peers.map(|peer| Route::new(64, peer).unwrap());
    let mut clients = routes.map(if puzzles {
        Client::with_puzzles
    } else {
        Client::new
    });

    for batch in 0..BURSTS {
        // Enqueue 60 events, drop the final ten on overflow, then process one
        // separately scheduled legitimate poll. Nothing opens a socket.
        for i in 0..60 {
            drops += usize::from(ingress.push(batch * 60 + i).is_err());
        }
        while let Some(event) = ingress.pop() {
            let i = event % 60;
            let peer = source(event);
            let route = Route::new(64, peer).unwrap();
            let retry = gateway.challenge(TICK, &peer, &route.hello()).unwrap();
            retry_bytes += retry.len();
            let mut wrong = [0; 61];
            wrong[..41].copy_from_slice(&retry);
            wrong[0] = 3;
            wrong[25] ^= 1;
            assert_eq!(
                gateway.admit(TICK, &peer, &PSK, &wrong, &mut frame),
                Err(Error::Auth)
            );
            wrong_cookie += 1;
            // Same in-process return-routable sample in both modes. A pre-tier
            // challenge keeps the proof valid and isolates the wrong PSK branch.
            if i < 32 && batch == 0 {
                let (wrong, _) = Admission::make_open(route, &[99; 32], &retry, 0).unwrap();
                assert_eq!(
                    gateway.admit(TICK, &peer, &PSK, &wrong, &mut frame),
                    Err(Error::Auth)
                );
                wrong_psk += 1;
            }
        }
        if batch < 3 {
            let i = batch as usize;
            let retry = gateway
                .challenge(TICK, &peers[i], &clients[i].hello())
                .unwrap();
            service_hellos += 1;
            match clients[i].open_bounded(&device_keys[i], &retry) {
                Ok((open, work)) => {
                    attempts += u32::from(work);
                    assert_eq!(
                        gateway.admit(TICK, &peers[i], &device_keys[i], &open, &mut frame),
                        Ok(36)
                    );
                    assert_eq!(
                        gateway.admit(TICK, &peers[i], &device_keys[i], &open, &mut frame),
                        Ok(36)
                    );
                    assert_eq!(
                        gateway.admit(TICK, &peers[(i + 1) % 3], &PSK, &open, &mut frame),
                        Err(Error::Auth)
                    );
                    cross_peer_rejections += 1;
                    clients[i]
                        .ready(&frame[..36], &[17; 32], &[18; 32], &[19; 32])
                        .unwrap();
                    if i == 0 {
                        first_open = Some(open);
                    }
                    if i == 2 {
                        credentialed += 1; // This peer deliberately remains partial.
                    }
                }
                Err(Error::Puzzle) => {
                    attempts += 64;
                    rejected_proofs += 1;
                }
                Err(error) => panic!("{error:?}"),
            }
            assert_eq!(
                clients[i].open_bounded(&device_keys[i], &retry),
                Err(Error::Phase)
            );
        }
        if batch == 3 && gateway.occupied() == 3 {
            let extra = source(u32::MAX - 3);
            let extra_route = Route::new(64, extra).unwrap();
            let retry = gateway
                .challenge(TICK, &extra, &extra_route.hello())
                .unwrap();
            let (open, _) = Admission::make_open(extra_route, &PSK, &retry, 0).unwrap();
            assert_eq!(
                gateway.admit(TICK, &extra, &PSK, &open, &mut frame),
                Err(Error::Busy)
            );
        }
        if [5, 7].contains(&batch) {
            let i = usize::from(batch == 7);
            if gateway.session(TICK, &peers[i]).is_ok() {
                let record = exchange(
                    &mut gateway,
                    &peers[i],
                    TICK,
                    &mut clients[i],
                    routes[i],
                    &mut frame,
                    None,
                );
                completed += 1;
                if i == 0 {
                    first_record = Some(record);
                }
            }
        }
    }

    let old = gateway.occupied();
    gateway.advance(TICK + 1).unwrap();
    assert_eq!(gateway.occupied(), 0);
    if let (Some(open), Some(old_record)) = (first_open, first_record) {
        assert_eq!(
            gateway.admit(TICK + 1, &peers[0], &PSK, &open, &mut frame),
            Err(Error::Epoch)
        );
        let mut client = if puzzles {
            Client::with_puzzles(routes[0])
        } else {
            Client::new(routes[0])
        };
        let retry = gateway
            .challenge(TICK + 1, &peers[0], &client.hello())
            .unwrap();
        let (open, _) = client.open_bounded(&PSK, &retry).unwrap();
        gateway
            .admit(TICK + 1, &peers[0], &PSK, &open, &mut frame)
            .unwrap();
        client
            .ready(&frame[..36], &[21; 32], &[22; 32], &[23; 32])
            .unwrap();
        let record = exchange(
            &mut gateway,
            &peers[0],
            TICK + 1,
            &mut client,
            routes[0],
            &mut frame,
            Some(old_record),
        );
        assert_eq!(&old_record[1..13], &record[1..13]); // Counters restart under fresh keys.
        assert_ne!(old_record, record);
    }
    assert!(puzzles || (completed == 2 && old == 3));
    assert!(puzzles || credentialed == 1);
    println!("{puzzles},{},{},{retry_bytes},{wrong_cookie},{wrong_psk},{service_hellos},{attempts},{rejected_proofs},{completed},{old},{credentialed},{cross_peer_rejections},{}",
             BURSTS * QUEUE, BURSTS * QUEUE * 64, drops);
}

fn main() {
    println!("puzzles,background_hellos,background_bytes,retry_bytes,bad_cookies,bad_psks,service_hellos,client_checks,exhausted,legitimate_completions,expired_slots,partial_credentialed,cross_peer_rejections,queue_drops");
    run(false);
    run(true);
}
