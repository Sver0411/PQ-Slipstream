# Linked ELF SHA-256 0fc259234f8889fc7b003b787c45633583b844aeed4c0f58f72ce6e5a22fcefe
/Users/mac/Desktop/win/tournament/p3_cand_D_formal_guard/target/cortex-m0/cortex_m0.elf:	file format elf32-littlearm

Disassembly of section .text:

08000348 <__aeabi_lmul>:
 8000348: b5f0         	push	{r4, r5, r6, r7, lr}
 800034a: af03         	add	r7, sp, #0xc
 800034c: 4351         	muls	r1, r2, r1
 800034e: 0c04         	lsrs	r4, r0, #0x10
 8000350: 0c15         	lsrs	r5, r2, #0x10
 8000352: 4626         	mov	r6, r4
 8000354: 436e         	muls	r6, r5, r6
 8000356: 1871         	adds	r1, r6, r1
 8000358: 4343         	muls	r3, r0, r3
 800035a: 18c9         	adds	r1, r1, r3
 800035c: b280         	uxth	r0, r0
 800035e: 4345         	muls	r5, r0, r5
 8000360: 0c2b         	lsrs	r3, r5, #0x10
 8000362: 18c9         	adds	r1, r1, r3
 8000364: b292         	uxth	r2, r2
 8000366: 4354         	muls	r4, r2, r4
 8000368: 0c23         	lsrs	r3, r4, #0x10
 800036a: 18c9         	adds	r1, r1, r3
 800036c: b2ab         	uxth	r3, r5
 800036e: 4350         	muls	r0, r2, r0
 8000370: 0c02         	lsrs	r2, r0, #0x10
 8000372: 18d2         	adds	r2, r2, r3
 8000374: b2a3         	uxth	r3, r4
 8000376: 18d2         	adds	r2, r2, r3
 8000378: 0c13         	lsrs	r3, r2, #0x10
 800037a: 18c9         	adds	r1, r1, r3
 800037c: 0412         	lsls	r2, r2, #0x10
 800037e: b280         	uxth	r0, r0
 8000380: 1810         	adds	r0, r2, r0
 8000382: bdf0         	pop	{r4, r5, r6, r7, pc}

08000a3c <__aeabi_llsl>:
 8000a3c: 4091         	lsls	r1, r2
 8000a3e: 2320         	movs	r3, #0x20
 8000a40: 1a9b         	subs	r3, r3, r2
 8000a42: b410         	push	{r4}
 8000a44: 4604         	mov	r4, r0
 8000a46: 40dc         	lsrs	r4, r3
 8000a48: 4321         	orrs	r1, r4
 8000a4a: 1e13         	subs	r3, r2, #0x0
 8000a4c: 3b20         	subs	r3, #0x20
 8000a4e: 4604         	mov	r4, r0
 8000a50: 409c         	lsls	r4, r3
 8000a52: 4321         	orrs	r1, r4
 8000a54: 4090         	lsls	r0, r2
 8000a56: bc10         	pop	{r4}
 8000a58: 4770         	bx	lr

08000a5a <__aeabi_llsr>:
 8000a5a: 40d0         	lsrs	r0, r2
 8000a5c: 2320         	movs	r3, #0x20
 8000a5e: 1a9b         	subs	r3, r3, r2
 8000a60: b410         	push	{r4}
 8000a62: 460c         	mov	r4, r1
 8000a64: 409c         	lsls	r4, r3
 8000a66: 4320         	orrs	r0, r4
 8000a68: 1e13         	subs	r3, r2, #0x0
 8000a6a: 3b20         	subs	r3, #0x20
 8000a6c: 460c         	mov	r4, r1
 8000a6e: 40dc         	lsrs	r4, r3
 8000a70: 4320         	orrs	r0, r4
 8000a72: 40d1         	lsrs	r1, r2
 8000a74: bc10         	pop	{r4}
 8000a76: 4770         	bx	lr

08000a78 <__aeabi_uidivmod>:
 8000a78: 2900         	cmp	r1, #0x0
 8000a7a: d011         	beq	0x8000aa0 <divzero>     @ imm = #0x22
 8000a7c: b410         	push	{r4}
 8000a7e: 2420         	movs	r4, #0x20
 8000a80: 2200         	movs	r2, #0x0
 8000a82: 2300         	movs	r3, #0x0
 8000a84: 0052         	lsls	r2, r2, #0x1
 8000a86: 0040         	lsls	r0, r0, #0x1
 8000a88: 415b         	adcs	r3, r3
 8000a8a: d201         	bhs	0x8000a90 <__aeabi_uidivmod+0x18> @ imm = #0x2
 8000a8c: 428b         	cmp	r3, r1
 8000a8e: d301         	blo	0x8000a94 <__aeabi_uidivmod+0x1c> @ imm = #0x2
 8000a90: 1a5b         	subs	r3, r3, r1
 8000a92: 3201         	adds	r2, #0x1
 8000a94: 3c01         	subs	r4, #0x1
 8000a96: d1f5         	bne	0x8000a84 <__aeabi_uidivmod+0xc> @ imm = #-0x16
 8000a98: 4610         	mov	r0, r2
 8000a9a: 4619         	mov	r1, r3
 8000a9c: bc10         	pop	{r4}
 8000a9e: 4770         	bx	lr
