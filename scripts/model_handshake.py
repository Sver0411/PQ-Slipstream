"""Finite free-term adversary and a symmetry quotient of the two flight bitmaps."""
from collections import deque
from itertools import product
from typing import NamedTuple


def mac(k, *fields):
    return ("mac", k, *fields)


def check_guard():
    # Tags are opaque atoms on the network. Perfect constructors here have no
    # adversarial inverse. Captured valid tags, including cross-context tags,
    # can be pasted onto any field tuple, and the intruder knows its own PSK.
    # Include client signing of a spurious RETRY, which need not pass the guard.
    peers = ("device", "other")
    prefixes = list(product((1, 0), (1, 2), (0, 1), (0, 1), (0, 4)))
    cookies = {mac("cookie-key", peer, prefix) for peer in peers for prefix in prefixes
               if prefix[:2] == (1, 1)}
    cookies |= {("invented-cookie",)}
    signatures = set()
    for prefix in prefixes:
        for cookie in cookies:
            for proof in (0, 1):
                # Accepting client fixes version/suite; untrusted RETRY may have a forged cookie.
                if prefix[:2] == (1, 1):
                    signatures.add(mac("device-psk", prefix, cookie, proof))
                signatures.add(mac("other-psk", prefix, cookie, proof))
    checked = accepted = 0
    for peer, prefix, cookie, proof in product(peers, prefixes, cookies, (0, 1)):
        # Equality classes for the candidate authentication tag (correct,
        # stale/foreign, fresh forged). Every other unequal term rejects.
        psk = peer + "-psk"
        signed = mac(psk, prefix, cookie, proof)
        tags = [("fresh-guess",), mac("other-psk", "stale"), signed] if signed in signatures else [("fresh-guess",)]
        for tag in tags:
            checked += 1
            ver, suite, nonce, tick, bits = prefix
            passes = (ver == suite == 1 and tick == 1 and
                      mac("cookie-key", peer, prefix) == cookie and
                      (bits == 0 or proof == 1) and tag == signed)
            if passes:
                accepted += 1
                assert cookie in cookies and tag in signatures
                assert cookie[2:] == (peer, prefix) and tag[1] == psk
                assert prefix[:2] == (1, 1) and prefix[3] == 1
    assert accepted > 0
    return {"candidate_opens": checked, "valid_opens": accepted}


def check_fragment_auth():
    """Check splicing and replay before taking the fragment-count quotient."""
    # New, retry, stale session and an intruder's own authenticated context.
    contexts = ("live", "retry", "old", "intruder")
    kinds = ("offer", "reply")
    indices = (0, 1, 255)
    def route(ctx):
        # Distinct OPENs may share precisely the same on-wire route.
        return "fresh-nonce" if ctx in ("live", "retry") else ctx + "-nonce"
    def key(ctx):
        return ("fragment-key", ctx)
    def header(ctx, kind, version=1, suite=1, mtu=64):
        return (kind, version, suite, mtu, route(ctx))
    def content(ctx, kind, index):
        return ("body-bytes", ctx, kind, index)
    # Intruder may splice any known byte payload and any previously published
    # tag. Giving it all honest tags here overapproximates temporal knowledge.
    chunks = {content(c, k, i) for c, k, i in product(contexts, kinds, indices)}
    chunks.add(("invented",))
    signed = {mac(key(c), header(c,k), i, content(c,k,i))
              for c,k,i in product(contexts,kinds,indices)}
    checked = accepted = 0
    for ctx, expected, sent_kind, index, chunk in product(("live","retry"), kinds, kinds, indices, chunks):
        for ver, suite, mtu in ((1,1,64),(0,1,64),(1,0,64),(1,1,128)):
            h = header(ctx,sent_kind,ver,suite,mtu)
            # Fresh intruder tags over arbitrary selected tuples are derivable.
            tags = signed | {mac(key("intruder"),h,index,chunk),("forged",)}
            for tag in tags:
                checked += 1
                if h != header(ctx,expected) or tag != mac(key(ctx),h,index,chunk):
                    continue
                accepted += 1
                assert chunk == content(ctx,expected,index)
    assert accepted == 2*len(kinds)*len(indices)
    return {"spliced_frames":checked,"authentic_matches":accepted}


class State(NamedTuple):
    # Client phases: empty/opening/gathering/confirming/live.
    phase: int = 0
    context: int = 0
    published_opens: int = 0
    server: int = 0
    offer: int = 0
    offer_parity: bool = False
    reply: int = 0
    reply_parity: bool = False
    server_live: bool = False


def flight(count, parity, n):
    # For distinct authentic fragments the quotient identifies permutations
    # of seen indices. Duplicate DATA, malformed frames and erased datagrams
    # stutter. Seeing one missing index and seeing first PARITY are distinct.
    events = []
    if count < n:
        received = count + 1
        events.append((n if parity and received == n - 1 else received, parity))
    if not parity:
        events.append((n if count == n - 1 else count, True))
    return events


def master(ctx, offer, reply):
    return ("expand", ("extract", ("salt", ctx, ("H", ctx, offer, reply)),
                       ("dh", offer[1], reply[1]), ("kem", offer[2], reply[2])))


def flight_terms(ctx):
    return ("offer", ("xC", ctx), ("ek", ctx)), ("reply", ("xS", ctx), ("ct", ctx))


def check_binding():
    # Reassemble-and-finish check on opaque KDF/MAC terms, including a
    # substituted but consistently PSK-tagged public key or ciphertext.
    checked = accepted = 0
    ctx = ("suite1", "open-A")
    offer, reply = flight_terms(ctx)
    keys = (master(ctx, offer, reply), master(("suite1", "old"), offer, reply))
    for context, offered, replied, k, role in product((ctx, ("suite0", "open-A")),
            (offer, ("offer", "alien-X", offer[2]), ("offer", offer[1], "alien-ek")),
            (reply, ("reply", "alien-X", reply[2]), ("reply", reply[1], "alien-ct")),
            keys, ("server", "client", "done")):
        received_proof = (mac(k, "PQS1/server-finished", ("H", ctx, offer, reply))
                          if role == "server" else mac(k, "PQS1/confirmation", (role, "route-A")))
        transcript = ("H", context, offered, replied)
        own = master(context, offered, replied)
        checked += 1
        if received_proof == mac(own, "PQS1/server-finished", transcript):
            accepted += 1
            assert (context, offered, replied) == (ctx, offer, reply)
            assert own == keys[0]
    assert accepted == 1
    # FINISH and DONE share a derivation domain but authenticate different
    # role headers. Re-admission can give the same route and OPEN a new reply.
    master_keys = (*keys, master(ctx, offer, ("reply", "fresh-xS", "fresh-ct")))
    controls = 0
    for local_key, receiver_role, sent_key, sender_role, route in product(
            master_keys, ("client","done"), master_keys, ("client","done"), ("route-A","old-nonce")):
        token = mac(sent_key, "PQS1/confirmation", (sender_role, route))
        accepts = token == mac(local_key, "PQS1/confirmation", (receiver_role, "route-A"))
        assert accepts == (sent_key == local_key and sender_role == receiver_role and route == "route-A")
        controls += 1
    return {"finish_candidates": checked, "matching_transcripts": accepted, "control_candidates":controls}


def check_handshake(mtu):
    cap = mtu - 37
    no, nr = ((size + cap - 1) // cap for size in (832, 816))
    initial = State()
    seen, queue = {initial}, deque([initial])
    edges = live = 0
    while queue:
        s = queue.popleft()
        next_states = {s}  # adversary retention, corruption, delay, replay of an accepted packet
        if s.phase <= 1:
            for ctx in (1, 2):  # distinct cookie/open contexts for the same nonce
                next_states.add(s._replace(phase=1, context=ctx,
                                           published_opens=s.published_opens | (1 << ctx)))
        if not s.server:
            for ctx in (1, 2):
                if s.published_opens & (1 << ctx):
                    next_states.add(s._replace(server=ctx))
        if s.phase == 1 and s.server == s.context:
            next_states.add(s._replace(phase=2))  # matching READY token was emitted
        if s.phase >= 2 and s.server == s.context:
            for count, parity in flight(s.offer, s.offer_parity, no):
                next_states.add(s._replace(offer=count, offer_parity=parity))
        if s.offer == no and s.phase >= 2 and s.server == s.context:
            for count, parity in flight(s.reply, s.reply_parity, nr):
                next_states.add(s._replace(reply=count, reply_parity=parity,
                                           phase=max(s.phase, 3) if count == nr else s.phase))
        if s.phase >= 3:
            next_states.add(s._replace(server_live=True))  # FINISH
        if s.server_live:
            next_states.add(s._replace(phase=4))  # DONE
        if s.server:
            assert s.published_opens & (1 << s.server)
        if s.phase >= 3:
            assert s.server == s.context and (s.offer, s.reply) == (no, nr)
            ck = master(s.context, *flight_terms(s.context))
            sk = master(s.server, *flight_terms(s.server))
            assert ck == sk
        if s.phase == 4:
            assert s.server_live
            live += 1
        edges += len(next_states)
        for nxt in next_states - seen:
            seen.add(nxt)
            queue.append(nxt)
    assert live
    return {"states": len(seen), "edges_including_stutter": edges, "live_states": live,
            "offer_fragments": no, "reply_fragments": nr}
