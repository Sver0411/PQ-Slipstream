//! Process-death fixture for the encrypted journal. The anchor file emulates
//! the trusted adapter. Its ordinary filesystem is outside the rollback model.
#[allow(dead_code)]
#[path = "support/transport.rs"]
mod transport;

use pq_slipstream::{
    lease::{
        journal::{Anchor, Binding, Journal, Medium, SlotIo, ANCHOR_BYTES, IMAGE_BYTES},
        Encoding, Event, Lease, Store, MAX_RECEIPT, MAX_REPORT,
    },
    schedule::Policy,
    wire::{Error, Result},
};
use std::{
    fs::{self, File, OpenOptions},
    io::Write,
    os::unix::fs::OpenOptionsExt,
    path::{Path, PathBuf},
    process::{self, Command},
};
use transport::{Endpoints, Link, TICK};

const PEER: [u8; 16] = [19; 16];
const CUTS: &[&str] = &[
    "partial",
    "written",
    "flushed",
    "readback",
    "anchor-staged",
    "anchor-renamed",
    "anchor-synced",
];
const OPS: &[&str] = &["provision", "report", "receive", "acknowledge", "delivered"];

struct Disk {
    base: PathBuf,
    cut: String,
}
struct Locked(Disk);

fn io<T>(result: std::io::Result<T>) -> Result<T> {
    result.map_err(|_| Error::Crypto)
}
fn crash(selected: &str, boundary: &str) {
    if selected == boundary {
        process::exit(77);
    }
}
fn create(path: &Path) -> Result<File> {
    io(OpenOptions::new()
        .write(true)
        .create(true)
        .truncate(true)
        .mode(0o600)
        .open(path))
}

impl Disk {
    fn new(dir: &Path, client: bool, cut: &str) -> Self {
        Self {
            base: dir.join(if client { "client" } else { "server" }),
            cut: cut.into(),
        }
    }

    fn virgin(&self) {
        let mut f = OpenOptions::new()
            .create_new(true)
            .write(true)
            .mode(0o600)
            .open(self.base.with_extension("anchor"))
            .unwrap();
        f.write_all(&[0]).unwrap();
        f.sync_all().unwrap();
        File::open(self.base.parent().unwrap())
            .unwrap()
            .sync_all()
            .unwrap();
    }

    fn journal(&self, client: bool) -> Journal<'_, Self> {
        Journal::new(
            self,
            Binding {
                peer: PEER,
                client,
                generation: 1,
            },
        )
    }
}

impl Medium for Disk {
    type Io = Locked;
    fn with_exclusive<R>(&self, action: impl FnOnce(&mut Self::Io) -> Result<R>) -> Result<R> {
        let lock = io(OpenOptions::new()
            .read(true)
            .write(true)
            .create(true)
            .truncate(false)
            .mode(0o600)
            .open(self.base.with_extension("lock")))?;
        io(lock.lock())?;
        action(&mut Locked(Self {
            base: self.base.clone(),
            cut: self.cut.clone(),
        }))
    }
}

impl SlotIo for Locked {
    fn anchor(&mut self) -> Result<Option<Anchor>> {
        let bytes = io(fs::read(self.0.base.with_extension("anchor")))?;
        if bytes == [0] {
            return Ok(None);
        }
        Anchor::decode(bytes.as_slice().try_into().map_err(|_| Error::Format)?).map(Some)
    }
    fn read_slot(&mut self, index: usize, out: &mut [u8; IMAGE_BYTES]) -> Result<()> {
        let data = io(fs::read(self.0.base.with_extension(index.to_string())))?;
        if data.len() != IMAGE_BYTES {
            return Err(Error::Format);
        }
        out.copy_from_slice(&data);
        Ok(())
    }
    fn write_slot(&mut self, index: usize, bytes: &[u8; IMAGE_BYTES]) -> Result<()> {
        let mut f = create(&self.0.base.with_extension(index.to_string()))?;
        io(f.write_all(&bytes[..IMAGE_BYTES / 2]))?;
        crash(&self.0.cut, "partial");
        io(f.write_all(&bytes[IMAGE_BYTES / 2..]))?;
        crash(&self.0.cut, "written");
        Ok(())
    }
    fn flush_slot(&mut self, index: usize) -> Result<()> {
        io(io(File::open(self.0.base.with_extension(index.to_string())))?.sync_all())?;
        io(io(File::open(self.0.base.parent().unwrap()))?.sync_all())?;
        crash(&self.0.cut, "flushed");
        Ok(())
    }
    fn replace_anchor(&mut self, old: Option<Anchor>, new: Anchor) -> Result<()> {
        if self.anchor()? != old || new.revision() != old.map_or(0, |a| a.revision() + 1) {
            return Err(Error::Replay);
        }
        crash(&self.0.cut, "readback");
        let temp = self.0.base.with_extension("anchor.tmp");
        let mut f = create(&temp)?;
        let mut encoded: [u8; ANCHOR_BYTES] = new.encode();
        io(f.write_all(&encoded))?;
        encoded.fill(0);
        io(f.sync_all())?;
        crash(&self.0.cut, "anchor-staged");
        io(fs::rename(temp, self.0.base.with_extension("anchor")))?;
        crash(&self.0.cut, "anchor-renamed");
        io(io(File::open(self.0.base.parent().unwrap()))?.sync_all())?;
        crash(&self.0.cut, "anchor-synced");
        Ok(())
    }
}

fn endpoints() -> (Lease, Lease) {
    let bits = [b'1'; 256];
    let mut link = Link::new([&bits, &bits], 64, 0, false);
    let mut endpoints = Endpoints::new(64, 1);
    assert_eq!(endpoints.handshake(&mut link, Policy::Rateless), "complete");
    (
        endpoints
            .client
            .take_lease(&PEER, 1, 50, Encoding::Compact)
            .unwrap(),
        endpoints
            .gateway
            .session(TICK, &PEER)
            .unwrap()
            .take_lease(&PEER, 1, 50, Encoding::Compact)
            .unwrap(),
    )
}

fn wrapping(client: bool) -> [u8; 32] {
    [if client { 91 } else { 92 }; 32]
}
fn provision(disk: &Disk, lease: &mut Lease) {
    let client = lease.binding().client;
    disk.journal(client)
        .provision(lease, &wrapping(client), &[87 + u8::from(client); 32], 1)
        .unwrap();
}

fn deliver_once(dir: &Path, event: &Event, cut: &str) -> usize {
    let name: String = event.id.iter().map(|b| format!("{b:02x}")).collect();
    let final_path = dir.join(name);
    let temp = dir.join(format!(".event-{}", process::id()));
    let mut file = create(&temp).unwrap();
    file.write_all(&event.sample).unwrap();
    file.sync_all().unwrap();
    crash(cut, "sink-staged");
    let published = match fs::hard_link(&temp, &final_path) {
        Ok(()) => event.sample.len(),
        Err(e) if e.kind() == std::io::ErrorKind::AlreadyExists => {
            assert_eq!(fs::read(&final_path).unwrap(), event.sample);
            0
        }
        Err(e) => panic!("{e}"),
    };
    crash(cut, "sink-linked");
    File::open(dir).unwrap().sync_all().unwrap();
    crash(cut, "sink-synced");
    fs::remove_file(&temp).unwrap();
    published
}

fn operation(dir: &Path, op: &str, cut: &str) {
    let tx_cut = matches!(op, "provision" | "report" | "acknowledge");
    let tx_disk = Disk::new(dir, true, if tx_cut { cut } else { "" });
    let rx_disk = Disk::new(dir, false, if tx_cut { "" } else { cut });
    if op == "provision" {
        provision(&tx_disk, &mut endpoints().0);
        return;
    }
    let (mut tx, mut rx) = (tx_disk.journal(true), rx_disk.journal(false));
    let client = tx.restore(&wrapping(true)).unwrap();
    let server = rx.restore(&wrapping(false)).unwrap();
    let mut report = [0; MAX_REPORT];
    let mut receipt = [0; MAX_RECEIPT];
    match op {
        "report" => {
            client.report(&mut tx, 1, &[7; 12], &mut report).unwrap();
        }
        "receive" => {
            let (n, _) = client.report(&mut tx, 1, &[7; 12], &mut report).unwrap();
            server
                .receive(&mut rx, 1, &report[..n], &mut receipt)
                .unwrap();
        }
        "acknowledge" => {
            let (n, _) = client.report(&mut tx, 1, &[7; 12], &mut report).unwrap();
            let n = server
                .receive(&mut rx, 1, &report[..n], &mut receipt)
                .unwrap();
            client.acknowledge(&mut tx, 1, &receipt[..n]).unwrap();
        }
        "delivered" => {
            let event = server.event(&mut rx).unwrap().unwrap();
            deliver_once(dir, &event, cut);
            server.delivered(&mut rx, &event.id).unwrap();
        }
        _ => panic!("unknown operation"),
    }
}

fn recover(dir: &Path, op: &str, cut: &str) {
    let (tx_disk, rx_disk) = (Disk::new(dir, true, ""), Disk::new(dir, false, ""));
    tx_disk.virgin();
    rx_disk.virgin();
    let (mut client, mut server) = endpoints();
    if op != "provision" {
        provision(&tx_disk, &mut client);
    }
    provision(&rx_disk, &mut server);
    let (mut tx, mut rx) = (tx_disk.journal(true), rx_disk.journal(false));
    let mut report = [0; MAX_REPORT];
    let mut receipt = [0; MAX_RECEIPT];
    if matches!(op, "receive" | "acknowledge" | "delivered") {
        let (n, _) = client.report(&mut tx, 1, &[7; 12], &mut report).unwrap();
        if op != "receive" {
            server
                .receive(&mut rx, 1, &report[..n], &mut receipt)
                .unwrap();
        }
    }
    let tx_before = tx.load().map(|s| s.revision());
    let rx_before = rx.load().unwrap().revision();
    let status = Command::new(std::env::current_exe().unwrap())
        .args(["--child", dir.to_str().unwrap(), op, cut])
        .status()
        .unwrap();
    assert_eq!(status.code(), Some(77), "{op} {cut}");
    let published = matches!(cut, "anchor-renamed" | "anchor-synced");
    if op == "provision" {
        assert_eq!(tx.restore(&wrapping(true)).is_ok(), published);
        if !published {
            provision(&tx_disk, &mut endpoints().0);
        }
        assert!(tx.restore(&wrapping(true)).is_ok());
        return;
    }
    let client = tx.restore(&wrapping(true)).unwrap();
    let server = rx.restore(&wrapping(false)).unwrap();
    assert_eq!(
        tx.load().unwrap().revision(),
        tx_before.unwrap() + u64::from(published && matches!(op, "report" | "acknowledge"))
    );
    assert_eq!(
        rx.load().unwrap().revision(),
        rx_before + u64::from(published && matches!(op, "receive" | "delivered"))
    );

    if op == "report" || op == "receive" {
        let (n, staged) = client.report(&mut tx, 2, &[7; 12], &mut report).unwrap();
        assert_eq!(staged, op == "report" && !published);
        let mut repeat = [0; MAX_REPORT];
        assert_eq!(
            client.report(&mut tx, 2, &[99; 12], &mut repeat),
            Ok((n, false))
        );
        assert_eq!(report, repeat);
        assert_eq!(
            server.receive(&mut rx, 2, &report[..n], &mut receipt),
            Ok(17)
        );
    } else if op == "acknowledge" {
        assert_eq!(
            client.acknowledge(&mut tx, 1, &receipt[..17]),
            if published { Err(Error::Phase) } else { Ok(()) }
        );
    }
    if let Some(event) = server.event(&mut rx).unwrap() {
        let expected = if op != "delivered" || cut == "sink-staged" {
            12
        } else {
            0
        };
        assert_eq!(deliver_once(dir, &event, ""), expected);
        assert_eq!(deliver_once(dir, &event, ""), 0);
        server.delivered(&mut rx, &event.id).unwrap();
    } else {
        assert!(op == "delivered" && published);
    }
    assert!(server.event(&mut rx).unwrap().is_none());
}

fn rollover(dir: &Path) {
    let (mut client, mut server) = endpoints();
    let (tx_disk, rx_disk) = (Disk::new(dir, true, ""), Disk::new(dir, false, ""));
    tx_disk.virgin();
    rx_disk.virgin();
    provision(&tx_disk, &mut client);
    provision(&rx_disk, &mut server);
    let (mut tx, mut rx) = (tx_disk.journal(true), rx_disk.journal(false));
    let mut report = [0; MAX_REPORT];
    let mut receipt = [0; MAX_RECEIPT];
    let mut sink_bytes = 0;
    for sample in 0..32u8 {
        assert_eq!(
            client.report(&mut tx, 1, &[sample; 12], &mut report),
            Ok((29, true))
        );
        assert_eq!(
            server.receive(&mut rx, 1, &report[..29], &mut receipt),
            Ok(17)
        );
        let revision = rx.load().unwrap().revision();
        let saved = receipt;
        assert_eq!(
            server.receive(&mut rx, 2, &report[..29], &mut receipt),
            Ok(17)
        );
        assert_eq!(saved, receipt);
        assert_eq!(revision, rx.load().unwrap().revision());
        let event = server.event(&mut rx).unwrap().unwrap();
        assert_eq!(event.sample, [sample; 12]);
        sink_bytes += deliver_once(dir, &event, "");
        server.delivered(&mut rx, &event.id).unwrap();
        client.acknowledge(&mut tx, 2, &receipt[..17]).unwrap();
    }
    assert_eq!(
        client.report(&mut tx, 1, &[0; 12], &mut report),
        Err(Error::Epoch)
    );
    assert_eq!(
        server.receive(&mut rx, 50, &report[..29], &mut receipt),
        Err(Error::Epoch)
    );
    let tx_rev = tx.load().unwrap().revision();
    let rx_rev = rx.load().unwrap().revision();
    tx.retire().unwrap();
    rx.retire().unwrap();
    assert!(tx.restore(&wrapping(true)).is_err());
    assert!(rx.restore(&wrapping(false)).is_err());
    println!("image_bytes,client_commits,server_commits,slot_write_bytes,anchor_write_bytes,outbox_payload_bytes");
    let images = tx_rev + rx_rev + 2; // Includes two genesis images.
    println!(
        "{IMAGE_BYTES},{tx_rev},{rx_rev},{},{},{sink_bytes}",
        images * IMAGE_BYTES as u64,
        (images + 2) * ANCHOR_BYTES as u64
    );
}

fn main() {
    let args: Vec<_> = std::env::args().collect();
    if args[1] == "--child" {
        operation(Path::new(&args[2]), &args[3], &args[4]);
        panic!("fault boundary was not reached");
    }
    let root = Path::new(&args[1]);
    let mut count = 0;
    for &op in OPS {
        for &cut in CUTS.iter().chain(
            ["sink-staged", "sink-linked", "sink-synced"]
                .iter()
                .filter(|_| op == "delivered"),
        ) {
            let dir = root.join(format!("{op}-{cut}"));
            fs::create_dir(&dir).unwrap();
            recover(&dir, op, cut);
            count += 1;
        }
    }
    let dir = root.join("rollover");
    fs::create_dir(&dir).unwrap();
    rollover(&dir);
    println!("{count} filesystem process-death cases passed");
}
