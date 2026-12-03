//! Unsafe code is confined to the pointer contract in pq_slipstream.h.
#![no_std]
#![deny(unsafe_op_in_unsafe_fn)]
use core::{
    mem::{align_of, size_of},
    slice,
};
use pq_slipstream::{
    handshake::{Client, Server},
    traffic::Channel,
    wire::{Error, Guard, Key, Peer, Result, Route},
};
#[panic_handler]
fn panic(_: &core::panic::PanicInfo<'_>) -> ! {
    loop {
        core::hint::spin_loop()
    }
}
const _: () =
    assert!(size_of::<Client>() <= 4096 && size_of::<Server>() <= 2304 && size_of::<Guard>() <= 48);
const _: () =
    assert!(align_of::<Client>() <= 16 && align_of::<Server>() <= 16 && align_of::<Guard>() <= 16);
fn status(r: Result<usize>) -> i32 {
    match r {
        Ok(n) => n as i32,
        Err(e) => -match e {
            Error::Format => 1,
            Error::Auth => 2,
            Error::Puzzle => 3,
            Error::Busy => 4,
            Error::Phase => 5,
            Error::Replay => 6,
            Error::Epoch => 7,
            Error::Capacity => 8,
            Error::Crypto => 9,
        },
    }
}
fn put(bytes: &[u8], out: &mut [u8]) -> Result<usize> {
    out[..bytes.len()].copy_from_slice(bytes);
    Ok(bytes.len())
}
#[no_mangle]
pub extern "C" fn pqs_size(which: u32) -> usize {
    match which {
        0 => size_of::<Guard>(),
        1 => size_of::<Client>(),
        2 => size_of::<Server>(),
        _ => 0,
    }
}
/// # Safety
/// The destination must have aligned, writable pqs_guard storage disjoint from the live 32-byte key.
#[no_mangle]
pub unsafe extern "C" fn pqs_guard_init(raw: *mut Guard, key: *const Key) -> i32 {
    if raw.is_null() || key.is_null() {
        return -1;
    }
    unsafe { raw.write(Guard::new(*key)) };
    0
}
/// # Safety
/// The destination must have aligned, writable pqs_server storage, exclusively held during initialization.
#[no_mangle]
pub unsafe extern "C" fn pqs_server_init(raw: *mut Server) -> i32 {
    if raw.is_null() {
        return -1;
    }
    unsafe { raw.write(Server::new()) };
    0
}
/// # Safety
/// The destination must have aligned, writable pqs_server storage, exclusively held during initialization.
#[no_mangle]
pub unsafe extern "C" fn pqs_server_init_ranked(raw: *mut Server) -> i32 {
    if raw.is_null() {
        return -1;
    }
    unsafe { raw.write(Server::new_ranked()) };
    0
}
/// # Safety
/// The destination must have aligned, writable pqs_client storage disjoint from the live 16-byte nonce.
#[no_mangle]
pub unsafe extern "C" fn pqs_client_init(
    raw: *mut Client,
    mtu: usize,
    nonce: *const [u8; 16],
) -> i32 {
    if raw.is_null() || nonce.is_null() {
        return -1;
    }
    status(Route::new(mtu, unsafe { *nonce }).map(|r| {
        unsafe { raw.write(Client::new(r)) };
        0
    }))
}
/// # Safety
/// Same storage contract as pqs_server_init.
#[no_mangle]
pub unsafe extern "C" fn pqs_server_init_legacy(raw: *mut Server) -> i32 {
    if raw.is_null() {
        return -1;
    }
    unsafe { raw.write(Server::new_legacy()) };
    0
}
/// # Safety
/// Same storage contract as pqs_client_init.
#[no_mangle]
pub unsafe extern "C" fn pqs_client_init_legacy(
    raw: *mut Client,
    mtu: usize,
    nonce: *const [u8; 16],
) -> i32 {
    if raw.is_null() || nonce.is_null() {
        return -1;
    }
    status(Route::new(mtu, unsafe { *nonce }).map(|r| {
        unsafe { raw.write(Client::new_legacy(r)) };
        0
    }))
}
/// # Safety
/// The pointer must address an initialized, exclusively held client handle.
#[no_mangle]
pub unsafe extern "C" fn pqs_client_retire(raw: *mut Client) {
    if !raw.is_null() {
        unsafe { core::ptr::drop_in_place(raw) };
    }
}

/// # Safety
/// The pointer must address an initialized, exclusively held server handle.
#[no_mangle]
pub unsafe extern "C" fn pqs_server_retire(raw: *mut Server) {
    if !raw.is_null() {
        unsafe { core::ptr::drop_in_place(raw) };
    }
}

/// # Safety
/// The pointer must address an initialized, exclusively held Guard handle.
#[no_mangle]
pub unsafe extern "C" fn pqs_guard_retire(raw: *mut Guard) {
    if !raw.is_null() {
        unsafe { core::ptr::drop_in_place(raw) };
    }
}
/// # Safety
/// Use an initialized exclusive guard, a live peer and len-byte packet, and a distinct writable 256-byte output.
#[no_mangle]
pub unsafe extern "C" fn pqs_challenge(
    g: *mut Guard,
    peer: *const Peer,
    tick: u32,
    p: *const u8,
    len: usize,
    out: *mut [u8; 256],
) -> i32 {
    if g.is_null() || peer.is_null() || p.is_null() || out.is_null() || len > 256 {
        return -1;
    }
    let (g, peer, p, out) = unsafe { (&mut *g, &*peer, slice::from_raw_parts(p, len), &mut *out) };
    status(g.challenge(peer, tick, p).and_then(|x| put(&x, out)))
}
/// # Safety
/// Use an initialized exclusive server, a live guard, peer, key and len-byte packet, and a distinct 256-byte output. All regions must be disjoint.
#[no_mangle]
pub unsafe extern "C" fn pqs_admit(
    s: *mut Server,
    g: *const Guard,
    peer: *const Peer,
    tick: u32,
    key: *const Key,
    p: *const u8,
    len: usize,
    out: *mut [u8; 256],
) -> i32 {
    if s.is_null()
        || g.is_null()
        || peer.is_null()
        || key.is_null()
        || p.is_null()
        || out.is_null()
        || len > 256
    {
        return -1;
    }
    let (s, g, peer, key, p, out) = unsafe {
        (
            &mut *s,
            &*g,
            &*peer,
            &*key,
            slice::from_raw_parts(p, len),
            &mut *out,
        )
    };
    status(s.admit(g, peer, tick, key, p, out))
}
fn traffic(ch: &mut Channel, op: u32, p: &[u8], out: &mut [u8]) -> Result<usize> {
    match op {
        20 => ch.seal(p, out),
        21 => {
            out[..p.len()].copy_from_slice(p);
            let n = ch.open(&mut out[..p.len()])?.len();
            out.copy_within(13..13 + n, 0);
            Ok(n)
        }
        22 => ch.ratchet().map(|_| 0),
        23 => put(&ch.receipt(), out),
        24 => ch.acknowledge(p).map(|_| 0),
        _ => Err(Error::Format),
    }
}
fn seeds(k: &[u8; 96]) -> (&Key, &Key, &Key) {
    (
        k[..32].try_into().unwrap(),
        k[32..64].try_into().unwrap(),
        k[64..].try_into().unwrap(),
    )
}
/// # Safety
/// Use an initialized exclusive client, a live 96-byte seed array, a len-byte input and a writable 256-byte output, all disjoint.
#[no_mangle]
pub unsafe extern "C" fn pqs_client_step(
    c: *mut Client,
    op: u32,
    arg: u32,
    k: *const [u8; 96],
    p: *const u8,
    len: usize,
    out: *mut [u8; 256],
) -> i32 {
    if c.is_null() || k.is_null() || p.is_null() || out.is_null() || len > 256 {
        return -1;
    }
    let (c, p, out) = unsafe { (&mut *c, slice::from_raw_parts(p, len), &mut *out) };
    let (a, b, d) = seeds(unsafe { &*k });
    status((|| match op {
        0 => put(&c.hello(), out),
        1 => put(&c.open(a, p, arg)?, out),
        2 => c.ready(p, a, b, d).map(|_| 0),
        3 => c.offer(arg.try_into().map_err(|_| Error::Format)?, out),
        4 => put(&c.offer_ack(p)?.to_be_bytes(), out),
        5 => c.accept_reply(p).map(usize::from),
        6 => c.reply_ack(out),
        7 => put(&c.finish()?, out),
        8 => c.accept_done(p).map(|_| 0),
        16 => put(&c.offer_rank(p)?.to_be_bytes(), out),
        17 => c.reply_rank(out),
        25 => put(&c.open_bounded(a, p)?.0, out),
        26 => c.turn(p, out),
        27 => c.accept_turn_ack(p).map(|_| 0),
        20..=24 => traffic(c.channel()?, op, p, out),
        _ => Err(Error::Format),
    })())
}
/// # Safety
/// Use an initialized exclusive server, a live 96-byte seed array, a len-byte input and a writable 256-byte output, all disjoint.
#[no_mangle]
pub unsafe extern "C" fn pqs_server_step(
    s: *mut Server,
    op: u32,
    arg: u32,
    k: *const [u8; 96],
    p: *const u8,
    len: usize,
    out: *mut [u8; 256],
) -> i32 {
    if s.is_null() || k.is_null() || p.is_null() || out.is_null() || len > 256 {
        return -1;
    }
    let (s, p, out) = unsafe { (&mut *s, slice::from_raw_parts(p, len), &mut *out) };
    let (a, b, _) = seeds(unsafe { &*k });
    status((|| match op {
        9 => s.accept_offer(p, a, b).map(usize::from),
        10 => s.offer_ack(out),
        11 => s.reply(arg.try_into().map_err(|_| Error::Format)?, out),
        12 => put(&s.reply_ack(p)?.to_be_bytes(), out),
        13 => put(&s.accept_finish(p)?, out),
        14 => Ok(usize::from(s.occupied())),
        15 => put(s.peer()?, out),
        18 => s.offer_rank(out),
        19 => put(&s.reply_rank(p)?.to_be_bytes(), out),
        28 => s.accept_turn(p, out),
        20..=24 => traffic(s.channel()?, op, p, out),
        _ => Err(Error::Format),
    })())
}
