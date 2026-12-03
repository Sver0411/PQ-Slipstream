# Linked binary SHA-256 c4e9db5947f0f6e6d93ad01a19547cfa29f0a96543dfdf5b34c3893d1569af45
# Selected complete linked functions. The full listing includes called helpers and stubs.
000000010001ad00 <pq_slipstream::primitives::ct_eq>:
10001ad00:     	cmp	x1, x3
10001ad04:     	b.ne	0x10001ad24 <pq_slipstream::primitives::ct_eq+0x24>
10001ad08:     	sub	sp, sp, #0x10
10001ad0c:     	cbz	x1, 0x10001ad2c <pq_slipstream::primitives::ct_eq+0x2c>
10001ad10:     	cmp	x1, #0x8
10001ad14:     	b.hs	0x10001ad34 <pq_slipstream::primitives::ct_eq+0x34>
10001ad18:     	mov	w10, #0x0               ; =0
10001ad1c:     	mov	x8, #0x0                ; =0
10001ad20:     	b	0x10001ae28 <pq_slipstream::primitives::ct_eq+0x128>
10001ad24:     	mov	w0, #0x0                ; =0
10001ad28:     	ret
10001ad2c:     	mov	w10, #0x0               ; =0
10001ad30:     	b	0x10001ae4c <pq_slipstream::primitives::ct_eq+0x14c>
10001ad34:     	cmp	x1, #0x40
10001ad38:     	b.hs	0x10001ad48 <pq_slipstream::primitives::ct_eq+0x48>
10001ad3c:     	mov	x8, #0x0                ; =0
10001ad40:     	mov	w10, #0x0               ; =0
10001ad44:     	b	0x10001add8 <pq_slipstream::primitives::ct_eq+0xd8>
10001ad48:     	and	x9, x1, #0x38
10001ad4c:     	and	x8, x1, #0x7fffffffffffffc0
10001ad50:     	add	x10, x0, #0x20
10001ad54:     	add	x11, x2, #0x20
10001ad58:     	movi.2d	v0, #0000000000000000
10001ad5c:     	movi.2d	v1, #0000000000000000
10001ad60:     	and	x12, x1, #0x7fffffffffffffc0
10001ad64:     	movi.2d	v2, #0000000000000000
10001ad68:     	movi.2d	v3, #0000000000000000
10001ad6c:     	ldp	q4, q5, [x10, #-0x20]
10001ad70:     	ldp	q6, q7, [x10], #0x40
10001ad74:     	ldp	q16, q17, [x11, #-0x20]
10001ad78:     	ldp	q18, q19, [x11], #0x40
10001ad7c:     	eor.16b	v4, v16, v4
10001ad80:     	eor.16b	v5, v17, v5
10001ad84:     	eor.16b	v6, v18, v6
10001ad88:     	eor.16b	v7, v19, v7
10001ad8c:     	orr.16b	v0, v4, v0
10001ad90:     	orr.16b	v1, v5, v1
10001ad94:     	orr.16b	v2, v6, v2
10001ad98:     	orr.16b	v3, v7, v3
10001ad9c:     	subs	x12, x12, #0x40
10001ada0:     	b.ne	0x10001ad6c <pq_slipstream::primitives::ct_eq+0x6c>
10001ada4:     	orr.16b	v0, v1, v0
10001ada8:     	orr.16b	v0, v2, v0
10001adac:     	orr.16b	v0, v3, v0
10001adb0:     	ext.16b	v1, v0, v0, #0x8
10001adb4:     	orr.8b	v0, v0, v1
10001adb8:     	fmov	x10, d0
10001adbc:     	orr	x10, x10, x10, lsr #32
10001adc0:     	orr	x10, x10, x10, lsr #16
10001adc4:     	lsr	x11, x10, #8
10001adc8:     	orr	w10, w10, w11
10001adcc:     	cmp	x1, x8
10001add0:     	b.eq	0x10001ae4c <pq_slipstream::primitives::ct_eq+0x14c>
10001add4:     	cbz	x9, 0x10001ae28 <pq_slipstream::primitives::ct_eq+0x128>
10001add8:     	mov	x11, x8
10001addc:     	and	x8, x1, #0x7ffffffffffffff8
10001ade0:     	movi.2d	v0, #0000000000000000
10001ade4:     	mov.b	v0[0], w10
10001ade8:     	sub	x9, x11, x8
10001adec:     	add	x10, x2, x11
10001adf0:     	add	x11, x0, x11
10001adf4:     	ldr	d1, [x11], #0x8
10001adf8:     	ldr	d2, [x10], #0x8
10001adfc:     	eor.8b	v1, v2, v1
10001ae00:     	orr.8b	v0, v1, v0
10001ae04:     	adds	x9, x9, #0x8
10001ae08:     	b.ne	0x10001adf4 <pq_slipstream::primitives::ct_eq+0xf4>
10001ae0c:     	fmov	x9, d0
10001ae10:     	orr	x9, x9, x9, lsr #32
10001ae14:     	orr	x9, x9, x9, lsr #16
10001ae18:     	lsr	x10, x9, #8
10001ae1c:     	orr	w10, w9, w10
10001ae20:     	cmp	x1, x8
10001ae24:     	b.eq	0x10001ae4c <pq_slipstream::primitives::ct_eq+0x14c>
10001ae28:     	sub	x9, x1, x8
10001ae2c:     	add	x11, x0, x8
10001ae30:     	add	x8, x2, x8
10001ae34:     	ldrb	w12, [x11], #0x1
10001ae38:     	ldrb	w13, [x8], #0x1
10001ae3c:     	eor	w12, w13, w12
10001ae40:     	orr	w10, w12, w10
10001ae44:     	subs	x9, x9, #0x1
10001ae48:     	b.ne	0x10001ae34 <pq_slipstream::primitives::ct_eq+0x134>
10001ae4c:     	strb	w10, [sp, #0xf]
10001ae50:     	add	x8, sp, #0xf
10001ae54:     	ldrb	w8, [sp, #0xf]
10001ae58:     	cmp	w8, #0x0
10001ae5c:     	cset	w0, eq
10001ae60:     	add	sp, sp, #0x10
10001ae64:     	ret


000000010001db28 <pq_slipstream::mlkem::keygen_expanded>:
10001db28:     	stp	x28, x27, [sp, #-0x60]!
10001db2c:     	stp	x26, x25, [sp, #0x10]
10001db30:     	stp	x24, x23, [sp, #0x20]
10001db34:     	stp	x22, x21, [sp, #0x30]
10001db38:     	stp	x20, x19, [sp, #0x40]
10001db3c:     	stp	x29, x30, [sp, #0x50]
10001db40:     	add	x29, sp, #0x50
10001db44:     	sub	sp, sp, #0x610
10001db48:     	str	xzr, [sp]
10001db4c:     	mov	x20, x4
10001db50:     	mov	x22, x3
10001db54:     	mov	x21, x2
10001db58:     	mov	x24, x1
10001db5c:     	mov	x23, x0
10001db60:     	mov	x25, sp
10001db64:     	add	x19, x25, #0x200
10001db68:     	mov	x0, sp
10001db6c:     	mov	w1, #0x400              ; =1024
10001db70:     	bl	0x10005dbfc <dyld_stub_binder+0x10005dbfc>
10001db74:     	mov	x0, sp
10001db78:     	mov	x1, x24
10001db7c:     	mov	w2, #0x20               ; =32
10001db80:     	bl	0x10001e968 <pq_slipstream::mlkem::sample_ntt_vector>
10001db84:     	mov	x8, sp
10001db88:     	ld2.8h	{ v0, v1 }, [x8], #32
10001db8c:     	ld2.8h	{ v2, v3 }, [x8]
10001db90:     	ushr.8h	v4, v2, #0x8
10001db94:     	ushr.8h	v5, v0, #0x8
10001db98:     	shl.8h	v6, v3, #0x4
10001db9c:     	shl.8h	v7, v1, #0x4
10001dba0:     	orr.16b	v5, v7, v5
10001dba4:     	orr.16b	v4, v6, v4
10001dba8:     	shrn.8b	v18, v1, #0x4
10001dbac:     	shrn2.16b	v18, v3, #0x4
10001dbb0:     	uzp1.16b	v17, v5, v4
10001dbb4:     	uzp1.16b	v16, v0, v2
10001dbb8:     	mov	x8, x20
10001dbbc:     	st3.16b	{ v16, v17, v18 }, [x8], #48
10001dbc0:     	add	x9, x25, #0x40
10001dbc4:     	ld2.8h	{ v0, v1 }, [x9]
10001dbc8:     	add	x9, x25, #0x60
10001dbcc:     	ld2.8h	{ v2, v3 }, [x9]
10001dbd0:     	ushr.8h	v4, v0, #0x8
10001dbd4:     	ushr.8h	v5, v2, #0x8
10001dbd8:     	shl.8h	v6, v1, #0x4
10001dbdc:     	shl.8h	v7, v3, #0x4
10001dbe0:     	orr.16b	v5, v7, v5
10001dbe4:     	orr.16b	v4, v6, v4
10001dbe8:     	shrn.8b	v18, v1, #0x4
10001dbec:     	shrn2.16b	v18, v3, #0x4
10001dbf0:     	uzp1.16b	v17, v4, v5
10001dbf4:     	uzp1.16b	v16, v0, v2
10001dbf8:     	st3.16b	{ v16, v17, v18 }, [x8]
10001dbfc:     	add	x8, x25, #0x80
10001dc00:     	ld2.8h	{ v0, v1 }, [x8]
10001dc04:     	add	x8, x25, #0xa0
10001dc08:     	ld2.8h	{ v2, v3 }, [x8]
10001dc0c:     	add	x8, x20, #0x60
10001dc10:     	ushr.8h	v4, v0, #0x8
10001dc14:     	ushr.8h	v5, v2, #0x8
10001dc18:     	shl.8h	v6, v1, #0x4
10001dc1c:     	shl.8h	v7, v3, #0x4
10001dc20:     	orr.16b	v5, v7, v5
10001dc24:     	orr.16b	v4, v6, v4
10001dc28:     	shrn.8b	v18, v1, #0x4
10001dc2c:     	shrn2.16b	v18, v3, #0x4
10001dc30:     	uzp1.16b	v17, v4, v5
10001dc34:     	uzp1.16b	v16, v0, v2
10001dc38:     	st3.16b	{ v16, v17, v18 }, [x8]
10001dc3c:     	add	x8, x25, #0xc0
10001dc40:     	ld2.8h	{ v0, v1 }, [x8]
10001dc44:     	add	x8, x25, #0xe0
10001dc48:     	ld2.8h	{ v2, v3 }, [x8]
10001dc4c:     	add	x8, x20, #0x90
10001dc50:     	ushr.8h	v4, v0, #0x8
10001dc54:     	ushr.8h	v5, v2, #0x8
10001dc58:     	shl.8h	v6, v1, #0x4
10001dc5c:     	shl.8h	v7, v3, #0x4
10001dc60:     	orr.16b	v5, v7, v5
10001dc64:     	orr.16b	v4, v6, v4
10001dc68:     	shrn.8b	v18, v1, #0x4
10001dc6c:     	shrn2.16b	v18, v3, #0x4
10001dc70:     	uzp1.16b	v17, v4, v5
10001dc74:     	uzp1.16b	v16, v0, v2
10001dc78:     	st3.16b	{ v16, v17, v18 }, [x8]
10001dc7c:     	add	x8, x25, #0x100
10001dc80:     	ld2.8h	{ v0, v1 }, [x8]
10001dc84:     	add	x8, x25, #0x120
10001dc88:     	ld2.8h	{ v2, v3 }, [x8]
10001dc8c:     	add	x8, x20, #0xc0
10001dc90:     	ushr.8h	v4, v0, #0x8
10001dc94:     	ushr.8h	v5, v2, #0x8
10001dc98:     	shl.8h	v6, v1, #0x4
10001dc9c:     	shl.8h	v7, v3, #0x4
10001dca0:     	orr.16b	v5, v7, v5
10001dca4:     	orr.16b	v4, v6, v4
10001dca8:     	shrn.8b	v18, v1, #0x4
10001dcac:     	shrn2.16b	v18, v3, #0x4
10001dcb0:     	uzp1.16b	v17, v4, v5
10001dcb4:     	uzp1.16b	v16, v0, v2
10001dcb8:     	st3.16b	{ v16, v17, v18 }, [x8]
10001dcbc:     	add	x8, x25, #0x140
10001dcc0:     	ld2.8h	{ v0, v1 }, [x8]
10001dcc4:     	add	x8, x25, #0x160
10001dcc8:     	ld2.8h	{ v2, v3 }, [x8]
10001dccc:     	add	x8, x20, #0xf0
10001dcd0:     	ushr.8h	v4, v0, #0x8
10001dcd4:     	ushr.8h	v5, v2, #0x8
10001dcd8:     	shl.8h	v6, v1, #0x4
10001dcdc:     	shl.8h	v7, v3, #0x4
10001dce0:     	orr.16b	v5, v7, v5
10001dce4:     	orr.16b	v4, v6, v4
10001dce8:     	shrn.8b	v18, v1, #0x4
10001dcec:     	shrn2.16b	v18, v3, #0x4
10001dcf0:     	uzp1.16b	v17, v4, v5
10001dcf4:     	uzp1.16b	v16, v0, v2
10001dcf8:     	st3.16b	{ v16, v17, v18 }, [x8]
10001dcfc:     	add	x8, x25, #0x180
10001dd00:     	ld2.8h	{ v0, v1 }, [x8]
10001dd04:     	add	x8, x25, #0x1a0
10001dd08:     	ld2.8h	{ v2, v3 }, [x8]
10001dd0c:     	add	x8, x25, #0x1c0
10001dd10:     	ld2.8h	{ v4, v5 }, [x8]
10001dd14:     	add	x8, x25, #0x1e0
10001dd18:     	ld2.8h	{ v6, v7 }, [x8]
10001dd1c:     	ushr.8h	v16, v0, #0x8
10001dd20:     	ushr.8h	v17, v2, #0x8
10001dd24:     	shl.8h	v18, v1, #0x4
10001dd28:     	shl.8h	v19, v3, #0x4
10001dd2c:     	orr.16b	v17, v19, v17
10001dd30:     	orr.16b	v16, v18, v16
10001dd34:     	shrn.8b	v20, v1, #0x4
10001dd38:     	shrn2.16b	v20, v3, #0x4
10001dd3c:     	uzp1.16b	v19, v16, v17
10001dd40:     	uzp1.16b	v18, v0, v2
10001dd44:     	ushr.8h	v0, v4, #0x8
10001dd48:     	ushr.8h	v1, v6, #0x8
10001dd4c:     	shl.8h	v2, v5, #0x4
10001dd50:     	shl.8h	v3, v7, #0x4
10001dd54:     	orr.16b	v1, v3, v1
10001dd58:     	orr.16b	v0, v2, v0
10001dd5c:     	shrn.8b	v23, v5, #0x4
10001dd60:     	shrn2.16b	v23, v7, #0x4
10001dd64:     	uzp1.16b	v22, v0, v1
10001dd68:     	uzp1.16b	v21, v4, v6
10001dd6c:     	movi.2d	v0, #0000000000000000
10001dd70:     	str	q0, [sp, #0x5f0]
10001dd74:     	str	q0, [sp, #0x5e0]
10001dd78:     	str	q0, [sp, #0x5d0]
10001dd7c:     	str	q0, [sp, #0x5c0]
10001dd80:     	str	q0, [sp, #0x5b0]
10001dd84:     	str	q0, [sp, #0x5a0]
10001dd88:     	str	q0, [sp, #0x590]
10001dd8c:     	str	q0, [sp, #0x580]
10001dd90:     	str	q0, [sp, #0x570]
10001dd94:     	str	q0, [sp, #0x560]
10001dd98:     	str	q0, [sp, #0x550]
10001dd9c:     	str	q0, [sp, #0x540]
10001dda0:     	str	q0, [sp, #0x530]
10001dda4:     	str	q0, [sp, #0x520]
10001dda8:     	str	q0, [sp, #0x510]
10001ddac:     	str	q0, [sp, #0x500]
10001ddb0:     	str	q0, [sp, #0x4f0]
10001ddb4:     	str	q0, [sp, #0x4e0]
10001ddb8:     	str	q0, [sp, #0x4d0]
10001ddbc:     	str	q0, [sp, #0x4c0]
10001ddc0:     	str	q0, [sp, #0x4b0]
10001ddc4:     	str	q0, [sp, #0x4a0]
10001ddc8:     	str	q0, [sp, #0x490]
10001ddcc:     	str	q0, [sp, #0x480]
10001ddd0:     	str	q0, [sp, #0x470]
10001ddd4:     	str	q0, [sp, #0x460]
10001ddd8:     	str	q0, [sp, #0x450]
10001dddc:     	str	q0, [sp, #0x440]
10001dde0:     	str	q0, [sp, #0x430]
10001dde4:     	str	q0, [sp, #0x420]
10001dde8:     	str	q0, [sp, #0x410]
10001ddec:     	str	q0, [sp, #0x400]
10001ddf0:     	add	x8, x20, #0x120
10001ddf4:     	add	x9, x20, #0x150
10001ddf8:     	st3.16b	{ v18, v19, v20 }, [x8]
10001ddfc:     	st3.16b	{ v21, v22, v23 }, [x9]
10001de00:     	add	x0, sp, #0x400
10001de04:     	mov	x1, x24
10001de08:     	mov	w2, #0x20               ; =32
10001de0c:     	mov	w3, #0x2                ; =2
10001de10:     	mov	w4, #0x3                ; =3
10001de14:     	bl	0x1000214c0 <pq_slipstream::mlkem::add_noise>
10001de18:     	mov	w8, #0x80               ; =128
10001de1c:     	mov	w9, #0x1                ; =1
10001de20:     	mov	w10, #0x4ebe            ; =20158
10001de24:     	mov	w11, #0xf2ff            ; =62207
10001de28:     	mvni.4h	v0, #0xd, lsl #8
10001de2c:     	mvni.8h	v1, #0xd, lsl #8
10001de30:     	mov	w12, #0xd01             ; =3329
10001de34:     	mov	w13, #0x80              ; =128
10001de38:     	adrp	x25, 0x10005f000 <dyld_stub_binder+0x10005f000>
10001de3c:     	add	x25, x25, #0x704
10001de40:     	b	0x10001de50 <pq_slipstream::mlkem::keygen_expanded+0x328>
10001de44:     	cmp	x13, #0x3
10001de48:     	lsr	x13, x13, #1
10001de4c:     	b.ls	0x10001dfb8 <pq_slipstream::mlkem::keygen_expanded+0x490>
10001de50:     	lsl	x14, x13, #1
10001de54:     	neg	w15, w14
10001de58:     	and	x15, x15, #0x100
10001de5c:     	cmp	x14, x15
10001de60:     	b.hi	0x10001de44 <pq_slipstream::mlkem::keygen_expanded+0x31c>
10001de64:     	cmp	x9, #0x80
10001de68:     	csel	x0, x9, x8, hi
10001de6c:     	and	x16, x13, #0xf8
10001de70:     	and	x17, x14, #0xfffffffffffffff0
10001de74:     	add	x1, sp, #0x400
10001de78:     	add	x2, x1, x14
10001de7c:     	lsl	x3, x13, #2
10001de80:     	b	0x10001de9c <pq_slipstream::mlkem::keygen_expanded+0x374>
10001de84:     	add	x9, x9, #0x1
10001de88:     	add	x2, x2, x3
10001de8c:     	add	x1, x1, x3
10001de90:     	sub	x15, x15, x14
10001de94:     	cmp	x14, x15
10001de98:     	b.hi	0x10001de44 <pq_slipstream::mlkem::keygen_expanded+0x31c>
10001de9c:     	cmp	x9, x0
10001dea0:     	b.eq	0x10001e958 <pq_slipstream::mlkem::keygen_expanded+0xe30>
10001dea4:     	ldrh	w4, [x25, x9, lsl #1]
10001dea8:     	cmp	x13, #0x8
10001deac:     	b.hs	0x10001deb8 <pq_slipstream::mlkem::keygen_expanded+0x390>
10001deb0:     	mov	x5, #0x0                ; =0
10001deb4:     	b	0x10001df58 <pq_slipstream::mlkem::keygen_expanded+0x430>
10001deb8:     	mov	x5, #0x0                ; =0
10001debc:     	ldr	q2, [x2, x5]
10001dec0:     	dup.8h	v3, w4
10001dec4:     	umull.4s	v4, v3, v2
10001dec8:     	umull2.4s	v5, v3, v2
10001decc:     	ushr.4s	v5, v5, #0x8
10001ded0:     	ushr.4s	v4, v4, #0x8
10001ded4:     	dup.4s	v6, w10
10001ded8:     	mul.4s	v4, v4, v6
10001dedc:     	mul.4s	v5, v5, v6
10001dee0:     	ushr.4s	v5, v5, #0x12
10001dee4:     	xtn.4h	v5, v5
10001dee8:     	ushr.4s	v4, v4, #0x12
10001deec:     	xtn.4h	v4, v4
10001def0:     	umull.4s	v4, v4, v0
10001def4:     	umull.4s	v5, v5, v0
10001def8:     	umlal2.4s	v5, v3, v2
10001defc:     	umlal.4s	v4, v3, v2
10001df00:     	uzp1.8h	v2, v4, v5
10001df04:     	add.8h	v3, v2, v1
10001df08:     	cmlt.8h	v4, v3, #0
10001df0c:     	bif.16b	v2, v3, v4
10001df10:     	ldr	q3, [x1, x5]
10001df14:     	dup.8h	v4, w12
10001df18:     	sub.8h	v5, v3, v2
10001df1c:     	cmlt.8h	v6, v5, #0
10001df20:     	and.16b	v4, v6, v4
10001df24:     	add.8h	v4, v5, v4
10001df28:     	str	q4, [x2, x5]
10001df2c:     	add.8h	v2, v2, v3
10001df30:     	add.8h	v3, v2, v1
10001df34:     	cmlt.8h	v4, v3, #0
10001df38:     	bif.16b	v2, v3, v4
10001df3c:     	str	q2, [x1, x5]
10001df40:     	add	x5, x5, #0x10
10001df44:     	cmp	x17, x5
10001df48:     	b.ne	0x10001debc <pq_slipstream::mlkem::keygen_expanded+0x394>
10001df4c:     	and	x5, x13, #0xf8
10001df50:     	cmp	x13, x16
10001df54:     	b.eq	0x10001de84 <pq_slipstream::mlkem::keygen_expanded+0x35c>
10001df58:     	ldrh	w6, [x2, x5, lsl #1]
10001df5c:     	mul	w6, w6, w4
10001df60:     	lsr	w7, w6, #8
10001df64:     	mul	w7, w7, w10
10001df68:     	lsr	w7, w7, #18
10001df6c:     	madd	w6, w7, w11, w6
10001df70:     	sub	w7, w6, #0xd01
10001df74:     	tst	w7, #0x8000
10001df78:     	csel	w6, w6, w7, ne
10001df7c:     	ldrh	w7, [x1, x5, lsl #1]
10001df80:     	sub	w26, w7, w6
10001df84:     	add	w27, w26, #0xd01
10001df88:     	tst	w26, #0x8000
10001df8c:     	csel	w26, w27, w26, ne
10001df90:     	strh	w26, [x2, x5, lsl #1]
10001df94:     	add	w6, w6, w7
10001df98:     	sub	w7, w6, #0xd01
10001df9c:     	tst	w7, #0x8000
10001dfa0:     	csel	w6, w6, w7, ne
10001dfa4:     	strh	w6, [x1, x5, lsl #1]
10001dfa8:     	add	x5, x5, #0x1
10001dfac:     	cmp	x13, x5
10001dfb0:     	b.ne	0x10001df58 <pq_slipstream::mlkem::keygen_expanded+0x430>
10001dfb4:     	b	0x10001de84 <pq_slipstream::mlkem::keygen_expanded+0x35c>
10001dfb8:     	add	x28, sp, #0x400
10001dfbc:     	mov	x27, sp
10001dfc0:     	add	x0, sp, #0x400
10001dfc4:     	mov	x1, sp
10001dfc8:     	mov	x2, x23
10001dfcc:     	mov	w4, #0x0                ; =0
10001dfd0:     	mov	w3, #0x20               ; =32
10001dfd4:     	mov	w5, #0x0                ; =0
10001dfd8:     	bl	0x10001d890 <pq_slipstream::mlkem::accum_matrix>
10001dfdc:     	mov	w26, #0x1               ; =1
10001dfe0:     	add	x0, sp, #0x400
10001dfe4:     	mov	x1, x19
10001dfe8:     	mov	x2, x23
10001dfec:     	mov	w3, #0x20               ; =32
10001dff0:     	mov	w4, #0x1                ; =1
10001dff4:     	mov	w5, #0x0                ; =0
10001dff8:     	bl	0x10001d890 <pq_slipstream::mlkem::accum_matrix>
10001dffc:     	add	x8, sp, #0x400
10001e000:     	ld2.8h	{ v0, v1 }, [x8], #32
10001e004:     	ld2.8h	{ v2, v3 }, [x8]
10001e008:     	ushr.8h	v4, v2, #0x8
10001e00c:     	ushr.8h	v5, v0, #0x8
10001e010:     	shl.8h	v6, v3, #0x4
10001e014:     	shl.8h	v7, v1, #0x4
10001e018:     	orr.16b	v5, v7, v5
10001e01c:     	orr.16b	v4, v6, v4
10001e020:     	shrn.8b	v18, v1, #0x4
10001e024:     	shrn2.16b	v18, v3, #0x4
10001e028:     	uzp1.16b	v17, v5, v4
10001e02c:     	uzp1.16b	v16, v0, v2
10001e030:     	mov	x9, x22
10001e034:     	st3.16b	{ v16, v17, v18 }, [x9], #48
10001e038:     	add	x10, x28, #0x40
10001e03c:     	ld2.8h	{ v0, v1 }, [x10]
10001e040:     	add	x10, x28, #0x60
10001e044:     	ld2.8h	{ v2, v3 }, [x10]
10001e048:     	ushr.8h	v4, v0, #0x8
10001e04c:     	ushr.8h	v5, v2, #0x8
10001e050:     	shl.8h	v6, v1, #0x4
10001e054:     	shl.8h	v7, v3, #0x4
10001e058:     	orr.16b	v5, v7, v5
10001e05c:     	orr.16b	v4, v6, v4
10001e060:     	shrn.8b	v18, v1, #0x4
10001e064:     	shrn2.16b	v18, v3, #0x4
10001e068:     	uzp1.16b	v17, v4, v5
10001e06c:     	uzp1.16b	v16, v0, v2
10001e070:     	st3.16b	{ v16, v17, v18 }, [x9]
10001e074:     	add	x9, x28, #0x80
10001e078:     	ld2.8h	{ v0, v1 }, [x9]
10001e07c:     	add	x9, x28, #0xa0
10001e080:     	ld2.8h	{ v2, v3 }, [x9]
10001e084:     	add	x9, x22, #0x60
10001e088:     	ushr.8h	v4, v0, #0x8
10001e08c:     	ushr.8h	v5, v2, #0x8
10001e090:     	shl.8h	v6, v1, #0x4
10001e094:     	shl.8h	v7, v3, #0x4
10001e098:     	orr.16b	v5, v7, v5
10001e09c:     	orr.16b	v4, v6, v4
10001e0a0:     	shrn.8b	v18, v1, #0x4
10001e0a4:     	shrn2.16b	v18, v3, #0x4
10001e0a8:     	uzp1.16b	v17, v4, v5
10001e0ac:     	uzp1.16b	v16, v0, v2
10001e0b0:     	st3.16b	{ v16, v17, v18 }, [x9]
10001e0b4:     	add	x9, x28, #0xc0
10001e0b8:     	ld2.8h	{ v0, v1 }, [x9]
10001e0bc:     	add	x9, x28, #0xe0
10001e0c0:     	ld2.8h	{ v2, v3 }, [x9]
10001e0c4:     	add	x9, x22, #0x90
10001e0c8:     	ushr.8h	v4, v0, #0x8
10001e0cc:     	ushr.8h	v5, v2, #0x8
10001e0d0:     	shl.8h	v6, v1, #0x4
10001e0d4:     	shl.8h	v7, v3, #0x4
10001e0d8:     	orr.16b	v5, v7, v5
10001e0dc:     	orr.16b	v4, v6, v4
10001e0e0:     	shrn.8b	v18, v1, #0x4
10001e0e4:     	shrn2.16b	v18, v3, #0x4
10001e0e8:     	uzp1.16b	v17, v4, v5
10001e0ec:     	uzp1.16b	v16, v0, v2
10001e0f0:     	st3.16b	{ v16, v17, v18 }, [x9]
10001e0f4:     	add	x9, x28, #0x100
10001e0f8:     	ld2.8h	{ v0, v1 }, [x9]
10001e0fc:     	add	x9, x28, #0x120
10001e100:     	ld2.8h	{ v2, v3 }, [x9]
10001e104:     	add	x9, x22, #0xc0
10001e108:     	ushr.8h	v4, v0, #0x8
10001e10c:     	ushr.8h	v5, v2, #0x8
10001e110:     	shl.8h	v6, v1, #0x4
10001e114:     	shl.8h	v7, v3, #0x4
10001e118:     	orr.16b	v5, v7, v5
10001e11c:     	orr.16b	v4, v6, v4
10001e120:     	shrn.8b	v18, v1, #0x4
10001e124:     	shrn2.16b	v18, v3, #0x4
10001e128:     	uzp1.16b	v17, v4, v5
10001e12c:     	uzp1.16b	v16, v0, v2
10001e130:     	st3.16b	{ v16, v17, v18 }, [x9]
10001e134:     	add	x9, x28, #0x140
10001e138:     	ld2.8h	{ v0, v1 }, [x9]
10001e13c:     	add	x9, x28, #0x160
10001e140:     	ld2.8h	{ v2, v3 }, [x9]
10001e144:     	add	x9, x22, #0xf0
10001e148:     	ushr.8h	v4, v0, #0x8
10001e14c:     	ushr.8h	v5, v2, #0x8
10001e150:     	shl.8h	v6, v1, #0x4
10001e154:     	shl.8h	v7, v3, #0x4
10001e158:     	orr.16b	v5, v7, v5
10001e15c:     	orr.16b	v4, v6, v4
10001e160:     	shrn.8b	v18, v1, #0x4
10001e164:     	shrn2.16b	v18, v3, #0x4
10001e168:     	uzp1.16b	v17, v4, v5
10001e16c:     	uzp1.16b	v16, v0, v2
10001e170:     	st3.16b	{ v16, v17, v18 }, [x9]
10001e174:     	add	x9, x28, #0x180
10001e178:     	ld2.8h	{ v0, v1 }, [x9]
10001e17c:     	add	x9, x28, #0x1a0
10001e180:     	ld2.8h	{ v2, v3 }, [x9]
10001e184:     	add	x9, x22, #0x120
10001e188:     	ushr.8h	v4, v0, #0x8
10001e18c:     	ushr.8h	v5, v2, #0x8
10001e190:     	shl.8h	v6, v1, #0x4
10001e194:     	shl.8h	v7, v3, #0x4
10001e198:     	orr.16b	v5, v7, v5
10001e19c:     	orr.16b	v4, v6, v4
10001e1a0:     	shrn.8b	v18, v1, #0x4
10001e1a4:     	shrn2.16b	v18, v3, #0x4
10001e1a8:     	uzp1.16b	v17, v4, v5
10001e1ac:     	uzp1.16b	v16, v0, v2
10001e1b0:     	st3.16b	{ v16, v17, v18 }, [x9]
10001e1b4:     	add	x9, x28, #0x1c0
10001e1b8:     	ld2.8h	{ v0, v1 }, [x9]
10001e1bc:     	add	x9, x28, #0x1e0
10001e1c0:     	ld2.8h	{ v2, v3 }, [x9]
10001e1c4:     	add	x9, x22, #0x150
10001e1c8:     	ushr.8h	v4, v0, #0x8
10001e1cc:     	ushr.8h	v5, v2, #0x8
10001e1d0:     	shl.8h	v6, v1, #0x4
10001e1d4:     	shl.8h	v7, v3, #0x4
10001e1d8:     	orr.16b	v5, v7, v5
10001e1dc:     	orr.16b	v4, v6, v4
10001e1e0:     	shrn.8b	v18, v1, #0x4
10001e1e4:     	shrn2.16b	v18, v3, #0x4
10001e1e8:     	uzp1.16b	v17, v4, v5
10001e1ec:     	uzp1.16b	v16, v0, v2
10001e1f0:     	st3.16b	{ v16, v17, v18 }, [x9]
10001e1f4:     	mov	x9, x19
10001e1f8:     	ld2.8h	{ v0, v1 }, [x9], #32
10001e1fc:     	ld2.8h	{ v2, v3 }, [x9]
10001e200:     	add	x9, x20, #0x180
10001e204:     	ushr.8h	v4, v2, #0x8
10001e208:     	ushr.8h	v5, v0, #0x8
10001e20c:     	shl.8h	v6, v3, #0x4
10001e210:     	shl.8h	v7, v1, #0x4
10001e214:     	orr.16b	v5, v7, v5
10001e218:     	orr.16b	v4, v6, v4
10001e21c:     	shrn.8b	v18, v1, #0x4
10001e220:     	shrn2.16b	v18, v3, #0x4
10001e224:     	uzp1.16b	v17, v5, v4
10001e228:     	uzp1.16b	v16, v0, v2
10001e22c:     	st3.16b	{ v16, v17, v18 }, [x9]
10001e230:     	add	x9, x27, #0x240
10001e234:     	ld2.8h	{ v0, v1 }, [x9]
10001e238:     	add	x9, x27, #0x260
10001e23c:     	ld2.8h	{ v2, v3 }, [x9]
10001e240:     	add	x9, x20, #0x1b0
10001e244:     	ushr.8h	v4, v0, #0x8
10001e248:     	ushr.8h	v5, v2, #0x8
10001e24c:     	shl.8h	v6, v1, #0x4
10001e250:     	shl.8h	v7, v3, #0x4
10001e254:     	orr.16b	v5, v7, v5
10001e258:     	orr.16b	v4, v6, v4
10001e25c:     	shrn.8b	v18, v1, #0x4
10001e260:     	shrn2.16b	v18, v3, #0x4
10001e264:     	uzp1.16b	v17, v4, v5
10001e268:     	uzp1.16b	v16, v0, v2
10001e26c:     	st3.16b	{ v16, v17, v18 }, [x9]
10001e270:     	add	x9, x27, #0x280
10001e274:     	ld2.8h	{ v0, v1 }, [x9]
10001e278:     	add	x9, x27, #0x2a0
10001e27c:     	ld2.8h	{ v2, v3 }, [x9]
10001e280:     	add	x9, x20, #0x1e0
10001e284:     	ushr.8h	v4, v0, #0x8
10001e288:     	ushr.8h	v5, v2, #0x8
10001e28c:     	shl.8h	v6, v1, #0x4
10001e290:     	shl.8h	v7, v3, #0x4
10001e294:     	orr.16b	v5, v7, v5
10001e298:     	orr.16b	v4, v6, v4
10001e29c:     	shrn.8b	v18, v1, #0x4
10001e2a0:     	shrn2.16b	v18, v3, #0x4
10001e2a4:     	uzp1.16b	v17, v4, v5
10001e2a8:     	uzp1.16b	v16, v0, v2
10001e2ac:     	st3.16b	{ v16, v17, v18 }, [x9]
10001e2b0:     	add	x9, x27, #0x2c0
10001e2b4:     	ld2.8h	{ v0, v1 }, [x9]
10001e2b8:     	add	x9, x27, #0x2e0
10001e2bc:     	ld2.8h	{ v2, v3 }, [x9]
10001e2c0:     	add	x9, x20, #0x210
10001e2c4:     	ushr.8h	v4, v0, #0x8
10001e2c8:     	ushr.8h	v5, v2, #0x8
10001e2cc:     	shl.8h	v6, v1, #0x4
10001e2d0:     	shl.8h	v7, v3, #0x4
10001e2d4:     	orr.16b	v5, v7, v5
10001e2d8:     	orr.16b	v4, v6, v4
10001e2dc:     	shrn.8b	v18, v1, #0x4
10001e2e0:     	shrn2.16b	v18, v3, #0x4
10001e2e4:     	uzp1.16b	v17, v4, v5
10001e2e8:     	uzp1.16b	v16, v0, v2
10001e2ec:     	st3.16b	{ v16, v17, v18 }, [x9]
10001e2f0:     	add	x9, x27, #0x300
10001e2f4:     	ld2.8h	{ v0, v1 }, [x9]
10001e2f8:     	add	x9, x27, #0x320
10001e2fc:     	ld2.8h	{ v2, v3 }, [x9]
10001e300:     	add	x9, x20, #0x240
10001e304:     	ushr.8h	v4, v0, #0x8
10001e308:     	ushr.8h	v5, v2, #0x8
10001e30c:     	shl.8h	v6, v1, #0x4
10001e310:     	shl.8h	v7, v3, #0x4
10001e314:     	orr.16b	v5, v7, v5
10001e318:     	orr.16b	v4, v6, v4
10001e31c:     	shrn.8b	v18, v1, #0x4
10001e320:     	shrn2.16b	v18, v3, #0x4
10001e324:     	uzp1.16b	v17, v4, v5
10001e328:     	uzp1.16b	v16, v0, v2
10001e32c:     	st3.16b	{ v16, v17, v18 }, [x9]
10001e330:     	add	x9, x27, #0x340
10001e334:     	ld2.8h	{ v0, v1 }, [x9]
10001e338:     	add	x9, x27, #0x360
10001e33c:     	ld2.8h	{ v2, v3 }, [x9]
10001e340:     	add	x9, x20, #0x270
10001e344:     	ushr.8h	v4, v0, #0x8
10001e348:     	ushr.8h	v5, v2, #0x8
10001e34c:     	shl.8h	v6, v1, #0x4
10001e350:     	shl.8h	v7, v3, #0x4
10001e354:     	orr.16b	v5, v7, v5
10001e358:     	orr.16b	v4, v6, v4
10001e35c:     	shrn.8b	v18, v1, #0x4
10001e360:     	shrn2.16b	v18, v3, #0x4
10001e364:     	uzp1.16b	v17, v4, v5
10001e368:     	uzp1.16b	v16, v0, v2
10001e36c:     	st3.16b	{ v16, v17, v18 }, [x9]
10001e370:     	add	x9, x27, #0x380
10001e374:     	ld2.8h	{ v0, v1 }, [x9]
10001e378:     	add	x9, x27, #0x3a0
10001e37c:     	ld2.8h	{ v2, v3 }, [x9]
10001e380:     	add	x9, x27, #0x3c0
10001e384:     	ld2.8h	{ v4, v5 }, [x9]
10001e388:     	add	x9, x27, #0x3e0
10001e38c:     	ld2.8h	{ v6, v7 }, [x9]
10001e390:     	ushr.8h	v16, v0, #0x8
10001e394:     	ushr.8h	v17, v2, #0x8
10001e398:     	shl.8h	v18, v1, #0x4
10001e39c:     	shl.8h	v19, v3, #0x4
10001e3a0:     	orr.16b	v17, v19, v17
10001e3a4:     	orr.16b	v16, v18, v16
10001e3a8:     	shrn.8b	v20, v1, #0x4
10001e3ac:     	shrn2.16b	v20, v3, #0x4
10001e3b0:     	uzp1.16b	v19, v16, v17
10001e3b4:     	uzp1.16b	v18, v0, v2
10001e3b8:     	ushr.8h	v0, v4, #0x8
10001e3bc:     	ushr.8h	v1, v6, #0x8
10001e3c0:     	shl.8h	v2, v5, #0x4
10001e3c4:     	shl.8h	v3, v7, #0x4
10001e3c8:     	orr.16b	v1, v3, v1
10001e3cc:     	orr.16b	v0, v2, v0
10001e3d0:     	shrn.8b	v23, v5, #0x4
10001e3d4:     	shrn2.16b	v23, v7, #0x4
10001e3d8:     	uzp1.16b	v22, v0, v1
10001e3dc:     	uzp1.16b	v21, v4, v6
10001e3e0:     	movi.2d	v0, #0000000000000000
10001e3e4:     	str	q0, [x8]
10001e3e8:     	str	q0, [sp, #0x5f0]
10001e3ec:     	str	q0, [sp, #0x5e0]
10001e3f0:     	str	q0, [sp, #0x5d0]
10001e3f4:     	str	q0, [sp, #0x5c0]
10001e3f8:     	str	q0, [sp, #0x5b0]
10001e3fc:     	str	q0, [sp, #0x5a0]
10001e400:     	str	q0, [sp, #0x590]
10001e404:     	str	q0, [sp, #0x580]
10001e408:     	str	q0, [sp, #0x570]
10001e40c:     	str	q0, [sp, #0x560]
10001e410:     	str	q0, [sp, #0x550]
10001e414:     	str	q0, [sp, #0x540]
10001e418:     	str	q0, [sp, #0x530]
10001e41c:     	str	q0, [sp, #0x520]
10001e420:     	str	q0, [sp, #0x510]
10001e424:     	str	q0, [sp, #0x500]
10001e428:     	str	q0, [sp, #0x4f0]
10001e42c:     	str	q0, [sp, #0x4e0]
10001e430:     	str	q0, [sp, #0x4d0]
10001e434:     	str	q0, [sp, #0x4c0]
10001e438:     	str	q0, [sp, #0x4b0]
10001e43c:     	str	q0, [sp, #0x4a0]
10001e440:     	str	q0, [sp, #0x490]
10001e444:     	str	q0, [sp, #0x480]
10001e448:     	str	q0, [sp, #0x470]
10001e44c:     	str	q0, [sp, #0x460]
10001e450:     	str	q0, [sp, #0x450]
10001e454:     	str	q0, [sp, #0x440]
10001e458:     	str	q0, [sp, #0x430]
10001e45c:     	str	q0, [sp, #0x410]
10001e460:     	str	q0, [sp, #0x400]
10001e464:     	add	x8, x20, #0x2a0
10001e468:     	add	x9, x20, #0x2d0
10001e46c:     	st3.16b	{ v18, v19, v20 }, [x8]
10001e470:     	st3.16b	{ v21, v22, v23 }, [x9]
10001e474:     	add	x0, sp, #0x400
10001e478:     	mov	x1, x24
10001e47c:     	mov	w2, #0x20               ; =32
10001e480:     	mov	w3, #0x3                ; =3
10001e484:     	mov	w4, #0x3                ; =3
10001e488:     	bl	0x1000214c0 <pq_slipstream::mlkem::add_noise>
10001e48c:     	mov	w8, #0x80               ; =128
10001e490:     	mov	w9, #0x4ebe             ; =20158
10001e494:     	mov	w10, #0xf2ff            ; =62207
10001e498:     	mvni.4h	v0, #0xd, lsl #8
10001e49c:     	mvni.8h	v1, #0xd, lsl #8
10001e4a0:     	mov	w11, #0xd01             ; =3329
10001e4a4:     	mov	w12, #0x80              ; =128
10001e4a8:     	b	0x10001e4b8 <pq_slipstream::mlkem::keygen_expanded+0x990>
10001e4ac:     	cmp	x12, #0x3
10001e4b0:     	lsr	x12, x12, #1
10001e4b4:     	b.ls	0x10001e620 <pq_slipstream::mlkem::keygen_expanded+0xaf8>
10001e4b8:     	lsl	x13, x12, #1
10001e4bc:     	neg	w14, w13
10001e4c0:     	and	x14, x14, #0x100
10001e4c4:     	cmp	x13, x14
10001e4c8:     	b.hi	0x10001e4ac <pq_slipstream::mlkem::keygen_expanded+0x984>
10001e4cc:     	cmp	x26, #0x80
10001e4d0:     	csel	x0, x26, x8, hi
10001e4d4:     	and	x15, x12, #0xf8
10001e4d8:     	and	x16, x13, #0xfffffffffffffff0
10001e4dc:     	add	x17, sp, #0x400
10001e4e0:     	add	x1, x17, x13
10001e4e4:     	lsl	x2, x12, #2
10001e4e8:     	b	0x10001e504 <pq_slipstream::mlkem::keygen_expanded+0x9dc>
10001e4ec:     	add	x26, x26, #0x1
10001e4f0:     	add	x1, x1, x2
10001e4f4:     	add	x17, x17, x2
10001e4f8:     	sub	x14, x14, x13
10001e4fc:     	cmp	x13, x14
10001e500:     	b.hi	0x10001e4ac <pq_slipstream::mlkem::keygen_expanded+0x984>
10001e504:     	cmp	x26, x0
10001e508:     	b.eq	0x10001e958 <pq_slipstream::mlkem::keygen_expanded+0xe30>
10001e50c:     	ldrh	w3, [x25, x26, lsl #1]
10001e510:     	cmp	x12, #0x8
10001e514:     	b.hs	0x10001e520 <pq_slipstream::mlkem::keygen_expanded+0x9f8>
10001e518:     	mov	x4, #0x0                ; =0
10001e51c:     	b	0x10001e5c0 <pq_slipstream::mlkem::keygen_expanded+0xa98>
10001e520:     	mov	x4, #0x0                ; =0
10001e524:     	ldr	q2, [x1, x4]
10001e528:     	dup.8h	v3, w3
10001e52c:     	umull.4s	v4, v3, v2
10001e530:     	umull2.4s	v5, v3, v2
10001e534:     	ushr.4s	v5, v5, #0x8
10001e538:     	ushr.4s	v4, v4, #0x8
10001e53c:     	dup.4s	v6, w9
10001e540:     	mul.4s	v4, v4, v6
10001e544:     	mul.4s	v5, v5, v6
10001e548:     	ushr.4s	v5, v5, #0x12
10001e54c:     	xtn.4h	v5, v5
10001e550:     	ushr.4s	v4, v4, #0x12
10001e554:     	xtn.4h	v4, v4
10001e558:     	umull.4s	v4, v4, v0
10001e55c:     	umull.4s	v5, v5, v0
10001e560:     	umlal2.4s	v5, v3, v2
10001e564:     	umlal.4s	v4, v3, v2
10001e568:     	uzp1.8h	v2, v4, v5
10001e56c:     	add.8h	v3, v2, v1
10001e570:     	cmlt.8h	v4, v3, #0
10001e574:     	bif.16b	v2, v3, v4
10001e578:     	ldr	q3, [x17, x4]
10001e57c:     	dup.8h	v4, w11
10001e580:     	sub.8h	v5, v3, v2
10001e584:     	cmlt.8h	v6, v5, #0
10001e588:     	and.16b	v4, v6, v4
10001e58c:     	add.8h	v4, v5, v4
10001e590:     	str	q4, [x1, x4]
10001e594:     	add.8h	v2, v2, v3
10001e598:     	add.8h	v3, v2, v1
10001e59c:     	cmlt.8h	v4, v3, #0
10001e5a0:     	bif.16b	v2, v3, v4
10001e5a4:     	str	q2, [x17, x4]
10001e5a8:     	add	x4, x4, #0x10
10001e5ac:     	cmp	x16, x4
10001e5b0:     	b.ne	0x10001e524 <pq_slipstream::mlkem::keygen_expanded+0x9fc>
10001e5b4:     	and	x4, x12, #0xf8
10001e5b8:     	cmp	x12, x15
10001e5bc:     	b.eq	0x10001e4ec <pq_slipstream::mlkem::keygen_expanded+0x9c4>
10001e5c0:     	ldrh	w5, [x1, x4, lsl #1]
10001e5c4:     	mul	w5, w5, w3
10001e5c8:     	lsr	w6, w5, #8
10001e5cc:     	mul	w6, w6, w9
10001e5d0:     	lsr	w6, w6, #18
10001e5d4:     	madd	w5, w6, w10, w5
10001e5d8:     	sub	w6, w5, #0xd01
10001e5dc:     	tst	w6, #0x8000
10001e5e0:     	csel	w5, w5, w6, ne
10001e5e4:     	ldrh	w6, [x17, x4, lsl #1]
10001e5e8:     	sub	w7, w6, w5
10001e5ec:     	add	w24, w7, #0xd01
10001e5f0:     	tst	w7, #0x8000
10001e5f4:     	csel	w7, w24, w7, ne
10001e5f8:     	strh	w7, [x1, x4, lsl #1]
10001e5fc:     	add	w5, w5, w6
10001e600:     	sub	w6, w5, #0xd01
10001e604:     	tst	w6, #0x8000
10001e608:     	csel	w5, w5, w6, ne
10001e60c:     	strh	w5, [x17, x4, lsl #1]
10001e610:     	add	x4, x4, #0x1
10001e614:     	cmp	x12, x4
10001e618:     	b.ne	0x10001e5c0 <pq_slipstream::mlkem::keygen_expanded+0xa98>
10001e61c:     	b	0x10001e4ec <pq_slipstream::mlkem::keygen_expanded+0x9c4>
10001e620:     	add	x25, sp, #0x400
10001e624:     	mov	x24, sp
10001e628:     	add	x0, sp, #0x400
10001e62c:     	mov	x1, sp
10001e630:     	mov	x2, x23
10001e634:     	mov	w3, #0x20               ; =32
10001e638:     	mov	w4, #0x0                ; =0
10001e63c:     	mov	w5, #0x1                ; =1
10001e640:     	bl	0x10001d890 <pq_slipstream::mlkem::accum_matrix>
10001e644:     	add	x0, sp, #0x400
10001e648:     	mov	x1, x19
10001e64c:     	mov	x2, x23
10001e650:     	mov	w3, #0x20               ; =32
10001e654:     	mov	w4, #0x1                ; =1
10001e658:     	mov	w5, #0x1                ; =1
10001e65c:     	bl	0x10001d890 <pq_slipstream::mlkem::accum_matrix>
10001e660:     	add	x8, sp, #0x400
10001e664:     	ld2.8h	{ v0, v1 }, [x8], #32
10001e668:     	ld2.8h	{ v2, v3 }, [x8]
10001e66c:     	ushr.8h	v4, v2, #0x8
10001e670:     	ushr.8h	v5, v0, #0x8
10001e674:     	shl.8h	v6, v3, #0x4
10001e678:     	add	x8, x22, #0x180
10001e67c:     	shl.8h	v7, v1, #0x4
10001e680:     	orr.16b	v5, v7, v5
10001e684:     	orr.16b	v4, v6, v4
10001e688:     	shrn.8b	v18, v1, #0x4
10001e68c:     	shrn2.16b	v18, v3, #0x4
10001e690:     	uzp1.16b	v17, v5, v4
10001e694:     	uzp1.16b	v16, v0, v2
10001e698:     	st3.16b	{ v16, v17, v18 }, [x8]
10001e69c:     	add	x8, x25, #0x40
10001e6a0:     	ld2.8h	{ v0, v1 }, [x8]
10001e6a4:     	add	x8, x25, #0x60
10001e6a8:     	ld2.8h	{ v2, v3 }, [x8]
10001e6ac:     	add	x8, x22, #0x1b0
10001e6b0:     	ushr.8h	v4, v0, #0x8
10001e6b4:     	ushr.8h	v5, v2, #0x8
10001e6b8:     	shl.8h	v6, v1, #0x4
10001e6bc:     	shl.8h	v7, v3, #0x4
10001e6c0:     	orr.16b	v5, v7, v5
10001e6c4:     	orr.16b	v4, v6, v4
10001e6c8:     	shrn.8b	v18, v1, #0x4
10001e6cc:     	shrn2.16b	v18, v3, #0x4
10001e6d0:     	uzp1.16b	v17, v4, v5
10001e6d4:     	uzp1.16b	v16, v0, v2
10001e6d8:     	st3.16b	{ v16, v17, v18 }, [x8]
10001e6dc:     	add	x8, x25, #0x80
10001e6e0:     	ld2.8h	{ v0, v1 }, [x8]
10001e6e4:     	add	x8, x25, #0xa0
10001e6e8:     	ld2.8h	{ v2, v3 }, [x8]
10001e6ec:     	add	x8, x22, #0x1e0
10001e6f0:     	ushr.8h	v4, v0, #0x8
10001e6f4:     	ushr.8h	v5, v2, #0x8
10001e6f8:     	shl.8h	v6, v1, #0x4
10001e6fc:     	shl.8h	v7, v3, #0x4
10001e700:     	orr.16b	v5, v7, v5
10001e704:     	orr.16b	v4, v6, v4
10001e708:     	shrn.8b	v18, v1, #0x4
10001e70c:     	shrn2.16b	v18, v3, #0x4
10001e710:     	uzp1.16b	v17, v4, v5
10001e714:     	uzp1.16b	v16, v0, v2
10001e718:     	st3.16b	{ v16, v17, v18 }, [x8]
10001e71c:     	add	x8, x25, #0xc0
10001e720:     	ld2.8h	{ v0, v1 }, [x8]
10001e724:     	add	x8, x25, #0xe0
10001e728:     	ld2.8h	{ v2, v3 }, [x8]
10001e72c:     	add	x8, x22, #0x210
10001e730:     	ushr.8h	v4, v0, #0x8
10001e734:     	ushr.8h	v5, v2, #0x8
10001e738:     	shl.8h	v6, v1, #0x4
10001e73c:     	shl.8h	v7, v3, #0x4
10001e740:     	orr.16b	v5, v7, v5
10001e744:     	orr.16b	v4, v6, v4
10001e748:     	shrn.8b	v18, v1, #0x4
10001e74c:     	shrn2.16b	v18, v3, #0x4
10001e750:     	uzp1.16b	v17, v4, v5
10001e754:     	uzp1.16b	v16, v0, v2
10001e758:     	st3.16b	{ v16, v17, v18 }, [x8]
10001e75c:     	add	x8, x25, #0x100
10001e760:     	ld2.8h	{ v0, v1 }, [x8]
10001e764:     	add	x8, x25, #0x120
10001e768:     	ld2.8h	{ v2, v3 }, [x8]
10001e76c:     	add	x8, x22, #0x240
10001e770:     	ushr.8h	v4, v0, #0x8
10001e774:     	ushr.8h	v5, v2, #0x8
10001e778:     	shl.8h	v6, v1, #0x4
10001e77c:     	shl.8h	v7, v3, #0x4
10001e780:     	orr.16b	v5, v7, v5
10001e784:     	orr.16b	v4, v6, v4
10001e788:     	shrn.8b	v18, v1, #0x4
10001e78c:     	shrn2.16b	v18, v3, #0x4
10001e790:     	uzp1.16b	v17, v4, v5
10001e794:     	uzp1.16b	v16, v0, v2
10001e798:     	st3.16b	{ v16, v17, v18 }, [x8]
10001e79c:     	add	x8, x25, #0x140
10001e7a0:     	ld2.8h	{ v0, v1 }, [x8]
10001e7a4:     	add	x8, x25, #0x160
10001e7a8:     	ld2.8h	{ v2, v3 }, [x8]
10001e7ac:     	ushr.8h	v4, v0, #0x8
10001e7b0:     	ushr.8h	v5, v2, #0x8
10001e7b4:     	shl.8h	v6, v1, #0x4
10001e7b8:     	shl.8h	v7, v3, #0x4
10001e7bc:     	orr.16b	v5, v7, v5
10001e7c0:     	orr.16b	v4, v6, v4
10001e7c4:     	shrn.8b	v18, v1, #0x4
10001e7c8:     	shrn2.16b	v18, v3, #0x4
10001e7cc:     	uzp1.16b	v17, v4, v5
10001e7d0:     	uzp1.16b	v16, v0, v2
10001e7d4:     	add	x8, x25, #0x180
10001e7d8:     	ld2.8h	{ v0, v1 }, [x8]
10001e7dc:     	add	x8, x25, #0x1a0
10001e7e0:     	ld2.8h	{ v2, v3 }, [x8]
10001e7e4:     	ushr.8h	v4, v0, #0x8
10001e7e8:     	ushr.8h	v5, v2, #0x8
10001e7ec:     	shl.8h	v6, v1, #0x4
10001e7f0:     	shl.8h	v7, v3, #0x4
10001e7f4:     	orr.16b	v5, v7, v5
10001e7f8:     	orr.16b	v4, v6, v4
10001e7fc:     	shrn.8b	v21, v1, #0x4
10001e800:     	add	x8, x25, #0x1c0
10001e804:     	shrn2.16b	v21, v3, #0x4
10001e808:     	ld2.8h	{ v6, v7 }, [x8]
10001e80c:     	add	x8, x25, #0x1e0
10001e810:     	uzp1.16b	v20, v4, v5
10001e814:     	ld2.8h	{ v4, v5 }, [x8]
10001e818:     	uzp1.16b	v19, v0, v2
10001e81c:     	ushr.8h	v0, v6, #0x8
10001e820:     	ushr.8h	v1, v4, #0x8
10001e824:     	shl.8h	v2, v7, #0x4
10001e828:     	shl.8h	v3, v5, #0x4
10001e82c:     	orr.16b	v1, v3, v1
10001e830:     	orr.16b	v0, v2, v0
10001e834:     	shrn.8b	v24, v7, #0x4
10001e838:     	shrn2.16b	v24, v5, #0x4
10001e83c:     	uzp1.16b	v23, v0, v1
10001e840:     	uzp1.16b	v22, v6, v4
10001e844:     	add	x8, x22, #0x270
10001e848:     	st3.16b	{ v16, v17, v18 }, [x8]
10001e84c:     	ldp	q0, q1, [x23]
10001e850:     	stp	q0, q1, [x22, #0x300]
10001e854:     	add	x8, x22, #0x2a0
10001e858:     	add	x9, x22, #0x2d0
10001e85c:     	st3.16b	{ v19, v20, v21 }, [x8]
10001e860:     	st3.16b	{ v22, v23, v24 }, [x9]
10001e864:     	add	x0, x20, #0x300
10001e868:     	mov	x1, x22
10001e86c:     	mov	w2, #0x320              ; =800
10001e870:     	bl	0x10005dce0 <dyld_stub_binder+0x10005dce0>
10001e874:     	add	x0, sp, #0x400
10001e878:     	mov	x1, x22
10001e87c:     	bl	0x1000243a4 <pq_slipstream::mlkem::keccak::h>
10001e880:     	ldr	q0, [sp, #0x400]
10001e884:     	ldr	q1, [sp, #0x410]
10001e888:     	str	q0, [x20, #0x620]
10001e88c:     	str	q1, [x20, #0x630]
10001e890:     	ldp	q0, q1, [x21]
10001e894:     	str	q0, [x20, #0x640]
10001e898:     	str	q1, [x20, #0x650]
10001e89c:     	movi.2d	v0, #0000000000000000
10001e8a0:     	stp	q0, q0, [sp]
10001e8a4:     	stp	q0, q0, [sp, #0x20]
10001e8a8:     	stp	q0, q0, [sp, #0x40]
10001e8ac:     	stp	q0, q0, [sp, #0x60]
10001e8b0:     	stp	q0, q0, [sp, #0x80]
10001e8b4:     	stp	q0, q0, [sp, #0xa0]
10001e8b8:     	stp	q0, q0, [sp, #0xc0]
10001e8bc:     	stp	q0, q0, [sp, #0xe0]
10001e8c0:     	stp	q0, q0, [sp, #0x100]
10001e8c4:     	stp	q0, q0, [sp, #0x120]
10001e8c8:     	stp	q0, q0, [sp, #0x140]
10001e8cc:     	stp	q0, q0, [sp, #0x160]
10001e8d0:     	stp	q0, q0, [sp, #0x180]
10001e8d4:     	stp	q0, q0, [sp, #0x1a0]
10001e8d8:     	stp	q0, q0, [sp, #0x1c0]
10001e8dc:     	stp	q0, q0, [sp, #0x1e0]
10001e8e0:     	mov	w8, #0x100              ; =256
10001e8e4:     	str	x24, [sp, #0x400]
10001e8e8:     	str	x8, [sp, #0x408]
10001e8ec:     	add	x9, sp, #0x400
10001e8f0:     	stp	q0, q0, [x19, #0x1e0]
10001e8f4:     	stp	q0, q0, [x19, #0x1c0]
10001e8f8:     	stp	q0, q0, [x19, #0x1a0]
10001e8fc:     	stp	q0, q0, [x19, #0x180]
10001e900:     	stp	q0, q0, [x19, #0x160]
10001e904:     	stp	q0, q0, [x19, #0x140]
10001e908:     	stp	q0, q0, [x19, #0x120]
10001e90c:     	stp	q0, q0, [x19, #0x100]
10001e910:     	stp	q0, q0, [x19, #0xe0]
10001e914:     	stp	q0, q0, [x19, #0xc0]
10001e918:     	stp	q0, q0, [x19, #0xa0]
10001e91c:     	stp	q0, q0, [x19, #0x80]
10001e920:     	stp	q0, q0, [x19, #0x60]
10001e924:     	stp	q0, q0, [x19, #0x40]
10001e928:     	stp	q0, q0, [x19, #0x20]
10001e92c:     	stp	q0, q0, [x19]
10001e930:     	str	x19, [sp, #0x400]
10001e934:     	str	x8, [sp, #0x408]
10001e938:     	add	sp, sp, #0x610
10001e93c:     	ldp	x29, x30, [sp, #0x50]
10001e940:     	ldp	x20, x19, [sp, #0x40]
10001e944:     	ldp	x22, x21, [sp, #0x30]
10001e948:     	ldp	x24, x23, [sp, #0x20]
10001e94c:     	ldp	x26, x25, [sp, #0x10]
10001e950:     	ldp	x28, x27, [sp], #0x60
10001e954:     	ret
10001e958:     	adrp	x2, 0x100071000 <dyld_stub_binder+0x100071000>
10001e95c:     	add	x2, x2, #0x0
10001e960:     	mov	w1, #0x80               ; =128
10001e964:     	bl	0x10005d868 <core::panicking::panic_bounds_check>


000000010001ed0c <pq_slipstream::mlkem::decaps>:
10001ed0c:     	sub	sp, sp, #0x1c0
10001ed10:     	stp	x26, x25, [sp, #0x170]
10001ed14:     	stp	x24, x23, [sp, #0x180]
10001ed18:     	stp	x22, x21, [sp, #0x190]
10001ed1c:     	stp	x20, x19, [sp, #0x1a0]
10001ed20:     	stp	x29, x30, [sp, #0x1b0]
10001ed24:     	add	x29, sp, #0x1b0
10001ed28:     	mov	x19, x2
10001ed2c:     	mov	x20, x1
10001ed30:     	mov	x21, x0
10001ed34:     	add	x22, sp, #0x70
10001ed38:     	add	x0, sp, #0x70
10001ed3c:     	add	x1, x21, #0x300
10001ed40:     	bl	0x1000243a4 <pq_slipstream::mlkem::keccak::h>
10001ed44:     	ldr	x8, [x21, #0x620]
10001ed48:     	ldp	x9, x10, [sp, #0x70]
10001ed4c:     	ldr	x11, [x21, #0x628]
10001ed50:     	ldr	x12, [x21, #0x630]
10001ed54:     	ldp	x13, x14, [sp, #0x80]
10001ed58:     	ldr	x15, [x21, #0x638]
10001ed5c:     	cmp	x9, x8
10001ed60:     	ccmp	x10, x11, #0x0, eq
10001ed64:     	ccmp	x13, x12, #0x0, eq
10001ed68:     	ccmp	x14, x15, #0x0, eq
10001ed6c:     	b.eq	0x10001ed78 <pq_slipstream::mlkem::decaps+0x6c>
10001ed70:     	mov	w0, #0x1                ; =1
10001ed74:     	b	0x10001ef38 <pq_slipstream::mlkem::decaps+0x22c>
10001ed78:     	mov	x0, sp
10001ed7c:     	mov	x1, x21
10001ed80:     	mov	x2, x20
10001ed84:     	bl	0x10001fea4 <pq_slipstream::mlkem::decrypt>
10001ed88:     	mov	w23, #0x20              ; =32
10001ed8c:     	add	x0, sp, #0x20
10001ed90:     	mov	x1, sp
10001ed94:     	add	x2, x21, #0x620
10001ed98:     	mov	w3, #0x20               ; =32
10001ed9c:     	bl	0x100024258 <pq_slipstream::mlkem::keccak::g>
10001eda0:     	add	x8, x21, #0x640
10001eda4:     	str	xzr, [sp, #0x130]
10001eda8:     	movi.2d	v0, #0000000000000000
10001edac:     	stp	q0, q0, [sp, #0x110]
10001edb0:     	stp	q0, q0, [sp, #0xf0]
10001edb4:     	stp	q0, q0, [sp, #0xd0]
10001edb8:     	stp	q0, q0, [sp, #0xb0]
10001edbc:     	stp	q0, q0, [sp, #0x90]
10001edc0:     	stp	q0, q0, [sp, #0x70]
10001edc4:     	adrp	x9, 0x10005f000 <dyld_stub_binder+0x10005f000>
10001edc8:     	ldr	q0, [x9, #0x3d0]
10001edcc:     	add	x9, sp, #0x39
10001edd0:     	stur	q0, [x9, #0xff]
10001edd4:     	stp	x8, x23, [x29, #-0x60]
10001edd8:     	mov	w8, #0x300              ; =768
10001eddc:     	stp	x20, x8, [x29, #-0x50]
10001ede0:     	add	x0, sp, #0x70
10001ede4:     	sub	x2, x29, #0x60
10001ede8:     	mov	w1, #0x1f               ; =31
10001edec:     	mov	w3, #0x2                ; =2
10001edf0:     	bl	0x100017de0 <<pq_slipstream::mlkem::keccak::Sponge>::absorb>
10001edf4:     	mov	x24, #0x0               ; =0
10001edf8:     	ldr	x8, [sp, #0x140]
10001edfc:     	mov	w23, #0x1               ; =1
10001ee00:     	b	0x10001ee3c <pq_slipstream::mlkem::decaps+0x130>
10001ee04:     	add	x0, sp, #0x70
10001ee08:     	bl	0x1000244dc <pq_slipstream::mlkem::keccak::permute>
10001ee0c:     	mov	x0, #0x0                ; =0
10001ee10:     	mov	x8, #0x0                ; =0
10001ee14:     	str	x23, [sp, #0x140]
10001ee18:     	mov	w9, #0x1                ; =1
10001ee1c:     	ldr	x10, [x22, x0, lsl #3]
10001ee20:     	ubfiz	x8, x8, #3, #3
10001ee24:     	lsr	x8, x10, x8
10001ee28:     	strb	w8, [x19, x24]
10001ee2c:     	add	x24, x24, #0x1
10001ee30:     	mov	x8, x9
10001ee34:     	cmp	x24, #0x20
10001ee38:     	b.eq	0x10001ee6c <pq_slipstream::mlkem::decaps+0x160>
10001ee3c:     	ldr	x9, [sp, #0x138]
10001ee40:     	cmp	x8, x9
10001ee44:     	b.eq	0x10001ee04 <pq_slipstream::mlkem::decaps+0xf8>
10001ee48:     	add	x9, x8, #0x1
10001ee4c:     	str	x9, [sp, #0x140]
10001ee50:     	lsr	x0, x8, #3
10001ee54:     	cmp	x8, #0xc8
10001ee58:     	b.lo	0x10001ee1c <pq_slipstream::mlkem::decaps+0x110>
10001ee5c:     	adrp	x2, 0x100070000 <dyld_stub_binder+0x100070000>
10001ee60:     	add	x2, x2, #0xc90
10001ee64:     	mov	w1, #0x19               ; =25
10001ee68:     	bl	0x10005d868 <core::panicking::panic_bounds_check>
10001ee6c:     	str	xzr, [sp, #0x130]
10001ee70:     	movi.2d	v0, #0000000000000000
10001ee74:     	stp	q0, q0, [sp, #0x110]
10001ee78:     	stp	q0, q0, [sp, #0xf0]
10001ee7c:     	stp	q0, q0, [sp, #0xd0]
10001ee80:     	stp	q0, q0, [sp, #0xb0]
10001ee84:     	stp	q0, q0, [sp, #0x90]
10001ee88:     	stp	q0, q0, [sp, #0x70]
10001ee8c:     	add	x8, sp, #0x70
10001ee90:     	mov	w9, #0x19               ; =25
10001ee94:     	stp	x8, x9, [x29, #-0x60]
10001ee98:     	sub	x22, x29, #0x60
10001ee9c:     	add	x23, sp, #0x20
10001eea0:     	strb	wzr, [sp, #0x6f]
10001eea4:     	mov	x24, sp
10001eea8:     	add	x25, sp, #0x6f
10001eeac:     	add	x0, x21, #0x300
10001eeb0:     	mov	x1, sp
10001eeb4:     	add	x2, x23, #0x20
10001eeb8:     	add	x4, sp, #0x6f
10001eebc:     	mov	x3, x20
10001eec0:     	bl	0x1000207c0 <pq_slipstream::mlkem::encrypt>
10001eec4:     	movi.2d	v0, #0000000000000000
10001eec8:     	stp	q0, q0, [sp]
10001eecc:     	mov	w8, #0x20               ; =32
10001eed0:     	stp	x24, x8, [sp, #0x70]
10001eed4:     	add	x8, sp, #0x70
10001eed8:     	ldrb	w8, [sp, #0x6f]
10001eedc:     	sub	w8, w8, #0x1
10001eee0:     	lsr	w8, w8, #8
10001eee4:     	sturb	w8, [x29, #-0x60]
10001eee8:     	ld1r.16b	{ v0 }, [x22]
10001eeec:     	ldp	q1, q2, [sp, #0x20]
10001eef0:     	ldp	q3, q4, [x19]
10001eef4:     	bif.16b	v1, v3, v0
10001eef8:     	bsl.16b	v0, v2, v4
10001eefc:     	stp	q1, q0, [x19]
10001ef00:     	movi.2d	v0, #0000000000000000
10001ef04:     	stp	q0, q0, [sp, #0x40]
10001ef08:     	stp	q0, q0, [sp, #0x20]
10001ef0c:     	mov	w8, #0x40               ; =64
10001ef10:     	stp	x23, x8, [sp, #0x70]
10001ef14:     	add	x8, sp, #0x70
10001ef18:     	strb	wzr, [sp, #0x6f]
10001ef1c:     	mov	w8, #0x1                ; =1
10001ef20:     	stp	x25, x8, [sp, #0x70]
10001ef24:     	add	x9, sp, #0x70
10001ef28:     	sturb	wzr, [x29, #-0x60]
10001ef2c:     	stp	x22, x8, [sp, #0x70]
10001ef30:     	add	x8, sp, #0x70
10001ef34:     	mov	w0, #0x2                ; =2
10001ef38:     	ldp	x29, x30, [sp, #0x1b0]
10001ef3c:     	ldp	x20, x19, [sp, #0x1a0]
10001ef40:     	ldp	x22, x21, [sp, #0x190]
10001ef44:     	ldp	x24, x23, [sp, #0x180]
10001ef48:     	ldp	x26, x25, [sp, #0x170]
10001ef4c:     	add	sp, sp, #0x1c0
10001ef50:     	ret


000000010001f038 <pq_slipstream::mlkem::keygen>:
10001f038:     	stp	x28, x27, [sp, #-0x60]!
10001f03c:     	stp	x26, x25, [sp, #0x10]
10001f040:     	stp	x24, x23, [sp, #0x20]
10001f044:     	stp	x22, x21, [sp, #0x30]
10001f048:     	stp	x20, x19, [sp, #0x40]
10001f04c:     	stp	x29, x30, [sp, #0x50]
10001f050:     	add	x29, sp, #0x50
10001f054:     	sub	sp, sp, #0x640
10001f058:     	str	xzr, [sp]
10001f05c:     	mov	x20, x3
10001f060:     	mov	x22, x2
10001f064:     	mov	x21, x1
10001f068:     	mov	x1, x0
10001f06c:     	adrp	x2, 0x10005f000 <dyld_stub_binder+0x10005f000>
10001f070:     	add	x2, x2, #0x484
10001f074:     	mov	w25, #0x1               ; =1
10001f078:     	mov	x23, sp
10001f07c:     	mov	x0, sp
10001f080:     	mov	w3, #0x1                ; =1
10001f084:     	bl	0x100024258 <pq_slipstream::mlkem::keccak::g>
10001f088:     	add	x24, sp, #0x40
10001f08c:     	add	x19, x24, #0x200
10001f090:     	add	x0, sp, #0x40
10001f094:     	mov	w1, #0x400              ; =1024
10001f098:     	bl	0x10005dbfc <dyld_stub_binder+0x10005dbfc>
10001f09c:     	add	x0, sp, #0x40
10001f0a0:     	add	x1, x23, #0x20
10001f0a4:     	mov	w2, #0x20               ; =32
10001f0a8:     	bl	0x10001e968 <pq_slipstream::mlkem::sample_ntt_vector>
10001f0ac:     	add	x8, sp, #0x40
10001f0b0:     	ld2.8h	{ v0, v1 }, [x8], #32
10001f0b4:     	ld2.8h	{ v2, v3 }, [x8]
10001f0b8:     	ushr.8h	v4, v2, #0x8
10001f0bc:     	ushr.8h	v5, v0, #0x8
10001f0c0:     	shl.8h	v6, v3, #0x4
10001f0c4:     	shl.8h	v7, v1, #0x4
10001f0c8:     	orr.16b	v5, v7, v5
10001f0cc:     	orr.16b	v4, v6, v4
10001f0d0:     	shrn.8b	v18, v1, #0x4
10001f0d4:     	shrn2.16b	v18, v3, #0x4
10001f0d8:     	uzp1.16b	v17, v5, v4
10001f0dc:     	uzp1.16b	v16, v0, v2
10001f0e0:     	mov	x8, x20
10001f0e4:     	st3.16b	{ v16, v17, v18 }, [x8], #48
10001f0e8:     	add	x9, x24, #0x40
10001f0ec:     	ld2.8h	{ v0, v1 }, [x9]
10001f0f0:     	add	x9, x24, #0x60
10001f0f4:     	ld2.8h	{ v2, v3 }, [x9]
10001f0f8:     	ushr.8h	v4, v0, #0x8
10001f0fc:     	ushr.8h	v5, v2, #0x8
10001f100:     	shl.8h	v6, v1, #0x4
10001f104:     	shl.8h	v7, v3, #0x4
10001f108:     	orr.16b	v5, v7, v5
10001f10c:     	orr.16b	v4, v6, v4
10001f110:     	shrn.8b	v18, v1, #0x4
10001f114:     	shrn2.16b	v18, v3, #0x4
10001f118:     	uzp1.16b	v17, v4, v5
10001f11c:     	uzp1.16b	v16, v0, v2
10001f120:     	st3.16b	{ v16, v17, v18 }, [x8]
10001f124:     	add	x8, x24, #0x80
10001f128:     	ld2.8h	{ v0, v1 }, [x8]
10001f12c:     	add	x8, x24, #0xa0
10001f130:     	ld2.8h	{ v2, v3 }, [x8]
10001f134:     	add	x8, x20, #0x60
10001f138:     	ushr.8h	v4, v0, #0x8
10001f13c:     	ushr.8h	v5, v2, #0x8
10001f140:     	shl.8h	v6, v1, #0x4
10001f144:     	shl.8h	v7, v3, #0x4
10001f148:     	orr.16b	v5, v7, v5
10001f14c:     	orr.16b	v4, v6, v4
10001f150:     	shrn.8b	v18, v1, #0x4
10001f154:     	shrn2.16b	v18, v3, #0x4
10001f158:     	uzp1.16b	v17, v4, v5
10001f15c:     	uzp1.16b	v16, v0, v2
10001f160:     	st3.16b	{ v16, v17, v18 }, [x8]
10001f164:     	add	x8, x24, #0xc0
10001f168:     	ld2.8h	{ v0, v1 }, [x8]
10001f16c:     	add	x8, x24, #0xe0
10001f170:     	ld2.8h	{ v2, v3 }, [x8]
10001f174:     	add	x8, x20, #0x90
10001f178:     	ushr.8h	v4, v0, #0x8
10001f17c:     	ushr.8h	v5, v2, #0x8
10001f180:     	shl.8h	v6, v1, #0x4
10001f184:     	shl.8h	v7, v3, #0x4
10001f188:     	orr.16b	v5, v7, v5
10001f18c:     	orr.16b	v4, v6, v4
10001f190:     	shrn.8b	v18, v1, #0x4
10001f194:     	shrn2.16b	v18, v3, #0x4
10001f198:     	uzp1.16b	v17, v4, v5
10001f19c:     	uzp1.16b	v16, v0, v2
10001f1a0:     	st3.16b	{ v16, v17, v18 }, [x8]
10001f1a4:     	add	x8, x24, #0x100
10001f1a8:     	ld2.8h	{ v0, v1 }, [x8]
10001f1ac:     	add	x8, x24, #0x120
10001f1b0:     	ld2.8h	{ v2, v3 }, [x8]
10001f1b4:     	add	x8, x20, #0xc0
10001f1b8:     	ushr.8h	v4, v0, #0x8
10001f1bc:     	ushr.8h	v5, v2, #0x8
10001f1c0:     	shl.8h	v6, v1, #0x4
10001f1c4:     	shl.8h	v7, v3, #0x4
10001f1c8:     	orr.16b	v5, v7, v5
10001f1cc:     	orr.16b	v4, v6, v4
10001f1d0:     	shrn.8b	v18, v1, #0x4
10001f1d4:     	shrn2.16b	v18, v3, #0x4
10001f1d8:     	uzp1.16b	v17, v4, v5
10001f1dc:     	uzp1.16b	v16, v0, v2
10001f1e0:     	st3.16b	{ v16, v17, v18 }, [x8]
10001f1e4:     	add	x8, x24, #0x140
10001f1e8:     	ld2.8h	{ v0, v1 }, [x8]
10001f1ec:     	add	x8, x24, #0x160
10001f1f0:     	ld2.8h	{ v2, v3 }, [x8]
10001f1f4:     	add	x8, x20, #0xf0
10001f1f8:     	ushr.8h	v4, v0, #0x8
10001f1fc:     	ushr.8h	v5, v2, #0x8
10001f200:     	shl.8h	v6, v1, #0x4
10001f204:     	shl.8h	v7, v3, #0x4
10001f208:     	orr.16b	v5, v7, v5
10001f20c:     	orr.16b	v4, v6, v4
10001f210:     	shrn.8b	v18, v1, #0x4
10001f214:     	shrn2.16b	v18, v3, #0x4
10001f218:     	uzp1.16b	v17, v4, v5
10001f21c:     	uzp1.16b	v16, v0, v2
10001f220:     	st3.16b	{ v16, v17, v18 }, [x8]
10001f224:     	add	x8, x24, #0x180
10001f228:     	ld2.8h	{ v0, v1 }, [x8]
10001f22c:     	add	x8, x24, #0x1a0
10001f230:     	ld2.8h	{ v2, v3 }, [x8]
10001f234:     	add	x8, x24, #0x1c0
10001f238:     	ld2.8h	{ v4, v5 }, [x8]
10001f23c:     	add	x8, x24, #0x1e0
10001f240:     	ld2.8h	{ v6, v7 }, [x8]
10001f244:     	ushr.8h	v16, v0, #0x8
10001f248:     	ushr.8h	v17, v2, #0x8
10001f24c:     	shl.8h	v18, v1, #0x4
10001f250:     	shl.8h	v19, v3, #0x4
10001f254:     	orr.16b	v17, v19, v17
10001f258:     	orr.16b	v16, v18, v16
10001f25c:     	shrn.8b	v20, v1, #0x4
10001f260:     	shrn2.16b	v20, v3, #0x4
10001f264:     	uzp1.16b	v19, v16, v17
10001f268:     	uzp1.16b	v18, v0, v2
10001f26c:     	ushr.8h	v0, v4, #0x8
10001f270:     	ushr.8h	v1, v6, #0x8
10001f274:     	shl.8h	v2, v5, #0x4
10001f278:     	shl.8h	v3, v7, #0x4
10001f27c:     	orr.16b	v1, v3, v1
10001f280:     	orr.16b	v0, v2, v0
10001f284:     	shrn.8b	v23, v5, #0x4
10001f288:     	shrn2.16b	v23, v7, #0x4
10001f28c:     	uzp1.16b	v22, v0, v1
10001f290:     	uzp1.16b	v21, v4, v6
10001f294:     	movi.2d	v0, #0000000000000000
10001f298:     	str	q0, [sp, #0x630]
10001f29c:     	str	q0, [sp, #0x620]
10001f2a0:     	str	q0, [sp, #0x610]
10001f2a4:     	str	q0, [sp, #0x600]
10001f2a8:     	str	q0, [sp, #0x5f0]
10001f2ac:     	str	q0, [sp, #0x5e0]
10001f2b0:     	str	q0, [sp, #0x5d0]
10001f2b4:     	str	q0, [sp, #0x5c0]
10001f2b8:     	str	q0, [sp, #0x5b0]
10001f2bc:     	str	q0, [sp, #0x5a0]
10001f2c0:     	str	q0, [sp, #0x590]
10001f2c4:     	str	q0, [sp, #0x580]
10001f2c8:     	str	q0, [sp, #0x570]
10001f2cc:     	str	q0, [sp, #0x560]
10001f2d0:     	str	q0, [sp, #0x550]
10001f2d4:     	str	q0, [sp, #0x540]
10001f2d8:     	str	q0, [sp, #0x530]
10001f2dc:     	str	q0, [sp, #0x520]
10001f2e0:     	str	q0, [sp, #0x510]
10001f2e4:     	str	q0, [sp, #0x500]
10001f2e8:     	str	q0, [sp, #0x4f0]
10001f2ec:     	str	q0, [sp, #0x4e0]
10001f2f0:     	str	q0, [sp, #0x4d0]
10001f2f4:     	str	q0, [sp, #0x4c0]
10001f2f8:     	str	q0, [sp, #0x4b0]
10001f2fc:     	str	q0, [sp, #0x4a0]
10001f300:     	str	q0, [sp, #0x490]
10001f304:     	str	q0, [sp, #0x480]
10001f308:     	str	q0, [sp, #0x470]
10001f30c:     	str	q0, [sp, #0x460]
10001f310:     	str	q0, [sp, #0x450]
10001f314:     	str	q0, [sp, #0x440]
10001f318:     	add	x8, x20, #0x120
10001f31c:     	add	x9, x20, #0x150
10001f320:     	st3.16b	{ v18, v19, v20 }, [x8]
10001f324:     	st3.16b	{ v21, v22, v23 }, [x9]
10001f328:     	add	x0, sp, #0x440
10001f32c:     	add	x1, x23, #0x20
10001f330:     	mov	w2, #0x20               ; =32
10001f334:     	mov	w3, #0x2                ; =2
10001f338:     	mov	w4, #0x3                ; =3
10001f33c:     	bl	0x1000214c0 <pq_slipstream::mlkem::add_noise>
10001f340:     	mov	w8, #0x80               ; =128
10001f344:     	mov	w9, #0x4ebe             ; =20158
10001f348:     	mov	w10, #0xf2ff            ; =62207
10001f34c:     	mvni.4h	v0, #0xd, lsl #8
10001f350:     	mvni.8h	v1, #0xd, lsl #8
10001f354:     	mov	w11, #0xd01             ; =3329
10001f358:     	mov	w12, #0x80              ; =128
10001f35c:     	adrp	x24, 0x10005f000 <dyld_stub_binder+0x10005f000>
10001f360:     	add	x24, x24, #0x704
10001f364:     	b	0x10001f374 <pq_slipstream::mlkem::keygen+0x33c>
10001f368:     	cmp	x12, #0x3
10001f36c:     	lsr	x12, x12, #1
10001f370:     	b.ls	0x10001f4dc <pq_slipstream::mlkem::keygen+0x4a4>
10001f374:     	lsl	x13, x12, #1
10001f378:     	neg	w14, w13
10001f37c:     	and	x14, x14, #0x100
10001f380:     	cmp	x13, x14
10001f384:     	b.hi	0x10001f368 <pq_slipstream::mlkem::keygen+0x330>
10001f388:     	cmp	x25, #0x80
10001f38c:     	csel	x0, x25, x8, hi
10001f390:     	and	x15, x12, #0xf8
10001f394:     	and	x16, x13, #0xfffffffffffffff0
10001f398:     	add	x17, sp, #0x440
10001f39c:     	add	x1, x17, x13
10001f3a0:     	lsl	x2, x12, #2
10001f3a4:     	b	0x10001f3c0 <pq_slipstream::mlkem::keygen+0x388>
10001f3a8:     	add	x25, x25, #0x1
10001f3ac:     	add	x1, x1, x2
10001f3b0:     	add	x17, x17, x2
10001f3b4:     	sub	x14, x14, x13
10001f3b8:     	cmp	x13, x14
10001f3bc:     	b.hi	0x10001f368 <pq_slipstream::mlkem::keygen+0x330>
10001f3c0:     	cmp	x25, x0
10001f3c4:     	b.eq	0x10001fe94 <pq_slipstream::mlkem::keygen+0xe5c>
10001f3c8:     	ldrh	w3, [x24, x25, lsl #1]
10001f3cc:     	cmp	x12, #0x8
10001f3d0:     	b.hs	0x10001f3dc <pq_slipstream::mlkem::keygen+0x3a4>
10001f3d4:     	mov	x4, #0x0                ; =0
10001f3d8:     	b	0x10001f47c <pq_slipstream::mlkem::keygen+0x444>
10001f3dc:     	mov	x4, #0x0                ; =0
10001f3e0:     	ldr	q2, [x1, x4]
10001f3e4:     	dup.8h	v3, w3
10001f3e8:     	umull.4s	v4, v3, v2
10001f3ec:     	umull2.4s	v5, v3, v2
10001f3f0:     	ushr.4s	v5, v5, #0x8
10001f3f4:     	ushr.4s	v4, v4, #0x8
10001f3f8:     	dup.4s	v6, w9
10001f3fc:     	mul.4s	v4, v4, v6
10001f400:     	mul.4s	v5, v5, v6
10001f404:     	ushr.4s	v5, v5, #0x12
10001f408:     	xtn.4h	v5, v5
10001f40c:     	ushr.4s	v4, v4, #0x12
10001f410:     	xtn.4h	v4, v4
10001f414:     	umull.4s	v4, v4, v0
10001f418:     	umull.4s	v5, v5, v0
10001f41c:     	umlal2.4s	v5, v3, v2
10001f420:     	umlal.4s	v4, v3, v2
10001f424:     	uzp1.8h	v2, v4, v5
10001f428:     	add.8h	v3, v2, v1
10001f42c:     	cmlt.8h	v4, v3, #0
10001f430:     	bif.16b	v2, v3, v4
10001f434:     	ldr	q3, [x17, x4]
10001f438:     	dup.8h	v4, w11
10001f43c:     	sub.8h	v5, v3, v2
10001f440:     	cmlt.8h	v6, v5, #0
10001f444:     	and.16b	v4, v6, v4
10001f448:     	add.8h	v4, v5, v4
10001f44c:     	str	q4, [x1, x4]
10001f450:     	add.8h	v2, v2, v3
10001f454:     	add.8h	v3, v2, v1
10001f458:     	cmlt.8h	v4, v3, #0
10001f45c:     	bif.16b	v2, v3, v4
10001f460:     	str	q2, [x17, x4]
10001f464:     	add	x4, x4, #0x10
10001f468:     	cmp	x16, x4
10001f46c:     	b.ne	0x10001f3e0 <pq_slipstream::mlkem::keygen+0x3a8>
10001f470:     	and	x4, x12, #0xf8
10001f474:     	cmp	x12, x15
10001f478:     	b.eq	0x10001f3a8 <pq_slipstream::mlkem::keygen+0x370>
10001f47c:     	ldrh	w5, [x1, x4, lsl #1]
10001f480:     	mul	w5, w5, w3
10001f484:     	lsr	w6, w5, #8
10001f488:     	mul	w6, w6, w9
10001f48c:     	lsr	w6, w6, #18
10001f490:     	madd	w5, w6, w10, w5
10001f494:     	sub	w6, w5, #0xd01
10001f498:     	tst	w6, #0x8000
10001f49c:     	csel	w5, w5, w6, ne
10001f4a0:     	ldrh	w6, [x17, x4, lsl #1]
10001f4a4:     	sub	w7, w6, w5
10001f4a8:     	add	w26, w7, #0xd01
10001f4ac:     	tst	w7, #0x8000
10001f4b0:     	csel	w7, w26, w7, ne
10001f4b4:     	strh	w7, [x1, x4, lsl #1]
10001f4b8:     	add	w5, w5, w6
10001f4bc:     	sub	w6, w5, #0xd01
10001f4c0:     	tst	w6, #0x8000
10001f4c4:     	csel	w5, w5, w6, ne
10001f4c8:     	strh	w5, [x17, x4, lsl #1]
10001f4cc:     	add	x4, x4, #0x1
10001f4d0:     	cmp	x12, x4
10001f4d4:     	b.ne	0x10001f47c <pq_slipstream::mlkem::keygen+0x444>
10001f4d8:     	b	0x10001f3a8 <pq_slipstream::mlkem::keygen+0x370>
10001f4dc:     	add	x27, sp, #0x440
10001f4e0:     	add	x26, sp, #0x40
10001f4e4:     	add	x0, sp, #0x440
10001f4e8:     	add	x1, sp, #0x40
10001f4ec:     	mov	x2, sp
10001f4f0:     	mov	w4, #0x0                ; =0
10001f4f4:     	mov	w5, #0x0                ; =0
10001f4f8:     	mov	w3, #0x20               ; =32
10001f4fc:     	bl	0x10001d890 <pq_slipstream::mlkem::accum_matrix>
10001f500:     	mov	w25, #0x1               ; =1
10001f504:     	add	x0, sp, #0x440
10001f508:     	mov	x2, sp
10001f50c:     	mov	x1, x19
10001f510:     	mov	w3, #0x20               ; =32
10001f514:     	mov	w5, #0x0                ; =0
10001f518:     	mov	w4, #0x1                ; =1
10001f51c:     	bl	0x10001d890 <pq_slipstream::mlkem::accum_matrix>
10001f520:     	add	x8, sp, #0x440
10001f524:     	ld2.8h	{ v0, v1 }, [x8], #32
10001f528:     	ld2.8h	{ v2, v3 }, [x8]
10001f52c:     	ushr.8h	v4, v2, #0x8
10001f530:     	ushr.8h	v5, v0, #0x8
10001f534:     	shl.8h	v6, v3, #0x4
10001f538:     	shl.8h	v7, v1, #0x4
10001f53c:     	orr.16b	v5, v7, v5
10001f540:     	orr.16b	v4, v6, v4
10001f544:     	shrn.8b	v18, v1, #0x4
10001f548:     	shrn2.16b	v18, v3, #0x4
10001f54c:     	uzp1.16b	v17, v5, v4
10001f550:     	uzp1.16b	v16, v0, v2
10001f554:     	mov	x9, x22
10001f558:     	st3.16b	{ v16, v17, v18 }, [x9], #48
10001f55c:     	add	x10, x27, #0x40
10001f560:     	ld2.8h	{ v0, v1 }, [x10]
10001f564:     	add	x10, x27, #0x60
10001f568:     	ld2.8h	{ v2, v3 }, [x10]
10001f56c:     	ushr.8h	v4, v0, #0x8
10001f570:     	ushr.8h	v5, v2, #0x8
10001f574:     	shl.8h	v6, v1, #0x4
10001f578:     	shl.8h	v7, v3, #0x4
10001f57c:     	orr.16b	v5, v7, v5
10001f580:     	orr.16b	v4, v6, v4
10001f584:     	shrn.8b	v18, v1, #0x4
10001f588:     	shrn2.16b	v18, v3, #0x4
10001f58c:     	uzp1.16b	v17, v4, v5
10001f590:     	uzp1.16b	v16, v0, v2
10001f594:     	st3.16b	{ v16, v17, v18 }, [x9]
10001f598:     	add	x9, x27, #0x80
10001f59c:     	ld2.8h	{ v0, v1 }, [x9]
10001f5a0:     	add	x9, x27, #0xa0
10001f5a4:     	ld2.8h	{ v2, v3 }, [x9]
10001f5a8:     	add	x9, x22, #0x60
10001f5ac:     	ushr.8h	v4, v0, #0x8
10001f5b0:     	ushr.8h	v5, v2, #0x8
10001f5b4:     	shl.8h	v6, v1, #0x4
10001f5b8:     	shl.8h	v7, v3, #0x4
10001f5bc:     	orr.16b	v5, v7, v5
10001f5c0:     	orr.16b	v4, v6, v4
10001f5c4:     	shrn.8b	v18, v1, #0x4
10001f5c8:     	shrn2.16b	v18, v3, #0x4
10001f5cc:     	uzp1.16b	v17, v4, v5
10001f5d0:     	uzp1.16b	v16, v0, v2
10001f5d4:     	st3.16b	{ v16, v17, v18 }, [x9]
10001f5d8:     	add	x9, x27, #0xc0
10001f5dc:     	ld2.8h	{ v0, v1 }, [x9]
10001f5e0:     	add	x9, x27, #0xe0
10001f5e4:     	ld2.8h	{ v2, v3 }, [x9]
10001f5e8:     	add	x9, x22, #0x90
10001f5ec:     	ushr.8h	v4, v0, #0x8
10001f5f0:     	ushr.8h	v5, v2, #0x8
10001f5f4:     	shl.8h	v6, v1, #0x4
10001f5f8:     	shl.8h	v7, v3, #0x4
10001f5fc:     	orr.16b	v5, v7, v5
10001f600:     	orr.16b	v4, v6, v4
10001f604:     	shrn.8b	v18, v1, #0x4
10001f608:     	shrn2.16b	v18, v3, #0x4
10001f60c:     	uzp1.16b	v17, v4, v5
10001f610:     	uzp1.16b	v16, v0, v2
10001f614:     	st3.16b	{ v16, v17, v18 }, [x9]
10001f618:     	add	x9, x27, #0x100
10001f61c:     	ld2.8h	{ v0, v1 }, [x9]
10001f620:     	add	x9, x27, #0x120
10001f624:     	ld2.8h	{ v2, v3 }, [x9]
10001f628:     	add	x9, x22, #0xc0
10001f62c:     	ushr.8h	v4, v0, #0x8
10001f630:     	ushr.8h	v5, v2, #0x8
10001f634:     	shl.8h	v6, v1, #0x4
10001f638:     	shl.8h	v7, v3, #0x4
10001f63c:     	orr.16b	v5, v7, v5
10001f640:     	orr.16b	v4, v6, v4
10001f644:     	shrn.8b	v18, v1, #0x4
10001f648:     	shrn2.16b	v18, v3, #0x4
10001f64c:     	uzp1.16b	v17, v4, v5
10001f650:     	uzp1.16b	v16, v0, v2
10001f654:     	st3.16b	{ v16, v17, v18 }, [x9]
10001f658:     	add	x9, x27, #0x140
10001f65c:     	ld2.8h	{ v0, v1 }, [x9]
10001f660:     	add	x9, x27, #0x160
10001f664:     	ld2.8h	{ v2, v3 }, [x9]
10001f668:     	add	x9, x22, #0xf0
10001f66c:     	ushr.8h	v4, v0, #0x8
10001f670:     	ushr.8h	v5, v2, #0x8
10001f674:     	shl.8h	v6, v1, #0x4
10001f678:     	shl.8h	v7, v3, #0x4
10001f67c:     	orr.16b	v5, v7, v5
10001f680:     	orr.16b	v4, v6, v4
10001f684:     	shrn.8b	v18, v1, #0x4
10001f688:     	shrn2.16b	v18, v3, #0x4
10001f68c:     	uzp1.16b	v17, v4, v5
10001f690:     	uzp1.16b	v16, v0, v2
10001f694:     	st3.16b	{ v16, v17, v18 }, [x9]
10001f698:     	add	x9, x27, #0x180
10001f69c:     	ld2.8h	{ v0, v1 }, [x9]
10001f6a0:     	add	x9, x27, #0x1a0
10001f6a4:     	ld2.8h	{ v2, v3 }, [x9]
10001f6a8:     	add	x9, x22, #0x120
10001f6ac:     	ushr.8h	v4, v0, #0x8
10001f6b0:     	ushr.8h	v5, v2, #0x8
10001f6b4:     	shl.8h	v6, v1, #0x4
10001f6b8:     	shl.8h	v7, v3, #0x4
10001f6bc:     	orr.16b	v5, v7, v5
10001f6c0:     	orr.16b	v4, v6, v4
10001f6c4:     	shrn.8b	v18, v1, #0x4
10001f6c8:     	shrn2.16b	v18, v3, #0x4
10001f6cc:     	uzp1.16b	v17, v4, v5
10001f6d0:     	uzp1.16b	v16, v0, v2
10001f6d4:     	st3.16b	{ v16, v17, v18 }, [x9]
10001f6d8:     	add	x9, x27, #0x1c0
10001f6dc:     	ld2.8h	{ v0, v1 }, [x9]
10001f6e0:     	add	x9, x27, #0x1e0
10001f6e4:     	ld2.8h	{ v2, v3 }, [x9]
10001f6e8:     	add	x9, x22, #0x150
10001f6ec:     	ushr.8h	v4, v0, #0x8
10001f6f0:     	ushr.8h	v5, v2, #0x8
10001f6f4:     	shl.8h	v6, v1, #0x4
10001f6f8:     	shl.8h	v7, v3, #0x4
10001f6fc:     	orr.16b	v5, v7, v5
10001f700:     	orr.16b	v4, v6, v4
10001f704:     	shrn.8b	v18, v1, #0x4
10001f708:     	shrn2.16b	v18, v3, #0x4
10001f70c:     	uzp1.16b	v17, v4, v5
10001f710:     	uzp1.16b	v16, v0, v2
10001f714:     	st3.16b	{ v16, v17, v18 }, [x9]
10001f718:     	mov	x9, x19
10001f71c:     	ld2.8h	{ v0, v1 }, [x9], #32
10001f720:     	ld2.8h	{ v2, v3 }, [x9]
10001f724:     	add	x9, x20, #0x180
10001f728:     	ushr.8h	v4, v2, #0x8
10001f72c:     	ushr.8h	v5, v0, #0x8
10001f730:     	shl.8h	v6, v3, #0x4
10001f734:     	shl.8h	v7, v1, #0x4
10001f738:     	orr.16b	v5, v7, v5
10001f73c:     	orr.16b	v4, v6, v4
10001f740:     	shrn.8b	v18, v1, #0x4
10001f744:     	shrn2.16b	v18, v3, #0x4
10001f748:     	uzp1.16b	v17, v5, v4
10001f74c:     	uzp1.16b	v16, v0, v2
10001f750:     	st3.16b	{ v16, v17, v18 }, [x9]
10001f754:     	add	x9, x26, #0x240
10001f758:     	ld2.8h	{ v0, v1 }, [x9]
10001f75c:     	add	x9, x26, #0x260
10001f760:     	ld2.8h	{ v2, v3 }, [x9]
10001f764:     	add	x9, x20, #0x1b0
10001f768:     	ushr.8h	v4, v0, #0x8
10001f76c:     	ushr.8h	v5, v2, #0x8
10001f770:     	shl.8h	v6, v1, #0x4
10001f774:     	shl.8h	v7, v3, #0x4
10001f778:     	orr.16b	v5, v7, v5
10001f77c:     	orr.16b	v4, v6, v4
10001f780:     	shrn.8b	v18, v1, #0x4
10001f784:     	shrn2.16b	v18, v3, #0x4
10001f788:     	uzp1.16b	v17, v4, v5
10001f78c:     	uzp1.16b	v16, v0, v2
10001f790:     	st3.16b	{ v16, v17, v18 }, [x9]
10001f794:     	add	x9, x26, #0x280
10001f798:     	ld2.8h	{ v0, v1 }, [x9]
10001f79c:     	add	x9, x26, #0x2a0
10001f7a0:     	ld2.8h	{ v2, v3 }, [x9]
10001f7a4:     	add	x9, x20, #0x1e0
10001f7a8:     	ushr.8h	v4, v0, #0x8
10001f7ac:     	ushr.8h	v5, v2, #0x8
10001f7b0:     	shl.8h	v6, v1, #0x4
10001f7b4:     	shl.8h	v7, v3, #0x4
10001f7b8:     	orr.16b	v5, v7, v5
10001f7bc:     	orr.16b	v4, v6, v4
10001f7c0:     	shrn.8b	v18, v1, #0x4
10001f7c4:     	shrn2.16b	v18, v3, #0x4
10001f7c8:     	uzp1.16b	v17, v4, v5
10001f7cc:     	uzp1.16b	v16, v0, v2
10001f7d0:     	st3.16b	{ v16, v17, v18 }, [x9]
10001f7d4:     	add	x9, x26, #0x2c0
10001f7d8:     	ld2.8h	{ v0, v1 }, [x9]
10001f7dc:     	add	x9, x26, #0x2e0
10001f7e0:     	ld2.8h	{ v2, v3 }, [x9]
10001f7e4:     	add	x9, x20, #0x210
10001f7e8:     	ushr.8h	v4, v0, #0x8
10001f7ec:     	ushr.8h	v5, v2, #0x8
10001f7f0:     	shl.8h	v6, v1, #0x4
10001f7f4:     	shl.8h	v7, v3, #0x4
10001f7f8:     	orr.16b	v5, v7, v5
10001f7fc:     	orr.16b	v4, v6, v4
10001f800:     	shrn.8b	v18, v1, #0x4
10001f804:     	shrn2.16b	v18, v3, #0x4
10001f808:     	uzp1.16b	v17, v4, v5
10001f80c:     	uzp1.16b	v16, v0, v2
10001f810:     	st3.16b	{ v16, v17, v18 }, [x9]
10001f814:     	add	x9, x26, #0x300
10001f818:     	ld2.8h	{ v0, v1 }, [x9]
10001f81c:     	add	x9, x26, #0x320
10001f820:     	ld2.8h	{ v2, v3 }, [x9]
10001f824:     	add	x9, x20, #0x240
10001f828:     	ushr.8h	v4, v0, #0x8
10001f82c:     	ushr.8h	v5, v2, #0x8
10001f830:     	shl.8h	v6, v1, #0x4
10001f834:     	shl.8h	v7, v3, #0x4
10001f838:     	orr.16b	v5, v7, v5
10001f83c:     	orr.16b	v4, v6, v4
10001f840:     	shrn.8b	v18, v1, #0x4
10001f844:     	shrn2.16b	v18, v3, #0x4
10001f848:     	uzp1.16b	v17, v4, v5
10001f84c:     	uzp1.16b	v16, v0, v2
10001f850:     	st3.16b	{ v16, v17, v18 }, [x9]
10001f854:     	add	x9, x26, #0x340
10001f858:     	ld2.8h	{ v0, v1 }, [x9]
10001f85c:     	add	x9, x26, #0x360
10001f860:     	ld2.8h	{ v2, v3 }, [x9]
10001f864:     	add	x9, x20, #0x270
10001f868:     	ushr.8h	v4, v0, #0x8
10001f86c:     	ushr.8h	v5, v2, #0x8
10001f870:     	shl.8h	v6, v1, #0x4
10001f874:     	shl.8h	v7, v3, #0x4
10001f878:     	orr.16b	v5, v7, v5
10001f87c:     	orr.16b	v4, v6, v4
10001f880:     	shrn.8b	v18, v1, #0x4
10001f884:     	shrn2.16b	v18, v3, #0x4
10001f888:     	uzp1.16b	v17, v4, v5
10001f88c:     	uzp1.16b	v16, v0, v2
10001f890:     	st3.16b	{ v16, v17, v18 }, [x9]
10001f894:     	add	x9, x26, #0x380
10001f898:     	ld2.8h	{ v0, v1 }, [x9]
10001f89c:     	add	x9, x26, #0x3a0
10001f8a0:     	ld2.8h	{ v2, v3 }, [x9]
10001f8a4:     	add	x9, x26, #0x3c0
10001f8a8:     	ld2.8h	{ v4, v5 }, [x9]
10001f8ac:     	add	x9, x26, #0x3e0
10001f8b0:     	ld2.8h	{ v6, v7 }, [x9]
10001f8b4:     	ushr.8h	v16, v0, #0x8
10001f8b8:     	ushr.8h	v17, v2, #0x8
10001f8bc:     	shl.8h	v18, v1, #0x4
10001f8c0:     	shl.8h	v19, v3, #0x4
10001f8c4:     	orr.16b	v17, v19, v17
10001f8c8:     	orr.16b	v16, v18, v16
10001f8cc:     	shrn.8b	v20, v1, #0x4
10001f8d0:     	shrn2.16b	v20, v3, #0x4
10001f8d4:     	uzp1.16b	v19, v16, v17
10001f8d8:     	uzp1.16b	v18, v0, v2
10001f8dc:     	ushr.8h	v0, v4, #0x8
10001f8e0:     	ushr.8h	v1, v6, #0x8
10001f8e4:     	shl.8h	v2, v5, #0x4
10001f8e8:     	shl.8h	v3, v7, #0x4
10001f8ec:     	orr.16b	v1, v3, v1
10001f8f0:     	orr.16b	v0, v2, v0
10001f8f4:     	shrn.8b	v23, v5, #0x4
10001f8f8:     	shrn2.16b	v23, v7, #0x4
10001f8fc:     	uzp1.16b	v22, v0, v1
10001f900:     	uzp1.16b	v21, v4, v6
10001f904:     	movi.2d	v0, #0000000000000000
10001f908:     	str	q0, [x8]
10001f90c:     	str	q0, [sp, #0x630]
10001f910:     	str	q0, [sp, #0x620]
10001f914:     	str	q0, [sp, #0x610]
10001f918:     	str	q0, [sp, #0x600]
10001f91c:     	str	q0, [sp, #0x5f0]
10001f920:     	str	q0, [sp, #0x5e0]
10001f924:     	str	q0, [sp, #0x5d0]
10001f928:     	str	q0, [sp, #0x5c0]
10001f92c:     	str	q0, [sp, #0x5b0]
10001f930:     	str	q0, [sp, #0x5a0]
10001f934:     	str	q0, [sp, #0x590]
10001f938:     	str	q0, [sp, #0x580]
10001f93c:     	str	q0, [sp, #0x570]
10001f940:     	str	q0, [sp, #0x560]
10001f944:     	str	q0, [sp, #0x550]
10001f948:     	str	q0, [sp, #0x540]
10001f94c:     	str	q0, [sp, #0x530]
10001f950:     	str	q0, [sp, #0x520]
10001f954:     	str	q0, [sp, #0x510]
10001f958:     	str	q0, [sp, #0x500]
10001f95c:     	str	q0, [sp, #0x4f0]
10001f960:     	str	q0, [sp, #0x4e0]
10001f964:     	str	q0, [sp, #0x4d0]
10001f968:     	str	q0, [sp, #0x4c0]
10001f96c:     	str	q0, [sp, #0x4b0]
10001f970:     	str	q0, [sp, #0x4a0]
10001f974:     	str	q0, [sp, #0x490]
10001f978:     	str	q0, [sp, #0x480]
10001f97c:     	str	q0, [sp, #0x470]
10001f980:     	str	q0, [sp, #0x450]
10001f984:     	str	q0, [sp, #0x440]
10001f988:     	add	x8, x20, #0x2a0
10001f98c:     	add	x9, x20, #0x2d0
10001f990:     	st3.16b	{ v18, v19, v20 }, [x8]
10001f994:     	st3.16b	{ v21, v22, v23 }, [x9]
10001f998:     	add	x0, sp, #0x440
10001f99c:     	add	x1, x23, #0x20
10001f9a0:     	mov	w2, #0x20               ; =32
10001f9a4:     	mov	w3, #0x3                ; =3
10001f9a8:     	mov	w4, #0x3                ; =3
10001f9ac:     	bl	0x1000214c0 <pq_slipstream::mlkem::add_noise>
10001f9b0:     	mov	w8, #0x80               ; =128
10001f9b4:     	mov	w9, #0x4ebe             ; =20158
10001f9b8:     	mov	w10, #0xf2ff            ; =62207
10001f9bc:     	mvni.4h	v0, #0xd, lsl #8
10001f9c0:     	mvni.8h	v1, #0xd, lsl #8
10001f9c4:     	mov	w11, #0xd01             ; =3329
10001f9c8:     	mov	w12, #0x80              ; =128
10001f9cc:     	b	0x10001f9dc <pq_slipstream::mlkem::keygen+0x9a4>
10001f9d0:     	cmp	x12, #0x3
10001f9d4:     	lsr	x12, x12, #1
10001f9d8:     	b.ls	0x10001fb44 <pq_slipstream::mlkem::keygen+0xb0c>
10001f9dc:     	lsl	x13, x12, #1
10001f9e0:     	neg	w14, w13
10001f9e4:     	and	x14, x14, #0x100
10001f9e8:     	cmp	x13, x14
10001f9ec:     	b.hi	0x10001f9d0 <pq_slipstream::mlkem::keygen+0x998>
10001f9f0:     	cmp	x25, #0x80
10001f9f4:     	csel	x0, x25, x8, hi
10001f9f8:     	and	x15, x12, #0xf8
10001f9fc:     	and	x16, x13, #0xfffffffffffffff0
10001fa00:     	add	x17, sp, #0x440
10001fa04:     	add	x1, x17, x13
10001fa08:     	lsl	x2, x12, #2
10001fa0c:     	b	0x10001fa28 <pq_slipstream::mlkem::keygen+0x9f0>
10001fa10:     	add	x25, x25, #0x1
10001fa14:     	add	x1, x1, x2
10001fa18:     	add	x17, x17, x2
10001fa1c:     	sub	x14, x14, x13
10001fa20:     	cmp	x13, x14
10001fa24:     	b.hi	0x10001f9d0 <pq_slipstream::mlkem::keygen+0x998>
10001fa28:     	cmp	x25, x0
10001fa2c:     	b.eq	0x10001fe94 <pq_slipstream::mlkem::keygen+0xe5c>
10001fa30:     	ldrh	w3, [x24, x25, lsl #1]
10001fa34:     	cmp	x12, #0x8
10001fa38:     	b.hs	0x10001fa44 <pq_slipstream::mlkem::keygen+0xa0c>
10001fa3c:     	mov	x4, #0x0                ; =0
10001fa40:     	b	0x10001fae4 <pq_slipstream::mlkem::keygen+0xaac>
10001fa44:     	mov	x4, #0x0                ; =0
10001fa48:     	ldr	q2, [x1, x4]
10001fa4c:     	dup.8h	v3, w3
10001fa50:     	umull.4s	v4, v3, v2
10001fa54:     	umull2.4s	v5, v3, v2
10001fa58:     	ushr.4s	v5, v5, #0x8
10001fa5c:     	ushr.4s	v4, v4, #0x8
10001fa60:     	dup.4s	v6, w9
10001fa64:     	mul.4s	v4, v4, v6
10001fa68:     	mul.4s	v5, v5, v6
10001fa6c:     	ushr.4s	v5, v5, #0x12
10001fa70:     	xtn.4h	v5, v5
10001fa74:     	ushr.4s	v4, v4, #0x12
10001fa78:     	xtn.4h	v4, v4
10001fa7c:     	umull.4s	v4, v4, v0
10001fa80:     	umull.4s	v5, v5, v0
10001fa84:     	umlal2.4s	v5, v3, v2
10001fa88:     	umlal.4s	v4, v3, v2
10001fa8c:     	uzp1.8h	v2, v4, v5
10001fa90:     	add.8h	v3, v2, v1
10001fa94:     	cmlt.8h	v4, v3, #0
10001fa98:     	bif.16b	v2, v3, v4
10001fa9c:     	ldr	q3, [x17, x4]
10001faa0:     	dup.8h	v4, w11
10001faa4:     	sub.8h	v5, v3, v2
10001faa8:     	cmlt.8h	v6, v5, #0
10001faac:     	and.16b	v4, v6, v4
10001fab0:     	add.8h	v4, v5, v4
10001fab4:     	str	q4, [x1, x4]
10001fab8:     	add.8h	v2, v2, v3
10001fabc:     	add.8h	v3, v2, v1
10001fac0:     	cmlt.8h	v4, v3, #0
10001fac4:     	bif.16b	v2, v3, v4
10001fac8:     	str	q2, [x17, x4]
10001facc:     	add	x4, x4, #0x10
10001fad0:     	cmp	x16, x4
10001fad4:     	b.ne	0x10001fa48 <pq_slipstream::mlkem::keygen+0xa10>
10001fad8:     	and	x4, x12, #0xf8
10001fadc:     	cmp	x12, x15
10001fae0:     	b.eq	0x10001fa10 <pq_slipstream::mlkem::keygen+0x9d8>
10001fae4:     	ldrh	w5, [x1, x4, lsl #1]
10001fae8:     	mul	w5, w5, w3
10001faec:     	lsr	w6, w5, #8
10001faf0:     	mul	w6, w6, w9
10001faf4:     	lsr	w6, w6, #18
10001faf8:     	madd	w5, w6, w10, w5
10001fafc:     	sub	w6, w5, #0xd01
10001fb00:     	tst	w6, #0x8000
10001fb04:     	csel	w5, w5, w6, ne
10001fb08:     	ldrh	w6, [x17, x4, lsl #1]
10001fb0c:     	sub	w7, w6, w5
10001fb10:     	add	w23, w7, #0xd01
10001fb14:     	tst	w7, #0x8000
10001fb18:     	csel	w7, w23, w7, ne
10001fb1c:     	strh	w7, [x1, x4, lsl #1]
10001fb20:     	add	w5, w5, w6
10001fb24:     	sub	w6, w5, #0xd01
10001fb28:     	tst	w6, #0x8000
10001fb2c:     	csel	w5, w5, w6, ne
10001fb30:     	strh	w5, [x17, x4, lsl #1]
10001fb34:     	add	x4, x4, #0x1
10001fb38:     	cmp	x12, x4
10001fb3c:     	b.ne	0x10001fae4 <pq_slipstream::mlkem::keygen+0xaac>
10001fb40:     	b	0x10001fa10 <pq_slipstream::mlkem::keygen+0x9d8>
10001fb44:     	add	x25, sp, #0x440
10001fb48:     	add	x24, sp, #0x40
10001fb4c:     	mov	x23, sp
10001fb50:     	add	x0, sp, #0x440
10001fb54:     	add	x1, sp, #0x40
10001fb58:     	mov	x2, sp
10001fb5c:     	mov	w3, #0x20               ; =32
10001fb60:     	mov	w4, #0x0                ; =0
10001fb64:     	mov	w5, #0x1                ; =1
10001fb68:     	bl	0x10001d890 <pq_slipstream::mlkem::accum_matrix>
10001fb6c:     	add	x0, sp, #0x440
10001fb70:     	mov	x2, sp
10001fb74:     	mov	x1, x19
10001fb78:     	mov	w3, #0x20               ; =32
10001fb7c:     	mov	w4, #0x1                ; =1
10001fb80:     	mov	w5, #0x1                ; =1
10001fb84:     	bl	0x10001d890 <pq_slipstream::mlkem::accum_matrix>
10001fb88:     	add	x8, sp, #0x440
10001fb8c:     	ld2.8h	{ v0, v1 }, [x8], #32
10001fb90:     	ld2.8h	{ v2, v3 }, [x8]
10001fb94:     	ushr.8h	v4, v2, #0x8
10001fb98:     	ushr.8h	v5, v0, #0x8
10001fb9c:     	shl.8h	v6, v3, #0x4
10001fba0:     	add	x8, x22, #0x180
10001fba4:     	shl.8h	v7, v1, #0x4
10001fba8:     	orr.16b	v5, v7, v5
10001fbac:     	orr.16b	v4, v6, v4
10001fbb0:     	shrn.8b	v18, v1, #0x4
10001fbb4:     	shrn2.16b	v18, v3, #0x4
10001fbb8:     	uzp1.16b	v17, v5, v4
10001fbbc:     	uzp1.16b	v16, v0, v2
10001fbc0:     	st3.16b	{ v16, v17, v18 }, [x8]
10001fbc4:     	add	x8, x25, #0x40
10001fbc8:     	ld2.8h	{ v0, v1 }, [x8]
10001fbcc:     	add	x8, x25, #0x60
10001fbd0:     	ld2.8h	{ v2, v3 }, [x8]
10001fbd4:     	add	x8, x22, #0x1b0
10001fbd8:     	ushr.8h	v4, v0, #0x8
10001fbdc:     	ushr.8h	v5, v2, #0x8
10001fbe0:     	shl.8h	v6, v1, #0x4
10001fbe4:     	shl.8h	v7, v3, #0x4
10001fbe8:     	orr.16b	v5, v7, v5
10001fbec:     	orr.16b	v4, v6, v4
10001fbf0:     	shrn.8b	v18, v1, #0x4
10001fbf4:     	shrn2.16b	v18, v3, #0x4
10001fbf8:     	uzp1.16b	v17, v4, v5
10001fbfc:     	uzp1.16b	v16, v0, v2
10001fc00:     	st3.16b	{ v16, v17, v18 }, [x8]
10001fc04:     	add	x8, x25, #0x80
10001fc08:     	ld2.8h	{ v0, v1 }, [x8]
10001fc0c:     	add	x8, x25, #0xa0
10001fc10:     	ld2.8h	{ v2, v3 }, [x8]
10001fc14:     	add	x8, x22, #0x1e0
10001fc18:     	ushr.8h	v4, v0, #0x8
10001fc1c:     	ushr.8h	v5, v2, #0x8
10001fc20:     	shl.8h	v6, v1, #0x4
10001fc24:     	shl.8h	v7, v3, #0x4
10001fc28:     	orr.16b	v5, v7, v5
10001fc2c:     	orr.16b	v4, v6, v4
10001fc30:     	shrn.8b	v18, v1, #0x4
10001fc34:     	shrn2.16b	v18, v3, #0x4
10001fc38:     	uzp1.16b	v17, v4, v5
10001fc3c:     	uzp1.16b	v16, v0, v2
10001fc40:     	st3.16b	{ v16, v17, v18 }, [x8]
10001fc44:     	add	x8, x25, #0xc0
10001fc48:     	ld2.8h	{ v0, v1 }, [x8]
10001fc4c:     	add	x8, x25, #0xe0
10001fc50:     	ld2.8h	{ v2, v3 }, [x8]
10001fc54:     	add	x8, x22, #0x210
10001fc58:     	ushr.8h	v4, v0, #0x8
10001fc5c:     	ushr.8h	v5, v2, #0x8
10001fc60:     	shl.8h	v6, v1, #0x4
10001fc64:     	shl.8h	v7, v3, #0x4
10001fc68:     	orr.16b	v5, v7, v5
10001fc6c:     	orr.16b	v4, v6, v4
10001fc70:     	shrn.8b	v18, v1, #0x4
10001fc74:     	shrn2.16b	v18, v3, #0x4
10001fc78:     	uzp1.16b	v17, v4, v5
10001fc7c:     	uzp1.16b	v16, v0, v2
10001fc80:     	st3.16b	{ v16, v17, v18 }, [x8]
10001fc84:     	add	x8, x25, #0x100
10001fc88:     	ld2.8h	{ v0, v1 }, [x8]
10001fc8c:     	add	x8, x25, #0x120
10001fc90:     	ld2.8h	{ v2, v3 }, [x8]
10001fc94:     	add	x8, x22, #0x240
10001fc98:     	ushr.8h	v4, v0, #0x8
10001fc9c:     	ushr.8h	v5, v2, #0x8
10001fca0:     	shl.8h	v6, v1, #0x4
10001fca4:     	shl.8h	v7, v3, #0x4
10001fca8:     	orr.16b	v5, v7, v5
10001fcac:     	orr.16b	v4, v6, v4
10001fcb0:     	shrn.8b	v18, v1, #0x4
10001fcb4:     	shrn2.16b	v18, v3, #0x4
10001fcb8:     	uzp1.16b	v17, v4, v5
10001fcbc:     	uzp1.16b	v16, v0, v2
10001fcc0:     	st3.16b	{ v16, v17, v18 }, [x8]
10001fcc4:     	add	x8, x25, #0x140
10001fcc8:     	ld2.8h	{ v0, v1 }, [x8]
10001fccc:     	add	x8, x25, #0x160
10001fcd0:     	ld2.8h	{ v2, v3 }, [x8]
10001fcd4:     	ushr.8h	v4, v0, #0x8
10001fcd8:     	ushr.8h	v5, v2, #0x8
10001fcdc:     	shl.8h	v6, v1, #0x4
10001fce0:     	shl.8h	v7, v3, #0x4
10001fce4:     	orr.16b	v5, v7, v5
10001fce8:     	orr.16b	v4, v6, v4
10001fcec:     	shrn.8b	v18, v1, #0x4
10001fcf0:     	shrn2.16b	v18, v3, #0x4
10001fcf4:     	uzp1.16b	v17, v4, v5
10001fcf8:     	uzp1.16b	v16, v0, v2
10001fcfc:     	add	x8, x25, #0x180
10001fd00:     	ld2.8h	{ v0, v1 }, [x8]
10001fd04:     	add	x8, x25, #0x1a0
10001fd08:     	ld2.8h	{ v2, v3 }, [x8]
10001fd0c:     	ushr.8h	v4, v0, #0x8
10001fd10:     	ushr.8h	v5, v2, #0x8
10001fd14:     	shl.8h	v6, v1, #0x4
10001fd18:     	shl.8h	v7, v3, #0x4
10001fd1c:     	orr.16b	v5, v7, v5
10001fd20:     	orr.16b	v4, v6, v4
10001fd24:     	shrn.8b	v21, v1, #0x4
10001fd28:     	add	x8, x25, #0x1c0
10001fd2c:     	shrn2.16b	v21, v3, #0x4
10001fd30:     	ld2.8h	{ v6, v7 }, [x8]
10001fd34:     	add	x8, x25, #0x1e0
10001fd38:     	uzp1.16b	v20, v4, v5
10001fd3c:     	ld2.8h	{ v4, v5 }, [x8]
10001fd40:     	uzp1.16b	v19, v0, v2
10001fd44:     	ushr.8h	v0, v6, #0x8
10001fd48:     	ushr.8h	v1, v4, #0x8
10001fd4c:     	shl.8h	v2, v7, #0x4
10001fd50:     	shl.8h	v3, v5, #0x4
10001fd54:     	orr.16b	v1, v3, v1
10001fd58:     	orr.16b	v0, v2, v0
10001fd5c:     	shrn.8b	v24, v7, #0x4
10001fd60:     	shrn2.16b	v24, v5, #0x4
10001fd64:     	uzp1.16b	v23, v0, v1
10001fd68:     	uzp1.16b	v22, v6, v4
10001fd6c:     	add	x8, x22, #0x270
10001fd70:     	st3.16b	{ v16, v17, v18 }, [x8]
10001fd74:     	ldp	q0, q1, [sp]
10001fd78:     	stp	q0, q1, [x22, #0x300]
10001fd7c:     	add	x8, x22, #0x2a0
10001fd80:     	add	x9, x22, #0x2d0
10001fd84:     	st3.16b	{ v19, v20, v21 }, [x8]
10001fd88:     	st3.16b	{ v22, v23, v24 }, [x9]
10001fd8c:     	add	x0, x20, #0x300
10001fd90:     	mov	x1, x22
10001fd94:     	mov	w2, #0x320              ; =800
10001fd98:     	bl	0x10005dce0 <dyld_stub_binder+0x10005dce0>
10001fd9c:     	add	x0, sp, #0x440
10001fda0:     	mov	x1, x22
10001fda4:     	bl	0x1000243a4 <pq_slipstream::mlkem::keccak::h>
10001fda8:     	ldr	q0, [sp, #0x440]
10001fdac:     	ldr	q1, [sp, #0x450]
10001fdb0:     	str	q0, [x20, #0x620]
10001fdb4:     	str	q1, [x20, #0x630]
10001fdb8:     	ldp	q0, q1, [x21]
10001fdbc:     	str	q0, [x20, #0x640]
10001fdc0:     	str	q1, [x20, #0x650]
10001fdc4:     	movi.2d	v0, #0000000000000000
10001fdc8:     	stp	q0, q0, [sp, #0x40]
10001fdcc:     	stp	q0, q0, [sp, #0x60]
10001fdd0:     	stp	q0, q0, [sp, #0x80]
10001fdd4:     	stp	q0, q0, [sp, #0xa0]
10001fdd8:     	stp	q0, q0, [sp, #0xc0]
10001fddc:     	stp	q0, q0, [sp, #0xe0]
10001fde0:     	stp	q0, q0, [sp, #0x100]
10001fde4:     	stp	q0, q0, [sp, #0x120]
10001fde8:     	stp	q0, q0, [sp, #0x140]
10001fdec:     	stp	q0, q0, [sp, #0x160]
10001fdf0:     	stp	q0, q0, [sp, #0x180]
10001fdf4:     	stp	q0, q0, [sp, #0x1a0]
10001fdf8:     	stp	q0, q0, [sp, #0x1c0]
10001fdfc:     	stp	q0, q0, [sp, #0x1e0]
10001fe00:     	stp	q0, q0, [sp, #0x200]
10001fe04:     	stp	q0, q0, [sp, #0x220]
10001fe08:     	mov	w8, #0x100              ; =256
10001fe0c:     	str	x24, [sp, #0x440]
10001fe10:     	str	x8, [sp, #0x448]
10001fe14:     	add	x9, sp, #0x440
10001fe18:     	stp	q0, q0, [x19, #0x1e0]
10001fe1c:     	stp	q0, q0, [x19, #0x1c0]
10001fe20:     	stp	q0, q0, [x19, #0x1a0]
10001fe24:     	stp	q0, q0, [x19, #0x180]
10001fe28:     	stp	q0, q0, [x19, #0x160]
10001fe2c:     	stp	q0, q0, [x19, #0x140]
10001fe30:     	stp	q0, q0, [x19, #0x120]
10001fe34:     	stp	q0, q0, [x19, #0x100]
10001fe38:     	stp	q0, q0, [x19, #0xe0]
10001fe3c:     	stp	q0, q0, [x19, #0xc0]
10001fe40:     	stp	q0, q0, [x19, #0xa0]
10001fe44:     	stp	q0, q0, [x19, #0x80]
10001fe48:     	stp	q0, q0, [x19, #0x60]
10001fe4c:     	stp	q0, q0, [x19, #0x40]
10001fe50:     	stp	q0, q0, [x19, #0x20]
10001fe54:     	stp	q0, q0, [x19]
10001fe58:     	str	x19, [sp, #0x440]
10001fe5c:     	str	x8, [sp, #0x448]
10001fe60:     	stp	q0, q0, [sp]
10001fe64:     	stp	q0, q0, [sp, #0x20]
10001fe68:     	mov	w8, #0x40               ; =64
10001fe6c:     	add	x9, sp, #0x40
10001fe70:     	stp	x23, x8, [sp, #0x40]
10001fe74:     	add	sp, sp, #0x640
10001fe78:     	ldp	x29, x30, [sp, #0x50]
10001fe7c:     	ldp	x20, x19, [sp, #0x40]
10001fe80:     	ldp	x22, x21, [sp, #0x30]
10001fe84:     	ldp	x24, x23, [sp, #0x20]
10001fe88:     	ldp	x26, x25, [sp, #0x10]
10001fe8c:     	ldp	x28, x27, [sp], #0x60
10001fe90:     	ret
10001fe94:     	adrp	x2, 0x100071000 <dyld_stub_binder+0x100071000>
10001fe98:     	add	x2, x2, #0x0
10001fe9c:     	mov	w1, #0x80               ; =128
10001fea0:     	bl	0x10005d868 <core::panicking::panic_bounds_check>


00000001000207c0 <pq_slipstream::mlkem::encrypt>:
1000207c0:     	stp	x28, x27, [sp, #-0x60]!
1000207c4:     	stp	x26, x25, [sp, #0x10]
1000207c8:     	stp	x24, x23, [sp, #0x20]
1000207cc:     	stp	x22, x21, [sp, #0x30]
1000207d0:     	stp	x20, x19, [sp, #0x40]
1000207d4:     	stp	x29, x30, [sp, #0x50]
1000207d8:     	add	x29, sp, #0x50
1000207dc:     	sub	sp, sp, #0x610
1000207e0:     	str	xzr, [sp]
1000207e4:     	mov	x19, x4
1000207e8:     	mov	x20, x3
1000207ec:     	mov	x22, x2
1000207f0:     	mov	x21, x1
1000207f4:     	mov	x23, x0
1000207f8:     	mov	x25, sp
1000207fc:     	add	x24, x25, #0x200
100020800:     	mov	x0, sp
100020804:     	mov	w1, #0x400              ; =1024
100020808:     	bl	0x10005dbfc <dyld_stub_binder+0x10005dbfc>
10002080c:     	mov	x0, sp
100020810:     	mov	x1, x22
100020814:     	mov	w2, #0x20               ; =32
100020818:     	bl	0x10001e968 <pq_slipstream::mlkem::sample_ntt_vector>
10002081c:     	movi.2d	v0, #0000000000000000
100020820:     	str	q0, [sp, #0x5f0]
100020824:     	str	q0, [sp, #0x5e0]
100020828:     	str	q0, [sp, #0x5d0]
10002082c:     	str	q0, [sp, #0x5c0]
100020830:     	str	q0, [sp, #0x5b0]
100020834:     	str	q0, [sp, #0x5a0]
100020838:     	str	q0, [sp, #0x590]
10002083c:     	str	q0, [sp, #0x580]
100020840:     	str	q0, [sp, #0x570]
100020844:     	str	q0, [sp, #0x560]
100020848:     	str	q0, [sp, #0x550]
10002084c:     	str	q0, [sp, #0x540]
100020850:     	str	q0, [sp, #0x530]
100020854:     	str	q0, [sp, #0x520]
100020858:     	str	q0, [sp, #0x510]
10002085c:     	str	q0, [sp, #0x500]
100020860:     	str	q0, [sp, #0x4f0]
100020864:     	str	q0, [sp, #0x4e0]
100020868:     	str	q0, [sp, #0x4d0]
10002086c:     	str	q0, [sp, #0x4c0]
100020870:     	str	q0, [sp, #0x4b0]
100020874:     	str	q0, [sp, #0x4a0]
100020878:     	str	q0, [sp, #0x490]
10002087c:     	str	q0, [sp, #0x480]
100020880:     	str	q0, [sp, #0x470]
100020884:     	str	q0, [sp, #0x460]
100020888:     	str	q0, [sp, #0x450]
10002088c:     	str	q0, [sp, #0x440]
100020890:     	str	q0, [sp, #0x430]
100020894:     	str	q0, [sp, #0x420]
100020898:     	str	q0, [sp, #0x410]
10002089c:     	str	q0, [sp, #0x400]
1000208a0:     	add	x26, sp, #0x400
1000208a4:     	add	x0, sp, #0x400
1000208a8:     	mov	x1, sp
1000208ac:     	add	x2, x23, #0x300
1000208b0:     	mov	w4, #0x0                ; =0
1000208b4:     	mov	w5, #0x0                ; =0
1000208b8:     	mov	w3, #0x20               ; =32
1000208bc:     	bl	0x10001d890 <pq_slipstream::mlkem::accum_matrix>
1000208c0:     	add	x0, sp, #0x400
1000208c4:     	add	x1, x25, #0x200
1000208c8:     	add	x2, x23, #0x300
1000208cc:     	mov	w3, #0x20               ; =32
1000208d0:     	mov	w4, #0x0                ; =0
1000208d4:     	mov	w5, #0x1                ; =1
1000208d8:     	bl	0x10001d890 <pq_slipstream::mlkem::accum_matrix>
1000208dc:     	add	x0, sp, #0x400
1000208e0:     	bl	0x10001afd8 <pq_slipstream::mlkem::inverse_ntt>
1000208e4:     	add	x0, sp, #0x400
1000208e8:     	mov	x1, x22
1000208ec:     	mov	w2, #0x20               ; =32
1000208f0:     	mov	w3, #0x2                ; =2
1000208f4:     	mov	w4, #0x2                ; =2
1000208f8:     	bl	0x1000214c0 <pq_slipstream::mlkem::add_noise>
1000208fc:     	add	x3, sp, #0x400
100020900:     	mov	x0, x20
100020904:     	mov	x1, x19
100020908:     	mov	x2, #0x0                ; =0
10002090c:     	mov	w4, #0xa                ; =10
100020910:     	bl	0x100016448 <<pq_slipstream::mlkem::CipherSink>::encode>
100020914:     	movi.2d	v0, #0000000000000000
100020918:     	str	q0, [sp, #0x5f0]
10002091c:     	str	q0, [sp, #0x5e0]
100020920:     	str	q0, [sp, #0x5d0]
100020924:     	str	q0, [sp, #0x5c0]
100020928:     	str	q0, [sp, #0x5b0]
10002092c:     	str	q0, [sp, #0x5a0]
100020930:     	str	q0, [sp, #0x590]
100020934:     	str	q0, [sp, #0x580]
100020938:     	str	q0, [sp, #0x570]
10002093c:     	str	q0, [sp, #0x560]
100020940:     	str	q0, [sp, #0x550]
100020944:     	str	q0, [sp, #0x540]
100020948:     	str	q0, [sp, #0x530]
10002094c:     	str	q0, [sp, #0x520]
100020950:     	str	q0, [sp, #0x510]
100020954:     	str	q0, [sp, #0x500]
100020958:     	str	q0, [sp, #0x4f0]
10002095c:     	str	q0, [sp, #0x4e0]
100020960:     	str	q0, [sp, #0x4d0]
100020964:     	str	q0, [sp, #0x4c0]
100020968:     	str	q0, [sp, #0x4b0]
10002096c:     	str	q0, [sp, #0x4a0]
100020970:     	str	q0, [sp, #0x490]
100020974:     	str	q0, [sp, #0x480]
100020978:     	str	q0, [sp, #0x470]
10002097c:     	str	q0, [sp, #0x460]
100020980:     	str	q0, [sp, #0x450]
100020984:     	str	q0, [sp, #0x440]
100020988:     	str	q0, [sp, #0x430]
10002098c:     	str	q0, [sp, #0x420]
100020990:     	str	q0, [sp, #0x410]
100020994:     	str	q0, [sp, #0x400]
100020998:     	add	x0, sp, #0x400
10002099c:     	mov	x1, sp
1000209a0:     	add	x2, x23, #0x300
1000209a4:     	mov	w3, #0x20               ; =32
1000209a8:     	mov	w5, #0x0                ; =0
1000209ac:     	mov	w4, #0x1                ; =1
1000209b0:     	bl	0x10001d890 <pq_slipstream::mlkem::accum_matrix>
1000209b4:     	add	x0, sp, #0x400
1000209b8:     	add	x1, x25, #0x200
1000209bc:     	add	x2, x23, #0x300
1000209c0:     	mov	w3, #0x20               ; =32
1000209c4:     	mov	w4, #0x1                ; =1
1000209c8:     	mov	w5, #0x1                ; =1
1000209cc:     	bl	0x10001d890 <pq_slipstream::mlkem::accum_matrix>
1000209d0:     	add	x0, sp, #0x400
1000209d4:     	bl	0x10001afd8 <pq_slipstream::mlkem::inverse_ntt>
1000209d8:     	add	x0, sp, #0x400
1000209dc:     	mov	x1, x22
1000209e0:     	mov	w2, #0x20               ; =32
1000209e4:     	mov	w3, #0x3                ; =3
1000209e8:     	mov	w4, #0x2                ; =2
1000209ec:     	bl	0x1000214c0 <pq_slipstream::mlkem::add_noise>
1000209f0:     	add	x3, sp, #0x400
1000209f4:     	mov	x0, x20
1000209f8:     	mov	x1, x19
1000209fc:     	mov	w2, #0x140              ; =320
100020a00:     	mov	w4, #0xa                ; =10
100020a04:     	bl	0x100016448 <<pq_slipstream::mlkem::CipherSink>::encode>
100020a08:     	mov	x8, #0x0                ; =0
100020a0c:     	movi.2d	v0, #0000000000000000
100020a10:     	str	q0, [sp, #0x5f0]
100020a14:     	str	q0, [sp, #0x5e0]
100020a18:     	str	q0, [sp, #0x5d0]
100020a1c:     	str	q0, [sp, #0x5c0]
100020a20:     	str	q0, [sp, #0x5b0]
100020a24:     	str	q0, [sp, #0x5a0]
100020a28:     	str	q0, [sp, #0x590]
100020a2c:     	str	q0, [sp, #0x580]
100020a30:     	str	q0, [sp, #0x570]
100020a34:     	str	q0, [sp, #0x560]
100020a38:     	str	q0, [sp, #0x550]
100020a3c:     	str	q0, [sp, #0x540]
100020a40:     	str	q0, [sp, #0x530]
100020a44:     	str	q0, [sp, #0x520]
100020a48:     	str	q0, [sp, #0x510]
100020a4c:     	str	q0, [sp, #0x500]
100020a50:     	str	q0, [sp, #0x4f0]
100020a54:     	str	q0, [sp, #0x4e0]
100020a58:     	str	q0, [sp, #0x4d0]
100020a5c:     	str	q0, [sp, #0x4c0]
100020a60:     	str	q0, [sp, #0x4b0]
100020a64:     	str	q0, [sp, #0x4a0]
100020a68:     	str	q0, [sp, #0x490]
100020a6c:     	str	q0, [sp, #0x480]
100020a70:     	str	q0, [sp, #0x470]
100020a74:     	str	q0, [sp, #0x460]
100020a78:     	str	q0, [sp, #0x450]
100020a7c:     	str	q0, [sp, #0x440]
100020a80:     	str	q0, [sp, #0x430]
100020a84:     	str	q0, [sp, #0x420]
100020a88:     	movi.2d	v2, #0000000000000000
100020a8c:     	adrp	x9, 0x10005f000 <dyld_stub_binder+0x10005f000>
100020a90:     	add	x9, x9, #0x604
100020a94:     	mvni.8h	v0, #0xd, lsl #8
100020a98:     	movi.16b	v1, #0xf
100020a9c:     	mov	w10, #0x4ebe            ; =20158
100020aa0:     	str	q2, [sp, #0x410]
100020aa4:     	str	q2, [sp, #0x400]
100020aa8:     	mvni.4h	v2, #0xd, lsl #8
100020aac:     	dup.4s	v3, w10
100020ab0:     	mov	x10, x23
100020ab4:     	ld3.16b	{ v4, v5, v6 }, [x10], #48
100020ab8:     	ushll2.8h	v7, v6, #0x4
100020abc:     	ushll.8h	v16, v6, #0x4
100020ac0:     	ushr.16b	v17, v5, #0x4
100020ac4:     	ushll2.8h	v18, v17, #0x0
100020ac8:     	ushll.8h	v17, v17, #0x0
100020acc:     	orr.16b	v17, v16, v17
100020ad0:     	orr.16b	v7, v7, v18
100020ad4:     	add.8h	v16, v7, v0
100020ad8:     	and.16b	v18, v5, v1
100020adc:     	shll.8h	v19, v18, #8
100020ae0:     	shll2.8h	v18, v18, #8
100020ae4:     	ushll.8h	v20, v4, #0x0
100020ae8:     	add.8h	v21, v17, v0
100020aec:     	ushll2.8h	v4, v4, #0x0
100020af0:     	orr.16b	v22, v18, v4
100020af4:     	orr.16b	v19, v19, v20
100020af8:     	add.8h	v20, v19, v0
100020afc:     	add	x11, x25, x8
100020b00:     	umin.8h	v16, v7, v16
100020b04:     	ld2.8h	{ v4, v5 }, [x11], #32
100020b08:     	umin.8h	v6, v17, v21
100020b0c:     	add.8h	v21, v22, v0
100020b10:     	ld2.8h	{ v17, v18 }, [x11]
100020b14:     	umin.8h	v7, v19, v20
100020b18:     	umin.8h	v19, v22, v21
100020b1c:     	umull.4s	v20, v4, v7
100020b20:     	umull2.4s	v21, v4, v7
100020b24:     	umull.4s	v22, v17, v19
100020b28:     	umull2.4s	v23, v17, v19
100020b2c:     	ushr.4s	v23, v23, #0x8
100020b30:     	ushr.4s	v22, v22, #0x8
100020b34:     	ushr.4s	v21, v21, #0x8
100020b38:     	ushr.4s	v20, v20, #0x8
100020b3c:     	mul.4s	v20, v20, v3
100020b40:     	mul.4s	v21, v21, v3
100020b44:     	mul.4s	v22, v22, v3
100020b48:     	mul.4s	v23, v23, v3
100020b4c:     	ushr.4s	v23, v23, #0x12
100020b50:     	xtn.4h	v23, v23
100020b54:     	ushr.4s	v22, v22, #0x12
100020b58:     	ushr.4s	v21, v21, #0x12
100020b5c:     	xtn.4h	v22, v22
100020b60:     	xtn.4h	v21, v21
100020b64:     	ushr.4s	v20, v20, #0x12
100020b68:     	xtn.4h	v20, v20
100020b6c:     	umull.4s	v20, v20, v2
100020b70:     	umull.4s	v21, v21, v2
100020b74:     	umull.4s	v22, v22, v2
100020b78:     	umull.4s	v23, v23, v2
100020b7c:     	umlal2.4s	v23, v17, v19
100020b80:     	umlal.4s	v22, v17, v19
100020b84:     	umlal2.4s	v21, v4, v7
100020b88:     	umlal.4s	v20, v4, v7
100020b8c:     	uzp1.8h	v20, v20, v21
100020b90:     	umull.4s	v21, v18, v16
100020b94:     	umull2.4s	v24, v18, v16
100020b98:     	umull.4s	v25, v5, v6
100020b9c:     	umull2.4s	v26, v5, v6
100020ba0:     	ushr.4s	v26, v26, #0x8
100020ba4:     	add.8h	v27, v20, v0
100020ba8:     	ushr.4s	v25, v25, #0x8
100020bac:     	ushr.4s	v24, v24, #0x8
100020bb0:     	ushr.4s	v21, v21, #0x8
100020bb4:     	mul.4s	v21, v21, v3
100020bb8:     	mul.4s	v24, v24, v3
100020bbc:     	uzp1.8h	v22, v22, v23
100020bc0:     	mul.4s	v23, v25, v3
100020bc4:     	mul.4s	v25, v26, v3
100020bc8:     	ushr.4s	v25, v25, #0x12
100020bcc:     	xtn.4h	v25, v25
100020bd0:     	ushr.4s	v23, v23, #0x12
100020bd4:     	cmlt.8h	v26, v27, #0
100020bd8:     	xtn.4h	v23, v23
100020bdc:     	ushr.4s	v24, v24, #0x12
100020be0:     	xtn.4h	v24, v24
100020be4:     	ushr.4s	v21, v21, #0x12
100020be8:     	xtn.4h	v21, v21
100020bec:     	add.8h	v28, v22, v0
100020bf0:     	umull.4s	v21, v21, v2
100020bf4:     	umull.4s	v24, v24, v2
100020bf8:     	umull.4s	v23, v23, v2
100020bfc:     	umull.4s	v25, v25, v2
100020c00:     	umlal2.4s	v25, v5, v6
100020c04:     	cmlt.8h	v29, v28, #0
100020c08:     	umlal.4s	v23, v5, v6
100020c0c:     	umlal2.4s	v24, v18, v16
100020c10:     	umlal.4s	v21, v18, v16
100020c14:     	uzp1.8h	v21, v21, v24
100020c18:     	uzp1.8h	v23, v23, v25
100020c1c:     	mov.16b	v25, v26
100020c20:     	bsl.16b	v25, v20, v27
100020c24:     	add.8h	v20, v23, v0
100020c28:     	add.8h	v24, v21, v0
100020c2c:     	cmlt.8h	v26, v24, #0
100020c30:     	cmlt.8h	v27, v20, #0
100020c34:     	bit.16b	v20, v23, v27
100020c38:     	bif.16b	v22, v28, v29
100020c3c:     	bif.16b	v21, v24, v26
100020c40:     	ldp	q23, q24, [x9]
100020c44:     	umull.4s	v26, v20, v23
100020c48:     	umull2.4s	v27, v20, v23
100020c4c:     	umull.4s	v28, v21, v24
100020c50:     	umull2.4s	v29, v21, v24
100020c54:     	ushr.4s	v29, v29, #0x8
100020c58:     	ushr.4s	v27, v27, #0x8
100020c5c:     	ushr.4s	v26, v26, #0x8
100020c60:     	mul.4s	v26, v26, v3
100020c64:     	ushr.4s	v28, v28, #0x8
100020c68:     	mul.4s	v27, v27, v3
100020c6c:     	mul.4s	v28, v28, v3
100020c70:     	mul.4s	v29, v29, v3
100020c74:     	ushr.4s	v29, v29, #0x12
100020c78:     	ushr.4s	v28, v28, #0x12
100020c7c:     	xtn.4h	v29, v29
100020c80:     	ushr.4s	v27, v27, #0x12
100020c84:     	xtn.4h	v27, v27
100020c88:     	ushr.4s	v26, v26, #0x12
100020c8c:     	xtn.4h	v26, v26
100020c90:     	umull.4s	v26, v26, v2
100020c94:     	xtn.4h	v28, v28
100020c98:     	umull.4s	v27, v27, v2
100020c9c:     	umull.4s	v28, v28, v2
100020ca0:     	umull.4s	v29, v29, v2
100020ca4:     	umlal2.4s	v29, v21, v24
100020ca8:     	umlal2.4s	v27, v20, v23
100020cac:     	umlal.4s	v28, v21, v24
100020cb0:     	umlal.4s	v26, v20, v23
100020cb4:     	uzp1.8h	v26, v26, v27
100020cb8:     	uzp1.8h	v27, v28, v29
100020cbc:     	add.8h	v28, v26, v0
100020cc0:     	add	x11, x26, x8
100020cc4:     	cmlt.8h	v29, v28, #0
100020cc8:     	ld2.8h	{ v20, v21 }, [x11], #32
100020ccc:     	add.8h	v30, v27, v0
100020cd0:     	add	x12, x26, x8
100020cd4:     	ld2.8h	{ v23, v24 }, [x11]
100020cd8:     	bif.16b	v26, v28, v29
100020cdc:     	umull.4s	v28, v18, v19
100020ce0:     	umull2.4s	v29, v18, v19
100020ce4:     	ushr.4s	v29, v29, #0x8
100020ce8:     	ushr.4s	v28, v28, #0x8
100020cec:     	mul.4s	v28, v28, v3
100020cf0:     	cmlt.8h	v31, v30, #0
100020cf4:     	mul.4s	v29, v29, v3
100020cf8:     	ushr.4s	v29, v29, #0x12
100020cfc:     	xtn.4h	v29, v29
100020d00:     	ushr.4s	v28, v28, #0x12
100020d04:     	xtn.4h	v28, v28
100020d08:     	add.8h	v25, v26, v25
100020d0c:     	umull.4s	v26, v28, v2
100020d10:     	umull.4s	v28, v29, v2
100020d14:     	umlal2.4s	v28, v18, v19
100020d18:     	umlal.4s	v26, v18, v19
100020d1c:     	uzp1.8h	v19, v26, v28
100020d20:     	mov.16b	v26, v31
100020d24:     	bsl.16b	v26, v27, v30
100020d28:     	add.8h	v27, v19, v0
100020d2c:     	cmlt.8h	v28, v27, #0
100020d30:     	bif.16b	v19, v27, v28
100020d34:     	umull.4s	v27, v17, v16
100020d38:     	umull2.4s	v28, v17, v16
100020d3c:     	add.8h	v29, v25, v0
100020d40:     	ushr.4s	v28, v28, #0x8
100020d44:     	ushr.4s	v27, v27, #0x8
100020d48:     	mul.4s	v27, v27, v3
100020d4c:     	mul.4s	v28, v28, v3
100020d50:     	ushr.4s	v28, v28, #0x12
100020d54:     	add.8h	v22, v26, v22
100020d58:     	xtn.4h	v26, v28
100020d5c:     	ushr.4s	v27, v27, #0x12
100020d60:     	xtn.4h	v27, v27
100020d64:     	umull.4s	v27, v27, v2
100020d68:     	umull.4s	v26, v26, v2
100020d6c:     	cmlt.8h	v28, v29, #0
100020d70:     	umlal2.4s	v26, v17, v16
100020d74:     	umlal.4s	v27, v17, v16
100020d78:     	uzp1.8h	v16, v27, v26
100020d7c:     	add.8h	v17, v16, v0
100020d80:     	cmlt.8h	v18, v17, #0
100020d84:     	add.8h	v26, v22, v0
100020d88:     	bif.16b	v16, v17, v18
100020d8c:     	add.8h	v16, v16, v19
100020d90:     	add.8h	v17, v16, v0
100020d94:     	cmlt.8h	v18, v17, #0
100020d98:     	bif.16b	v16, v17, v18
100020d9c:     	cmlt.8h	v18, v26, #0
100020da0:     	add.8h	v16, v16, v24
100020da4:     	add.8h	v17, v16, v0
100020da8:     	umull.4s	v19, v5, v7
100020dac:     	umull2.4s	v27, v5, v7
100020db0:     	ushr.4s	v27, v27, #0x8
100020db4:     	bif.16b	v25, v29, v28
100020db8:     	ushr.4s	v19, v19, #0x8
100020dbc:     	mul.4s	v19, v19, v3
100020dc0:     	mul.4s	v27, v27, v3
100020dc4:     	ushr.4s	v27, v27, #0x12
100020dc8:     	xtn.4h	v27, v27
100020dcc:     	add.8h	v25, v25, v20
100020dd0:     	ushr.4s	v19, v19, #0x12
100020dd4:     	xtn.4h	v19, v19
100020dd8:     	umull.4s	v19, v19, v2
100020ddc:     	umull.4s	v27, v27, v2
100020de0:     	umlal2.4s	v27, v5, v7
100020de4:     	bsl.16b	v18, v22, v26
100020de8:     	umlal.4s	v19, v5, v7
100020dec:     	uzp1.8h	v7, v19, v27
100020df0:     	add.8h	v19, v7, v0
100020df4:     	cmlt.8h	v22, v19, #0
100020df8:     	bif.16b	v7, v19, v22
100020dfc:     	add.8h	v19, v25, v0
100020e00:     	umull.4s	v22, v4, v6
100020e04:     	umull2.4s	v26, v4, v6
100020e08:     	ushr.4s	v26, v26, #0x8
100020e0c:     	ushr.4s	v22, v22, #0x8
100020e10:     	mul.4s	v22, v22, v3
100020e14:     	add.8h	v18, v18, v23
100020e18:     	mul.4s	v23, v26, v3
100020e1c:     	ushr.4s	v23, v23, #0x12
100020e20:     	xtn.4h	v23, v23
100020e24:     	ushr.4s	v22, v22, #0x12
100020e28:     	xtn.4h	v22, v22
100020e2c:     	cmlt.8h	v24, v19, #0
100020e30:     	umull.4s	v22, v22, v2
100020e34:     	umull.4s	v23, v23, v2
100020e38:     	umlal2.4s	v23, v4, v6
100020e3c:     	umlal.4s	v22, v4, v6
100020e40:     	uzp1.8h	v4, v22, v23
100020e44:     	add.8h	v5, v18, v0
100020e48:     	add.8h	v6, v4, v0
100020e4c:     	cmlt.8h	v22, v6, #0
100020e50:     	bif.16b	v4, v6, v22
100020e54:     	add.8h	v4, v4, v7
100020e58:     	add.8h	v6, v4, v0
100020e5c:     	cmlt.8h	v7, v5, #0
100020e60:     	cmlt.8h	v22, v6, #0
100020e64:     	bif.16b	v4, v6, v22
100020e68:     	add.8h	v4, v4, v21
100020e6c:     	add.8h	v6, v4, v0
100020e70:     	cmlt.8h	v20, v6, #0
100020e74:     	mov.16b	v21, v24
100020e78:     	bsl.16b	v21, v25, v19
100020e7c:     	mov.16b	v22, v20
100020e80:     	bsl.16b	v22, v4, v6
100020e84:     	st2.8h	{ v21, v22 }, [x12]
100020e88:     	mov.16b	v4, v7
100020e8c:     	bsl.16b	v4, v18, v5
100020e90:     	cmlt.8h	v6, v17, #0
100020e94:     	mov.16b	v5, v6
100020e98:     	bsl.16b	v5, v16, v17
100020e9c:     	st2.8h	{ v4, v5 }, [x11]
100020ea0:     	add	x8, x8, #0x40
100020ea4:     	add	x9, x9, #0x20
100020ea8:     	cmp	x8, #0x200
100020eac:     	b.ne	0x100020ab4 <pq_slipstream::mlkem::encrypt+0x2f4>
100020eb0:     	mov	x8, #0x0                ; =0
100020eb4:     	add	x9, x23, #0x180
100020eb8:     	mvni.8h	v0, #0xd, lsl #8
100020ebc:     	movi.16b	v1, #0xf
100020ec0:     	mov	x10, sp
100020ec4:     	mov	w11, #0x4ebe            ; =20158
100020ec8:     	mvni.4h	v2, #0xd, lsl #8
100020ecc:     	add	x12, sp, #0x400
100020ed0:     	adrp	x13, 0x10005f000 <dyld_stub_binder+0x10005f000>
100020ed4:     	add	x13, x13, #0x604
100020ed8:     	ld3.16b	{ v3, v4, v5 }, [x9], #48
100020edc:     	ushll2.8h	v6, v5, #0x4
100020ee0:     	ushll.8h	v7, v5, #0x4
100020ee4:     	ushr.16b	v16, v4, #0x4
100020ee8:     	ushll2.8h	v17, v16, #0x0
100020eec:     	ushll.8h	v16, v16, #0x0
100020ef0:     	orr.16b	v7, v7, v16
100020ef4:     	orr.16b	v6, v6, v17
100020ef8:     	add.8h	v16, v6, v0
100020efc:     	add.8h	v17, v7, v0
100020f00:     	umin.8h	v16, v6, v16
100020f04:     	and.16b	v6, v4, v1
100020f08:     	shll.8h	v18, v6, #8
100020f0c:     	shll2.8h	v6, v6, #8
100020f10:     	ushll.8h	v19, v3, #0x0
100020f14:     	ushll2.8h	v4, v3, #0x0
100020f18:     	umin.8h	v3, v7, v17
100020f1c:     	orr.16b	v7, v6, v4
100020f20:     	orr.16b	v4, v18, v19
100020f24:     	add.8h	v5, v4, v0
100020f28:     	add.8h	v17, v7, v0
100020f2c:     	add	x14, x10, x8
100020f30:     	umin.8h	v6, v4, v5
100020f34:     	add	x15, x14, #0x200
100020f38:     	ld2.8h	{ v4, v5 }, [x15]
100020f3c:     	umin.8h	v19, v7, v17
100020f40:     	add	x14, x14, #0x220
100020f44:     	ld2.8h	{ v17, v18 }, [x14]
100020f48:     	umull.4s	v7, v4, v6
100020f4c:     	umull2.4s	v20, v4, v6
100020f50:     	umull.4s	v21, v17, v19
100020f54:     	umull2.4s	v22, v17, v19
100020f58:     	ushr.4s	v22, v22, #0x8
100020f5c:     	ushr.4s	v21, v21, #0x8
100020f60:     	ushr.4s	v20, v20, #0x8
100020f64:     	ushr.4s	v23, v7, #0x8
100020f68:     	dup.4s	v7, w11
100020f6c:     	mul.4s	v23, v23, v7
100020f70:     	mul.4s	v20, v20, v7
100020f74:     	mul.4s	v21, v21, v7
100020f78:     	mul.4s	v22, v22, v7
100020f7c:     	ushr.4s	v22, v22, #0x12
100020f80:     	xtn.4h	v22, v22
100020f84:     	ushr.4s	v21, v21, #0x12
100020f88:     	ushr.4s	v20, v20, #0x12
100020f8c:     	xtn.4h	v21, v21
100020f90:     	xtn.4h	v20, v20
100020f94:     	ushr.4s	v23, v23, #0x12
100020f98:     	xtn.4h	v23, v23
100020f9c:     	umull.4s	v23, v23, v2
100020fa0:     	umull.4s	v20, v20, v2
100020fa4:     	umull.4s	v21, v21, v2
100020fa8:     	umull.4s	v22, v22, v2
100020fac:     	umlal2.4s	v22, v17, v19
100020fb0:     	umlal.4s	v21, v17, v19
100020fb4:     	umlal2.4s	v20, v4, v6
100020fb8:     	umlal.4s	v23, v4, v6
100020fbc:     	uzp1.8h	v20, v23, v20
100020fc0:     	uzp1.8h	v21, v21, v22
100020fc4:     	umull.4s	v22, v18, v16
100020fc8:     	umull2.4s	v23, v18, v16
100020fcc:     	umull.4s	v24, v5, v3
100020fd0:     	umull2.4s	v25, v5, v3
100020fd4:     	add.8h	v26, v21, v0
100020fd8:     	ushr.4s	v25, v25, #0x8
100020fdc:     	ushr.4s	v24, v24, #0x8
100020fe0:     	ushr.4s	v23, v23, #0x8
100020fe4:     	ushr.4s	v22, v22, #0x8
100020fe8:     	mul.4s	v22, v22, v7
100020fec:     	add.8h	v27, v20, v0
100020ff0:     	mul.4s	v23, v23, v7
100020ff4:     	mul.4s	v24, v24, v7
100020ff8:     	mul.4s	v25, v25, v7
100020ffc:     	ushr.4s	v25, v25, #0x12
100021000:     	xtn.4h	v25, v25
100021004:     	cmlt.8h	v28, v27, #0
100021008:     	ushr.4s	v24, v24, #0x12
10002100c:     	xtn.4h	v24, v24
100021010:     	ushr.4s	v23, v23, #0x12
100021014:     	xtn.4h	v23, v23
100021018:     	ushr.4s	v22, v22, #0x12
10002101c:     	cmlt.8h	v29, v26, #0
100021020:     	xtn.4h	v22, v22
100021024:     	umull.4s	v30, v22, v2
100021028:     	umull.4s	v23, v23, v2
10002102c:     	umull.4s	v24, v24, v2
100021030:     	umull.4s	v25, v25, v2
100021034:     	mov.16b	v22, v29
100021038:     	bsl.16b	v22, v21, v26
10002103c:     	umlal2.4s	v25, v5, v3
100021040:     	umlal.4s	v24, v5, v3
100021044:     	umlal2.4s	v23, v18, v16
100021048:     	umlal.4s	v30, v18, v16
10002104c:     	uzp1.8h	v21, v30, v23
100021050:     	mov.16b	v23, v28
100021054:     	bsl.16b	v23, v20, v27
100021058:     	uzp1.8h	v20, v24, v25
10002105c:     	add.8h	v24, v20, v0
100021060:     	add.8h	v25, v21, v0
100021064:     	cmlt.8h	v26, v25, #0
100021068:     	cmlt.8h	v27, v24, #0
10002106c:     	bif.16b	v20, v24, v27
100021070:     	bif.16b	v21, v25, v26
100021074:     	ldp	q24, q25, [x13]
100021078:     	umull.4s	v26, v20, v24
10002107c:     	umull2.4s	v27, v20, v24
100021080:     	umull.4s	v28, v21, v25
100021084:     	umull2.4s	v29, v21, v25
100021088:     	ushr.4s	v29, v29, #0x8
10002108c:     	ushr.4s	v28, v28, #0x8
100021090:     	ushr.4s	v27, v27, #0x8
100021094:     	ushr.4s	v26, v26, #0x8
100021098:     	mul.4s	v26, v26, v7
10002109c:     	mul.4s	v27, v27, v7
1000210a0:     	mul.4s	v28, v28, v7
1000210a4:     	mul.4s	v29, v29, v7
1000210a8:     	ushr.4s	v29, v29, #0x12
1000210ac:     	ushr.4s	v28, v28, #0x12
1000210b0:     	xtn.4h	v29, v29
1000210b4:     	xtn.4h	v28, v28
1000210b8:     	ushr.4s	v27, v27, #0x12
1000210bc:     	xtn.4h	v27, v27
1000210c0:     	ushr.4s	v26, v26, #0x12
1000210c4:     	xtn.4h	v26, v26
1000210c8:     	umull.4s	v26, v26, v2
1000210cc:     	umull.4s	v27, v27, v2
1000210d0:     	umull.4s	v28, v28, v2
1000210d4:     	umull.4s	v29, v29, v2
1000210d8:     	umlal2.4s	v29, v21, v25
1000210dc:     	umlal.4s	v28, v21, v25
1000210e0:     	umlal2.4s	v27, v20, v24
1000210e4:     	umlal.4s	v26, v20, v24
1000210e8:     	uzp1.8h	v26, v26, v27
1000210ec:     	uzp1.8h	v27, v28, v29
1000210f0:     	add.8h	v28, v27, v0
1000210f4:     	add	x14, x12, x8
1000210f8:     	add.8h	v29, v26, v0
1000210fc:     	ld2.8h	{ v20, v21 }, [x14], #32
100021100:     	cmlt.8h	v30, v29, #0
100021104:     	cmlt.8h	v31, v28, #0
100021108:     	ld2.8h	{ v24, v25 }, [x14]
10002110c:     	bif.16b	v27, v28, v31
100021110:     	add	x15, x12, x8
100021114:     	umull.4s	v28, v18, v19
100021118:     	umull2.4s	v31, v18, v19
10002111c:     	ushr.4s	v31, v31, #0x8
100021120:     	ushr.4s	v28, v28, #0x8
100021124:     	bif.16b	v26, v29, v30
100021128:     	mul.4s	v28, v28, v7
10002112c:     	mul.4s	v29, v31, v7
100021130:     	ushr.4s	v29, v29, #0x12
100021134:     	xtn.4h	v29, v29
100021138:     	ushr.4s	v28, v28, #0x12
10002113c:     	add.8h	v23, v26, v23
100021140:     	xtn.4h	v26, v28
100021144:     	umull.4s	v26, v26, v2
100021148:     	umull.4s	v28, v29, v2
10002114c:     	umlal2.4s	v28, v18, v19
100021150:     	umlal.4s	v26, v18, v19
100021154:     	add.8h	v19, v27, v22
100021158:     	uzp1.8h	v22, v26, v28
10002115c:     	add.8h	v26, v22, v0
100021160:     	cmlt.8h	v27, v26, #0
100021164:     	bif.16b	v22, v26, v27
100021168:     	umull.4s	v26, v17, v16
10002116c:     	add.8h	v27, v19, v0
100021170:     	umull2.4s	v28, v17, v16
100021174:     	ushr.4s	v28, v28, #0x8
100021178:     	ushr.4s	v26, v26, #0x8
10002117c:     	mul.4s	v26, v26, v7
100021180:     	mul.4s	v28, v28, v7
100021184:     	add.8h	v29, v23, v0
100021188:     	ushr.4s	v28, v28, #0x12
10002118c:     	xtn.4h	v28, v28
100021190:     	ushr.4s	v26, v26, #0x12
100021194:     	xtn.4h	v26, v26
100021198:     	umull.4s	v26, v26, v2
10002119c:     	cmlt.8h	v30, v29, #0
1000211a0:     	umull.4s	v28, v28, v2
1000211a4:     	umlal2.4s	v28, v17, v16
1000211a8:     	umlal.4s	v26, v17, v16
1000211ac:     	uzp1.8h	v16, v26, v28
1000211b0:     	add.8h	v17, v16, v0
1000211b4:     	cmlt.8h	v18, v27, #0
1000211b8:     	cmlt.8h	v26, v17, #0
1000211bc:     	bif.16b	v16, v17, v26
1000211c0:     	add.8h	v16, v16, v22
1000211c4:     	add.8h	v17, v16, v0
1000211c8:     	cmlt.8h	v22, v17, #0
1000211cc:     	bsl.16b	v18, v19, v27
1000211d0:     	bif.16b	v16, v17, v22
1000211d4:     	add.8h	v16, v16, v25
1000211d8:     	add.8h	v17, v16, v0
1000211dc:     	umull.4s	v19, v5, v6
1000211e0:     	umull2.4s	v22, v5, v6
1000211e4:     	bif.16b	v23, v29, v30
1000211e8:     	ushr.4s	v22, v22, #0x8
1000211ec:     	ushr.4s	v19, v19, #0x8
1000211f0:     	mul.4s	v19, v19, v7
1000211f4:     	mul.4s	v22, v22, v7
1000211f8:     	ushr.4s	v22, v22, #0x12
1000211fc:     	add.8h	v23, v23, v20
100021200:     	xtn.4h	v22, v22
100021204:     	ushr.4s	v19, v19, #0x12
100021208:     	xtn.4h	v19, v19
10002120c:     	umull.4s	v19, v19, v2
100021210:     	umull.4s	v22, v22, v2
100021214:     	add.8h	v18, v18, v24
100021218:     	umlal2.4s	v22, v5, v6
10002121c:     	umlal.4s	v19, v5, v6
100021220:     	uzp1.8h	v6, v19, v22
100021224:     	add.8h	v19, v6, v0
100021228:     	cmlt.8h	v22, v19, #0
10002122c:     	add.8h	v24, v18, v0
100021230:     	bif.16b	v6, v19, v22
100021234:     	umull.4s	v19, v4, v3
100021238:     	umull2.4s	v22, v4, v3
10002123c:     	ushr.4s	v22, v22, #0x8
100021240:     	ushr.4s	v19, v19, #0x8
100021244:     	add.8h	v25, v23, v0
100021248:     	mul.4s	v19, v19, v7
10002124c:     	mul.4s	v7, v22, v7
100021250:     	ushr.4s	v7, v7, #0x12
100021254:     	xtn.4h	v7, v7
100021258:     	ushr.4s	v19, v19, #0x12
10002125c:     	cmlt.8h	v22, v25, #0
100021260:     	xtn.4h	v19, v19
100021264:     	umull.4s	v19, v19, v2
100021268:     	umull.4s	v7, v7, v2
10002126c:     	umlal2.4s	v7, v4, v3
100021270:     	umlal.4s	v19, v4, v3
100021274:     	cmlt.8h	v3, v24, #0
100021278:     	uzp1.8h	v4, v19, v7
10002127c:     	add.8h	v5, v4, v0
100021280:     	cmlt.8h	v7, v5, #0
100021284:     	bif.16b	v4, v5, v7
100021288:     	add.8h	v4, v4, v6
10002128c:     	mov.16b	v5, v3
100021290:     	bsl.16b	v5, v18, v24
100021294:     	add.8h	v3, v4, v0
100021298:     	cmlt.8h	v7, v3, #0
10002129c:     	bit.16b	v3, v4, v7
1000212a0:     	add.8h	v3, v3, v21
1000212a4:     	add.8h	v4, v3, v0
1000212a8:     	mov.16b	v18, v22
1000212ac:     	bsl.16b	v18, v23, v25
1000212b0:     	cmlt.8h	v7, v4, #0
1000212b4:     	mov.16b	v19, v7
1000212b8:     	bsl.16b	v19, v3, v4
1000212bc:     	st2.8h	{ v18, v19 }, [x15]
1000212c0:     	cmlt.8h	v3, v17, #0
1000212c4:     	mov.16b	v6, v3
1000212c8:     	bsl.16b	v6, v16, v17
1000212cc:     	st2.8h	{ v5, v6 }, [x14]
1000212d0:     	add	x8, x8, #0x40
1000212d4:     	add	x13, x13, #0x20
1000212d8:     	cmp	x8, #0x200
1000212dc:     	b.ne	0x100020ed8 <pq_slipstream::mlkem::encrypt+0x718>
1000212e0:     	add	x23, sp, #0x400
1000212e4:     	add	x0, sp, #0x400
1000212e8:     	bl	0x10001afd8 <pq_slipstream::mlkem::inverse_ntt>
1000212ec:     	add	x0, sp, #0x400
1000212f0:     	mov	x1, x22
1000212f4:     	mov	w2, #0x20               ; =32
1000212f8:     	mov	w3, #0x4                ; =4
1000212fc:     	mov	w4, #0x2                ; =2
100021300:     	bl	0x1000214c0 <pq_slipstream::mlkem::add_noise>
100021304:     	mov	x8, #0x0                ; =0
100021308:     	adrp	x9, 0x10005f000 <dyld_stub_binder+0x10005f000>
10002130c:     	ldr	d0, [x9, #0x440]
100021310:     	movi.8b	v1, #0x7
100021314:     	movi.8b	v2, #0x1
100021318:     	mov	w9, #0x681              ; =1665
10002131c:     	mvni.8h	v3, #0xd, lsl #8
100021320:     	movi.8b	v4, #0x8
100021324:     	ld1r.8b	{ v5 }, [x21], #1
100021328:     	and.8b	v6, v0, v1
10002132c:     	neg.8b	v6, v6
100021330:     	ushl.8b	v5, v5, v6
100021334:     	and.8b	v5, v5, v2
100021338:     	ldr	q6, [x23, x8]
10002133c:     	ushll.8h	v5, v5, #0x0
100021340:     	dup.8h	v7, w9
100021344:     	mla.8h	v6, v5, v7
100021348:     	add.8h	v5, v6, v3
10002134c:     	cmlt.8h	v7, v5, #0
100021350:     	bit.16b	v5, v6, v7
100021354:     	str	q5, [x23, x8]
100021358:     	add.8b	v0, v0, v4
10002135c:     	add	x8, x8, #0x10
100021360:     	cmp	x8, #0x200
100021364:     	b.ne	0x100021324 <pq_slipstream::mlkem::encrypt+0xb64>
100021368:     	add	x21, sp, #0x400
10002136c:     	add	x3, sp, #0x400
100021370:     	mov	x0, x20
100021374:     	mov	x1, x19
100021378:     	mov	w2, #0x280              ; =640
10002137c:     	mov	w4, #0x4                ; =4
100021380:     	bl	0x100016448 <<pq_slipstream::mlkem::CipherSink>::encode>
100021384:     	movi.2d	v0, #0000000000000000
100021388:     	stp	q0, q0, [sp, #0x1e0]
10002138c:     	stp	q0, q0, [sp, #0x1c0]
100021390:     	stp	q0, q0, [sp, #0x1a0]
100021394:     	stp	q0, q0, [sp, #0x180]
100021398:     	stp	q0, q0, [sp, #0x160]
10002139c:     	stp	q0, q0, [sp, #0x140]
1000213a0:     	stp	q0, q0, [sp, #0x120]
1000213a4:     	stp	q0, q0, [sp, #0x100]
1000213a8:     	stp	q0, q0, [sp, #0xe0]
1000213ac:     	stp	q0, q0, [sp, #0xc0]
1000213b0:     	stp	q0, q0, [sp, #0xa0]
1000213b4:     	stp	q0, q0, [sp, #0x80]
1000213b8:     	stp	q0, q0, [sp, #0x60]
1000213bc:     	stp	q0, q0, [sp, #0x40]
1000213c0:     	stp	q0, q0, [sp, #0x20]
1000213c4:     	stp	q0, q0, [sp]
1000213c8:     	mov	x9, sp
1000213cc:     	mov	w8, #0x100              ; =256
1000213d0:     	stp	x9, x8, [x29, #-0x60]
1000213d4:     	sub	x9, x29, #0x60
1000213d8:     	stp	q0, q0, [x24, #0x1e0]
1000213dc:     	stp	q0, q0, [x24, #0x1c0]
1000213e0:     	stp	q0, q0, [x24, #0x1a0]
1000213e4:     	stp	q0, q0, [x24, #0x180]
1000213e8:     	stp	q0, q0, [x24, #0x160]
1000213ec:     	stp	q0, q0, [x24, #0x140]
1000213f0:     	stp	q0, q0, [x24, #0x120]
1000213f4:     	stp	q0, q0, [x24, #0x100]
1000213f8:     	stp	q0, q0, [x24, #0xe0]
1000213fc:     	stp	q0, q0, [x24, #0xc0]
100021400:     	stp	q0, q0, [x24, #0xa0]
100021404:     	stp	q0, q0, [x24, #0x80]
100021408:     	stp	q0, q0, [x24, #0x60]
10002140c:     	stp	q0, q0, [x24, #0x40]
100021410:     	stp	q0, q0, [x24, #0x20]
100021414:     	stp	q0, q0, [x24]
100021418:     	stp	x24, x8, [x29, #-0x60]
10002141c:     	str	q0, [sp, #0x400]
100021420:     	str	q0, [sp, #0x410]
100021424:     	str	q0, [sp, #0x420]
100021428:     	str	q0, [sp, #0x430]
10002142c:     	str	q0, [sp, #0x440]
100021430:     	str	q0, [sp, #0x450]
100021434:     	str	q0, [sp, #0x460]
100021438:     	str	q0, [sp, #0x470]
10002143c:     	str	q0, [sp, #0x480]
100021440:     	str	q0, [sp, #0x490]
100021444:     	str	q0, [sp, #0x4a0]
100021448:     	str	q0, [sp, #0x4b0]
10002144c:     	str	q0, [sp, #0x4c0]
100021450:     	str	q0, [sp, #0x4d0]
100021454:     	str	q0, [sp, #0x4e0]
100021458:     	str	q0, [sp, #0x4f0]
10002145c:     	str	q0, [sp, #0x500]
100021460:     	str	q0, [sp, #0x510]
100021464:     	str	q0, [sp, #0x520]
100021468:     	str	q0, [sp, #0x530]
10002146c:     	str	q0, [sp, #0x540]
100021470:     	str	q0, [sp, #0x550]
100021474:     	str	q0, [sp, #0x560]
100021478:     	str	q0, [sp, #0x570]
10002147c:     	str	q0, [sp, #0x580]
100021480:     	str	q0, [sp, #0x590]
100021484:     	str	q0, [sp, #0x5a0]
100021488:     	str	q0, [sp, #0x5b0]
10002148c:     	str	q0, [sp, #0x5c0]
100021490:     	str	q0, [sp, #0x5d0]
100021494:     	str	q0, [sp, #0x5e0]
100021498:     	str	q0, [sp, #0x5f0]
10002149c:     	stp	x21, x8, [x29, #-0x60]
1000214a0:     	add	sp, sp, #0x610
1000214a4:     	ldp	x29, x30, [sp, #0x50]
1000214a8:     	ldp	x20, x19, [sp, #0x40]
1000214ac:     	ldp	x22, x21, [sp, #0x30]
1000214b0:     	ldp	x24, x23, [sp, #0x20]
1000214b4:     	ldp	x26, x25, [sp, #0x10]
1000214b8:     	ldp	x28, x27, [sp], #0x60
1000214bc:     	ret


0000000100021ea8 <pq_slipstream::primitives::aead::tag>:
100021ea8:     	sub	sp, sp, #0x120
100021eac:     	stp	x28, x27, [sp, #0xc0]
100021eb0:     	stp	x26, x25, [sp, #0xd0]
100021eb4:     	stp	x24, x23, [sp, #0xe0]
100021eb8:     	stp	x22, x21, [sp, #0xf0]
100021ebc:     	stp	x20, x19, [sp, #0x100]
100021ec0:     	stp	x29, x30, [sp, #0x110]
100021ec4:     	add	x29, sp, #0x110
100021ec8:     	mov	x20, x6
100021ecc:     	mov	x22, x5
100021ed0:     	mov	x21, x4
100021ed4:     	mov	x23, x3
100021ed8:     	mov	x3, x2
100021edc:     	mov	x19, x0
100021ee0:     	add	x24, sp, #0x40
100021ee4:     	mov	x0, sp
100021ee8:     	mov	w2, #0x0                ; =0
100021eec:     	bl	0x100021b38 <pq_slipstream::primitives::aead::chacha_block>
100021ef0:     	ldp	q0, q1, [sp]
100021ef4:     	stur	q0, [x29, #-0x70]
100021ef8:     	movi.2d	v0, #0000000000000000
100021efc:     	stur	q0, [x24, #0x48]
100021f00:     	stur	q0, [sp, #0x78]
100021f04:     	ldurb	w8, [x29, #-0x6d]
100021f08:     	and	w8, w8, #0xf
100021f0c:     	sturb	w8, [x29, #-0x6d]
100021f10:     	ldurb	w8, [x29, #-0x69]
100021f14:     	and	w8, w8, #0xf
100021f18:     	sturb	w8, [x29, #-0x69]
100021f1c:     	ldurb	w8, [x29, #-0x65]
100021f20:     	and	w8, w8, #0xf
100021f24:     	sturb	w8, [x29, #-0x65]
100021f28:     	ldurb	w8, [x29, #-0x61]
100021f2c:     	and	w8, w8, #0xf
100021f30:     	sturb	w8, [x29, #-0x61]
100021f34:     	ldurb	w8, [x29, #-0x6c]
100021f38:     	and	w8, w8, #0xfc
100021f3c:     	sturb	w8, [x29, #-0x6c]
100021f40:     	ldurb	w8, [x29, #-0x68]
100021f44:     	and	w8, w8, #0xfc
100021f48:     	sturb	w8, [x29, #-0x68]
100021f4c:     	ldurb	w8, [x29, #-0x64]
100021f50:     	and	w8, w8, #0xfc
100021f54:     	sturb	w8, [x29, #-0x64]
100021f58:     	ldur	w8, [x29, #-0x70]
100021f5c:     	and	x8, x8, #0x3ffffff
100021f60:     	ldur	w9, [x24, #0x63]
100021f64:     	ubfx	x9, x9, #2, #26
100021f68:     	ldur	w10, [x24, #0x66]
100021f6c:     	ubfx	x10, x10, #4, #26
100021f70:     	ldur	w11, [x24, #0x69]
100021f74:     	lsr	x11, x11, #6
100021f78:     	ldur	w12, [x29, #-0x64]
100021f7c:     	lsr	x12, x12, #8
100021f80:     	str	xzr, [sp, #0x98]
100021f84:     	str	q1, [sp, #0x40]
100021f88:     	stp	x8, x9, [sp, #0x50]
100021f8c:     	stp	x10, x11, [sp, #0x60]
100021f90:     	str	x12, [sp, #0x70]
100021f94:     	and	x25, x21, #0xf
100021f98:     	ands	x24, x21, #0x7ffffffffffffff0
100021f9c:     	b.eq	0x100021fc0 <pq_slipstream::primitives::aead::tag+0x118>
100021fa0:     	mov	x26, x24
100021fa4:     	mov	x1, x23
100021fa8:     	add	x27, x1, #0x10
100021fac:     	add	x0, sp, #0x40
100021fb0:     	bl	0x1000177a8 <<pq_slipstream::primitives::aead::Poly1305>::block>
100021fb4:     	mov	x1, x27
100021fb8:     	subs	x26, x26, #0x10
100021fbc:     	b.ne	0x100021fa8 <pq_slipstream::primitives::aead::tag+0x100>
100021fc0:     	cbz	x25, 0x100021ff4 <pq_slipstream::primitives::aead::tag+0x14c>
100021fc4:     	mov	w8, #0x10               ; =16
100021fc8:     	sub	x1, x8, x25
100021fcc:     	sub	x8, x29, #0x70
100021fd0:     	add	x0, x8, x25
100021fd4:     	bl	0x10005dbfc <dyld_stub_binder+0x10005dbfc>
100021fd8:     	sub	x0, x29, #0x70
100021fdc:     	add	x1, x23, x24
100021fe0:     	and	x2, x21, #0xf
100021fe4:     	bl	0x10005dce0 <dyld_stub_binder+0x10005dce0>
100021fe8:     	add	x0, sp, #0x40
100021fec:     	sub	x1, x29, #0x70
100021ff0:     	bl	0x1000177a8 <<pq_slipstream::primitives::aead::Poly1305>::block>
100021ff4:     	and	x24, x20, #0xf
100021ff8:     	ands	x23, x20, #0x3ffffffff0
100021ffc:     	b.eq	0x100022020 <pq_slipstream::primitives::aead::tag+0x178>
100022000:     	mov	x25, x23
100022004:     	mov	x1, x22
100022008:     	add	x26, x1, #0x10
10002200c:     	add	x0, sp, #0x40
100022010:     	bl	0x1000177a8 <<pq_slipstream::primitives::aead::Poly1305>::block>
100022014:     	mov	x1, x26
100022018:     	subs	x25, x25, #0x10
10002201c:     	b.ne	0x100022008 <pq_slipstream::primitives::aead::tag+0x160>
100022020:     	cbz	x24, 0x100022054 <pq_slipstream::primitives::aead::tag+0x1ac>
100022024:     	mov	w8, #0x10               ; =16
100022028:     	sub	x1, x8, x24
10002202c:     	sub	x8, x29, #0x70
100022030:     	add	x0, x8, x24
100022034:     	bl	0x10005dbfc <dyld_stub_binder+0x10005dbfc>
100022038:     	sub	x0, x29, #0x70
10002203c:     	add	x1, x22, x23
100022040:     	and	x2, x20, #0xf
100022044:     	bl	0x10005dce0 <dyld_stub_binder+0x10005dce0>
100022048:     	add	x0, sp, #0x40
10002204c:     	sub	x1, x29, #0x70
100022050:     	bl	0x1000177a8 <<pq_slipstream::primitives::aead::Poly1305>::block>
100022054:     	stp	x21, x20, [x29, #-0x70]
100022058:     	add	x0, sp, #0x40
10002205c:     	sub	x1, x29, #0x70
100022060:     	bl	0x1000177a8 <<pq_slipstream::primitives::aead::Poly1305>::block>
100022064:     	ldp	x9, x8, [sp, #0x40]
100022068:     	ldp	x10, x11, [sp, #0x78]
10002206c:     	ldp	x12, x13, [sp, #0x88]
100022070:     	ldr	x14, [sp, #0x98]
100022074:     	add	x15, x10, #0x5
100022078:     	add	x16, x11, x15, lsr #26
10002207c:     	add	x17, x12, x16, lsr #26
100022080:     	add	x0, x13, x17, lsr #26
100022084:     	add	x1, x14, x0, lsr #26
100022088:     	neg	x2, x1, lsr #26
10002208c:     	stur	x2, [x29, #-0x58]
100022090:     	sub	x2, x29, #0x58
100022094:     	ldur	x2, [x29, #-0x58]
100022098:     	bic	w14, w14, w2
10002209c:     	and	w1, w1, w2
1000220a0:     	orr	w14, w1, w14
1000220a4:     	and	w0, w0, w2
1000220a8:     	bic	x13, x13, x2
1000220ac:     	and	x0, x0, #0x3ffffff
1000220b0:     	orr	x13, x0, x13
1000220b4:     	and	w17, w17, w2
1000220b8:     	bic	x12, x12, x2
1000220bc:     	and	x17, x17, #0x3ffffff
1000220c0:     	orr	x12, x17, x12
1000220c4:     	and	w16, w16, w2
1000220c8:     	bic	x11, x11, x2
1000220cc:     	and	x16, x16, #0x3ffffff
1000220d0:     	orr	x16, x16, x11
1000220d4:     	lsr	x11, x11, #38
1000220d8:     	and	w15, w15, w2
1000220dc:     	bic	x10, x10, x2
1000220e0:     	and	x15, x15, #0x3ffffff
1000220e4:     	orr	x10, x15, x10
1000220e8:     	orr	x10, x10, x16, lsl #26
1000220ec:     	orr	x10, x10, x12, lsl #52
1000220f0:     	orr	x11, x11, x12, lsr #12
1000220f4:     	orr	x11, x11, x13, lsl #14
1000220f8:     	orr	x11, x11, x14, lsl #40
1000220fc:     	adds	x9, x10, x9
100022100:     	adc	x8, x11, x8
100022104:     	stp	x9, x8, [x19]
100022108:     	ldp	x29, x30, [sp, #0x110]
10002210c:     	ldp	x20, x19, [sp, #0x100]
100022110:     	ldp	x22, x21, [sp, #0xf0]
100022114:     	ldp	x24, x23, [sp, #0xe0]
100022118:     	ldp	x26, x25, [sp, #0xd0]
10002211c:     	ldp	x28, x27, [sp, #0xc0]
100022120:     	add	sp, sp, #0x120
100022124:     	ret


0000000100022128 <pq_slipstream::primitives::aead::aead_open>:
100022128:     	mov	x8, #0x3fffffffc0       ; =274877906880
10002212c:     	cmp	x5, x8
100022130:     	b.ls	0x10002213c <pq_slipstream::primitives::aead::aead_open+0x14>
100022134:     	mov	w0, #0x0                ; =0
100022138:     	ret
10002213c:     	sub	sp, sp, #0xe0
100022140:     	stp	x28, x27, [sp, #0x80]
100022144:     	stp	x26, x25, [sp, #0x90]
100022148:     	stp	x24, x23, [sp, #0xa0]
10002214c:     	stp	x22, x21, [sp, #0xb0]
100022150:     	stp	x20, x19, [sp, #0xc0]
100022154:     	stp	x29, x30, [sp, #0xd0]
100022158:     	add	x29, sp, #0xd0
10002215c:     	mov	x23, x6
100022160:     	mov	x19, x5
100022164:     	mov	x20, x4
100022168:     	mov	x4, x3
10002216c:     	mov	x3, x2
100022170:     	mov	x21, x1
100022174:     	mov	x22, x0
100022178:     	add	x0, sp, #0x10
10002217c:     	mov	x1, x22
100022180:     	mov	x2, x21
100022184:     	mov	x5, x20
100022188:     	mov	x6, x19
10002218c:     	bl	0x100021ea8 <pq_slipstream::primitives::aead::tag>
100022190:     	ldr	q0, [sp, #0x10]
100022194:     	ldr	q1, [x23]
100022198:     	eor.16b	v0, v1, v0
10002219c:     	ext.16b	v1, v0, v0, #0x8
1000221a0:     	orr.8b	v0, v0, v1
1000221a4:     	fmov	x8, d0
1000221a8:     	orr	x8, x8, x8, lsr #32
1000221ac:     	lsr	x9, x8, #16
1000221b0:     	orr	w8, w8, w9
1000221b4:     	orr	w8, w8, w8, lsr #8
1000221b8:     	strb	w8, [sp, #0xf]
1000221bc:     	add	x8, sp, #0xf
1000221c0:     	ldrb	w8, [sp, #0xf]
1000221c4:     	cbz	w8, 0x1000221d0 <pq_slipstream::primitives::aead::aead_open+0xa8>
1000221c8:     	mov	w0, #0x1                ; =1
1000221cc:     	b	0x1000222a8 <pq_slipstream::primitives::aead::aead_open+0x180>
1000221d0:     	cbz	x19, 0x1000222a4 <pq_slipstream::primitives::aead::aead_open+0x17c>
1000221d4:     	mov	w23, #0x0               ; =0
1000221d8:     	add	x24, sp, #0x10
1000221dc:     	add	x25, x24, #0x20
1000221e0:     	mov	w26, #0x40              ; =64
1000221e4:     	mov	w27, #0x20              ; =32
1000221e8:     	b	0x1000221f0 <pq_slipstream::primitives::aead::aead_open+0xc8>
1000221ec:     	cbz	x19, 0x1000222a4 <pq_slipstream::primitives::aead::aead_open+0x17c>
1000221f0:     	cmp	x19, #0x40
1000221f4:     	csel	x28, x19, x26, lo
1000221f8:     	add	w23, w23, #0x1
1000221fc:     	add	x0, x24, #0x20
100022200:     	mov	x1, x22
100022204:     	mov	x2, x23
100022208:     	mov	x3, x21
10002220c:     	bl	0x100021b38 <pq_slipstream::primitives::aead::chacha_block>
100022210:     	mov	x8, #0x0                ; =0
100022214:     	stp	xzr, xzr, [x24, #0x60]
100022218:     	mov	x9, x20
10002221c:     	cmp	x19, #0x21
100022220:     	b.lo	0x100022274 <pq_slipstream::primitives::aead::aead_open+0x14c>
100022224:     	sub	x8, x28, #0x1
100022228:     	cmp	x8, #0x40
10002222c:     	csel	x8, x8, x26, lo
100022230:     	add	x8, x8, #0x1
100022234:     	ands	x9, x8, #0x1f
100022238:     	csel	x9, x27, x9, eq
10002223c:     	sub	x8, x8, x9
100022240:     	add	x9, x20, x8
100022244:     	add	x10, x20, #0x10
100022248:     	add	x11, x24, #0x30
10002224c:     	mov	x12, x8
100022250:     	ldp	q0, q1, [x11, #-0x10]
100022254:     	ldp	q2, q3, [x10, #-0x10]
100022258:     	eor.16b	v0, v2, v0
10002225c:     	eor.16b	v1, v3, v1
100022260:     	stp	q0, q1, [x10, #-0x10]
100022264:     	add	x11, x11, #0x20
100022268:     	add	x10, x10, #0x20
10002226c:     	subs	x12, x12, #0x20
100022270:     	b.ne	0x100022250 <pq_slipstream::primitives::aead::aead_open+0x128>
100022274:     	add	x20, x20, x28
100022278:     	sub	x19, x19, x28
10002227c:     	cmp	x8, #0x40
100022280:     	b.eq	0x1000221ec <pq_slipstream::primitives::aead::aead_open+0xc4>
100022284:     	ldrb	w10, [x25, x8]
100022288:     	ldrb	w11, [x9]
10002228c:     	eor	w10, w11, w10
100022290:     	strb	w10, [x9], #0x1
100022294:     	add	x8, x8, #0x1
100022298:     	cmp	x9, x20
10002229c:     	b.ne	0x10002227c <pq_slipstream::primitives::aead::aead_open+0x154>
1000222a0:     	b	0x1000221ec <pq_slipstream::primitives::aead::aead_open+0xc4>
1000222a4:     	mov	w0, #0xff               ; =255
1000222a8:     	ldp	x29, x30, [sp, #0xd0]
1000222ac:     	ldp	x20, x19, [sp, #0xc0]
1000222b0:     	ldp	x22, x21, [sp, #0xb0]
1000222b4:     	ldp	x24, x23, [sp, #0xa0]
1000222b8:     	ldp	x26, x25, [sp, #0x90]
1000222bc:     	ldp	x28, x27, [sp, #0x80]
1000222c0:     	add	sp, sp, #0xe0
1000222c4:     	ret


0000000100022dbc <pq_slipstream::primitives::curve::x25519_public>:
100022dbc:     	sub	sp, sp, #0x30
100022dc0:     	stp	x29, x30, [sp, #0x20]
100022dc4:     	add	x29, sp, #0x20
100022dc8:     	stur	xzr, [sp, #0x9]
100022dcc:     	stur	xzr, [sp, #0x1]
100022dd0:     	str	xzr, [sp, #0x18]
100022dd4:     	stur	xzr, [sp, #0x11]
100022dd8:     	mov	w9, #0x9                ; =9
100022ddc:     	strb	w9, [sp]
100022de0:     	mov	x1, sp
100022de4:     	bl	0x100022f74 <pq_slipstream::primitives::curve::x25519>
100022de8:     	ldp	x29, x30, [sp, #0x20]
100022dec:     	add	sp, sp, #0x30
100022df0:     	ret


0000000100022df4 <pq_slipstream::primitives::curve::x25519_shared>:
100022df4:     	sub	sp, sp, #0x50
100022df8:     	stp	x20, x19, [sp, #0x30]
100022dfc:     	stp	x29, x30, [sp, #0x40]
100022e00:     	add	x29, sp, #0x40
100022e04:     	mov	x19, x8
100022e08:     	add	x8, sp, #0xf
100022e0c:     	bl	0x100022f74 <pq_slipstream::primitives::curve::x25519>
100022e10:     	ldur	q0, [sp, #0x1f]
100022e14:     	ldur	q1, [sp, #0xf]
100022e18:     	orr.16b	v0, v1, v0
100022e1c:     	ext.16b	v1, v0, v0, #0x8
100022e20:     	orr.8b	v0, v0, v1
100022e24:     	fmov	x8, d0
100022e28:     	orr	x8, x8, x8, lsr #32
100022e2c:     	lsr	x9, x8, #16
100022e30:     	orr	w8, w8, w9
100022e34:     	orr	w8, w8, w8, lsr #8
100022e38:     	sturb	w8, [x29, #-0x11]
100022e3c:     	sub	x8, x29, #0x11
100022e40:     	ldurb	w8, [x29, #-0x11]
100022e44:     	cbz	w8, 0x100022e70 <pq_slipstream::primitives::curve::x25519_shared+0x7c>
100022e48:     	mov	w8, #0x0                ; =0
100022e4c:     	ldur	q0, [sp, #0xf]
100022e50:     	ldur	q1, [sp, #0x1f]
100022e54:     	stur	q0, [x19, #0x1]
100022e58:     	stur	q1, [x19, #0x11]
100022e5c:     	strb	w8, [x19]
100022e60:     	ldp	x29, x30, [sp, #0x40]
100022e64:     	ldp	x20, x19, [sp, #0x30]
100022e68:     	add	sp, sp, #0x50
100022e6c:     	ret
100022e70:     	mov	w8, #0x2                ; =2
100022e74:     	sturb	w8, [x19, #0x1]
100022e78:     	mov	w8, #0x1                ; =1
100022e7c:     	strb	w8, [x19]
100022e80:     	ldp	x29, x30, [sp, #0x40]
100022e84:     	ldp	x20, x19, [sp, #0x30]
100022e88:     	add	sp, sp, #0x50
100022e8c:     	ret


0000000100022e90 <pq_slipstream::primitives::curve::x25519_reduction>:
100022e90:     	sub	sp, sp, #0x40
100022e94:     	stp	x29, x30, [sp, #0x30]
100022e98:     	add	x29, sp, #0x30
100022e9c:     	mov	x9, x0
100022ea0:     	mov	x0, x8
100022ea4:     	ldp	x8, x10, [x9]
100022ea8:     	ldp	x11, x12, [x9, #0x10]
100022eac:     	ldr	x9, [x9, #0x20]
100022eb0:     	adds	x10, x10, x8, lsr #51
100022eb4:     	cset	w13, hs
100022eb8:     	and	x8, x8, #0x7ffffffffffff
100022ebc:     	extr	x13, x13, x10, #0x33
100022ec0:     	adds	x11, x13, x11
100022ec4:     	cset	w13, hs
100022ec8:     	and	x10, x10, #0x7ffffffffffff
100022ecc:     	extr	x13, x13, x11, #0x33
100022ed0:     	adds	x12, x13, x12
100022ed4:     	cset	w13, hs
100022ed8:     	extr	x13, x13, x12, #0x33
100022edc:     	and	x11, x11, #0x7ffffffffffff
100022ee0:     	adds	x9, x13, x9
100022ee4:     	cset	w13, hs
100022ee8:     	and	x12, x12, #0x7ffffffffffff
100022eec:     	extr	x13, x13, x9, #0x33
100022ef0:     	mov	w14, #0x13              ; =19
100022ef4:     	umaddl	x8, w13, w14, x8
100022ef8:     	and	x9, x9, #0x7ffffffffffff
100022efc:     	add	x10, x10, x8, lsr #51
100022f00:     	and	x8, x8, #0x7ffffffffffff
100022f04:     	add	x11, x11, x10, lsr #51
100022f08:     	and	x10, x10, #0x7ffffffffffff
100022f0c:     	add	x12, x12, x11, lsr #51
100022f10:     	and	x11, x11, #0x7ffffffffffff
100022f14:     	add	x9, x9, x12, lsr #51
100022f18:     	and	x12, x12, #0x7ffffffffffff
100022f1c:     	lsr	x13, x9, #51
100022f20:     	umaddl	x8, w13, w14, x8
100022f24:     	and	x9, x9, #0x7ffffffffffff
100022f28:     	add	x10, x10, x8, lsr #51
100022f2c:     	and	x8, x8, #0x7ffffffffffff
100022f30:     	add	x11, x11, x10, lsr #51
100022f34:     	add	x12, x12, x11, lsr #51
100022f38:     	add	x9, x9, x12, lsr #51
100022f3c:     	lsr	x13, x9, #51
100022f40:     	umaddl	x8, w13, w14, x8
100022f44:     	and	x10, x10, #0x7ffffffffffff
100022f48:     	and	x11, x11, #0x7ffffffffffff
100022f4c:     	and	x12, x12, #0x7ffffffffffff
100022f50:     	stp	x8, x10, [sp, #0x8]
100022f54:     	and	x8, x9, #0x7ffffffffffff
100022f58:     	stp	x11, x12, [sp, #0x18]
100022f5c:     	str	x8, [sp, #0x28]
100022f60:     	add	x1, sp, #0x8
100022f64:     	bl	0x100017c18 <<pq_slipstream::primitives::curve::Field>::encode>
100022f68:     	ldp	x29, x30, [sp, #0x30]
100022f6c:     	add	sp, sp, #0x40
100022f70:     	ret


0000000100022f74 <pq_slipstream::primitives::curve::x25519>:
100022f74:     	stp	x28, x27, [sp, #-0x60]!
100022f78:     	stp	x26, x25, [sp, #0x10]
100022f7c:     	stp	x24, x23, [sp, #0x20]
100022f80:     	stp	x22, x21, [sp, #0x30]
100022f84:     	stp	x20, x19, [sp, #0x40]
100022f88:     	stp	x29, x30, [sp, #0x50]
100022f8c:     	add	x29, sp, #0x50
100022f90:     	sub	sp, sp, #0x510
100022f94:     	str	xzr, [sp]
100022f98:     	str	x8, [sp, #0x8]
100022f9c:     	mov	w14, #0x0               ; =0
100022fa0:     	ldp	q0, q1, [x0]
100022fa4:     	stp	q0, q1, [sp, #0x100]
100022fa8:     	ldrb	w8, [sp, #0x100]
100022fac:     	and	w8, w8, #0xf8
100022fb0:     	mov	w9, #0x40               ; =64
100022fb4:     	ldrb	w10, [sp, #0x11f]
100022fb8:     	bfxil	w9, w10, #0, #6
100022fbc:     	ldr	x10, [x1]
100022fc0:     	and	x24, x10, #0x7ffffffffffff
100022fc4:     	ldur	x10, [x1, #0x6]
100022fc8:     	ubfx	x25, x10, #3, #51
100022fcc:     	ldur	x10, [x1, #0xc]
100022fd0:     	ubfx	x23, x10, #6, #51
100022fd4:     	ldur	x10, [x1, #0x13]
100022fd8:     	ubfx	x4, x10, #1, #51
100022fdc:     	ldr	x10, [x1, #0x18]
100022fe0:     	ubfx	x0, x10, #12, #51
100022fe4:     	mov	w2, #0x1                ; =1
100022fe8:     	mov	w17, #0xfe              ; =254
100022fec:     	mov	x1, #0x0                ; =0
100022ff0:     	mov	x3, #0x0                ; =0
100022ff4:     	strb	w8, [sp, #0x100]
100022ff8:     	mov	x28, #0x0               ; =0
100022ffc:     	mov	x20, #0x0               ; =0
100023000:     	strb	w9, [sp, #0x11f]
100023004:     	mov	w22, #0x1               ; =1
100023008:     	mov	x27, #0x0               ; =0
10002300c:     	mov	x21, #0x0               ; =0
100023010:     	mov	x26, #0x0               ; =0
100023014:     	mov	x19, #0x0               ; =0
100023018:     	mov	x12, #0x0               ; =0
10002301c:     	mov	x11, #0x0               ; =0
100023020:     	mov	x10, #0x0               ; =0
100023024:     	mov	x9, #0x0                ; =0
100023028:     	stp	x24, xzr, [sp, #0x40]
10002302c:     	mov	x8, #0x0                ; =0
100023030:     	stp	x23, x25, [sp, #0x30]
100023034:     	stp	x0, x4, [sp, #0x20]
100023038:     	mov	x13, x14
10002303c:     	lsr	x14, x17, #3
100023040:     	add	x15, sp, #0x100
100023044:     	ldrb	w14, [x15, x14]
100023048:     	and	x15, x17, #0x7
10002304c:     	lsr	x14, x14, x15
100023050:     	and	x14, x14, #0x1
100023054:     	stp	x14, x17, [sp, #0xf0]
100023058:     	eor	w13, w14, w13
10002305c:     	ldr	x14, [sp, #0x48]
100023060:     	sub	x13, x14, w13, uxtb
100023064:     	stur	x13, [x29, #-0x90]
100023068:     	sub	x17, x29, #0x90
10002306c:     	eor	x14, x22, x24
100023070:     	ldur	x15, [x29, #-0x90]
100023074:     	and	x14, x15, x14
100023078:     	eor	x5, x14, x22
10002307c:     	str	x5, [sp, #0xe8]
100023080:     	eor	x14, x14, x24
100023084:     	str	x14, [sp, #0x90]
100023088:     	eor	x14, x27, x25
10002308c:     	and	x14, x15, x14
100023090:     	eor	x24, x14, x27
100023094:     	eor	x14, x14, x25
100023098:     	str	x14, [sp, #0xc0]
10002309c:     	eor	x14, x21, x23
1000230a0:     	and	x14, x15, x14
1000230a4:     	eor	x25, x14, x21
1000230a8:     	eor	x16, x26, x4
1000230ac:     	eor	x14, x14, x23
1000230b0:     	str	x14, [sp, #0xb8]
1000230b4:     	and	x14, x15, x16
1000230b8:     	eor	x27, x14, x26
1000230bc:     	eor	x14, x14, x4
1000230c0:     	str	x14, [sp, #0xb0]
1000230c4:     	eor	x14, x19, x0
1000230c8:     	and	x14, x15, x14
1000230cc:     	eor	x21, x14, x19
1000230d0:     	eor	x14, x14, x0
1000230d4:     	str	x14, [sp, #0xa8]
1000230d8:     	stur	x13, [x29, #-0x90]
1000230dc:     	ldur	x13, [x29, #-0x90]
1000230e0:     	eor	x14, x2, x12
1000230e4:     	and	x14, x13, x14
1000230e8:     	eor	x19, x14, x12
1000230ec:     	eor	x12, x14, x2
1000230f0:     	str	x12, [sp, #0xa0]
1000230f4:     	eor	x12, x20, x11
1000230f8:     	and	x12, x13, x12
1000230fc:     	eor	x23, x12, x11
100023100:     	eor	x11, x12, x20
100023104:     	str	x11, [sp, #0x80]
100023108:     	eor	x11, x28, x10
10002310c:     	and	x11, x13, x11
100023110:     	eor	x20, x11, x10
100023114:     	eor	x10, x3, x9
100023118:     	and	x10, x13, x10
10002311c:     	eor	x11, x11, x28
100023120:     	str	x11, [sp, #0x60]
100023124:     	eor	x28, x10, x9
100023128:     	eor	x9, x10, x3
10002312c:     	str	x9, [sp, #0x70]
100023130:     	eor	x9, x1, x8
100023134:     	and	x9, x13, x9
100023138:     	eor	x26, x9, x8
10002313c:     	add	x8, x19, x5
100023140:     	add	x10, x23, x24
100023144:     	adds	x10, x10, x8, lsr #51
100023148:     	cset	w11, hs
10002314c:     	extr	x11, x11, x10, #0x33
100023150:     	eor	x9, x9, x1
100023154:     	str	x9, [sp, #0x50]
100023158:     	add	x9, x20, x25
10002315c:     	adds	x9, x11, x9
100023160:     	cset	w11, hs
100023164:     	extr	x11, x11, x9, #0x33
100023168:     	and	x8, x8, #0x7ffffffffffff
10002316c:     	add	x12, x28, x27
100023170:     	adds	x11, x11, x12
100023174:     	cset	w12, hs
100023178:     	extr	x12, x12, x11, #0x33
10002317c:     	and	x10, x10, #0x7ffffffffffff
100023180:     	add	x13, x26, x21
100023184:     	adds	x12, x12, x13
100023188:     	cset	w13, hs
10002318c:     	extr	x13, x13, x12, #0x33
100023190:     	and	x9, x9, #0x7ffffffffffff
100023194:     	and	x11, x11, #0x7ffffffffffff
100023198:     	mov	w14, #0x13              ; =19
10002319c:     	umaddl	x8, w13, w14, x8
1000231a0:     	mov	w22, #0x13              ; =19
1000231a4:     	and	x12, x12, #0x7ffffffffffff
1000231a8:     	add	x10, x10, x8, lsr #51
1000231ac:     	add	x9, x9, x10, lsr #51
1000231b0:     	and	x8, x8, #0x7ffffffffffff
1000231b4:     	and	x10, x10, #0x7ffffffffffff
1000231b8:     	add	x11, x11, x9, lsr #51
1000231bc:     	and	x9, x9, #0x7ffffffffffff
1000231c0:     	add	x12, x12, x11, lsr #51
1000231c4:     	lsr	x13, x12, #51
1000231c8:     	and	x11, x11, #0x7ffffffffffff
1000231cc:     	umaddl	x8, w13, w22, x8
1000231d0:     	and	x12, x12, #0x7ffffffffffff
1000231d4:     	add	x10, x10, x8, lsr #51
1000231d8:     	add	x9, x9, x10, lsr #51
1000231dc:     	add	x11, x11, x9, lsr #51
1000231e0:     	and	x8, x8, #0x7ffffffffffff
1000231e4:     	add	x12, x12, x11, lsr #51
1000231e8:     	lsr	x13, x12, #51
1000231ec:     	umaddl	x8, w13, w22, x8
1000231f0:     	and	x9, x9, #0x7ffffffffffff
1000231f4:     	and	x11, x11, #0x7ffffffffffff
1000231f8:     	stp	x9, x11, [sp, #0x138]
1000231fc:     	and	x9, x12, #0x7ffffffffffff
100023200:     	str	x9, [sp, #0x148]
100023204:     	and	x9, x10, #0x7ffffffffffff
100023208:     	stp	x8, x9, [sp, #0x128]
10002320c:     	add	x0, sp, #0x150
100023210:     	add	x1, sp, #0x128
100023214:     	add	x2, sp, #0x128
100023218:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
10002321c:     	mov	x8, #-0x26              ; =-38
100023220:     	movk	x8, #0xf, lsl #48
100023224:     	ldr	x9, [sp, #0xe8]
100023228:     	add	x8, x9, x8
10002322c:     	sub	x8, x8, x19
100023230:     	sub	x9, x24, x23
100023234:     	mov	x13, #0xffffffffffffe   ; =4503599627370494
100023238:     	add	x9, x9, x13
10002323c:     	sub	x10, x25, x20
100023240:     	add	x10, x10, x13
100023244:     	sub	x11, x27, x28
100023248:     	add	x11, x11, x13
10002324c:     	sub	x12, x21, x26
100023250:     	add	x12, x12, x13
100023254:     	adds	x9, x9, x8, lsr #51
100023258:     	cset	w13, hs
10002325c:     	and	x8, x8, #0x7ffffffffffff
100023260:     	extr	x13, x13, x9, #0x33
100023264:     	adds	x10, x13, x10
100023268:     	cset	w13, hs
10002326c:     	and	x9, x9, #0x7ffffffffffff
100023270:     	extr	x13, x13, x10, #0x33
100023274:     	adds	x11, x13, x11
100023278:     	cset	w13, hs
10002327c:     	and	x10, x10, #0x7ffffffffffff
100023280:     	extr	x13, x13, x11, #0x33
100023284:     	adds	x12, x13, x12
100023288:     	cset	w13, hs
10002328c:     	extr	x13, x13, x12, #0x33
100023290:     	and	x11, x11, #0x7ffffffffffff
100023294:     	umaddl	x8, w13, w22, x8
100023298:     	and	x12, x12, #0x7ffffffffffff
10002329c:     	add	x9, x9, x8, lsr #51
1000232a0:     	and	x8, x8, #0x7ffffffffffff
1000232a4:     	add	x10, x10, x9, lsr #51
1000232a8:     	and	x9, x9, #0x7ffffffffffff
1000232ac:     	add	x11, x11, x10, lsr #51
1000232b0:     	and	x10, x10, #0x7ffffffffffff
1000232b4:     	add	x12, x12, x11, lsr #51
1000232b8:     	and	x11, x11, #0x7ffffffffffff
1000232bc:     	lsr	x13, x12, #51
1000232c0:     	umaddl	x8, w13, w22, x8
1000232c4:     	and	x12, x12, #0x7ffffffffffff
1000232c8:     	add	x9, x9, x8, lsr #51
1000232cc:     	and	x8, x8, #0x7ffffffffffff
1000232d0:     	add	x10, x10, x9, lsr #51
1000232d4:     	add	x11, x11, x10, lsr #51
1000232d8:     	add	x12, x12, x11, lsr #51
1000232dc:     	lsr	x13, x12, #51
1000232e0:     	umaddl	x8, w13, w22, x8
1000232e4:     	and	x9, x9, #0x7ffffffffffff
1000232e8:     	and	x10, x10, #0x7ffffffffffff
1000232ec:     	and	x11, x11, #0x7ffffffffffff
1000232f0:     	stp	x8, x9, [sp, #0x178]
1000232f4:     	and	x8, x12, #0x7ffffffffffff
1000232f8:     	stp	x10, x11, [sp, #0x188]
1000232fc:     	str	x8, [sp, #0x198]
100023300:     	add	x0, sp, #0x3f8
100023304:     	add	x1, sp, #0x178
100023308:     	add	x2, sp, #0x178
10002330c:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023310:     	ldp	x13, x17, [sp, #0x150]
100023314:     	stp	x17, x13, [sp, #0xc8]
100023318:     	ldp	x16, x15, [sp, #0x160]
10002331c:     	stp	x16, x15, [sp, #0xd8]
100023320:     	ldr	x14, [sp, #0x170]
100023324:     	str	x14, [sp, #0xe8]
100023328:     	ldr	x8, [sp, #0x3f8]
10002332c:     	ldr	x9, [sp, #0x400]
100023330:     	ldr	x10, [sp, #0x408]
100023334:     	ldr	x11, [sp, #0x410]
100023338:     	ldr	x12, [sp, #0x418]
10002333c:     	mov	x0, #-0x26              ; =-38
100023340:     	movk	x0, #0xf, lsl #48
100023344:     	add	x13, x13, x0
100023348:     	sub	x8, x13, x8
10002334c:     	sub	x9, x17, x9
100023350:     	mov	x13, #0xffffffffffffe   ; =4503599627370494
100023354:     	add	x9, x9, x13
100023358:     	sub	x10, x16, x10
10002335c:     	add	x10, x10, x13
100023360:     	sub	x11, x15, x11
100023364:     	add	x11, x11, x13
100023368:     	sub	x12, x14, x12
10002336c:     	add	x12, x12, x13
100023370:     	adds	x9, x9, x8, lsr #51
100023374:     	cset	w13, hs
100023378:     	and	x8, x8, #0x7ffffffffffff
10002337c:     	extr	x13, x13, x9, #0x33
100023380:     	adds	x10, x13, x10
100023384:     	cset	w13, hs
100023388:     	and	x9, x9, #0x7ffffffffffff
10002338c:     	extr	x13, x13, x10, #0x33
100023390:     	adds	x11, x13, x11
100023394:     	cset	w13, hs
100023398:     	and	x10, x10, #0x7ffffffffffff
10002339c:     	extr	x13, x13, x11, #0x33
1000233a0:     	adds	x12, x13, x12
1000233a4:     	cset	w13, hs
1000233a8:     	and	x11, x11, #0x7ffffffffffff
1000233ac:     	extr	x13, x13, x12, #0x33
1000233b0:     	mov	w14, #0x13              ; =19
1000233b4:     	umaddl	x8, w13, w14, x8
1000233b8:     	and	x12, x12, #0x7ffffffffffff
1000233bc:     	add	x9, x9, x8, lsr #51
1000233c0:     	and	x8, x8, #0x7ffffffffffff
1000233c4:     	add	x10, x10, x9, lsr #51
1000233c8:     	and	x9, x9, #0x7ffffffffffff
1000233cc:     	add	x11, x11, x10, lsr #51
1000233d0:     	and	x10, x10, #0x7ffffffffffff
1000233d4:     	add	x12, x12, x11, lsr #51
1000233d8:     	and	x11, x11, #0x7ffffffffffff
1000233dc:     	lsr	x13, x12, #51
1000233e0:     	umaddl	x8, w13, w14, x8
1000233e4:     	and	x12, x12, #0x7ffffffffffff
1000233e8:     	add	x9, x9, x8, lsr #51
1000233ec:     	and	x8, x8, #0x7ffffffffffff
1000233f0:     	add	x10, x10, x9, lsr #51
1000233f4:     	add	x11, x11, x10, lsr #51
1000233f8:     	add	x12, x12, x11, lsr #51
1000233fc:     	lsr	x13, x12, #51
100023400:     	umaddl	x8, w13, w14, x8
100023404:     	mov	w14, #0x13              ; =19
100023408:     	and	x9, x9, #0x7ffffffffffff
10002340c:     	and	x10, x10, #0x7ffffffffffff
100023410:     	and	x11, x11, #0x7ffffffffffff
100023414:     	and	x12, x12, #0x7ffffffffffff
100023418:     	stp	x8, x9, [sp, #0x1a0]
10002341c:     	stp	x10, x11, [sp, #0x1b0]
100023420:     	str	x12, [sp, #0x1c0]
100023424:     	ldr	x23, [sp, #0x90]
100023428:     	add	x8, x23, x0
10002342c:     	ldp	x26, x19, [sp, #0xa0]
100023430:     	sub	x8, x8, x26
100023434:     	ldp	x21, x24, [sp, #0xb8]
100023438:     	ldr	x28, [sp, #0x80]
10002343c:     	sub	x9, x24, x28
100023440:     	mov	x13, #0xffffffffffffe   ; =4503599627370494
100023444:     	add	x9, x9, x13
100023448:     	ldr	x27, [sp, #0x60]
10002344c:     	sub	x10, x21, x27
100023450:     	add	x10, x10, x13
100023454:     	ldr	x20, [sp, #0xb0]
100023458:     	ldr	x25, [sp, #0x70]
10002345c:     	sub	x11, x20, x25
100023460:     	add	x11, x11, x13
100023464:     	ldr	x22, [sp, #0x50]
100023468:     	sub	x12, x19, x22
10002346c:     	add	x12, x12, x13
100023470:     	adds	x9, x9, x8, lsr #51
100023474:     	cset	w13, hs
100023478:     	and	x8, x8, #0x7ffffffffffff
10002347c:     	extr	x13, x13, x9, #0x33
100023480:     	adds	x10, x13, x10
100023484:     	cset	w13, hs
100023488:     	and	x9, x9, #0x7ffffffffffff
10002348c:     	extr	x13, x13, x10, #0x33
100023490:     	adds	x11, x13, x11
100023494:     	cset	w13, hs
100023498:     	and	x10, x10, #0x7ffffffffffff
10002349c:     	extr	x13, x13, x11, #0x33
1000234a0:     	adds	x12, x13, x12
1000234a4:     	cset	w13, hs
1000234a8:     	extr	x13, x13, x12, #0x33
1000234ac:     	and	x11, x11, #0x7ffffffffffff
1000234b0:     	umaddl	x8, w13, w14, x8
1000234b4:     	and	x12, x12, #0x7ffffffffffff
1000234b8:     	add	x9, x9, x8, lsr #51
1000234bc:     	and	x8, x8, #0x7ffffffffffff
1000234c0:     	add	x10, x10, x9, lsr #51
1000234c4:     	and	x9, x9, #0x7ffffffffffff
1000234c8:     	add	x11, x11, x10, lsr #51
1000234cc:     	and	x10, x10, #0x7ffffffffffff
1000234d0:     	add	x12, x12, x11, lsr #51
1000234d4:     	and	x11, x11, #0x7ffffffffffff
1000234d8:     	lsr	x13, x12, #51
1000234dc:     	umaddl	x8, w13, w14, x8
1000234e0:     	and	x12, x12, #0x7ffffffffffff
1000234e4:     	add	x9, x9, x8, lsr #51
1000234e8:     	and	x8, x8, #0x7ffffffffffff
1000234ec:     	add	x10, x10, x9, lsr #51
1000234f0:     	add	x11, x11, x10, lsr #51
1000234f4:     	add	x12, x12, x11, lsr #51
1000234f8:     	lsr	x13, x12, #51
1000234fc:     	umaddl	x8, w13, w14, x8
100023500:     	and	x9, x9, #0x7ffffffffffff
100023504:     	and	x10, x10, #0x7ffffffffffff
100023508:     	and	x11, x11, #0x7ffffffffffff
10002350c:     	stp	x8, x9, [x29, #-0x90]
100023510:     	and	x8, x12, #0x7ffffffffffff
100023514:     	stp	x10, x11, [x29, #-0x80]
100023518:     	stur	x8, [x29, #-0x70]
10002351c:     	add	x0, sp, #0x420
100023520:     	sub	x1, x29, #0x90
100023524:     	add	x2, sp, #0x128
100023528:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
10002352c:     	add	x8, x26, x23
100023530:     	add	x9, x28, x24
100023534:     	adds	x9, x9, x8, lsr #51
100023538:     	cset	w10, hs
10002353c:     	extr	x10, x10, x9, #0x33
100023540:     	and	x8, x8, #0x7ffffffffffff
100023544:     	add	x11, x27, x21
100023548:     	adds	x10, x10, x11
10002354c:     	cset	w11, hs
100023550:     	extr	x11, x11, x10, #0x33
100023554:     	and	x9, x9, #0x7ffffffffffff
100023558:     	add	x12, x25, x20
10002355c:     	adds	x11, x11, x12
100023560:     	cset	w12, hs
100023564:     	extr	x12, x12, x11, #0x33
100023568:     	and	x10, x10, #0x7ffffffffffff
10002356c:     	add	x13, x22, x19
100023570:     	adds	x12, x12, x13
100023574:     	cset	w13, hs
100023578:     	extr	x13, x13, x12, #0x33
10002357c:     	and	x11, x11, #0x7ffffffffffff
100023580:     	mov	w14, #0x13              ; =19
100023584:     	umaddl	x8, w13, w14, x8
100023588:     	and	x12, x12, #0x7ffffffffffff
10002358c:     	add	x9, x9, x8, lsr #51
100023590:     	and	x8, x8, #0x7ffffffffffff
100023594:     	add	x10, x10, x9, lsr #51
100023598:     	and	x9, x9, #0x7ffffffffffff
10002359c:     	add	x11, x11, x10, lsr #51
1000235a0:     	and	x10, x10, #0x7ffffffffffff
1000235a4:     	add	x12, x12, x11, lsr #51
1000235a8:     	and	x11, x11, #0x7ffffffffffff
1000235ac:     	lsr	x13, x12, #51
1000235b0:     	umaddl	x8, w13, w14, x8
1000235b4:     	mov	w14, #0x13              ; =19
1000235b8:     	and	x12, x12, #0x7ffffffffffff
1000235bc:     	add	x9, x9, x8, lsr #51
1000235c0:     	and	x8, x8, #0x7ffffffffffff
1000235c4:     	add	x10, x10, x9, lsr #51
1000235c8:     	add	x11, x11, x10, lsr #51
1000235cc:     	add	x12, x12, x11, lsr #51
1000235d0:     	lsr	x13, x12, #51
1000235d4:     	umaddl	x8, w13, w14, x8
1000235d8:     	and	x9, x9, #0x7ffffffffffff
1000235dc:     	and	x10, x10, #0x7ffffffffffff
1000235e0:     	and	x11, x11, #0x7ffffffffffff
1000235e4:     	stp	x8, x9, [x29, #-0x90]
1000235e8:     	and	x8, x12, #0x7ffffffffffff
1000235ec:     	stp	x10, x11, [x29, #-0x80]
1000235f0:     	stur	x8, [x29, #-0x70]
1000235f4:     	add	x0, sp, #0x448
1000235f8:     	sub	x1, x29, #0x90
1000235fc:     	add	x2, sp, #0x178
100023600:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023604:     	ldr	x23, [sp, #0x420]
100023608:     	ldr	x22, [sp, #0x428]
10002360c:     	ldr	x21, [sp, #0x430]
100023610:     	ldr	x20, [sp, #0x438]
100023614:     	ldr	x19, [sp, #0x440]
100023618:     	ldr	x27, [sp, #0x448]
10002361c:     	ldr	x28, [sp, #0x450]
100023620:     	ldr	x26, [sp, #0x458]
100023624:     	ldr	x25, [sp, #0x460]
100023628:     	ldr	x24, [sp, #0x468]
10002362c:     	add	x8, x27, x23
100023630:     	add	x9, x28, x22
100023634:     	adds	x9, x9, x8, lsr #51
100023638:     	cset	w10, hs
10002363c:     	extr	x10, x10, x9, #0x33
100023640:     	and	x8, x8, #0x7ffffffffffff
100023644:     	add	x11, x26, x21
100023648:     	adds	x10, x10, x11
10002364c:     	cset	w11, hs
100023650:     	extr	x11, x11, x10, #0x33
100023654:     	and	x9, x9, #0x7ffffffffffff
100023658:     	add	x12, x25, x20
10002365c:     	adds	x11, x11, x12
100023660:     	cset	w12, hs
100023664:     	extr	x12, x12, x11, #0x33
100023668:     	and	x10, x10, #0x7ffffffffffff
10002366c:     	add	x13, x24, x19
100023670:     	adds	x12, x12, x13
100023674:     	cset	w13, hs
100023678:     	extr	x13, x13, x12, #0x33
10002367c:     	and	x11, x11, #0x7ffffffffffff
100023680:     	mov	w14, #0x13              ; =19
100023684:     	umaddl	x8, w13, w14, x8
100023688:     	and	x12, x12, #0x7ffffffffffff
10002368c:     	add	x9, x9, x8, lsr #51
100023690:     	and	x8, x8, #0x7ffffffffffff
100023694:     	add	x10, x10, x9, lsr #51
100023698:     	and	x9, x9, #0x7ffffffffffff
10002369c:     	add	x11, x11, x10, lsr #51
1000236a0:     	and	x10, x10, #0x7ffffffffffff
1000236a4:     	add	x12, x12, x11, lsr #51
1000236a8:     	and	x11, x11, #0x7ffffffffffff
1000236ac:     	lsr	x13, x12, #51
1000236b0:     	umaddl	x8, w13, w14, x8
1000236b4:     	mov	w14, #0x13              ; =19
1000236b8:     	and	x12, x12, #0x7ffffffffffff
1000236bc:     	add	x9, x9, x8, lsr #51
1000236c0:     	and	x8, x8, #0x7ffffffffffff
1000236c4:     	add	x10, x10, x9, lsr #51
1000236c8:     	add	x11, x11, x10, lsr #51
1000236cc:     	add	x12, x12, x11, lsr #51
1000236d0:     	lsr	x13, x12, #51
1000236d4:     	umaddl	x8, w13, w14, x8
1000236d8:     	and	x9, x9, #0x7ffffffffffff
1000236dc:     	and	x10, x10, #0x7ffffffffffff
1000236e0:     	and	x11, x11, #0x7ffffffffffff
1000236e4:     	stp	x8, x9, [x29, #-0x90]
1000236e8:     	and	x8, x12, #0x7ffffffffffff
1000236ec:     	stp	x10, x11, [x29, #-0x80]
1000236f0:     	stur	x8, [x29, #-0x70]
1000236f4:     	sub	x0, x29, #0xc0
1000236f8:     	sub	x1, x29, #0x90
1000236fc:     	sub	x2, x29, #0x90
100023700:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023704:     	ldur	x8, [x29, #-0xa0]
100023708:     	str	x8, [sp, #0xc0]
10002370c:     	mov	x8, #-0x26              ; =-38
100023710:     	movk	x8, #0xf, lsl #48
100023714:     	add	x8, x23, x8
100023718:     	sub	x8, x8, x27
10002371c:     	sub	x9, x22, x28
100023720:     	mov	x12, #0xffffffffffffe   ; =4503599627370494
100023724:     	add	x9, x9, x12
100023728:     	sub	x10, x21, x26
10002372c:     	add	x10, x10, x12
100023730:     	sub	x11, x20, x25
100023734:     	add	x11, x11, x12
100023738:     	mov	x13, #0xffffffffffffe   ; =4503599627370494
10002373c:     	sub	x12, x19, x24
100023740:     	add	x12, x12, x13
100023744:     	adds	x9, x9, x8, lsr #51
100023748:     	cset	w13, hs
10002374c:     	and	x8, x8, #0x7ffffffffffff
100023750:     	extr	x13, x13, x9, #0x33
100023754:     	adds	x10, x13, x10
100023758:     	cset	w13, hs
10002375c:     	and	x9, x9, #0x7ffffffffffff
100023760:     	extr	x13, x13, x10, #0x33
100023764:     	adds	x11, x13, x11
100023768:     	cset	w13, hs
10002376c:     	and	x10, x10, #0x7ffffffffffff
100023770:     	extr	x13, x13, x11, #0x33
100023774:     	adds	x12, x13, x12
100023778:     	cset	w13, hs
10002377c:     	extr	x13, x13, x12, #0x33
100023780:     	and	x11, x11, #0x7ffffffffffff
100023784:     	mov	w14, #0x13              ; =19
100023788:     	umaddl	x8, w13, w14, x8
10002378c:     	and	x12, x12, #0x7ffffffffffff
100023790:     	add	x9, x9, x8, lsr #51
100023794:     	and	x8, x8, #0x7ffffffffffff
100023798:     	add	x10, x10, x9, lsr #51
10002379c:     	and	x9, x9, #0x7ffffffffffff
1000237a0:     	add	x11, x11, x10, lsr #51
1000237a4:     	and	x10, x10, #0x7ffffffffffff
1000237a8:     	add	x12, x12, x11, lsr #51
1000237ac:     	and	x11, x11, #0x7ffffffffffff
1000237b0:     	lsr	x13, x12, #51
1000237b4:     	umaddl	x8, w13, w14, x8
1000237b8:     	mov	w14, #0x13              ; =19
1000237bc:     	and	x12, x12, #0x7ffffffffffff
1000237c0:     	add	x9, x9, x8, lsr #51
1000237c4:     	and	x8, x8, #0x7ffffffffffff
1000237c8:     	add	x10, x10, x9, lsr #51
1000237cc:     	add	x11, x11, x10, lsr #51
1000237d0:     	add	x12, x12, x11, lsr #51
1000237d4:     	ldp	q0, q1, [x29, #-0xc0]
1000237d8:     	stp	q0, q1, [sp, #0x80]
1000237dc:     	lsr	x13, x12, #51
1000237e0:     	ldp	x23, x15, [x29, #-0xb0]
1000237e4:     	str	x15, [sp, #0xb8]
1000237e8:     	ldp	x24, x25, [x29, #-0xc0]
1000237ec:     	umaddl	x8, w13, w14, x8
1000237f0:     	and	x9, x9, #0x7ffffffffffff
1000237f4:     	and	x10, x10, #0x7ffffffffffff
1000237f8:     	and	x11, x11, #0x7ffffffffffff
1000237fc:     	stp	x8, x9, [x29, #-0x90]
100023800:     	and	x8, x12, #0x7ffffffffffff
100023804:     	stp	x10, x11, [x29, #-0x80]
100023808:     	stur	x8, [x29, #-0x70]
10002380c:     	sub	x0, x29, #0xc0
100023810:     	sub	x1, x29, #0x90
100023814:     	sub	x2, x29, #0x90
100023818:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
10002381c:     	ldp	x8, x9, [sp, #0x38]
100023820:     	stp	x9, x8, [x29, #-0x90]
100023824:     	ldp	x8, x9, [sp, #0x28]
100023828:     	stp	x9, x8, [x29, #-0x80]
10002382c:     	ldr	x8, [sp, #0x20]
100023830:     	stur	x8, [x29, #-0x70]
100023834:     	sub	x0, x29, #0xf0
100023838:     	sub	x1, x29, #0x90
10002383c:     	sub	x2, x29, #0xc0
100023840:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023844:     	ldp	x8, x9, [x29, #-0xd8]
100023848:     	stp	x8, x9, [sp, #0xa8]
10002384c:     	ldp	q0, q1, [x29, #-0xf0]
100023850:     	stp	q0, q1, [sp, #0x60]
100023854:     	ldp	x20, x28, [x29, #-0xe8]
100023858:     	ldur	x8, [x29, #-0xf0]
10002385c:     	str	x8, [sp, #0xa0]
100023860:     	sub	x0, x29, #0x90
100023864:     	add	x1, sp, #0x150
100023868:     	add	x2, sp, #0x3f8
10002386c:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023870:     	ldp	q0, q1, [x29, #-0x90]
100023874:     	str	q1, [sp, #0x50]
100023878:     	str	q0, [sp, #0x10]
10002387c:     	ldp	x21, x26, [x29, #-0x80]
100023880:     	ldp	x22, x27, [x29, #-0x90]
100023884:     	ldur	x19, [x29, #-0x70]
100023888:     	mov	w8, #0xdb41             ; =56129
10002388c:     	movk	w8, #0x1, lsl #16
100023890:     	stur	x8, [x29, #-0x90]
100023894:     	movi.2d	v0, #0000000000000000
100023898:     	sub	x8, x29, #0x90
10002389c:     	stur	q0, [x8, #0x8]
1000238a0:     	stur	q0, [x8, #0x18]
1000238a4:     	sub	x0, x29, #0xc0
1000238a8:     	sub	x1, x29, #0x90
1000238ac:     	add	x2, sp, #0x1a0
1000238b0:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
1000238b4:     	ldp	x8, x9, [x29, #-0xc0]
1000238b8:     	ldp	x10, x11, [sp, #0xc8]
1000238bc:     	add	x8, x8, x11
1000238c0:     	add	x9, x9, x10
1000238c4:     	ldp	x10, x11, [x29, #-0xb0]
1000238c8:     	ldur	x12, [x29, #-0xa0]
1000238cc:     	adds	x9, x9, x8, lsr #51
1000238d0:     	cset	w13, hs
1000238d4:     	extr	x13, x13, x9, #0x33
1000238d8:     	and	x8, x8, #0x7ffffffffffff
1000238dc:     	ldp	x15, x14, [sp, #0xd8]
1000238e0:     	add	x10, x10, x15
1000238e4:     	adds	x10, x13, x10
1000238e8:     	cset	w13, hs
1000238ec:     	extr	x13, x13, x10, #0x33
1000238f0:     	and	x9, x9, #0x7ffffffffffff
1000238f4:     	add	x11, x11, x14
1000238f8:     	adds	x11, x13, x11
1000238fc:     	cset	w13, hs
100023900:     	extr	x13, x13, x11, #0x33
100023904:     	and	x10, x10, #0x7ffffffffffff
100023908:     	ldr	x14, [sp, #0xe8]
10002390c:     	add	x12, x12, x14
100023910:     	adds	x12, x13, x12
100023914:     	cset	w13, hs
100023918:     	extr	x13, x13, x12, #0x33
10002391c:     	and	x11, x11, #0x7ffffffffffff
100023920:     	mov	w14, #0x13              ; =19
100023924:     	umaddl	x8, w13, w14, x8
100023928:     	and	x12, x12, #0x7ffffffffffff
10002392c:     	add	x9, x9, x8, lsr #51
100023930:     	and	x8, x8, #0x7ffffffffffff
100023934:     	add	x10, x10, x9, lsr #51
100023938:     	and	x9, x9, #0x7ffffffffffff
10002393c:     	add	x11, x11, x10, lsr #51
100023940:     	and	x10, x10, #0x7ffffffffffff
100023944:     	add	x12, x12, x11, lsr #51
100023948:     	and	x11, x11, #0x7ffffffffffff
10002394c:     	lsr	x13, x12, #51
100023950:     	umaddl	x8, w13, w14, x8
100023954:     	mov	w14, #0x13              ; =19
100023958:     	and	x12, x12, #0x7ffffffffffff
10002395c:     	add	x9, x9, x8, lsr #51
100023960:     	and	x8, x8, #0x7ffffffffffff
100023964:     	add	x10, x10, x9, lsr #51
100023968:     	add	x11, x11, x10, lsr #51
10002396c:     	add	x12, x12, x11, lsr #51
100023970:     	lsr	x13, x12, #51
100023974:     	umaddl	x8, w13, w14, x8
100023978:     	and	x9, x9, #0x7ffffffffffff
10002397c:     	and	x10, x10, #0x7ffffffffffff
100023980:     	and	x11, x11, #0x7ffffffffffff
100023984:     	stp	x8, x9, [x29, #-0x90]
100023988:     	and	x8, x12, #0x7ffffffffffff
10002398c:     	stp	x10, x11, [x29, #-0x80]
100023990:     	stur	x8, [x29, #-0x70]
100023994:     	sub	x0, x29, #0xc0
100023998:     	add	x1, sp, #0x1a0
10002399c:     	sub	x2, x29, #0x90
1000239a0:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
1000239a4:     	ldp	x1, x4, [sp, #0xb0]
1000239a8:     	ldp	x2, x3, [sp, #0xa0]
1000239ac:     	ldr	x0, [sp, #0xc0]
1000239b0:     	ldp	x14, x17, [sp, #0xf0]
1000239b4:     	ldp	x10, x9, [x29, #-0xb0]
1000239b8:     	ldp	x12, x11, [x29, #-0xc0]
1000239bc:     	sub	x17, x17, #0x1
1000239c0:     	ldur	x8, [x29, #-0xa0]
1000239c4:     	cmn	x17, #0x1
1000239c8:     	b.ne	0x100023038 <pq_slipstream::primitives::curve::x25519+0xc4>
1000239cc:     	ldp	q1, q0, [x29, #-0xc0]
1000239d0:     	neg	x9, x14
1000239d4:     	stur	x9, [x29, #-0x90]
1000239d8:     	sub	x10, x29, #0x90
1000239dc:     	ldur	x10, [x29, #-0x90]
1000239e0:     	bic	x11, x19, x10
1000239e4:     	and	x12, x0, x10
1000239e8:     	orr	x11, x12, x11
1000239ec:     	stur	x9, [x29, #-0x90]
1000239f0:     	sub	x9, x29, #0x90
1000239f4:     	ldur	x9, [x29, #-0x90]
1000239f8:     	bic	x8, x8, x9
1000239fc:     	and	x12, x1, x9
100023a00:     	orr	x8, x12, x8
100023a04:     	dup.2d	v2, x10
100023a08:     	ldr	q3, [sp, #0x80]
100023a0c:     	ldr	q4, [sp, #0x10]
100023a10:     	bif.16b	v3, v4, v2
100023a14:     	ldr	q4, [sp, #0x90]
100023a18:     	ldr	q5, [sp, #0x50]
100023a1c:     	bsl.16b	v2, v4, v5
100023a20:     	add	x20, sp, #0x1c8
100023a24:     	stp	q3, q2, [x20]
100023a28:     	dup.2d	v2, x9
100023a2c:     	str	x11, [sp, #0x1e8]
100023a30:     	ldp	q4, q3, [sp, #0x60]
100023a34:     	bit.16b	v1, v4, v2
100023a38:     	bit.16b	v0, v3, v2
100023a3c:     	stp	q1, q0, [sp, #0x1f0]
100023a40:     	str	x8, [sp, #0x210]
100023a44:     	add	x0, sp, #0x218
100023a48:     	add	x1, sp, #0x1f0
100023a4c:     	add	x2, sp, #0x1f0
100023a50:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023a54:     	add	x0, sp, #0x3d0
100023a58:     	add	x1, sp, #0x218
100023a5c:     	add	x2, sp, #0x218
100023a60:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023a64:     	ldp	q0, q1, [sp, #0x3d0]
100023a68:     	stp	q0, q1, [x29, #-0x90]
100023a6c:     	ldr	x8, [sp, #0x3f0]
100023a70:     	stur	x8, [x29, #-0x70]
100023a74:     	add	x0, sp, #0x3d0
100023a78:     	sub	x1, x29, #0x90
100023a7c:     	sub	x2, x29, #0x90
100023a80:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023a84:     	add	x0, sp, #0x240
100023a88:     	add	x1, sp, #0x3d0
100023a8c:     	add	x2, sp, #0x1f0
100023a90:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023a94:     	add	x0, sp, #0x268
100023a98:     	add	x1, sp, #0x240
100023a9c:     	add	x2, sp, #0x218
100023aa0:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023aa4:     	sub	x0, x29, #0x90
100023aa8:     	add	x1, sp, #0x268
100023aac:     	add	x2, sp, #0x268
100023ab0:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023ab4:     	add	x0, sp, #0x290
100023ab8:     	sub	x1, x29, #0x90
100023abc:     	add	x2, sp, #0x240
100023ac0:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023ac4:     	add	x0, sp, #0x3f8
100023ac8:     	add	x1, sp, #0x290
100023acc:     	add	x2, sp, #0x290
100023ad0:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023ad4:     	ldp	q0, q1, [x20, #0x230]
100023ad8:     	stp	q0, q1, [x29, #-0x90]
100023adc:     	ldr	x8, [sp, #0x418]
100023ae0:     	stur	x8, [x29, #-0x70]
100023ae4:     	add	x0, sp, #0x3f8
100023ae8:     	sub	x1, x29, #0x90
100023aec:     	sub	x2, x29, #0x90
100023af0:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023af4:     	ldp	q0, q1, [x20, #0x230]
100023af8:     	stp	q0, q1, [x29, #-0x90]
100023afc:     	ldr	x8, [sp, #0x418]
100023b00:     	stur	x8, [x29, #-0x70]
100023b04:     	add	x0, sp, #0x3f8
100023b08:     	sub	x1, x29, #0x90
100023b0c:     	sub	x2, x29, #0x90
100023b10:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023b14:     	ldp	q0, q1, [x20, #0x230]
100023b18:     	stp	q0, q1, [x29, #-0x90]
100023b1c:     	ldr	x8, [sp, #0x418]
100023b20:     	stur	x8, [x29, #-0x70]
100023b24:     	add	x0, sp, #0x3f8
100023b28:     	sub	x1, x29, #0x90
100023b2c:     	sub	x2, x29, #0x90
100023b30:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023b34:     	ldp	q0, q1, [x20, #0x230]
100023b38:     	stp	q0, q1, [x29, #-0x90]
100023b3c:     	ldr	x8, [sp, #0x418]
100023b40:     	stur	x8, [x29, #-0x70]
100023b44:     	add	x0, sp, #0x3f8
100023b48:     	sub	x1, x29, #0x90
100023b4c:     	sub	x2, x29, #0x90
100023b50:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023b54:     	add	x0, sp, #0x2b8
100023b58:     	add	x1, sp, #0x3f8
100023b5c:     	add	x2, sp, #0x290
100023b60:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023b64:     	add	x0, sp, #0x420
100023b68:     	add	x1, sp, #0x2b8
100023b6c:     	add	x2, sp, #0x2b8
100023b70:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023b74:     	ldr	q0, [sp, #0x420]
100023b78:     	ldr	q1, [sp, #0x430]
100023b7c:     	stp	q0, q1, [x29, #-0x90]
100023b80:     	ldr	x8, [sp, #0x440]
100023b84:     	stur	x8, [x29, #-0x70]
100023b88:     	add	x0, sp, #0x420
100023b8c:     	sub	x1, x29, #0x90
100023b90:     	sub	x2, x29, #0x90
100023b94:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023b98:     	ldr	q0, [sp, #0x420]
100023b9c:     	ldr	q1, [sp, #0x430]
100023ba0:     	stp	q0, q1, [x29, #-0x90]
100023ba4:     	ldr	x8, [sp, #0x440]
100023ba8:     	stur	x8, [x29, #-0x70]
100023bac:     	add	x0, sp, #0x420
100023bb0:     	sub	x1, x29, #0x90
100023bb4:     	sub	x2, x29, #0x90
100023bb8:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023bbc:     	ldr	q0, [sp, #0x420]
100023bc0:     	ldr	q1, [sp, #0x430]
100023bc4:     	stp	q0, q1, [x29, #-0x90]
100023bc8:     	ldr	x8, [sp, #0x440]
100023bcc:     	stur	x8, [x29, #-0x70]
100023bd0:     	add	x0, sp, #0x420
100023bd4:     	sub	x1, x29, #0x90
100023bd8:     	sub	x2, x29, #0x90
100023bdc:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023be0:     	ldr	q0, [sp, #0x420]
100023be4:     	ldr	q1, [sp, #0x430]
100023be8:     	stp	q0, q1, [x29, #-0x90]
100023bec:     	ldr	x8, [sp, #0x440]
100023bf0:     	stur	x8, [x29, #-0x70]
100023bf4:     	add	x0, sp, #0x420
100023bf8:     	sub	x1, x29, #0x90
100023bfc:     	sub	x2, x29, #0x90
100023c00:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023c04:     	ldr	q0, [sp, #0x420]
100023c08:     	ldr	q1, [sp, #0x430]
100023c0c:     	stp	q0, q1, [x29, #-0x90]
100023c10:     	ldr	x8, [sp, #0x440]
100023c14:     	stur	x8, [x29, #-0x70]
100023c18:     	add	x0, sp, #0x420
100023c1c:     	sub	x1, x29, #0x90
100023c20:     	sub	x2, x29, #0x90
100023c24:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023c28:     	ldr	q0, [sp, #0x420]
100023c2c:     	ldr	q1, [sp, #0x430]
100023c30:     	stp	q0, q1, [x29, #-0x90]
100023c34:     	ldr	x8, [sp, #0x440]
100023c38:     	stur	x8, [x29, #-0x70]
100023c3c:     	add	x0, sp, #0x420
100023c40:     	sub	x1, x29, #0x90
100023c44:     	sub	x2, x29, #0x90
100023c48:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023c4c:     	ldr	q0, [sp, #0x420]
100023c50:     	ldr	q1, [sp, #0x430]
100023c54:     	stp	q0, q1, [x29, #-0x90]
100023c58:     	ldr	x8, [sp, #0x440]
100023c5c:     	stur	x8, [x29, #-0x70]
100023c60:     	add	x0, sp, #0x420
100023c64:     	sub	x1, x29, #0x90
100023c68:     	sub	x2, x29, #0x90
100023c6c:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023c70:     	ldr	q0, [sp, #0x420]
100023c74:     	ldr	q1, [sp, #0x430]
100023c78:     	stp	q0, q1, [x29, #-0x90]
100023c7c:     	ldr	x8, [sp, #0x440]
100023c80:     	stur	x8, [x29, #-0x70]
100023c84:     	add	x0, sp, #0x420
100023c88:     	sub	x1, x29, #0x90
100023c8c:     	sub	x2, x29, #0x90
100023c90:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023c94:     	ldr	q0, [sp, #0x420]
100023c98:     	ldr	q1, [sp, #0x430]
100023c9c:     	stp	q0, q1, [x29, #-0x90]
100023ca0:     	ldr	x8, [sp, #0x440]
100023ca4:     	stur	x8, [x29, #-0x70]
100023ca8:     	add	x0, sp, #0x420
100023cac:     	sub	x1, x29, #0x90
100023cb0:     	sub	x2, x29, #0x90
100023cb4:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023cb8:     	add	x0, sp, #0x2e0
100023cbc:     	add	x1, sp, #0x420
100023cc0:     	add	x2, sp, #0x2b8
100023cc4:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023cc8:     	add	x0, sp, #0x448
100023ccc:     	add	x1, sp, #0x2e0
100023cd0:     	add	x2, sp, #0x2e0
100023cd4:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023cd8:     	ldp	q0, q1, [x20, #0x280]
100023cdc:     	stp	q0, q1, [x29, #-0x90]
100023ce0:     	ldr	x8, [sp, #0x468]
100023ce4:     	stur	x8, [x29, #-0x70]
100023ce8:     	add	x0, sp, #0x448
100023cec:     	sub	x1, x29, #0x90
100023cf0:     	sub	x2, x29, #0x90
100023cf4:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023cf8:     	ldp	q0, q1, [x20, #0x280]
100023cfc:     	stp	q0, q1, [x29, #-0x90]
100023d00:     	ldr	x8, [sp, #0x468]
100023d04:     	stur	x8, [x29, #-0x70]
100023d08:     	add	x0, sp, #0x448
100023d0c:     	sub	x1, x29, #0x90
100023d10:     	sub	x2, x29, #0x90
100023d14:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023d18:     	ldp	q0, q1, [x20, #0x280]
100023d1c:     	stp	q0, q1, [x29, #-0x90]
100023d20:     	ldr	x8, [sp, #0x468]
100023d24:     	stur	x8, [x29, #-0x70]
100023d28:     	add	x0, sp, #0x448
100023d2c:     	sub	x1, x29, #0x90
100023d30:     	sub	x2, x29, #0x90
100023d34:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023d38:     	ldp	q0, q1, [x20, #0x280]
100023d3c:     	stp	q0, q1, [x29, #-0x90]
100023d40:     	ldr	x8, [sp, #0x468]
100023d44:     	stur	x8, [x29, #-0x70]
100023d48:     	add	x0, sp, #0x448
100023d4c:     	sub	x1, x29, #0x90
100023d50:     	sub	x2, x29, #0x90
100023d54:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023d58:     	ldp	q0, q1, [x20, #0x280]
100023d5c:     	stp	q0, q1, [x29, #-0x90]
100023d60:     	ldr	x8, [sp, #0x468]
100023d64:     	stur	x8, [x29, #-0x70]
100023d68:     	add	x0, sp, #0x448
100023d6c:     	sub	x1, x29, #0x90
100023d70:     	sub	x2, x29, #0x90
100023d74:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023d78:     	ldp	q0, q1, [x20, #0x280]
100023d7c:     	stp	q0, q1, [x29, #-0x90]
100023d80:     	ldr	x8, [sp, #0x468]
100023d84:     	stur	x8, [x29, #-0x70]
100023d88:     	add	x0, sp, #0x448
100023d8c:     	sub	x1, x29, #0x90
100023d90:     	sub	x2, x29, #0x90
100023d94:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023d98:     	ldp	q0, q1, [x20, #0x280]
100023d9c:     	stp	q0, q1, [x29, #-0x90]
100023da0:     	ldr	x8, [sp, #0x468]
100023da4:     	stur	x8, [x29, #-0x70]
100023da8:     	add	x0, sp, #0x448
100023dac:     	sub	x1, x29, #0x90
100023db0:     	sub	x2, x29, #0x90
100023db4:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023db8:     	ldp	q0, q1, [x20, #0x280]
100023dbc:     	stp	q0, q1, [x29, #-0x90]
100023dc0:     	ldr	x8, [sp, #0x468]
100023dc4:     	stur	x8, [x29, #-0x70]
100023dc8:     	add	x0, sp, #0x448
100023dcc:     	sub	x1, x29, #0x90
100023dd0:     	sub	x2, x29, #0x90
100023dd4:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023dd8:     	ldp	q0, q1, [x20, #0x280]
100023ddc:     	stp	q0, q1, [x29, #-0x90]
100023de0:     	ldr	x8, [sp, #0x468]
100023de4:     	stur	x8, [x29, #-0x70]
100023de8:     	add	x0, sp, #0x448
100023dec:     	sub	x1, x29, #0x90
100023df0:     	sub	x2, x29, #0x90
100023df4:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023df8:     	ldp	q0, q1, [x20, #0x280]
100023dfc:     	stp	q0, q1, [x29, #-0x90]
100023e00:     	ldr	x8, [sp, #0x468]
100023e04:     	stur	x8, [x29, #-0x70]
100023e08:     	add	x0, sp, #0x448
100023e0c:     	sub	x1, x29, #0x90
100023e10:     	sub	x2, x29, #0x90
100023e14:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023e18:     	ldp	q0, q1, [x20, #0x280]
100023e1c:     	stp	q0, q1, [x29, #-0x90]
100023e20:     	ldr	x8, [sp, #0x468]
100023e24:     	stur	x8, [x29, #-0x70]
100023e28:     	add	x0, sp, #0x448
100023e2c:     	sub	x1, x29, #0x90
100023e30:     	sub	x2, x29, #0x90
100023e34:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023e38:     	ldp	q0, q1, [x20, #0x280]
100023e3c:     	stp	q0, q1, [x29, #-0x90]
100023e40:     	ldr	x8, [sp, #0x468]
100023e44:     	stur	x8, [x29, #-0x70]
100023e48:     	add	x0, sp, #0x448
100023e4c:     	sub	x1, x29, #0x90
100023e50:     	sub	x2, x29, #0x90
100023e54:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023e58:     	ldp	q0, q1, [x20, #0x280]
100023e5c:     	stp	q0, q1, [x29, #-0x90]
100023e60:     	ldr	x8, [sp, #0x468]
100023e64:     	stur	x8, [x29, #-0x70]
100023e68:     	add	x0, sp, #0x448
100023e6c:     	sub	x1, x29, #0x90
100023e70:     	sub	x2, x29, #0x90
100023e74:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023e78:     	ldp	q0, q1, [x20, #0x280]
100023e7c:     	stp	q0, q1, [x29, #-0x90]
100023e80:     	ldr	x8, [sp, #0x468]
100023e84:     	stur	x8, [x29, #-0x70]
100023e88:     	add	x0, sp, #0x448
100023e8c:     	sub	x1, x29, #0x90
100023e90:     	sub	x2, x29, #0x90
100023e94:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023e98:     	ldp	q0, q1, [x20, #0x280]
100023e9c:     	stp	q0, q1, [x29, #-0x90]
100023ea0:     	ldr	x8, [sp, #0x468]
100023ea4:     	stur	x8, [x29, #-0x70]
100023ea8:     	add	x0, sp, #0x448
100023eac:     	sub	x1, x29, #0x90
100023eb0:     	sub	x2, x29, #0x90
100023eb4:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023eb8:     	ldp	q0, q1, [x20, #0x280]
100023ebc:     	stp	q0, q1, [x29, #-0x90]
100023ec0:     	ldr	x8, [sp, #0x468]
100023ec4:     	stur	x8, [x29, #-0x70]
100023ec8:     	add	x0, sp, #0x448
100023ecc:     	sub	x1, x29, #0x90
100023ed0:     	sub	x2, x29, #0x90
100023ed4:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023ed8:     	ldp	q0, q1, [x20, #0x280]
100023edc:     	stp	q0, q1, [x29, #-0x90]
100023ee0:     	ldr	x8, [sp, #0x468]
100023ee4:     	stur	x8, [x29, #-0x70]
100023ee8:     	add	x0, sp, #0x448
100023eec:     	sub	x1, x29, #0x90
100023ef0:     	sub	x2, x29, #0x90
100023ef4:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023ef8:     	ldp	q0, q1, [x20, #0x280]
100023efc:     	stp	q0, q1, [x29, #-0x90]
100023f00:     	ldr	x8, [sp, #0x468]
100023f04:     	stur	x8, [x29, #-0x70]
100023f08:     	add	x0, sp, #0x448
100023f0c:     	sub	x1, x29, #0x90
100023f10:     	sub	x2, x29, #0x90
100023f14:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023f18:     	ldp	q0, q1, [x20, #0x280]
100023f1c:     	stp	q0, q1, [x29, #-0x90]
100023f20:     	ldr	x8, [sp, #0x468]
100023f24:     	stur	x8, [x29, #-0x70]
100023f28:     	add	x0, sp, #0x448
100023f2c:     	sub	x1, x29, #0x90
100023f30:     	sub	x2, x29, #0x90
100023f34:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023f38:     	add	x0, sp, #0x308
100023f3c:     	add	x1, sp, #0x448
100023f40:     	add	x2, sp, #0x2e0
100023f44:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023f48:     	ldp	q0, q1, [x20, #0x140]
100023f4c:     	stp	q0, q1, [x29, #-0x90]
100023f50:     	ldr	x8, [sp, #0x328]
100023f54:     	stur	x8, [x29, #-0x70]
100023f58:     	add	x0, sp, #0x308
100023f5c:     	sub	x1, x29, #0x90
100023f60:     	sub	x2, x29, #0x90
100023f64:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023f68:     	ldp	q0, q1, [x20, #0x140]
100023f6c:     	stp	q0, q1, [x29, #-0x90]
100023f70:     	ldr	x8, [sp, #0x328]
100023f74:     	stur	x8, [x29, #-0x70]
100023f78:     	add	x0, sp, #0x308
100023f7c:     	sub	x1, x29, #0x90
100023f80:     	sub	x2, x29, #0x90
100023f84:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023f88:     	ldp	q0, q1, [x20, #0x140]
100023f8c:     	stp	q0, q1, [x29, #-0x90]
100023f90:     	ldr	x8, [sp, #0x328]
100023f94:     	stur	x8, [x29, #-0x70]
100023f98:     	add	x0, sp, #0x308
100023f9c:     	sub	x1, x29, #0x90
100023fa0:     	sub	x2, x29, #0x90
100023fa4:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023fa8:     	ldp	q0, q1, [x20, #0x140]
100023fac:     	stp	q0, q1, [x29, #-0x90]
100023fb0:     	ldr	x8, [sp, #0x328]
100023fb4:     	stur	x8, [x29, #-0x70]
100023fb8:     	add	x0, sp, #0x308
100023fbc:     	sub	x1, x29, #0x90
100023fc0:     	sub	x2, x29, #0x90
100023fc4:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023fc8:     	ldp	q0, q1, [x20, #0x140]
100023fcc:     	stp	q0, q1, [x29, #-0x90]
100023fd0:     	ldr	x8, [sp, #0x328]
100023fd4:     	stur	x8, [x29, #-0x70]
100023fd8:     	add	x0, sp, #0x308
100023fdc:     	sub	x1, x29, #0x90
100023fe0:     	sub	x2, x29, #0x90
100023fe4:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100023fe8:     	ldp	q0, q1, [x20, #0x140]
100023fec:     	stp	q0, q1, [x29, #-0x90]
100023ff0:     	ldr	x8, [sp, #0x328]
100023ff4:     	stur	x8, [x29, #-0x70]
100023ff8:     	add	x0, sp, #0x308
100023ffc:     	sub	x1, x29, #0x90
100024000:     	sub	x2, x29, #0x90
100024004:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100024008:     	ldp	q0, q1, [x20, #0x140]
10002400c:     	stp	q0, q1, [x29, #-0x90]
100024010:     	ldr	x8, [sp, #0x328]
100024014:     	stur	x8, [x29, #-0x70]
100024018:     	add	x0, sp, #0x308
10002401c:     	sub	x1, x29, #0x90
100024020:     	sub	x2, x29, #0x90
100024024:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100024028:     	ldp	q0, q1, [x20, #0x140]
10002402c:     	stp	q0, q1, [x29, #-0x90]
100024030:     	ldr	x8, [sp, #0x328]
100024034:     	stur	x8, [x29, #-0x70]
100024038:     	add	x0, sp, #0x308
10002403c:     	sub	x1, x29, #0x90
100024040:     	sub	x2, x29, #0x90
100024044:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100024048:     	ldp	q0, q1, [x20, #0x140]
10002404c:     	stp	q0, q1, [x29, #-0x90]
100024050:     	ldr	x8, [sp, #0x328]
100024054:     	stur	x8, [x29, #-0x70]
100024058:     	add	x0, sp, #0x308
10002405c:     	sub	x1, x29, #0x90
100024060:     	sub	x2, x29, #0x90
100024064:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100024068:     	ldp	q0, q1, [x20, #0x140]
10002406c:     	stp	q0, q1, [x29, #-0x90]
100024070:     	ldr	x8, [sp, #0x328]
100024074:     	stur	x8, [x29, #-0x70]
100024078:     	add	x0, sp, #0x308
10002407c:     	sub	x1, x29, #0x90
100024080:     	sub	x2, x29, #0x90
100024084:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100024088:     	add	x0, sp, #0x330
10002408c:     	add	x1, sp, #0x308
100024090:     	add	x2, sp, #0x2b8
100024094:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100024098:     	ldp	q0, q1, [sp, #0x330]
10002409c:     	stp	q0, q1, [x29, #-0xf0]
1000240a0:     	ldr	x8, [sp, #0x350]
1000240a4:     	stur	x8, [x29, #-0xd0]
1000240a8:     	mov	w19, #0x32              ; =50
1000240ac:     	ldp	q0, q1, [x29, #-0xf0]
1000240b0:     	stp	q0, q1, [x29, #-0x90]
1000240b4:     	ldur	x8, [x29, #-0xd0]
1000240b8:     	stur	x8, [x29, #-0x70]
1000240bc:     	sub	x0, x29, #0xf0
1000240c0:     	sub	x1, x29, #0x90
1000240c4:     	sub	x2, x29, #0x90
1000240c8:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
1000240cc:     	subs	x19, x19, #0x1
1000240d0:     	b.ne	0x1000240ac <pq_slipstream::primitives::curve::x25519+0x1138>
1000240d4:     	add	x0, sp, #0x358
1000240d8:     	sub	x1, x29, #0xf0
1000240dc:     	add	x2, sp, #0x330
1000240e0:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
1000240e4:     	ldp	q0, q1, [x20, #0x190]
1000240e8:     	stp	q0, q1, [x29, #-0xc0]
1000240ec:     	ldr	x8, [sp, #0x378]
1000240f0:     	stur	x8, [x29, #-0xa0]
1000240f4:     	mov	w19, #0x64              ; =100
1000240f8:     	ldp	q0, q1, [x29, #-0xc0]
1000240fc:     	stp	q0, q1, [x29, #-0x90]
100024100:     	ldur	x8, [x29, #-0xa0]
100024104:     	stur	x8, [x29, #-0x70]
100024108:     	sub	x0, x29, #0xc0
10002410c:     	sub	x1, x29, #0x90
100024110:     	sub	x2, x29, #0x90
100024114:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100024118:     	subs	x19, x19, #0x1
10002411c:     	b.ne	0x1000240f8 <pq_slipstream::primitives::curve::x25519+0x1184>
100024120:     	add	x0, sp, #0x380
100024124:     	sub	x1, x29, #0xc0
100024128:     	add	x2, sp, #0x358
10002412c:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100024130:     	mov	w19, #0x32              ; =50
100024134:     	ldp	q0, q1, [sp, #0x380]
100024138:     	stp	q0, q1, [x29, #-0x90]
10002413c:     	ldr	x8, [sp, #0x3a0]
100024140:     	stur	x8, [x29, #-0x70]
100024144:     	add	x0, sp, #0x380
100024148:     	sub	x1, x29, #0x90
10002414c:     	sub	x2, x29, #0x90
100024150:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
100024154:     	subs	x19, x19, #0x1
100024158:     	b.ne	0x100024134 <pq_slipstream::primitives::curve::x25519+0x11c0>
10002415c:     	add	x0, sp, #0x3a8
100024160:     	add	x1, sp, #0x380
100024164:     	add	x2, sp, #0x330
100024168:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
10002416c:     	ldp	q0, q1, [x20, #0x1e0]
100024170:     	stp	q0, q1, [x29, #-0x90]
100024174:     	ldr	x8, [sp, #0x3c8]
100024178:     	stur	x8, [x29, #-0x70]
10002417c:     	add	x0, sp, #0x3a8
100024180:     	sub	x1, x29, #0x90
100024184:     	sub	x2, x29, #0x90
100024188:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
10002418c:     	ldp	q0, q1, [x20, #0x1e0]
100024190:     	stp	q0, q1, [x29, #-0x90]
100024194:     	ldr	x8, [sp, #0x3c8]
100024198:     	stur	x8, [x29, #-0x70]
10002419c:     	add	x0, sp, #0x3a8
1000241a0:     	sub	x1, x29, #0x90
1000241a4:     	sub	x2, x29, #0x90
1000241a8:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
1000241ac:     	ldp	q0, q1, [x20, #0x1e0]
1000241b0:     	stp	q0, q1, [x29, #-0x90]
1000241b4:     	ldr	x8, [sp, #0x3c8]
1000241b8:     	stur	x8, [x29, #-0x70]
1000241bc:     	add	x0, sp, #0x3a8
1000241c0:     	sub	x1, x29, #0x90
1000241c4:     	sub	x2, x29, #0x90
1000241c8:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
1000241cc:     	ldp	q0, q1, [x20, #0x1e0]
1000241d0:     	stp	q0, q1, [x29, #-0x90]
1000241d4:     	ldr	x8, [sp, #0x3c8]
1000241d8:     	stur	x8, [x29, #-0x70]
1000241dc:     	add	x0, sp, #0x3a8
1000241e0:     	sub	x1, x29, #0x90
1000241e4:     	sub	x2, x29, #0x90
1000241e8:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
1000241ec:     	ldp	q0, q1, [x20, #0x1e0]
1000241f0:     	stp	q0, q1, [x29, #-0x90]
1000241f4:     	ldr	x8, [sp, #0x3c8]
1000241f8:     	stur	x8, [x29, #-0x70]
1000241fc:     	add	x0, sp, #0x3a8
100024200:     	sub	x1, x29, #0x90
100024204:     	sub	x2, x29, #0x90
100024208:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
10002420c:     	sub	x0, x29, #0x90
100024210:     	add	x1, sp, #0x3a8
100024214:     	add	x2, sp, #0x268
100024218:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
10002421c:     	sub	x0, x29, #0xc0
100024220:     	add	x1, sp, #0x1c8
100024224:     	sub	x2, x29, #0x90
100024228:     	bl	0x100017918 <<pq_slipstream::primitives::curve::Field>::mul>
10002422c:     	sub	x1, x29, #0xc0
100024230:     	ldr	x0, [sp, #0x8]
100024234:     	bl	0x100017c18 <<pq_slipstream::primitives::curve::Field>::encode>
100024238:     	add	sp, sp, #0x510
10002423c:     	ldp	x29, x30, [sp, #0x50]
100024240:     	ldp	x20, x19, [sp, #0x40]
100024244:     	ldp	x22, x21, [sp, #0x30]
100024248:     	ldp	x24, x23, [sp, #0x20]
10002424c:     	ldp	x26, x25, [sp, #0x10]
100024250:     	ldp	x28, x27, [sp], #0x60
100024254:     	ret

