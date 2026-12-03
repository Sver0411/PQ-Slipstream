# Linked host timing binary. Public length and API error branches are retained.
000000010000c464 <pq_slipstream::primitives::ct_eq>:
10000c464:     	cmp	x1, x3
10000c468:     	b.ne	0x10000c488 <pq_slipstream::primitives::ct_eq+0x24>
10000c46c:     	sub	sp, sp, #0x10
10000c470:     	cbz	x1, 0x10000c490 <pq_slipstream::primitives::ct_eq+0x2c>
10000c474:     	cmp	x1, #0x8
10000c478:     	b.hs	0x10000c498 <pq_slipstream::primitives::ct_eq+0x34>
10000c47c:     	mov	w10, #0x0               ; =0
10000c480:     	mov	x8, #0x0                ; =0
10000c484:     	b	0x10000c58c <pq_slipstream::primitives::ct_eq+0x128>
10000c488:     	mov	w0, #0x0                ; =0
10000c48c:     	ret
10000c490:     	mov	w10, #0x0               ; =0
10000c494:     	b	0x10000c5b0 <pq_slipstream::primitives::ct_eq+0x14c>
10000c498:     	cmp	x1, #0x40
10000c49c:     	b.hs	0x10000c4ac <pq_slipstream::primitives::ct_eq+0x48>
10000c4a0:     	mov	x8, #0x0                ; =0
10000c4a4:     	mov	w10, #0x0               ; =0
10000c4a8:     	b	0x10000c53c <pq_slipstream::primitives::ct_eq+0xd8>
10000c4ac:     	and	x9, x1, #0x38
10000c4b0:     	and	x8, x1, #0x7fffffffffffffc0
10000c4b4:     	add	x10, x0, #0x20
10000c4b8:     	add	x11, x2, #0x20
10000c4bc:     	movi.2d	v0, #0000000000000000
10000c4c0:     	movi.2d	v1, #0000000000000000
10000c4c4:     	and	x12, x1, #0x7fffffffffffffc0
10000c4c8:     	movi.2d	v2, #0000000000000000
10000c4cc:     	movi.2d	v3, #0000000000000000
10000c4d0:     	ldp	q4, q5, [x10, #-0x20]
10000c4d4:     	ldp	q6, q7, [x10], #0x40
10000c4d8:     	ldp	q16, q17, [x11, #-0x20]
10000c4dc:     	ldp	q18, q19, [x11], #0x40
10000c4e0:     	eor.16b	v4, v16, v4
10000c4e4:     	eor.16b	v5, v17, v5
10000c4e8:     	eor.16b	v6, v18, v6
10000c4ec:     	eor.16b	v7, v19, v7
10000c4f0:     	orr.16b	v0, v4, v0
10000c4f4:     	orr.16b	v1, v5, v1
10000c4f8:     	orr.16b	v2, v6, v2
10000c4fc:     	orr.16b	v3, v7, v3
10000c500:     	subs	x12, x12, #0x40
10000c504:     	b.ne	0x10000c4d0 <pq_slipstream::primitives::ct_eq+0x6c>
10000c508:     	orr.16b	v0, v1, v0
10000c50c:     	orr.16b	v0, v2, v0
10000c510:     	orr.16b	v0, v3, v0
10000c514:     	ext.16b	v1, v0, v0, #0x8
10000c518:     	orr.8b	v0, v0, v1
10000c51c:     	fmov	x10, d0
10000c520:     	orr	x10, x10, x10, lsr #32
10000c524:     	orr	x10, x10, x10, lsr #16
10000c528:     	lsr	x11, x10, #8
10000c52c:     	orr	w10, w10, w11
10000c530:     	cmp	x1, x8
10000c534:     	b.eq	0x10000c5b0 <pq_slipstream::primitives::ct_eq+0x14c>
10000c538:     	cbz	x9, 0x10000c58c <pq_slipstream::primitives::ct_eq+0x128>
10000c53c:     	mov	x11, x8
10000c540:     	and	x8, x1, #0x7ffffffffffffff8
10000c544:     	movi.2d	v0, #0000000000000000
10000c548:     	mov.b	v0[0], w10
10000c54c:     	sub	x9, x11, x8
10000c550:     	add	x10, x2, x11
10000c554:     	add	x11, x0, x11
10000c558:     	ldr	d1, [x11], #0x8
10000c55c:     	ldr	d2, [x10], #0x8
10000c560:     	eor.8b	v1, v2, v1
10000c564:     	orr.8b	v0, v1, v0
10000c568:     	adds	x9, x9, #0x8
10000c56c:     	b.ne	0x10000c558 <pq_slipstream::primitives::ct_eq+0xf4>
10000c570:     	fmov	x9, d0
10000c574:     	orr	x9, x9, x9, lsr #32
10000c578:     	orr	x9, x9, x9, lsr #16
10000c57c:     	lsr	x10, x9, #8
10000c580:     	orr	w10, w9, w10
10000c584:     	cmp	x1, x8
10000c588:     	b.eq	0x10000c5b0 <pq_slipstream::primitives::ct_eq+0x14c>
10000c58c:     	sub	x9, x1, x8
10000c590:     	add	x11, x0, x8
10000c594:     	add	x8, x2, x8
10000c598:     	ldrb	w12, [x11], #0x1
10000c59c:     	ldrb	w13, [x8], #0x1
10000c5a0:     	eor	w12, w13, w12
10000c5a4:     	orr	w10, w12, w10
10000c5a8:     	subs	x9, x9, #0x1
10000c5ac:     	b.ne	0x10000c598 <pq_slipstream::primitives::ct_eq+0x134>
10000c5b0:     	strb	w10, [sp, #0xf]
10000c5b4:     	add	x8, sp, #0xf
10000c5b8:     	ldrb	w8, [sp, #0xf]
10000c5bc:     	cmp	w8, #0x0
10000c5c0:     	cset	w0, eq
10000c5c4:     	add	sp, sp, #0x10
10000c5c8:     	ret

00000001000104f0 <pq_slipstream::mlkem::decaps>:
1000104f0:     	sub	sp, sp, #0x1c0
1000104f4:     	stp	x26, x25, [sp, #0x170]
1000104f8:     	stp	x24, x23, [sp, #0x180]
1000104fc:     	stp	x22, x21, [sp, #0x190]
100010500:     	stp	x20, x19, [sp, #0x1a0]
100010504:     	stp	x29, x30, [sp, #0x1b0]
100010508:     	add	x29, sp, #0x1b0
10001050c:     	mov	x19, x2
100010510:     	mov	x20, x1
100010514:     	mov	x21, x0
100010518:     	add	x22, sp, #0x70
10001051c:     	add	x0, sp, #0x70
100010520:     	add	x1, x21, #0x300
100010524:     	bl	0x10001583c <pq_slipstream::mlkem::keccak::h>
100010528:     	ldr	x8, [x21, #0x620]
10001052c:     	ldp	x9, x10, [sp, #0x70]
100010530:     	ldr	x11, [x21, #0x628]
100010534:     	ldr	x12, [x21, #0x630]
100010538:     	ldp	x13, x14, [sp, #0x80]
10001053c:     	ldr	x15, [x21, #0x638]
100010540:     	cmp	x9, x8
100010544:     	ccmp	x10, x11, #0x0, eq
100010548:     	ccmp	x13, x12, #0x0, eq
10001054c:     	ccmp	x14, x15, #0x0, eq
100010550:     	b.eq	0x10001055c <pq_slipstream::mlkem::decaps+0x6c>
100010554:     	mov	w0, #0x1                ; =1
100010558:     	b	0x10001071c <pq_slipstream::mlkem::decaps+0x22c>
10001055c:     	mov	x0, sp
100010560:     	mov	x1, x21
100010564:     	mov	x2, x20
100010568:     	bl	0x100011688 <pq_slipstream::mlkem::decrypt>
10001056c:     	mov	w23, #0x20              ; =32
100010570:     	add	x0, sp, #0x20
100010574:     	mov	x1, sp
100010578:     	add	x2, x21, #0x620
10001057c:     	mov	w3, #0x20               ; =32
100010580:     	bl	0x1000156f0 <pq_slipstream::mlkem::keccak::g>
100010584:     	add	x8, x21, #0x640
100010588:     	str	xzr, [sp, #0x130]
10001058c:     	movi.2d	v0, #0000000000000000
100010590:     	stp	q0, q0, [sp, #0x110]
100010594:     	stp	q0, q0, [sp, #0xf0]
100010598:     	stp	q0, q0, [sp, #0xd0]
10001059c:     	stp	q0, q0, [sp, #0xb0]
1000105a0:     	stp	q0, q0, [sp, #0x90]
1000105a4:     	stp	q0, q0, [sp, #0x70]
1000105a8:     	adrp	x9, 0x10004f000 <dyld_stub_binder+0x10004f000>
1000105ac:     	ldr	q0, [x9, #0xc90]
1000105b0:     	add	x9, sp, #0x39
1000105b4:     	stur	q0, [x9, #0xff]
1000105b8:     	stp	x8, x23, [x29, #-0x60]
1000105bc:     	mov	w8, #0x300              ; =768
1000105c0:     	stp	x20, x8, [x29, #-0x50]
1000105c4:     	add	x0, sp, #0x70
1000105c8:     	sub	x2, x29, #0x60
1000105cc:     	mov	w1, #0x1f               ; =31
1000105d0:     	mov	w3, #0x2                ; =2
1000105d4:     	bl	0x10000a70c <<pq_slipstream::mlkem::keccak::Sponge>::absorb>
1000105d8:     	mov	x24, #0x0               ; =0
1000105dc:     	ldr	x8, [sp, #0x140]
1000105e0:     	mov	w23, #0x1               ; =1
1000105e4:     	b	0x100010620 <pq_slipstream::mlkem::decaps+0x130>
1000105e8:     	add	x0, sp, #0x70
1000105ec:     	bl	0x100015974 <pq_slipstream::mlkem::keccak::permute>
1000105f0:     	mov	x0, #0x0                ; =0
1000105f4:     	mov	x8, #0x0                ; =0
1000105f8:     	str	x23, [sp, #0x140]
1000105fc:     	mov	w9, #0x1                ; =1
100010600:     	ldr	x10, [x22, x0, lsl #3]
100010604:     	ubfiz	x8, x8, #3, #3
100010608:     	lsr	x8, x10, x8
10001060c:     	strb	w8, [x19, x24]
100010610:     	add	x24, x24, #0x1
100010614:     	mov	x8, x9
100010618:     	cmp	x24, #0x20
10001061c:     	b.eq	0x100010650 <pq_slipstream::mlkem::decaps+0x160>
100010620:     	ldr	x9, [sp, #0x138]
100010624:     	cmp	x8, x9
100010628:     	b.eq	0x1000105e8 <pq_slipstream::mlkem::decaps+0xf8>
10001062c:     	add	x9, x8, #0x1
100010630:     	str	x9, [sp, #0x140]
100010634:     	lsr	x0, x8, #3
100010638:     	cmp	x8, #0xc8
10001063c:     	b.lo	0x100010600 <pq_slipstream::mlkem::decaps+0x110>
100010640:     	adrp	x2, 0x100060000 <dyld_stub_binder+0x100060000>
100010644:     	add	x2, x2, #0x5a0
100010648:     	mov	w1, #0x19               ; =25
10001064c:     	bl	0x10004e8f8 <core::panicking::panic_bounds_check>
100010650:     	str	xzr, [sp, #0x130]
100010654:     	movi.2d	v0, #0000000000000000
100010658:     	stp	q0, q0, [sp, #0x110]
10001065c:     	stp	q0, q0, [sp, #0xf0]
100010660:     	stp	q0, q0, [sp, #0xd0]
100010664:     	stp	q0, q0, [sp, #0xb0]
100010668:     	stp	q0, q0, [sp, #0x90]
10001066c:     	stp	q0, q0, [sp, #0x70]
100010670:     	add	x8, sp, #0x70
100010674:     	mov	w9, #0x19               ; =25
100010678:     	stp	x8, x9, [x29, #-0x60]
10001067c:     	sub	x22, x29, #0x60
100010680:     	add	x23, sp, #0x20
100010684:     	strb	wzr, [sp, #0x6f]
100010688:     	mov	x24, sp
10001068c:     	add	x25, sp, #0x6f
100010690:     	add	x0, x21, #0x300
100010694:     	mov	x1, sp
100010698:     	add	x2, x23, #0x20
10001069c:     	add	x4, sp, #0x6f
1000106a0:     	mov	x3, x20
1000106a4:     	bl	0x100011fa4 <pq_slipstream::mlkem::encrypt>
1000106a8:     	movi.2d	v0, #0000000000000000
1000106ac:     	stp	q0, q0, [sp]
1000106b0:     	mov	w8, #0x20               ; =32
1000106b4:     	stp	x24, x8, [sp, #0x70]
1000106b8:     	add	x8, sp, #0x70
1000106bc:     	ldrb	w8, [sp, #0x6f]
1000106c0:     	sub	w8, w8, #0x1
1000106c4:     	lsr	w8, w8, #8
1000106c8:     	sturb	w8, [x29, #-0x60]
1000106cc:     	ld1r.16b	{ v0 }, [x22]
1000106d0:     	ldp	q1, q2, [sp, #0x20]
1000106d4:     	ldp	q3, q4, [x19]
1000106d8:     	bif.16b	v1, v3, v0
1000106dc:     	bsl.16b	v0, v2, v4
1000106e0:     	stp	q1, q0, [x19]
1000106e4:     	movi.2d	v0, #0000000000000000
1000106e8:     	stp	q0, q0, [sp, #0x40]
1000106ec:     	stp	q0, q0, [sp, #0x20]
1000106f0:     	mov	w8, #0x40               ; =64
1000106f4:     	stp	x23, x8, [sp, #0x70]
1000106f8:     	add	x8, sp, #0x70
1000106fc:     	strb	wzr, [sp, #0x6f]
100010700:     	mov	w8, #0x1                ; =1
100010704:     	stp	x25, x8, [sp, #0x70]
100010708:     	add	x9, sp, #0x70
10001070c:     	sturb	wzr, [x29, #-0x60]
100010710:     	stp	x22, x8, [sp, #0x70]
100010714:     	add	x8, sp, #0x70
100010718:     	mov	w0, #0x2                ; =2
10001071c:     	ldp	x29, x30, [sp, #0x1b0]
100010720:     	ldp	x20, x19, [sp, #0x1a0]
100010724:     	ldp	x22, x21, [sp, #0x190]
100010728:     	ldp	x24, x23, [sp, #0x180]
10001072c:     	ldp	x26, x25, [sp, #0x170]
100010730:     	add	sp, sp, #0x1c0
100010734:     	ret

0000000100011fa4 <pq_slipstream::mlkem::encrypt>:
100011fa4:     	stp	x28, x27, [sp, #-0x60]!
100011fa8:     	stp	x26, x25, [sp, #0x10]
100011fac:     	stp	x24, x23, [sp, #0x20]
100011fb0:     	stp	x22, x21, [sp, #0x30]
100011fb4:     	stp	x20, x19, [sp, #0x40]
100011fb8:     	stp	x29, x30, [sp, #0x50]
100011fbc:     	add	x29, sp, #0x50
100011fc0:     	sub	sp, sp, #0x610
100011fc4:     	str	xzr, [sp]
100011fc8:     	mov	x19, x4
100011fcc:     	mov	x20, x3
100011fd0:     	mov	x22, x2
100011fd4:     	mov	x21, x1
100011fd8:     	mov	x23, x0
100011fdc:     	mov	x25, sp
100011fe0:     	add	x24, x25, #0x200
100011fe4:     	mov	x0, sp
100011fe8:     	mov	w1, #0x400              ; =1024
100011fec:     	bl	0x10004ec8c <dyld_stub_binder+0x10004ec8c>
100011ff0:     	mov	x0, sp
100011ff4:     	mov	x1, x22
100011ff8:     	mov	w2, #0x20               ; =32
100011ffc:     	bl	0x10001014c <pq_slipstream::mlkem::sample_ntt_vector>
100012000:     	movi.2d	v0, #0000000000000000
100012004:     	str	q0, [sp, #0x5f0]
100012008:     	str	q0, [sp, #0x5e0]
10001200c:     	str	q0, [sp, #0x5d0]
100012010:     	str	q0, [sp, #0x5c0]
100012014:     	str	q0, [sp, #0x5b0]
100012018:     	str	q0, [sp, #0x5a0]
10001201c:     	str	q0, [sp, #0x590]
100012020:     	str	q0, [sp, #0x580]
100012024:     	str	q0, [sp, #0x570]
100012028:     	str	q0, [sp, #0x560]
10001202c:     	str	q0, [sp, #0x550]
100012030:     	str	q0, [sp, #0x540]
100012034:     	str	q0, [sp, #0x530]
100012038:     	str	q0, [sp, #0x520]
10001203c:     	str	q0, [sp, #0x510]
100012040:     	str	q0, [sp, #0x500]
100012044:     	str	q0, [sp, #0x4f0]
100012048:     	str	q0, [sp, #0x4e0]
10001204c:     	str	q0, [sp, #0x4d0]
100012050:     	str	q0, [sp, #0x4c0]
100012054:     	str	q0, [sp, #0x4b0]
100012058:     	str	q0, [sp, #0x4a0]
10001205c:     	str	q0, [sp, #0x490]
100012060:     	str	q0, [sp, #0x480]
100012064:     	str	q0, [sp, #0x470]
100012068:     	str	q0, [sp, #0x460]
10001206c:     	str	q0, [sp, #0x450]
100012070:     	str	q0, [sp, #0x440]
100012074:     	str	q0, [sp, #0x430]
100012078:     	str	q0, [sp, #0x420]
10001207c:     	str	q0, [sp, #0x410]
100012080:     	str	q0, [sp, #0x400]
100012084:     	add	x26, sp, #0x400
100012088:     	add	x0, sp, #0x400
10001208c:     	mov	x1, sp
100012090:     	add	x2, x23, #0x300
100012094:     	mov	w4, #0x0                ; =0
100012098:     	mov	w5, #0x0                ; =0
10001209c:     	mov	w3, #0x20               ; =32
1000120a0:     	bl	0x10000f074 <pq_slipstream::mlkem::accum_matrix>
1000120a4:     	add	x0, sp, #0x400
1000120a8:     	add	x1, x25, #0x200
1000120ac:     	add	x2, x23, #0x300
1000120b0:     	mov	w3, #0x20               ; =32
1000120b4:     	mov	w4, #0x0                ; =0
1000120b8:     	mov	w5, #0x1                ; =1
1000120bc:     	bl	0x10000f074 <pq_slipstream::mlkem::accum_matrix>
1000120c0:     	add	x0, sp, #0x400
1000120c4:     	bl	0x10000c7bc <pq_slipstream::mlkem::inverse_ntt>
1000120c8:     	add	x0, sp, #0x400
1000120cc:     	mov	x1, x22
1000120d0:     	mov	w2, #0x20               ; =32
1000120d4:     	mov	w3, #0x2                ; =2
1000120d8:     	mov	w4, #0x2                ; =2
1000120dc:     	bl	0x100012ca4 <pq_slipstream::mlkem::add_noise>
1000120e0:     	add	x3, sp, #0x400
1000120e4:     	mov	x0, x20
1000120e8:     	mov	x1, x19
1000120ec:     	mov	x2, #0x0                ; =0
1000120f0:     	mov	w4, #0xa                ; =10
1000120f4:     	bl	0x100009e10 <<pq_slipstream::mlkem::CipherSink>::encode>
1000120f8:     	movi.2d	v0, #0000000000000000
1000120fc:     	str	q0, [sp, #0x5f0]
100012100:     	str	q0, [sp, #0x5e0]
100012104:     	str	q0, [sp, #0x5d0]
100012108:     	str	q0, [sp, #0x5c0]
10001210c:     	str	q0, [sp, #0x5b0]
100012110:     	str	q0, [sp, #0x5a0]
100012114:     	str	q0, [sp, #0x590]
100012118:     	str	q0, [sp, #0x580]
10001211c:     	str	q0, [sp, #0x570]
100012120:     	str	q0, [sp, #0x560]
100012124:     	str	q0, [sp, #0x550]
100012128:     	str	q0, [sp, #0x540]
10001212c:     	str	q0, [sp, #0x530]
100012130:     	str	q0, [sp, #0x520]
100012134:     	str	q0, [sp, #0x510]
100012138:     	str	q0, [sp, #0x500]
10001213c:     	str	q0, [sp, #0x4f0]
100012140:     	str	q0, [sp, #0x4e0]
100012144:     	str	q0, [sp, #0x4d0]
100012148:     	str	q0, [sp, #0x4c0]
10001214c:     	str	q0, [sp, #0x4b0]
100012150:     	str	q0, [sp, #0x4a0]
100012154:     	str	q0, [sp, #0x490]
100012158:     	str	q0, [sp, #0x480]
10001215c:     	str	q0, [sp, #0x470]
100012160:     	str	q0, [sp, #0x460]
100012164:     	str	q0, [sp, #0x450]
100012168:     	str	q0, [sp, #0x440]
10001216c:     	str	q0, [sp, #0x430]
100012170:     	str	q0, [sp, #0x420]
100012174:     	str	q0, [sp, #0x410]
100012178:     	str	q0, [sp, #0x400]
10001217c:     	add	x0, sp, #0x400
100012180:     	mov	x1, sp
100012184:     	add	x2, x23, #0x300
100012188:     	mov	w3, #0x20               ; =32
10001218c:     	mov	w5, #0x0                ; =0
100012190:     	mov	w4, #0x1                ; =1
100012194:     	bl	0x10000f074 <pq_slipstream::mlkem::accum_matrix>
100012198:     	add	x0, sp, #0x400
10001219c:     	add	x1, x25, #0x200
1000121a0:     	add	x2, x23, #0x300
1000121a4:     	mov	w3, #0x20               ; =32
1000121a8:     	mov	w4, #0x1                ; =1
1000121ac:     	mov	w5, #0x1                ; =1
1000121b0:     	bl	0x10000f074 <pq_slipstream::mlkem::accum_matrix>
1000121b4:     	add	x0, sp, #0x400
1000121b8:     	bl	0x10000c7bc <pq_slipstream::mlkem::inverse_ntt>
1000121bc:     	add	x0, sp, #0x400
1000121c0:     	mov	x1, x22
1000121c4:     	mov	w2, #0x20               ; =32
1000121c8:     	mov	w3, #0x3                ; =3
1000121cc:     	mov	w4, #0x2                ; =2
1000121d0:     	bl	0x100012ca4 <pq_slipstream::mlkem::add_noise>
1000121d4:     	add	x3, sp, #0x400
1000121d8:     	mov	x0, x20
1000121dc:     	mov	x1, x19
1000121e0:     	mov	w2, #0x140              ; =320
1000121e4:     	mov	w4, #0xa                ; =10
1000121e8:     	bl	0x100009e10 <<pq_slipstream::mlkem::CipherSink>::encode>
1000121ec:     	mov	x8, #0x0                ; =0
1000121f0:     	movi.2d	v0, #0000000000000000
1000121f4:     	str	q0, [sp, #0x5f0]
1000121f8:     	str	q0, [sp, #0x5e0]
1000121fc:     	str	q0, [sp, #0x5d0]
100012200:     	str	q0, [sp, #0x5c0]
100012204:     	str	q0, [sp, #0x5b0]
100012208:     	str	q0, [sp, #0x5a0]
10001220c:     	str	q0, [sp, #0x590]
100012210:     	str	q0, [sp, #0x580]
100012214:     	str	q0, [sp, #0x570]
100012218:     	str	q0, [sp, #0x560]
10001221c:     	str	q0, [sp, #0x550]
100012220:     	str	q0, [sp, #0x540]
100012224:     	str	q0, [sp, #0x530]
100012228:     	str	q0, [sp, #0x520]
10001222c:     	str	q0, [sp, #0x510]
100012230:     	str	q0, [sp, #0x500]
100012234:     	str	q0, [sp, #0x4f0]
100012238:     	str	q0, [sp, #0x4e0]
10001223c:     	str	q0, [sp, #0x4d0]
100012240:     	str	q0, [sp, #0x4c0]
100012244:     	str	q0, [sp, #0x4b0]
100012248:     	str	q0, [sp, #0x4a0]
10001224c:     	str	q0, [sp, #0x490]
100012250:     	str	q0, [sp, #0x480]
100012254:     	str	q0, [sp, #0x470]
100012258:     	str	q0, [sp, #0x460]
10001225c:     	str	q0, [sp, #0x450]
100012260:     	str	q0, [sp, #0x440]
100012264:     	str	q0, [sp, #0x430]
100012268:     	str	q0, [sp, #0x420]
10001226c:     	movi.2d	v2, #0000000000000000
100012270:     	adrp	x9, 0x10004f000 <dyld_stub_binder+0x10004f000>
100012274:     	add	x9, x9, #0xe54
100012278:     	mvni.8h	v0, #0xd, lsl #8
10001227c:     	movi.16b	v1, #0xf
100012280:     	mov	w10, #0x4ebe            ; =20158
100012284:     	str	q2, [sp, #0x410]
100012288:     	str	q2, [sp, #0x400]
10001228c:     	mvni.4h	v2, #0xd, lsl #8
100012290:     	dup.4s	v3, w10
100012294:     	mov	x10, x23
100012298:     	ld3.16b	{ v4, v5, v6 }, [x10], #48
10001229c:     	ushll2.8h	v7, v6, #0x4
1000122a0:     	ushll.8h	v16, v6, #0x4
1000122a4:     	ushr.16b	v17, v5, #0x4
1000122a8:     	ushll2.8h	v18, v17, #0x0
1000122ac:     	ushll.8h	v17, v17, #0x0
1000122b0:     	orr.16b	v17, v16, v17
1000122b4:     	orr.16b	v7, v7, v18
1000122b8:     	add.8h	v16, v7, v0
1000122bc:     	and.16b	v18, v5, v1
1000122c0:     	shll.8h	v19, v18, #8
1000122c4:     	shll2.8h	v18, v18, #8
1000122c8:     	ushll.8h	v20, v4, #0x0
1000122cc:     	add.8h	v21, v17, v0
1000122d0:     	ushll2.8h	v4, v4, #0x0
1000122d4:     	orr.16b	v22, v18, v4
1000122d8:     	orr.16b	v19, v19, v20
1000122dc:     	add.8h	v20, v19, v0
1000122e0:     	add	x11, x25, x8
1000122e4:     	umin.8h	v16, v7, v16
1000122e8:     	ld2.8h	{ v4, v5 }, [x11], #32
1000122ec:     	umin.8h	v6, v17, v21
1000122f0:     	add.8h	v21, v22, v0
1000122f4:     	ld2.8h	{ v17, v18 }, [x11]
1000122f8:     	umin.8h	v7, v19, v20
1000122fc:     	umin.8h	v19, v22, v21
100012300:     	umull.4s	v20, v4, v7
100012304:     	umull2.4s	v21, v4, v7
100012308:     	umull.4s	v22, v17, v19
10001230c:     	umull2.4s	v23, v17, v19
100012310:     	ushr.4s	v23, v23, #0x8
100012314:     	ushr.4s	v22, v22, #0x8
100012318:     	ushr.4s	v21, v21, #0x8
10001231c:     	ushr.4s	v20, v20, #0x8
100012320:     	mul.4s	v20, v20, v3
100012324:     	mul.4s	v21, v21, v3
100012328:     	mul.4s	v22, v22, v3
10001232c:     	mul.4s	v23, v23, v3
100012330:     	ushr.4s	v23, v23, #0x12
100012334:     	xtn.4h	v23, v23
100012338:     	ushr.4s	v22, v22, #0x12
10001233c:     	ushr.4s	v21, v21, #0x12
100012340:     	xtn.4h	v22, v22
100012344:     	xtn.4h	v21, v21
100012348:     	ushr.4s	v20, v20, #0x12
10001234c:     	xtn.4h	v20, v20
100012350:     	umull.4s	v20, v20, v2
100012354:     	umull.4s	v21, v21, v2
100012358:     	umull.4s	v22, v22, v2
10001235c:     	umull.4s	v23, v23, v2
100012360:     	umlal2.4s	v23, v17, v19
100012364:     	umlal.4s	v22, v17, v19
100012368:     	umlal2.4s	v21, v4, v7
10001236c:     	umlal.4s	v20, v4, v7
100012370:     	uzp1.8h	v20, v20, v21
100012374:     	umull.4s	v21, v18, v16
100012378:     	umull2.4s	v24, v18, v16
10001237c:     	umull.4s	v25, v5, v6
100012380:     	umull2.4s	v26, v5, v6
100012384:     	ushr.4s	v26, v26, #0x8
100012388:     	add.8h	v27, v20, v0
10001238c:     	ushr.4s	v25, v25, #0x8
100012390:     	ushr.4s	v24, v24, #0x8
100012394:     	ushr.4s	v21, v21, #0x8
100012398:     	mul.4s	v21, v21, v3
10001239c:     	mul.4s	v24, v24, v3
1000123a0:     	uzp1.8h	v22, v22, v23
1000123a4:     	mul.4s	v23, v25, v3
1000123a8:     	mul.4s	v25, v26, v3
1000123ac:     	ushr.4s	v25, v25, #0x12
1000123b0:     	xtn.4h	v25, v25
1000123b4:     	ushr.4s	v23, v23, #0x12
1000123b8:     	cmlt.8h	v26, v27, #0
1000123bc:     	xtn.4h	v23, v23
1000123c0:     	ushr.4s	v24, v24, #0x12
1000123c4:     	xtn.4h	v24, v24
1000123c8:     	ushr.4s	v21, v21, #0x12
1000123cc:     	xtn.4h	v21, v21
1000123d0:     	add.8h	v28, v22, v0
1000123d4:     	umull.4s	v21, v21, v2
1000123d8:     	umull.4s	v24, v24, v2
1000123dc:     	umull.4s	v23, v23, v2
1000123e0:     	umull.4s	v25, v25, v2
1000123e4:     	umlal2.4s	v25, v5, v6
1000123e8:     	cmlt.8h	v29, v28, #0
1000123ec:     	umlal.4s	v23, v5, v6
1000123f0:     	umlal2.4s	v24, v18, v16
1000123f4:     	umlal.4s	v21, v18, v16
1000123f8:     	uzp1.8h	v21, v21, v24
1000123fc:     	uzp1.8h	v23, v23, v25
100012400:     	mov.16b	v25, v26
100012404:     	bsl.16b	v25, v20, v27
100012408:     	add.8h	v20, v23, v0
10001240c:     	add.8h	v24, v21, v0
100012410:     	cmlt.8h	v26, v24, #0
100012414:     	cmlt.8h	v27, v20, #0
100012418:     	bit.16b	v20, v23, v27
10001241c:     	bif.16b	v22, v28, v29
100012420:     	bif.16b	v21, v24, v26
100012424:     	ldp	q23, q24, [x9]
100012428:     	umull.4s	v26, v20, v23
10001242c:     	umull2.4s	v27, v20, v23
100012430:     	umull.4s	v28, v21, v24
100012434:     	umull2.4s	v29, v21, v24
100012438:     	ushr.4s	v29, v29, #0x8
10001243c:     	ushr.4s	v27, v27, #0x8
100012440:     	ushr.4s	v26, v26, #0x8
100012444:     	mul.4s	v26, v26, v3
100012448:     	ushr.4s	v28, v28, #0x8
10001244c:     	mul.4s	v27, v27, v3
100012450:     	mul.4s	v28, v28, v3
100012454:     	mul.4s	v29, v29, v3
100012458:     	ushr.4s	v29, v29, #0x12
10001245c:     	ushr.4s	v28, v28, #0x12
100012460:     	xtn.4h	v29, v29
100012464:     	ushr.4s	v27, v27, #0x12
100012468:     	xtn.4h	v27, v27
10001246c:     	ushr.4s	v26, v26, #0x12
100012470:     	xtn.4h	v26, v26
100012474:     	umull.4s	v26, v26, v2
100012478:     	xtn.4h	v28, v28
10001247c:     	umull.4s	v27, v27, v2
100012480:     	umull.4s	v28, v28, v2
100012484:     	umull.4s	v29, v29, v2
100012488:     	umlal2.4s	v29, v21, v24
10001248c:     	umlal2.4s	v27, v20, v23
100012490:     	umlal.4s	v28, v21, v24
100012494:     	umlal.4s	v26, v20, v23
100012498:     	uzp1.8h	v26, v26, v27
10001249c:     	uzp1.8h	v27, v28, v29
1000124a0:     	add.8h	v28, v26, v0
1000124a4:     	add	x11, x26, x8
1000124a8:     	cmlt.8h	v29, v28, #0
1000124ac:     	ld2.8h	{ v20, v21 }, [x11], #32
1000124b0:     	add.8h	v30, v27, v0
1000124b4:     	add	x12, x26, x8
1000124b8:     	ld2.8h	{ v23, v24 }, [x11]
1000124bc:     	bif.16b	v26, v28, v29
1000124c0:     	umull.4s	v28, v18, v19
1000124c4:     	umull2.4s	v29, v18, v19
1000124c8:     	ushr.4s	v29, v29, #0x8
1000124cc:     	ushr.4s	v28, v28, #0x8
1000124d0:     	mul.4s	v28, v28, v3
1000124d4:     	cmlt.8h	v31, v30, #0
1000124d8:     	mul.4s	v29, v29, v3
1000124dc:     	ushr.4s	v29, v29, #0x12
1000124e0:     	xtn.4h	v29, v29
1000124e4:     	ushr.4s	v28, v28, #0x12
1000124e8:     	xtn.4h	v28, v28
1000124ec:     	add.8h	v25, v26, v25
1000124f0:     	umull.4s	v26, v28, v2
1000124f4:     	umull.4s	v28, v29, v2
1000124f8:     	umlal2.4s	v28, v18, v19
1000124fc:     	umlal.4s	v26, v18, v19
100012500:     	uzp1.8h	v19, v26, v28
100012504:     	mov.16b	v26, v31
100012508:     	bsl.16b	v26, v27, v30
10001250c:     	add.8h	v27, v19, v0
100012510:     	cmlt.8h	v28, v27, #0
100012514:     	bif.16b	v19, v27, v28
100012518:     	umull.4s	v27, v17, v16
10001251c:     	umull2.4s	v28, v17, v16
100012520:     	add.8h	v29, v25, v0
100012524:     	ushr.4s	v28, v28, #0x8
100012528:     	ushr.4s	v27, v27, #0x8
10001252c:     	mul.4s	v27, v27, v3
100012530:     	mul.4s	v28, v28, v3
100012534:     	ushr.4s	v28, v28, #0x12
100012538:     	add.8h	v22, v26, v22
10001253c:     	xtn.4h	v26, v28
100012540:     	ushr.4s	v27, v27, #0x12
100012544:     	xtn.4h	v27, v27
100012548:     	umull.4s	v27, v27, v2
10001254c:     	umull.4s	v26, v26, v2
100012550:     	cmlt.8h	v28, v29, #0
100012554:     	umlal2.4s	v26, v17, v16
100012558:     	umlal.4s	v27, v17, v16
10001255c:     	uzp1.8h	v16, v27, v26
100012560:     	add.8h	v17, v16, v0
100012564:     	cmlt.8h	v18, v17, #0
100012568:     	add.8h	v26, v22, v0
10001256c:     	bif.16b	v16, v17, v18
100012570:     	add.8h	v16, v16, v19
100012574:     	add.8h	v17, v16, v0
100012578:     	cmlt.8h	v18, v17, #0
10001257c:     	bif.16b	v16, v17, v18
100012580:     	cmlt.8h	v18, v26, #0
100012584:     	add.8h	v16, v16, v24
100012588:     	add.8h	v17, v16, v0
10001258c:     	umull.4s	v19, v5, v7
100012590:     	umull2.4s	v27, v5, v7
100012594:     	ushr.4s	v27, v27, #0x8
100012598:     	bif.16b	v25, v29, v28
10001259c:     	ushr.4s	v19, v19, #0x8
1000125a0:     	mul.4s	v19, v19, v3
1000125a4:     	mul.4s	v27, v27, v3
1000125a8:     	ushr.4s	v27, v27, #0x12
1000125ac:     	xtn.4h	v27, v27
1000125b0:     	add.8h	v25, v25, v20
1000125b4:     	ushr.4s	v19, v19, #0x12
1000125b8:     	xtn.4h	v19, v19
1000125bc:     	umull.4s	v19, v19, v2
1000125c0:     	umull.4s	v27, v27, v2
1000125c4:     	umlal2.4s	v27, v5, v7
1000125c8:     	bsl.16b	v18, v22, v26
1000125cc:     	umlal.4s	v19, v5, v7
1000125d0:     	uzp1.8h	v7, v19, v27
1000125d4:     	add.8h	v19, v7, v0
1000125d8:     	cmlt.8h	v22, v19, #0
1000125dc:     	bif.16b	v7, v19, v22
1000125e0:     	add.8h	v19, v25, v0
1000125e4:     	umull.4s	v22, v4, v6
1000125e8:     	umull2.4s	v26, v4, v6
1000125ec:     	ushr.4s	v26, v26, #0x8
1000125f0:     	ushr.4s	v22, v22, #0x8
1000125f4:     	mul.4s	v22, v22, v3
1000125f8:     	add.8h	v18, v18, v23
1000125fc:     	mul.4s	v23, v26, v3
100012600:     	ushr.4s	v23, v23, #0x12
100012604:     	xtn.4h	v23, v23
100012608:     	ushr.4s	v22, v22, #0x12
10001260c:     	xtn.4h	v22, v22
100012610:     	cmlt.8h	v24, v19, #0
100012614:     	umull.4s	v22, v22, v2
100012618:     	umull.4s	v23, v23, v2
10001261c:     	umlal2.4s	v23, v4, v6
100012620:     	umlal.4s	v22, v4, v6
100012624:     	uzp1.8h	v4, v22, v23
100012628:     	add.8h	v5, v18, v0
10001262c:     	add.8h	v6, v4, v0
100012630:     	cmlt.8h	v22, v6, #0
100012634:     	bif.16b	v4, v6, v22
100012638:     	add.8h	v4, v4, v7
10001263c:     	add.8h	v6, v4, v0
100012640:     	cmlt.8h	v7, v5, #0
100012644:     	cmlt.8h	v22, v6, #0
100012648:     	bif.16b	v4, v6, v22
10001264c:     	add.8h	v4, v4, v21
100012650:     	add.8h	v6, v4, v0
100012654:     	cmlt.8h	v20, v6, #0
100012658:     	mov.16b	v21, v24
10001265c:     	bsl.16b	v21, v25, v19
100012660:     	mov.16b	v22, v20
100012664:     	bsl.16b	v22, v4, v6
100012668:     	st2.8h	{ v21, v22 }, [x12]
10001266c:     	mov.16b	v4, v7
100012670:     	bsl.16b	v4, v18, v5
100012674:     	cmlt.8h	v6, v17, #0
100012678:     	mov.16b	v5, v6
10001267c:     	bsl.16b	v5, v16, v17
100012680:     	st2.8h	{ v4, v5 }, [x11]
100012684:     	add	x8, x8, #0x40
100012688:     	add	x9, x9, #0x20
10001268c:     	cmp	x8, #0x200
100012690:     	b.ne	0x100012298 <pq_slipstream::mlkem::encrypt+0x2f4>
100012694:     	mov	x8, #0x0                ; =0
100012698:     	add	x9, x23, #0x180
10001269c:     	mvni.8h	v0, #0xd, lsl #8
1000126a0:     	movi.16b	v1, #0xf
1000126a4:     	mov	x10, sp
1000126a8:     	mov	w11, #0x4ebe            ; =20158
1000126ac:     	mvni.4h	v2, #0xd, lsl #8
1000126b0:     	add	x12, sp, #0x400
1000126b4:     	adrp	x13, 0x10004f000 <dyld_stub_binder+0x10004f000>
1000126b8:     	add	x13, x13, #0xe54
1000126bc:     	ld3.16b	{ v3, v4, v5 }, [x9], #48
1000126c0:     	ushll2.8h	v6, v5, #0x4
1000126c4:     	ushll.8h	v7, v5, #0x4
1000126c8:     	ushr.16b	v16, v4, #0x4
1000126cc:     	ushll2.8h	v17, v16, #0x0
1000126d0:     	ushll.8h	v16, v16, #0x0
1000126d4:     	orr.16b	v7, v7, v16
1000126d8:     	orr.16b	v6, v6, v17
1000126dc:     	add.8h	v16, v6, v0
1000126e0:     	add.8h	v17, v7, v0
1000126e4:     	umin.8h	v16, v6, v16
1000126e8:     	and.16b	v6, v4, v1
1000126ec:     	shll.8h	v18, v6, #8
1000126f0:     	shll2.8h	v6, v6, #8
1000126f4:     	ushll.8h	v19, v3, #0x0
1000126f8:     	ushll2.8h	v4, v3, #0x0
1000126fc:     	umin.8h	v3, v7, v17
100012700:     	orr.16b	v7, v6, v4
100012704:     	orr.16b	v4, v18, v19
100012708:     	add.8h	v5, v4, v0
10001270c:     	add.8h	v17, v7, v0
100012710:     	add	x14, x10, x8
100012714:     	umin.8h	v6, v4, v5
100012718:     	add	x15, x14, #0x200
10001271c:     	ld2.8h	{ v4, v5 }, [x15]
100012720:     	umin.8h	v19, v7, v17
100012724:     	add	x14, x14, #0x220
100012728:     	ld2.8h	{ v17, v18 }, [x14]
10001272c:     	umull.4s	v7, v4, v6
100012730:     	umull2.4s	v20, v4, v6
100012734:     	umull.4s	v21, v17, v19
100012738:     	umull2.4s	v22, v17, v19
10001273c:     	ushr.4s	v22, v22, #0x8
100012740:     	ushr.4s	v21, v21, #0x8
100012744:     	ushr.4s	v20, v20, #0x8
100012748:     	ushr.4s	v23, v7, #0x8
10001274c:     	dup.4s	v7, w11
100012750:     	mul.4s	v23, v23, v7
100012754:     	mul.4s	v20, v20, v7
100012758:     	mul.4s	v21, v21, v7
10001275c:     	mul.4s	v22, v22, v7
100012760:     	ushr.4s	v22, v22, #0x12
100012764:     	xtn.4h	v22, v22
100012768:     	ushr.4s	v21, v21, #0x12
10001276c:     	ushr.4s	v20, v20, #0x12
100012770:     	xtn.4h	v21, v21
100012774:     	xtn.4h	v20, v20
100012778:     	ushr.4s	v23, v23, #0x12
10001277c:     	xtn.4h	v23, v23
100012780:     	umull.4s	v23, v23, v2
100012784:     	umull.4s	v20, v20, v2
100012788:     	umull.4s	v21, v21, v2
10001278c:     	umull.4s	v22, v22, v2
100012790:     	umlal2.4s	v22, v17, v19
100012794:     	umlal.4s	v21, v17, v19
100012798:     	umlal2.4s	v20, v4, v6
10001279c:     	umlal.4s	v23, v4, v6
1000127a0:     	uzp1.8h	v20, v23, v20
1000127a4:     	uzp1.8h	v21, v21, v22
1000127a8:     	umull.4s	v22, v18, v16
1000127ac:     	umull2.4s	v23, v18, v16
1000127b0:     	umull.4s	v24, v5, v3
1000127b4:     	umull2.4s	v25, v5, v3
1000127b8:     	add.8h	v26, v21, v0
1000127bc:     	ushr.4s	v25, v25, #0x8
1000127c0:     	ushr.4s	v24, v24, #0x8
1000127c4:     	ushr.4s	v23, v23, #0x8
1000127c8:     	ushr.4s	v22, v22, #0x8
1000127cc:     	mul.4s	v22, v22, v7
1000127d0:     	add.8h	v27, v20, v0
1000127d4:     	mul.4s	v23, v23, v7
1000127d8:     	mul.4s	v24, v24, v7
1000127dc:     	mul.4s	v25, v25, v7
1000127e0:     	ushr.4s	v25, v25, #0x12
1000127e4:     	xtn.4h	v25, v25
1000127e8:     	cmlt.8h	v28, v27, #0
1000127ec:     	ushr.4s	v24, v24, #0x12
1000127f0:     	xtn.4h	v24, v24
1000127f4:     	ushr.4s	v23, v23, #0x12
1000127f8:     	xtn.4h	v23, v23
1000127fc:     	ushr.4s	v22, v22, #0x12
100012800:     	cmlt.8h	v29, v26, #0
100012804:     	xtn.4h	v22, v22
100012808:     	umull.4s	v30, v22, v2
10001280c:     	umull.4s	v23, v23, v2
100012810:     	umull.4s	v24, v24, v2
100012814:     	umull.4s	v25, v25, v2
100012818:     	mov.16b	v22, v29
10001281c:     	bsl.16b	v22, v21, v26
100012820:     	umlal2.4s	v25, v5, v3
100012824:     	umlal.4s	v24, v5, v3
100012828:     	umlal2.4s	v23, v18, v16
10001282c:     	umlal.4s	v30, v18, v16
100012830:     	uzp1.8h	v21, v30, v23
100012834:     	mov.16b	v23, v28
100012838:     	bsl.16b	v23, v20, v27
10001283c:     	uzp1.8h	v20, v24, v25
100012840:     	add.8h	v24, v20, v0
100012844:     	add.8h	v25, v21, v0
100012848:     	cmlt.8h	v26, v25, #0
10001284c:     	cmlt.8h	v27, v24, #0
100012850:     	bif.16b	v20, v24, v27
100012854:     	bif.16b	v21, v25, v26
100012858:     	ldp	q24, q25, [x13]
10001285c:     	umull.4s	v26, v20, v24
100012860:     	umull2.4s	v27, v20, v24
100012864:     	umull.4s	v28, v21, v25
100012868:     	umull2.4s	v29, v21, v25
10001286c:     	ushr.4s	v29, v29, #0x8
100012870:     	ushr.4s	v28, v28, #0x8
100012874:     	ushr.4s	v27, v27, #0x8
100012878:     	ushr.4s	v26, v26, #0x8
10001287c:     	mul.4s	v26, v26, v7
100012880:     	mul.4s	v27, v27, v7
100012884:     	mul.4s	v28, v28, v7
100012888:     	mul.4s	v29, v29, v7
10001288c:     	ushr.4s	v29, v29, #0x12
100012890:     	ushr.4s	v28, v28, #0x12
100012894:     	xtn.4h	v29, v29
100012898:     	xtn.4h	v28, v28
10001289c:     	ushr.4s	v27, v27, #0x12
1000128a0:     	xtn.4h	v27, v27
1000128a4:     	ushr.4s	v26, v26, #0x12
1000128a8:     	xtn.4h	v26, v26
1000128ac:     	umull.4s	v26, v26, v2
1000128b0:     	umull.4s	v27, v27, v2
1000128b4:     	umull.4s	v28, v28, v2
1000128b8:     	umull.4s	v29, v29, v2
1000128bc:     	umlal2.4s	v29, v21, v25
1000128c0:     	umlal.4s	v28, v21, v25
1000128c4:     	umlal2.4s	v27, v20, v24
1000128c8:     	umlal.4s	v26, v20, v24
1000128cc:     	uzp1.8h	v26, v26, v27
1000128d0:     	uzp1.8h	v27, v28, v29
1000128d4:     	add.8h	v28, v27, v0
1000128d8:     	add	x14, x12, x8
1000128dc:     	add.8h	v29, v26, v0
1000128e0:     	ld2.8h	{ v20, v21 }, [x14], #32
1000128e4:     	cmlt.8h	v30, v29, #0
1000128e8:     	cmlt.8h	v31, v28, #0
1000128ec:     	ld2.8h	{ v24, v25 }, [x14]
1000128f0:     	bif.16b	v27, v28, v31
1000128f4:     	add	x15, x12, x8
1000128f8:     	umull.4s	v28, v18, v19
1000128fc:     	umull2.4s	v31, v18, v19
100012900:     	ushr.4s	v31, v31, #0x8
100012904:     	ushr.4s	v28, v28, #0x8
100012908:     	bif.16b	v26, v29, v30
10001290c:     	mul.4s	v28, v28, v7
100012910:     	mul.4s	v29, v31, v7
100012914:     	ushr.4s	v29, v29, #0x12
100012918:     	xtn.4h	v29, v29
10001291c:     	ushr.4s	v28, v28, #0x12
100012920:     	add.8h	v23, v26, v23
100012924:     	xtn.4h	v26, v28
100012928:     	umull.4s	v26, v26, v2
10001292c:     	umull.4s	v28, v29, v2
100012930:     	umlal2.4s	v28, v18, v19
100012934:     	umlal.4s	v26, v18, v19
100012938:     	add.8h	v19, v27, v22
10001293c:     	uzp1.8h	v22, v26, v28
100012940:     	add.8h	v26, v22, v0
100012944:     	cmlt.8h	v27, v26, #0
100012948:     	bif.16b	v22, v26, v27
10001294c:     	umull.4s	v26, v17, v16
100012950:     	add.8h	v27, v19, v0
100012954:     	umull2.4s	v28, v17, v16
100012958:     	ushr.4s	v28, v28, #0x8
10001295c:     	ushr.4s	v26, v26, #0x8
100012960:     	mul.4s	v26, v26, v7
100012964:     	mul.4s	v28, v28, v7
100012968:     	add.8h	v29, v23, v0
10001296c:     	ushr.4s	v28, v28, #0x12
100012970:     	xtn.4h	v28, v28
100012974:     	ushr.4s	v26, v26, #0x12
100012978:     	xtn.4h	v26, v26
10001297c:     	umull.4s	v26, v26, v2
100012980:     	cmlt.8h	v30, v29, #0
100012984:     	umull.4s	v28, v28, v2
100012988:     	umlal2.4s	v28, v17, v16
10001298c:     	umlal.4s	v26, v17, v16
100012990:     	uzp1.8h	v16, v26, v28
100012994:     	add.8h	v17, v16, v0
100012998:     	cmlt.8h	v18, v27, #0
10001299c:     	cmlt.8h	v26, v17, #0
1000129a0:     	bif.16b	v16, v17, v26
1000129a4:     	add.8h	v16, v16, v22
1000129a8:     	add.8h	v17, v16, v0
1000129ac:     	cmlt.8h	v22, v17, #0
1000129b0:     	bsl.16b	v18, v19, v27
1000129b4:     	bif.16b	v16, v17, v22
1000129b8:     	add.8h	v16, v16, v25
1000129bc:     	add.8h	v17, v16, v0
1000129c0:     	umull.4s	v19, v5, v6
1000129c4:     	umull2.4s	v22, v5, v6
1000129c8:     	bif.16b	v23, v29, v30
1000129cc:     	ushr.4s	v22, v22, #0x8
1000129d0:     	ushr.4s	v19, v19, #0x8
1000129d4:     	mul.4s	v19, v19, v7
1000129d8:     	mul.4s	v22, v22, v7
1000129dc:     	ushr.4s	v22, v22, #0x12
1000129e0:     	add.8h	v23, v23, v20
1000129e4:     	xtn.4h	v22, v22
1000129e8:     	ushr.4s	v19, v19, #0x12
1000129ec:     	xtn.4h	v19, v19
1000129f0:     	umull.4s	v19, v19, v2
1000129f4:     	umull.4s	v22, v22, v2
1000129f8:     	add.8h	v18, v18, v24
1000129fc:     	umlal2.4s	v22, v5, v6
100012a00:     	umlal.4s	v19, v5, v6
100012a04:     	uzp1.8h	v6, v19, v22
100012a08:     	add.8h	v19, v6, v0
100012a0c:     	cmlt.8h	v22, v19, #0
100012a10:     	add.8h	v24, v18, v0
100012a14:     	bif.16b	v6, v19, v22
100012a18:     	umull.4s	v19, v4, v3
100012a1c:     	umull2.4s	v22, v4, v3
100012a20:     	ushr.4s	v22, v22, #0x8
100012a24:     	ushr.4s	v19, v19, #0x8
100012a28:     	add.8h	v25, v23, v0
100012a2c:     	mul.4s	v19, v19, v7
100012a30:     	mul.4s	v7, v22, v7
100012a34:     	ushr.4s	v7, v7, #0x12
100012a38:     	xtn.4h	v7, v7
100012a3c:     	ushr.4s	v19, v19, #0x12
100012a40:     	cmlt.8h	v22, v25, #0
100012a44:     	xtn.4h	v19, v19
100012a48:     	umull.4s	v19, v19, v2
100012a4c:     	umull.4s	v7, v7, v2
100012a50:     	umlal2.4s	v7, v4, v3
100012a54:     	umlal.4s	v19, v4, v3
100012a58:     	cmlt.8h	v3, v24, #0
100012a5c:     	uzp1.8h	v4, v19, v7
100012a60:     	add.8h	v5, v4, v0
100012a64:     	cmlt.8h	v7, v5, #0
100012a68:     	bif.16b	v4, v5, v7
100012a6c:     	add.8h	v4, v4, v6
100012a70:     	mov.16b	v5, v3
100012a74:     	bsl.16b	v5, v18, v24
100012a78:     	add.8h	v3, v4, v0
100012a7c:     	cmlt.8h	v7, v3, #0
100012a80:     	bit.16b	v3, v4, v7
100012a84:     	add.8h	v3, v3, v21
100012a88:     	add.8h	v4, v3, v0
100012a8c:     	mov.16b	v18, v22
100012a90:     	bsl.16b	v18, v23, v25
100012a94:     	cmlt.8h	v7, v4, #0
100012a98:     	mov.16b	v19, v7
100012a9c:     	bsl.16b	v19, v3, v4
100012aa0:     	st2.8h	{ v18, v19 }, [x15]
100012aa4:     	cmlt.8h	v3, v17, #0
100012aa8:     	mov.16b	v6, v3
100012aac:     	bsl.16b	v6, v16, v17
100012ab0:     	st2.8h	{ v5, v6 }, [x14]
100012ab4:     	add	x8, x8, #0x40
100012ab8:     	add	x13, x13, #0x20
100012abc:     	cmp	x8, #0x200
100012ac0:     	b.ne	0x1000126bc <pq_slipstream::mlkem::encrypt+0x718>
100012ac4:     	add	x23, sp, #0x400
100012ac8:     	add	x0, sp, #0x400
100012acc:     	bl	0x10000c7bc <pq_slipstream::mlkem::inverse_ntt>
100012ad0:     	add	x0, sp, #0x400
100012ad4:     	mov	x1, x22
100012ad8:     	mov	w2, #0x20               ; =32
100012adc:     	mov	w3, #0x4                ; =4
100012ae0:     	mov	w4, #0x2                ; =2
100012ae4:     	bl	0x100012ca4 <pq_slipstream::mlkem::add_noise>
100012ae8:     	mov	x8, #0x0                ; =0
100012aec:     	adrp	x9, 0x10004f000 <dyld_stub_binder+0x10004f000>
100012af0:     	ldr	d0, [x9, #0xcf0]
100012af4:     	movi.8b	v1, #0x7
100012af8:     	movi.8b	v2, #0x1
100012afc:     	mov	w9, #0x681              ; =1665
100012b00:     	mvni.8h	v3, #0xd, lsl #8
100012b04:     	movi.8b	v4, #0x8
100012b08:     	ld1r.8b	{ v5 }, [x21], #1
100012b0c:     	and.8b	v6, v0, v1
100012b10:     	neg.8b	v6, v6
100012b14:     	ushl.8b	v5, v5, v6
100012b18:     	and.8b	v5, v5, v2
100012b1c:     	ldr	q6, [x23, x8]
100012b20:     	ushll.8h	v5, v5, #0x0
100012b24:     	dup.8h	v7, w9
100012b28:     	mla.8h	v6, v5, v7
100012b2c:     	add.8h	v5, v6, v3
100012b30:     	cmlt.8h	v7, v5, #0
100012b34:     	bit.16b	v5, v6, v7
100012b38:     	str	q5, [x23, x8]
100012b3c:     	add.8b	v0, v0, v4
100012b40:     	add	x8, x8, #0x10
100012b44:     	cmp	x8, #0x200
100012b48:     	b.ne	0x100012b08 <pq_slipstream::mlkem::encrypt+0xb64>
100012b4c:     	add	x21, sp, #0x400
100012b50:     	add	x3, sp, #0x400
100012b54:     	mov	x0, x20
100012b58:     	mov	x1, x19
100012b5c:     	mov	w2, #0x280              ; =640
100012b60:     	mov	w4, #0x4                ; =4
100012b64:     	bl	0x100009e10 <<pq_slipstream::mlkem::CipherSink>::encode>
100012b68:     	movi.2d	v0, #0000000000000000
100012b6c:     	stp	q0, q0, [sp, #0x1e0]
100012b70:     	stp	q0, q0, [sp, #0x1c0]
100012b74:     	stp	q0, q0, [sp, #0x1a0]
100012b78:     	stp	q0, q0, [sp, #0x180]
100012b7c:     	stp	q0, q0, [sp, #0x160]
100012b80:     	stp	q0, q0, [sp, #0x140]
100012b84:     	stp	q0, q0, [sp, #0x120]
100012b88:     	stp	q0, q0, [sp, #0x100]
100012b8c:     	stp	q0, q0, [sp, #0xe0]
100012b90:     	stp	q0, q0, [sp, #0xc0]
100012b94:     	stp	q0, q0, [sp, #0xa0]
100012b98:     	stp	q0, q0, [sp, #0x80]
100012b9c:     	stp	q0, q0, [sp, #0x60]
100012ba0:     	stp	q0, q0, [sp, #0x40]
100012ba4:     	stp	q0, q0, [sp, #0x20]
100012ba8:     	stp	q0, q0, [sp]
100012bac:     	mov	x9, sp
100012bb0:     	mov	w8, #0x100              ; =256
100012bb4:     	stp	x9, x8, [x29, #-0x60]
100012bb8:     	sub	x9, x29, #0x60
100012bbc:     	stp	q0, q0, [x24, #0x1e0]
100012bc0:     	stp	q0, q0, [x24, #0x1c0]
100012bc4:     	stp	q0, q0, [x24, #0x1a0]
100012bc8:     	stp	q0, q0, [x24, #0x180]
100012bcc:     	stp	q0, q0, [x24, #0x160]
100012bd0:     	stp	q0, q0, [x24, #0x140]
100012bd4:     	stp	q0, q0, [x24, #0x120]
100012bd8:     	stp	q0, q0, [x24, #0x100]
100012bdc:     	stp	q0, q0, [x24, #0xe0]
100012be0:     	stp	q0, q0, [x24, #0xc0]
100012be4:     	stp	q0, q0, [x24, #0xa0]
100012be8:     	stp	q0, q0, [x24, #0x80]
100012bec:     	stp	q0, q0, [x24, #0x60]
100012bf0:     	stp	q0, q0, [x24, #0x40]
100012bf4:     	stp	q0, q0, [x24, #0x20]
100012bf8:     	stp	q0, q0, [x24]
100012bfc:     	stp	x24, x8, [x29, #-0x60]
100012c00:     	str	q0, [sp, #0x400]
100012c04:     	str	q0, [sp, #0x410]
100012c08:     	str	q0, [sp, #0x420]
100012c0c:     	str	q0, [sp, #0x430]
100012c10:     	str	q0, [sp, #0x440]
100012c14:     	str	q0, [sp, #0x450]
100012c18:     	str	q0, [sp, #0x460]
100012c1c:     	str	q0, [sp, #0x470]
100012c20:     	str	q0, [sp, #0x480]
100012c24:     	str	q0, [sp, #0x490]
100012c28:     	str	q0, [sp, #0x4a0]
100012c2c:     	str	q0, [sp, #0x4b0]
100012c30:     	str	q0, [sp, #0x4c0]
100012c34:     	str	q0, [sp, #0x4d0]
100012c38:     	str	q0, [sp, #0x4e0]
100012c3c:     	str	q0, [sp, #0x4f0]
100012c40:     	str	q0, [sp, #0x500]
100012c44:     	str	q0, [sp, #0x510]
100012c48:     	str	q0, [sp, #0x520]
100012c4c:     	str	q0, [sp, #0x530]
100012c50:     	str	q0, [sp, #0x540]
100012c54:     	str	q0, [sp, #0x550]
100012c58:     	str	q0, [sp, #0x560]
100012c5c:     	str	q0, [sp, #0x570]
100012c60:     	str	q0, [sp, #0x580]
100012c64:     	str	q0, [sp, #0x590]
100012c68:     	str	q0, [sp, #0x5a0]
100012c6c:     	str	q0, [sp, #0x5b0]
100012c70:     	str	q0, [sp, #0x5c0]
100012c74:     	str	q0, [sp, #0x5d0]
100012c78:     	str	q0, [sp, #0x5e0]
100012c7c:     	str	q0, [sp, #0x5f0]
100012c80:     	stp	x21, x8, [x29, #-0x60]
100012c84:     	add	sp, sp, #0x610
100012c88:     	ldp	x29, x30, [sp, #0x50]
100012c8c:     	ldp	x20, x19, [sp, #0x40]
100012c90:     	ldp	x22, x21, [sp, #0x30]
100012c94:     	ldp	x24, x23, [sp, #0x20]
100012c98:     	ldp	x26, x25, [sp, #0x10]
100012c9c:     	ldp	x28, x27, [sp], #0x60
100012ca0:     	ret

00000001000135cc <pq_slipstream::primitives::aead::aead_open>:
1000135cc:     	mov	x8, #0x3fffffffc0       ; =274877906880
1000135d0:     	cmp	x5, x8
1000135d4:     	b.ls	0x1000135e0 <pq_slipstream::primitives::aead::aead_open+0x14>
1000135d8:     	mov	w0, #0x0                ; =0
1000135dc:     	ret
1000135e0:     	sub	sp, sp, #0xe0
1000135e4:     	stp	x28, x27, [sp, #0x80]
1000135e8:     	stp	x26, x25, [sp, #0x90]
1000135ec:     	stp	x24, x23, [sp, #0xa0]
1000135f0:     	stp	x22, x21, [sp, #0xb0]
1000135f4:     	stp	x20, x19, [sp, #0xc0]
1000135f8:     	stp	x29, x30, [sp, #0xd0]
1000135fc:     	add	x29, sp, #0xd0
100013600:     	mov	x23, x6
100013604:     	mov	x19, x5
100013608:     	mov	x20, x4
10001360c:     	mov	x4, x3
100013610:     	mov	x3, x2
100013614:     	mov	x21, x1
100013618:     	mov	x22, x0
10001361c:     	add	x0, sp, #0x10
100013620:     	mov	x1, x22
100013624:     	mov	x2, x21
100013628:     	mov	x5, x20
10001362c:     	mov	x6, x19
100013630:     	bl	0x10001334c <pq_slipstream::primitives::aead::tag>
100013634:     	ldr	q0, [sp, #0x10]
100013638:     	ldr	q1, [x23]
10001363c:     	eor.16b	v0, v1, v0
100013640:     	ext.16b	v1, v0, v0, #0x8
100013644:     	orr.8b	v0, v0, v1
100013648:     	fmov	x8, d0
10001364c:     	orr	x8, x8, x8, lsr #32
100013650:     	lsr	x9, x8, #16
100013654:     	orr	w8, w8, w9
100013658:     	orr	w8, w8, w8, lsr #8
10001365c:     	strb	w8, [sp, #0xf]
100013660:     	add	x8, sp, #0xf
100013664:     	ldrb	w8, [sp, #0xf]
100013668:     	cbz	w8, 0x100013674 <pq_slipstream::primitives::aead::aead_open+0xa8>
10001366c:     	mov	w0, #0x1                ; =1
100013670:     	b	0x10001374c <pq_slipstream::primitives::aead::aead_open+0x180>
100013674:     	cbz	x19, 0x100013748 <pq_slipstream::primitives::aead::aead_open+0x17c>
100013678:     	mov	w23, #0x0               ; =0
10001367c:     	add	x24, sp, #0x10
100013680:     	add	x25, x24, #0x20
100013684:     	mov	w26, #0x40              ; =64
100013688:     	mov	w27, #0x20              ; =32
10001368c:     	b	0x100013694 <pq_slipstream::primitives::aead::aead_open+0xc8>
100013690:     	cbz	x19, 0x100013748 <pq_slipstream::primitives::aead::aead_open+0x17c>
100013694:     	cmp	x19, #0x40
100013698:     	csel	x28, x19, x26, lo
10001369c:     	add	w23, w23, #0x1
1000136a0:     	add	x0, x24, #0x20
1000136a4:     	mov	x1, x22
1000136a8:     	mov	x2, x23
1000136ac:     	mov	x3, x21
1000136b0:     	bl	0x10001308c <pq_slipstream::primitives::aead::chacha_block>
1000136b4:     	mov	x8, #0x0                ; =0
1000136b8:     	stp	xzr, xzr, [x24, #0x60]
1000136bc:     	mov	x9, x20
1000136c0:     	cmp	x19, #0x21
1000136c4:     	b.lo	0x100013718 <pq_slipstream::primitives::aead::aead_open+0x14c>
1000136c8:     	sub	x8, x28, #0x1
1000136cc:     	cmp	x8, #0x40
1000136d0:     	csel	x8, x8, x26, lo
1000136d4:     	add	x8, x8, #0x1
1000136d8:     	ands	x9, x8, #0x1f
1000136dc:     	csel	x9, x27, x9, eq
1000136e0:     	sub	x8, x8, x9
1000136e4:     	add	x9, x20, x8
1000136e8:     	add	x10, x20, #0x10
1000136ec:     	add	x11, x24, #0x30
1000136f0:     	mov	x12, x8
1000136f4:     	ldp	q0, q1, [x11, #-0x10]
1000136f8:     	ldp	q2, q3, [x10, #-0x10]
1000136fc:     	eor.16b	v0, v2, v0
100013700:     	eor.16b	v1, v3, v1
100013704:     	stp	q0, q1, [x10, #-0x10]
100013708:     	add	x11, x11, #0x20
10001370c:     	add	x10, x10, #0x20
100013710:     	subs	x12, x12, #0x20
100013714:     	b.ne	0x1000136f4 <pq_slipstream::primitives::aead::aead_open+0x128>
100013718:     	add	x20, x20, x28
10001371c:     	sub	x19, x19, x28
100013720:     	cmp	x8, #0x40
100013724:     	b.eq	0x100013690 <pq_slipstream::primitives::aead::aead_open+0xc4>
100013728:     	ldrb	w10, [x25, x8]
10001372c:     	ldrb	w11, [x9]
100013730:     	eor	w10, w11, w10
100013734:     	strb	w10, [x9], #0x1
100013738:     	add	x8, x8, #0x1
10001373c:     	cmp	x9, x20
100013740:     	b.ne	0x100013720 <pq_slipstream::primitives::aead::aead_open+0x154>
100013744:     	b	0x100013690 <pq_slipstream::primitives::aead::aead_open+0xc4>
100013748:     	mov	w0, #0xff               ; =255
10001374c:     	ldp	x29, x30, [sp, #0xd0]
100013750:     	ldp	x20, x19, [sp, #0xc0]
100013754:     	ldp	x22, x21, [sp, #0xb0]
100013758:     	ldp	x24, x23, [sp, #0xa0]
10001375c:     	ldp	x26, x25, [sp, #0x90]
100013760:     	ldp	x28, x27, [sp, #0x80]
100013764:     	add	sp, sp, #0xe0
100013768:     	ret
