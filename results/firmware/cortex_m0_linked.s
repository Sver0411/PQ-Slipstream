/Users/mac/Desktop/win/tournament/p3_cand_D_formal_guard/target/cortex-m0/cortex_m0.elf:	file format elf32-littlearm

Disassembly of section .text:

080000c0 <firmware>:
 80000c0: b580         	push	{r7, lr}
 80000c2: af00         	add	r7, sp, #0x0
 80000c4: f000 fc74    	bl	0x80009b0 <app_main>    @ imm = #0x8e8
 80000c8: 4817         	ldr	r0, [pc, #0x5c]         @ 0x8000128 <firmware+0x68>
 80000ca: 4918         	ldr	r1, [pc, #0x60]         @ 0x800012c <firmware+0x6c>
 80000cc: 4288         	cmp	r0, r1
 80000ce: 4602         	mov	r2, r0
 80000d0: d21e         	bhs	0x8000110 <firmware+0x50> @ imm = #0x3c
 80000d2: 4b15         	ldr	r3, [pc, #0x54]         @ 0x8000128 <firmware+0x68>
 80000d4: 4c16         	ldr	r4, [pc, #0x58]         @ 0x8000130 <firmware+0x70>
 80000d6: 681a         	ldr	r2, [r3]
 80000d8: 42a2         	cmp	r2, r4
 80000da: d118         	bne	0x800010e <firmware+0x4e> @ imm = #0x30
 80000dc: 1d1a         	adds	r2, r3, #0x4
 80000de: 428a         	cmp	r2, r1
 80000e0: d216         	bhs	0x8000110 <firmware+0x50> @ imm = #0x2c
 80000e2: 6815         	ldr	r5, [r2]
 80000e4: 42a5         	cmp	r5, r4
 80000e6: d113         	bne	0x8000110 <firmware+0x50> @ imm = #0x26
 80000e8: 461a         	mov	r2, r3
 80000ea: 3208         	adds	r2, #0x8
 80000ec: 428a         	cmp	r2, r1
 80000ee: d20f         	bhs	0x8000110 <firmware+0x50> @ imm = #0x1e
 80000f0: 6815         	ldr	r5, [r2]
 80000f2: 42a5         	cmp	r5, r4
 80000f4: d10c         	bne	0x8000110 <firmware+0x50> @ imm = #0x18
 80000f6: 461a         	mov	r2, r3
 80000f8: 320c         	adds	r2, #0xc
 80000fa: 428a         	cmp	r2, r1
 80000fc: d208         	bhs	0x8000110 <firmware+0x50> @ imm = #0x10
 80000fe: 6815         	ldr	r5, [r2]
 8000100: 42a5         	cmp	r5, r4
 8000102: d105         	bne	0x8000110 <firmware+0x50> @ imm = #0xa
 8000104: 3310         	adds	r3, #0x10
 8000106: 428b         	cmp	r3, r1
 8000108: 461a         	mov	r2, r3
 800010a: d3e4         	blo	0x80000d6 <firmware+0x16> @ imm = #-0x38
 800010c: e000         	b	0x8000110 <firmware+0x50> @ imm = #0x0
 800010e: 461a         	mov	r2, r3
 8000110: 4b08         	ldr	r3, [pc, #0x20]         @ 0x8000134 <firmware+0x74>
 8000112: 681b         	ldr	r3, [r3]
 8000114: 4c08         	ldr	r4, [pc, #0x20]         @ 0x8000138 <firmware+0x78>
 8000116: 6023         	str	r3, [r4]
 8000118: 1a8a         	subs	r2, r1, r2
 800011a: 6062         	str	r2, [r4, #0x4]
 800011c: 1a08         	subs	r0, r1, r0
 800011e: 60a0         	str	r0, [r4, #0x8]
 8000120: 4806         	ldr	r0, [pc, #0x18]         @ 0x800013c <firmware+0x7c>
 8000122: 60e0         	str	r0, [r4, #0xc]
 8000124: bf30         	wfi
 8000126: e7fd         	b	0x8000124 <firmware+0x64> @ imm = #-0x6
 8000128: a0 1d 00 20  	.word	0x20001da0
 800012c: 00 40 00 20  	.word	0x20004000
 8000130: a5 a5 a5 a5  	.word	0xa5a5a5a5
 8000134: 40 01 00 20  	.word	0x20000140
 8000138: 00 00 00 20  	.word	0x20000000
 800013c: 32 53 51 50  	.word	0x50515332

08000140 <memcmp>:
 8000140: b5b0         	push	{r4, r5, r7, lr}
 8000142: af02         	add	r7, sp, #0x8
 8000144: 4603         	mov	r3, r0
 8000146: 2000         	movs	r0, #0x0
 8000148: 2a00         	cmp	r2, #0x0
 800014a: d00d         	beq	0x8000168 <memcmp+0x28> @ imm = #0x1a
 800014c: 780c         	ldrb	r4, [r1]
 800014e: 781d         	ldrb	r5, [r3]
 8000150: 42a5         	cmp	r5, r4
 8000152: d10a         	bne	0x800016a <memcmp+0x2a> @ imm = #0x14
 8000154: 2a01         	cmp	r2, #0x1
 8000156: d007         	beq	0x8000168 <memcmp+0x28> @ imm = #0xe
 8000158: 784c         	ldrb	r4, [r1, #0x1]
 800015a: 785d         	ldrb	r5, [r3, #0x1]
 800015c: 42a5         	cmp	r5, r4
 800015e: d104         	bne	0x800016a <memcmp+0x2a> @ imm = #0x8
 8000160: 1c89         	adds	r1, r1, #0x2
 8000162: 1c9b         	adds	r3, r3, #0x2
 8000164: 1e92         	subs	r2, r2, #0x2
 8000166: d1f1         	bne	0x800014c <memcmp+0xc>  @ imm = #-0x1e
 8000168: bdb0         	pop	{r4, r5, r7, pc}
 800016a: 1b28         	subs	r0, r5, r4
 800016c: bdb0         	pop	{r4, r5, r7, pc}

0800016e <__aeabi_memcpy>:
 800016e: b5f0         	push	{r4, r5, r6, r7, lr}
 8000170: af03         	add	r7, sp, #0xc
 8000172: b081         	sub	sp, #0x4
 8000174: 2a00         	cmp	r2, #0x0
 8000176: d025         	beq	0x80001c4 <__aeabi_memcpy+0x56> @ imm = #0x4a
 8000178: 2403         	movs	r4, #0x3
 800017a: 4613         	mov	r3, r2
 800017c: 4023         	ands	r3, r4
 800017e: 9300         	str	r3, [sp]
 8000180: 2a04         	cmp	r2, #0x4
 8000182: d201         	bhs	0x8000188 <__aeabi_memcpy+0x1a> @ imm = #0x2
 8000184: 2400         	movs	r4, #0x0
 8000186: e00e         	b	0x80001a6 <__aeabi_memcpy+0x38> @ imm = #0x1c
 8000188: 43a2         	bics	r2, r4
 800018a: 2400         	movs	r4, #0x0
 800018c: 5d0d         	ldrb	r5, [r1, r4]
 800018e: 5505         	strb	r5, [r0, r4]
 8000190: 1905         	adds	r5, r0, r4
 8000192: 190e         	adds	r6, r1, r4
 8000194: 7873         	ldrb	r3, [r6, #0x1]
 8000196: 706b         	strb	r3, [r5, #0x1]
 8000198: 78b3         	ldrb	r3, [r6, #0x2]
 800019a: 70ab         	strb	r3, [r5, #0x2]
 800019c: 78f3         	ldrb	r3, [r6, #0x3]
 800019e: 70eb         	strb	r3, [r5, #0x3]
 80001a0: 1d24         	adds	r4, r4, #0x4
 80001a2: 42a2         	cmp	r2, r4
 80001a4: d1f2         	bne	0x800018c <__aeabi_memcpy+0x1e> @ imm = #-0x1c
 80001a6: 9d00         	ldr	r5, [sp]
 80001a8: 2d00         	cmp	r5, #0x0
 80001aa: d00b         	beq	0x80001c4 <__aeabi_memcpy+0x56> @ imm = #0x16
 80001ac: 5d0a         	ldrb	r2, [r1, r4]
 80001ae: 5502         	strb	r2, [r0, r4]
 80001b0: 2d01         	cmp	r5, #0x1
 80001b2: d007         	beq	0x80001c4 <__aeabi_memcpy+0x56> @ imm = #0xe
 80001b4: 1c62         	adds	r2, r4, #0x1
 80001b6: 5c8b         	ldrb	r3, [r1, r2]
 80001b8: 5483         	strb	r3, [r0, r2]
 80001ba: 2d02         	cmp	r5, #0x2
 80001bc: d002         	beq	0x80001c4 <__aeabi_memcpy+0x56> @ imm = #0x4
 80001be: 1ca2         	adds	r2, r4, #0x2
 80001c0: 5c89         	ldrb	r1, [r1, r2]
 80001c2: 5481         	strb	r1, [r0, r2]
 80001c4: b001         	add	sp, #0x4
 80001c6: bdf0         	pop	{r4, r5, r6, r7, pc}

080001c8 <__aeabi_memcpy4>:
 80001c8: b5f0         	push	{r4, r5, r6, r7, lr}
 80001ca: af03         	add	r7, sp, #0xc
 80001cc: b081         	sub	sp, #0x4
 80001ce: 2a00         	cmp	r2, #0x0
 80001d0: d025         	beq	0x800021e <__aeabi_memcpy4+0x56> @ imm = #0x4a
 80001d2: 2403         	movs	r4, #0x3
 80001d4: 4613         	mov	r3, r2
 80001d6: 4023         	ands	r3, r4
 80001d8: 9300         	str	r3, [sp]
 80001da: 2a04         	cmp	r2, #0x4
 80001dc: d201         	bhs	0x80001e2 <__aeabi_memcpy4+0x1a> @ imm = #0x2
 80001de: 2400         	movs	r4, #0x0
 80001e0: e00e         	b	0x8000200 <__aeabi_memcpy4+0x38> @ imm = #0x1c
 80001e2: 43a2         	bics	r2, r4
 80001e4: 2400         	movs	r4, #0x0
 80001e6: 5d0d         	ldrb	r5, [r1, r4]
 80001e8: 5505         	strb	r5, [r0, r4]
 80001ea: 1905         	adds	r5, r0, r4
 80001ec: 190e         	adds	r6, r1, r4
 80001ee: 7873         	ldrb	r3, [r6, #0x1]
 80001f0: 706b         	strb	r3, [r5, #0x1]
 80001f2: 78b3         	ldrb	r3, [r6, #0x2]
 80001f4: 70ab         	strb	r3, [r5, #0x2]
 80001f6: 78f3         	ldrb	r3, [r6, #0x3]
 80001f8: 70eb         	strb	r3, [r5, #0x3]
 80001fa: 1d24         	adds	r4, r4, #0x4
 80001fc: 42a2         	cmp	r2, r4
 80001fe: d1f2         	bne	0x80001e6 <__aeabi_memcpy4+0x1e> @ imm = #-0x1c
 8000200: 9d00         	ldr	r5, [sp]
 8000202: 2d00         	cmp	r5, #0x0
 8000204: d00b         	beq	0x800021e <__aeabi_memcpy4+0x56> @ imm = #0x16
 8000206: 5d0a         	ldrb	r2, [r1, r4]
 8000208: 5502         	strb	r2, [r0, r4]
 800020a: 2d01         	cmp	r5, #0x1
 800020c: d007         	beq	0x800021e <__aeabi_memcpy4+0x56> @ imm = #0xe
 800020e: 1c62         	adds	r2, r4, #0x1
 8000210: 5c8b         	ldrb	r3, [r1, r2]
 8000212: 5483         	strb	r3, [r0, r2]
 8000214: 2d02         	cmp	r5, #0x2
 8000216: d002         	beq	0x800021e <__aeabi_memcpy4+0x56> @ imm = #0x4
 8000218: 1ca2         	adds	r2, r4, #0x2
 800021a: 5c89         	ldrb	r1, [r1, r2]
 800021c: 5481         	strb	r1, [r0, r2]
 800021e: b001         	add	sp, #0x4
 8000220: bdf0         	pop	{r4, r5, r6, r7, pc}

08000222 <__aeabi_memcpy8>:
 8000222: b5f0         	push	{r4, r5, r6, r7, lr}
 8000224: af03         	add	r7, sp, #0xc
 8000226: b081         	sub	sp, #0x4
 8000228: 2a00         	cmp	r2, #0x0
 800022a: d025         	beq	0x8000278 <__aeabi_memcpy8+0x56> @ imm = #0x4a
 800022c: 2403         	movs	r4, #0x3
 800022e: 4613         	mov	r3, r2
 8000230: 4023         	ands	r3, r4
 8000232: 9300         	str	r3, [sp]
 8000234: 2a04         	cmp	r2, #0x4
 8000236: d201         	bhs	0x800023c <__aeabi_memcpy8+0x1a> @ imm = #0x2
 8000238: 2400         	movs	r4, #0x0
 800023a: e00e         	b	0x800025a <__aeabi_memcpy8+0x38> @ imm = #0x1c
 800023c: 43a2         	bics	r2, r4
 800023e: 2400         	movs	r4, #0x0
 8000240: 5d0d         	ldrb	r5, [r1, r4]
 8000242: 5505         	strb	r5, [r0, r4]
 8000244: 1905         	adds	r5, r0, r4
 8000246: 190e         	adds	r6, r1, r4
 8000248: 7873         	ldrb	r3, [r6, #0x1]
 800024a: 706b         	strb	r3, [r5, #0x1]
 800024c: 78b3         	ldrb	r3, [r6, #0x2]
 800024e: 70ab         	strb	r3, [r5, #0x2]
 8000250: 78f3         	ldrb	r3, [r6, #0x3]
 8000252: 70eb         	strb	r3, [r5, #0x3]
 8000254: 1d24         	adds	r4, r4, #0x4
 8000256: 42a2         	cmp	r2, r4
 8000258: d1f2         	bne	0x8000240 <__aeabi_memcpy8+0x1e> @ imm = #-0x1c
 800025a: 9d00         	ldr	r5, [sp]
 800025c: 2d00         	cmp	r5, #0x0
 800025e: d00b         	beq	0x8000278 <__aeabi_memcpy8+0x56> @ imm = #0x16
 8000260: 5d0a         	ldrb	r2, [r1, r4]
 8000262: 5502         	strb	r2, [r0, r4]
 8000264: 2d01         	cmp	r5, #0x1
 8000266: d007         	beq	0x8000278 <__aeabi_memcpy8+0x56> @ imm = #0xe
 8000268: 1c62         	adds	r2, r4, #0x1
 800026a: 5c8b         	ldrb	r3, [r1, r2]
 800026c: 5483         	strb	r3, [r0, r2]
 800026e: 2d02         	cmp	r5, #0x2
 8000270: d002         	beq	0x8000278 <__aeabi_memcpy8+0x56> @ imm = #0x4
 8000272: 1ca2         	adds	r2, r4, #0x2
 8000274: 5c89         	ldrb	r1, [r1, r2]
 8000276: 5481         	strb	r1, [r0, r2]
 8000278: b001         	add	sp, #0x4
 800027a: bdf0         	pop	{r4, r5, r6, r7, pc}

0800027c <__aeabi_memclr>:
 800027c: b5b0         	push	{r4, r5, r7, lr}
 800027e: af02         	add	r7, sp, #0x8
 8000280: 2900         	cmp	r1, #0x0
 8000282: d01c         	beq	0x80002be <__aeabi_memclr+0x42> @ imm = #0x38
 8000284: 2303         	movs	r3, #0x3
 8000286: 460a         	mov	r2, r1
 8000288: 401a         	ands	r2, r3
 800028a: 2904         	cmp	r1, #0x4
 800028c: d201         	bhs	0x8000292 <__aeabi_memclr+0x16> @ imm = #0x2
 800028e: 2300         	movs	r3, #0x0
 8000290: e00a         	b	0x80002a8 <__aeabi_memclr+0x2c> @ imm = #0x14
 8000292: 4399         	bics	r1, r3
 8000294: 2400         	movs	r4, #0x0
 8000296: 4623         	mov	r3, r4
 8000298: 54c4         	strb	r4, [r0, r3]
 800029a: 18c5         	adds	r5, r0, r3
 800029c: 70ec         	strb	r4, [r5, #0x3]
 800029e: 70ac         	strb	r4, [r5, #0x2]
 80002a0: 706c         	strb	r4, [r5, #0x1]
 80002a2: 1d1b         	adds	r3, r3, #0x4
 80002a4: 4299         	cmp	r1, r3
 80002a6: d1f7         	bne	0x8000298 <__aeabi_memclr+0x1c> @ imm = #-0x12
 80002a8: 2a00         	cmp	r2, #0x0
 80002aa: d008         	beq	0x80002be <__aeabi_memclr+0x42> @ imm = #0x10
 80002ac: 2100         	movs	r1, #0x0
 80002ae: 54c1         	strb	r1, [r0, r3]
 80002b0: 2a01         	cmp	r2, #0x1
 80002b2: d004         	beq	0x80002be <__aeabi_memclr+0x42> @ imm = #0x8
 80002b4: 18c0         	adds	r0, r0, r3
 80002b6: 7041         	strb	r1, [r0, #0x1]
 80002b8: 2a02         	cmp	r2, #0x2
 80002ba: d000         	beq	0x80002be <__aeabi_memclr+0x42> @ imm = #0x0
 80002bc: 7081         	strb	r1, [r0, #0x2]
 80002be: bdb0         	pop	{r4, r5, r7, pc}

080002c0 <__aeabi_memclr4>:
 80002c0: b5b0         	push	{r4, r5, r7, lr}
 80002c2: af02         	add	r7, sp, #0x8
 80002c4: 2900         	cmp	r1, #0x0
 80002c6: d01c         	beq	0x8000302 <__aeabi_memclr4+0x42> @ imm = #0x38
 80002c8: 2303         	movs	r3, #0x3
 80002ca: 460a         	mov	r2, r1
 80002cc: 401a         	ands	r2, r3
 80002ce: 2904         	cmp	r1, #0x4
 80002d0: d201         	bhs	0x80002d6 <__aeabi_memclr4+0x16> @ imm = #0x2
 80002d2: 2300         	movs	r3, #0x0
 80002d4: e00a         	b	0x80002ec <__aeabi_memclr4+0x2c> @ imm = #0x14
 80002d6: 4399         	bics	r1, r3
 80002d8: 2400         	movs	r4, #0x0
 80002da: 4623         	mov	r3, r4
 80002dc: 54c4         	strb	r4, [r0, r3]
 80002de: 18c5         	adds	r5, r0, r3
 80002e0: 70ec         	strb	r4, [r5, #0x3]
 80002e2: 70ac         	strb	r4, [r5, #0x2]
 80002e4: 706c         	strb	r4, [r5, #0x1]
 80002e6: 1d1b         	adds	r3, r3, #0x4
 80002e8: 4299         	cmp	r1, r3
 80002ea: d1f7         	bne	0x80002dc <__aeabi_memclr4+0x1c> @ imm = #-0x12
 80002ec: 2a00         	cmp	r2, #0x0
 80002ee: d008         	beq	0x8000302 <__aeabi_memclr4+0x42> @ imm = #0x10
 80002f0: 2100         	movs	r1, #0x0
 80002f2: 54c1         	strb	r1, [r0, r3]
 80002f4: 2a01         	cmp	r2, #0x1
 80002f6: d004         	beq	0x8000302 <__aeabi_memclr4+0x42> @ imm = #0x8
 80002f8: 18c0         	adds	r0, r0, r3
 80002fa: 7041         	strb	r1, [r0, #0x1]
 80002fc: 2a02         	cmp	r2, #0x2
 80002fe: d000         	beq	0x8000302 <__aeabi_memclr4+0x42> @ imm = #0x0
 8000300: 7081         	strb	r1, [r0, #0x2]
 8000302: bdb0         	pop	{r4, r5, r7, pc}

08000304 <__aeabi_memclr8>:
 8000304: b5b0         	push	{r4, r5, r7, lr}
 8000306: af02         	add	r7, sp, #0x8
 8000308: 2900         	cmp	r1, #0x0
 800030a: d01c         	beq	0x8000346 <__aeabi_memclr8+0x42> @ imm = #0x38
 800030c: 2303         	movs	r3, #0x3
 800030e: 460a         	mov	r2, r1
 8000310: 401a         	ands	r2, r3
 8000312: 2904         	cmp	r1, #0x4
 8000314: d201         	bhs	0x800031a <__aeabi_memclr8+0x16> @ imm = #0x2
 8000316: 2300         	movs	r3, #0x0
 8000318: e00a         	b	0x8000330 <__aeabi_memclr8+0x2c> @ imm = #0x14
 800031a: 4399         	bics	r1, r3
 800031c: 2400         	movs	r4, #0x0
 800031e: 4623         	mov	r3, r4
 8000320: 54c4         	strb	r4, [r0, r3]
 8000322: 18c5         	adds	r5, r0, r3
 8000324: 70ec         	strb	r4, [r5, #0x3]
 8000326: 70ac         	strb	r4, [r5, #0x2]
 8000328: 706c         	strb	r4, [r5, #0x1]
 800032a: 1d1b         	adds	r3, r3, #0x4
 800032c: 4299         	cmp	r1, r3
 800032e: d1f7         	bne	0x8000320 <__aeabi_memclr8+0x1c> @ imm = #-0x12
 8000330: 2a00         	cmp	r2, #0x0
 8000332: d008         	beq	0x8000346 <__aeabi_memclr8+0x42> @ imm = #0x10
 8000334: 2100         	movs	r1, #0x0
 8000336: 54c1         	strb	r1, [r0, r3]
 8000338: 2a01         	cmp	r2, #0x1
 800033a: d004         	beq	0x8000346 <__aeabi_memclr8+0x42> @ imm = #0x8
 800033c: 18c0         	adds	r0, r0, r3
 800033e: 7041         	strb	r1, [r0, #0x1]
 8000340: 2a02         	cmp	r2, #0x2
 8000342: d000         	beq	0x8000346 <__aeabi_memclr8+0x42> @ imm = #0x0
 8000344: 7081         	strb	r1, [r0, #0x2]
 8000346: bdb0         	pop	{r4, r5, r7, pc}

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

08000384 <__aeabi_memmove>:
 8000384: b5f0         	push	{r4, r5, r6, r7, lr}
 8000386: af03         	add	r7, sp, #0xc
 8000388: b081         	sub	sp, #0x4
 800038a: 4288         	cmp	r0, r1
 800038c: d924         	bls	0x80003d8 <__aeabi_memmove+0x54> @ imm = #0x48
 800038e: 2a00         	cmp	r2, #0x0
 8000390: d020         	beq	0x80003d4 <__aeabi_memmove+0x50> @ imm = #0x40
 8000392: 2403         	movs	r4, #0x3
 8000394: 4014         	ands	r4, r2
 8000396: 4613         	mov	r3, r2
 8000398: d00c         	beq	0x80003b4 <__aeabi_memmove+0x30> @ imm = #0x18
 800039a: 1e53         	subs	r3, r2, #0x1
 800039c: 5ccd         	ldrb	r5, [r1, r3]
 800039e: 54c5         	strb	r5, [r0, r3]
 80003a0: 2c01         	cmp	r4, #0x1
 80003a2: d007         	beq	0x80003b4 <__aeabi_memmove+0x30> @ imm = #0xe
 80003a4: 1e93         	subs	r3, r2, #0x2
 80003a6: 5ccd         	ldrb	r5, [r1, r3]
 80003a8: 54c5         	strb	r5, [r0, r3]
 80003aa: 2c02         	cmp	r4, #0x2
 80003ac: d002         	beq	0x80003b4 <__aeabi_memmove+0x30> @ imm = #0x4
 80003ae: 1ed3         	subs	r3, r2, #0x3
 80003b0: 5ccc         	ldrb	r4, [r1, r3]
 80003b2: 54c4         	strb	r4, [r0, r3]
 80003b4: 2a04         	cmp	r2, #0x4
 80003b6: d30d         	blo	0x80003d4 <__aeabi_memmove+0x50> @ imm = #0x1a
 80003b8: 1f09         	subs	r1, r1, #0x4
 80003ba: 1f00         	subs	r0, r0, #0x4
 80003bc: 18c2         	adds	r2, r0, r3
 80003be: 18cc         	adds	r4, r1, r3
 80003c0: 78e5         	ldrb	r5, [r4, #0x3]
 80003c2: 70d5         	strb	r5, [r2, #0x3]
 80003c4: 78a5         	ldrb	r5, [r4, #0x2]
 80003c6: 7095         	strb	r5, [r2, #0x2]
 80003c8: 7864         	ldrb	r4, [r4, #0x1]
 80003ca: 7054         	strb	r4, [r2, #0x1]
 80003cc: 5cca         	ldrb	r2, [r1, r3]
 80003ce: 54c2         	strb	r2, [r0, r3]
 80003d0: 1f1b         	subs	r3, r3, #0x4
 80003d2: d1f3         	bne	0x80003bc <__aeabi_memmove+0x38> @ imm = #-0x1a
 80003d4: b001         	add	sp, #0x4
 80003d6: bdf0         	pop	{r4, r5, r6, r7, pc}
 80003d8: 2a00         	cmp	r2, #0x0
 80003da: d0fb         	beq	0x80003d4 <__aeabi_memmove+0x50> @ imm = #-0xa
 80003dc: 2403         	movs	r4, #0x3
 80003de: 4613         	mov	r3, r2
 80003e0: 4023         	ands	r3, r4
 80003e2: 9300         	str	r3, [sp]
 80003e4: 2a04         	cmp	r2, #0x4
 80003e6: d201         	bhs	0x80003ec <__aeabi_memmove+0x68> @ imm = #0x2
 80003e8: 2400         	movs	r4, #0x0
 80003ea: e00e         	b	0x800040a <__aeabi_memmove+0x86> @ imm = #0x1c
 80003ec: 43a2         	bics	r2, r4
 80003ee: 2400         	movs	r4, #0x0
 80003f0: 5d0d         	ldrb	r5, [r1, r4]
 80003f2: 5505         	strb	r5, [r0, r4]
 80003f4: 1905         	adds	r5, r0, r4
 80003f6: 190e         	adds	r6, r1, r4
 80003f8: 7873         	ldrb	r3, [r6, #0x1]
 80003fa: 706b         	strb	r3, [r5, #0x1]
 80003fc: 78b3         	ldrb	r3, [r6, #0x2]
 80003fe: 70ab         	strb	r3, [r5, #0x2]
 8000400: 78f3         	ldrb	r3, [r6, #0x3]
 8000402: 70eb         	strb	r3, [r5, #0x3]
 8000404: 1d24         	adds	r4, r4, #0x4
 8000406: 42a2         	cmp	r2, r4
 8000408: d1f2         	bne	0x80003f0 <__aeabi_memmove+0x6c> @ imm = #-0x1c
 800040a: 9d00         	ldr	r5, [sp]
 800040c: 2d00         	cmp	r5, #0x0
 800040e: d0e1         	beq	0x80003d4 <__aeabi_memmove+0x50> @ imm = #-0x3e
 8000410: 5d0a         	ldrb	r2, [r1, r4]
 8000412: 5502         	strb	r2, [r0, r4]
 8000414: 2d01         	cmp	r5, #0x1
 8000416: d0dd         	beq	0x80003d4 <__aeabi_memmove+0x50> @ imm = #-0x46
 8000418: 1c62         	adds	r2, r4, #0x1
 800041a: 5c8b         	ldrb	r3, [r1, r2]
 800041c: 5483         	strb	r3, [r0, r2]
 800041e: 2d02         	cmp	r5, #0x2
 8000420: d0d8         	beq	0x80003d4 <__aeabi_memmove+0x50> @ imm = #-0x50
 8000422: 1ca2         	adds	r2, r4, #0x2
 8000424: 5c89         	ldrb	r1, [r1, r2]
 8000426: 5481         	strb	r1, [r0, r2]
 8000428: b001         	add	sp, #0x4
 800042a: bdf0         	pop	{r4, r5, r6, r7, pc}

0800042c <pqs_consumer_run>:
 800042c: b5f0         	push	{r4, r5, r6, r7, lr}
 800042e: af03         	add	r7, sp, #0xc
 8000430: b08f         	sub	sp, #0x3c
 8000432: 9008         	str	r0, [sp, #0x20]
 8000434: 200c         	movs	r0, #0xc
 8000436: 49d5         	ldr	r1, [pc, #0x354]        @ 0x800078c <pqs_consumer_run+0x360>
 8000438: 1809         	adds	r1, r1, r0
 800043a: 910e         	str	r1, [sp, #0x38]
 800043c: 390c         	subs	r1, #0xc
 800043e: 2303         	movs	r3, #0x3
 8000440: 4343         	muls	r3, r0, r3
 8000442: 461a         	mov	r2, r3
 8000444: 461e         	mov	r6, r3
 8000446: 930c         	str	r3, [sp, #0x30]
 8000448: 3a23         	subs	r2, #0x23
 800044a: 700a         	strb	r2, [r1]
 800044c: 49d0         	ldr	r1, [pc, #0x340]        @ 0x8000790 <pqs_consumer_run+0x364>
 800044e: 180a         	adds	r2, r1, r0
 8000450: 4611         	mov	r1, r2
 8000452: 4613         	mov	r3, r2
 8000454: 390c         	subs	r1, #0xc
 8000456: 4602         	mov	r2, r0
 8000458: 3a0b         	subs	r2, #0xb
 800045a: 700a         	strb	r2, [r1]
 800045c: 49cd         	ldr	r1, [pc, #0x334]        @ 0x8000794 <pqs_consumer_run+0x368>
 800045e: 1809         	adds	r1, r1, r0
 8000460: 910d         	str	r1, [sp, #0x34]
 8000462: 390c         	subs	r1, #0xc
 8000464: 2407         	movs	r4, #0x7
 8000466: 4344         	muls	r4, r0, r4
 8000468: 4622         	mov	r2, r4
 800046a: 4625         	mov	r5, r4
 800046c: 940b         	str	r4, [sp, #0x2c]
 800046e: 3a47         	subs	r2, #0x47
 8000470: 700a         	strb	r2, [r1]
 8000472: 4619         	mov	r1, r3
 8000474: 461c         	mov	r4, r3
 8000476: 390b         	subs	r1, #0xb
 8000478: 4602         	mov	r2, r0
 800047a: 3a0a         	subs	r2, #0xa
 800047c: 700a         	strb	r2, [r1]
 800047e: 9b0e         	ldr	r3, [sp, #0x38]
 8000480: 4619         	mov	r1, r3
 8000482: 390b         	subs	r1, #0xb
 8000484: 4632         	mov	r2, r6
 8000486: 3a20         	subs	r2, #0x20
 8000488: 700a         	strb	r2, [r1]
 800048a: 990d         	ldr	r1, [sp, #0x34]
 800048c: 390b         	subs	r1, #0xb
 800048e: 462a         	mov	r2, r5
 8000490: 3a40         	subs	r2, #0x40
 8000492: 700a         	strb	r2, [r1]
 8000494: 4621         	mov	r1, r4
 8000496: 390a         	subs	r1, #0xa
 8000498: 4602         	mov	r2, r0
 800049a: 3a09         	subs	r2, #0x9
 800049c: 700a         	strb	r2, [r1]
 800049e: 4619         	mov	r1, r3
 80004a0: 390a         	subs	r1, #0xa
 80004a2: 4632         	mov	r2, r6
 80004a4: 3a1d         	subs	r2, #0x1d
 80004a6: 700a         	strb	r2, [r1]
 80004a8: 990d         	ldr	r1, [sp, #0x34]
 80004aa: 390a         	subs	r1, #0xa
 80004ac: 462a         	mov	r2, r5
 80004ae: 3a39         	subs	r2, #0x39
 80004b0: 700a         	strb	r2, [r1]
 80004b2: 4621         	mov	r1, r4
 80004b4: 3909         	subs	r1, #0x9
 80004b6: 4602         	mov	r2, r0
 80004b8: 3a08         	subs	r2, #0x8
 80004ba: 700a         	strb	r2, [r1]
 80004bc: 4619         	mov	r1, r3
 80004be: 3909         	subs	r1, #0x9
 80004c0: 4632         	mov	r2, r6
 80004c2: 3a1a         	subs	r2, #0x1a
 80004c4: 700a         	strb	r2, [r1]
 80004c6: 990d         	ldr	r1, [sp, #0x34]
 80004c8: 3909         	subs	r1, #0x9
 80004ca: 462a         	mov	r2, r5
 80004cc: 3a32         	subs	r2, #0x32
 80004ce: 700a         	strb	r2, [r1]
 80004d0: 4621         	mov	r1, r4
 80004d2: 940a         	str	r4, [sp, #0x28]
 80004d4: 3908         	subs	r1, #0x8
 80004d6: 1fc2         	subs	r2, r0, #0x7
 80004d8: 700a         	strb	r2, [r1]
 80004da: 3b08         	subs	r3, #0x8
 80004dc: 4632         	mov	r2, r6
 80004de: 3a17         	subs	r2, #0x17
 80004e0: 701a         	strb	r2, [r3]
 80004e2: 9b0d         	ldr	r3, [sp, #0x34]
 80004e4: 4619         	mov	r1, r3
 80004e6: 3908         	subs	r1, #0x8
 80004e8: 462a         	mov	r2, r5
 80004ea: 3a2b         	subs	r2, #0x2b
 80004ec: 700a         	strb	r2, [r1]
 80004ee: 1fe1         	subs	r1, r4, #0x7
 80004f0: 1f82         	subs	r2, r0, #0x6
 80004f2: 700a         	strb	r2, [r1]
 80004f4: 990e         	ldr	r1, [sp, #0x38]
 80004f6: 1fca         	subs	r2, r1, #0x7
 80004f8: 9209         	str	r2, [sp, #0x24]
 80004fa: 4632         	mov	r2, r6
 80004fc: 3a14         	subs	r2, #0x14
 80004fe: 9e09         	ldr	r6, [sp, #0x24]
 8000500: 7032         	strb	r2, [r6]
 8000502: 1fde         	subs	r6, r3, #0x7
 8000504: 462a         	mov	r2, r5
 8000506: 3a24         	subs	r2, #0x24
 8000508: 7032         	strb	r2, [r6]
 800050a: 1fa6         	subs	r6, r4, #0x6
 800050c: 1f42         	subs	r2, r0, #0x5
 800050e: 7032         	strb	r2, [r6]
 8000510: 1f9e         	subs	r6, r3, #0x6
 8000512: 462a         	mov	r2, r5
 8000514: 3a1d         	subs	r2, #0x1d
 8000516: 7032         	strb	r2, [r6]
 8000518: 1f8a         	subs	r2, r1, #0x6
 800051a: 9209         	str	r2, [sp, #0x24]
 800051c: 9e0c         	ldr	r6, [sp, #0x30]
 800051e: 4632         	mov	r2, r6
 8000520: 3a11         	subs	r2, #0x11
 8000522: 9d09         	ldr	r5, [sp, #0x24]
 8000524: 702a         	strb	r2, [r5]
 8000526: 1f65         	subs	r5, r4, #0x5
 8000528: 1f02         	subs	r2, r0, #0x4
 800052a: 702a         	strb	r2, [r5]
 800052c: 1f49         	subs	r1, r1, #0x5
 800052e: 4632         	mov	r2, r6
 8000530: 3a0e         	subs	r2, #0xe
 8000532: 700a         	strb	r2, [r1]
 8000534: 1f59         	subs	r1, r3, #0x5
 8000536: 9d0b         	ldr	r5, [sp, #0x2c]
 8000538: 462a         	mov	r2, r5
 800053a: 3a16         	subs	r2, #0x16
 800053c: 700a         	strb	r2, [r1]
 800053e: 1f21         	subs	r1, r4, #0x4
 8000540: 1ec2         	subs	r2, r0, #0x3
 8000542: 700a         	strb	r2, [r1]
 8000544: 990e         	ldr	r1, [sp, #0x38]
 8000546: 1f0a         	subs	r2, r1, #0x4
 8000548: 9209         	str	r2, [sp, #0x24]
 800054a: 4632         	mov	r2, r6
 800054c: 3a0b         	subs	r2, #0xb
 800054e: 9e09         	ldr	r6, [sp, #0x24]
 8000550: 7032         	strb	r2, [r6]
 8000552: 461c         	mov	r4, r3
 8000554: 1f1b         	subs	r3, r3, #0x4
 8000556: 462a         	mov	r2, r5
 8000558: 3a0f         	subs	r2, #0xf
 800055a: 701a         	strb	r2, [r3]
 800055c: 9a0a         	ldr	r2, [sp, #0x28]
 800055e: 1ed3         	subs	r3, r2, #0x3
 8000560: 1e82         	subs	r2, r0, #0x2
 8000562: 701a         	strb	r2, [r3]
 8000564: 1eca         	subs	r2, r1, #0x3
 8000566: 9209         	str	r2, [sp, #0x24]
 8000568: 9b0c         	ldr	r3, [sp, #0x30]
 800056a: 461a         	mov	r2, r3
 800056c: 3a08         	subs	r2, #0x8
 800056e: 9d09         	ldr	r5, [sp, #0x24]
 8000570: 702a         	strb	r2, [r5]
 8000572: 1ee2         	subs	r2, r4, #0x3
 8000574: 9209         	str	r2, [sp, #0x24]
 8000576: 9d0b         	ldr	r5, [sp, #0x2c]
 8000578: 462a         	mov	r2, r5
 800057a: 3a08         	subs	r2, #0x8
 800057c: 9e09         	ldr	r6, [sp, #0x24]
 800057e: 7032         	strb	r2, [r6]
 8000580: 990a         	ldr	r1, [sp, #0x28]
 8000582: 1e8a         	subs	r2, r1, #0x2
 8000584: 9209         	str	r2, [sp, #0x24]
 8000586: 1e42         	subs	r2, r0, #0x1
 8000588: 9e09         	ldr	r6, [sp, #0x24]
 800058a: 7032         	strb	r2, [r6]
 800058c: 9a0e         	ldr	r2, [sp, #0x38]
 800058e: 1e96         	subs	r6, r2, #0x2
 8000590: 1f5a         	subs	r2, r3, #0x5
 8000592: 7032         	strb	r2, [r6]
 8000594: 1ea6         	subs	r6, r4, #0x2
 8000596: 1e6a         	subs	r2, r5, #0x1
 8000598: 7032         	strb	r2, [r6]
 800059a: 1e49         	subs	r1, r1, #0x1
 800059c: 7008         	strb	r0, [r1]
 800059e: 990e         	ldr	r1, [sp, #0x38]
 80005a0: 1e49         	subs	r1, r1, #0x1
 80005a2: 1e9a         	subs	r2, r3, #0x2
 80005a4: 700a         	strb	r2, [r1]
 80005a6: 1e61         	subs	r1, r4, #0x1
 80005a8: 1daa         	adds	r2, r5, #0x6
 80005aa: 700a         	strb	r2, [r1]
 80005ac: 300c         	adds	r0, #0xc
 80005ae: 286c         	cmp	r0, #0x6c
 80005b0: d000         	beq	0x80005b4 <pqs_consumer_run+0x188> @ imm = #0x0
 80005b2: e740         	b	0x8000436 <pqs_consumer_run+0xa> @ imm = #-0x180
 80005b4: 9c08         	ldr	r4, [sp, #0x20]
 80005b6: 09a0         	lsrs	r0, r4, #0x6
 80005b8: 4af5         	ldr	r2, [pc, #0x3d4]        @ 0x8000990 <pqs_consumer_run+0x564>
 80005ba: 7010         	strb	r0, [r2]
 80005bc: 48f5         	ldr	r0, [pc, #0x3d4]        @ 0x8000994 <pqs_consumer_run+0x568>
 80005be: 4621         	mov	r1, r4
 80005c0: f000 fb7a    	bl	0x8000cb8 <pqs_client_init> @ imm = #0x6f4
 80005c4: 2800         	cmp	r0, #0x0
 80005c6: d001         	beq	0x80005cc <pqs_consumer_run+0x1a0> @ imm = #0x2
 80005c8: 2614         	movs	r6, #0x14
 80005ca: e05d         	b	0x8000688 <pqs_consumer_run+0x25c> @ imm = #0xba
 80005cc: 48f2         	ldr	r0, [pc, #0x3c8]        @ 0x8000998 <pqs_consumer_run+0x56c>
 80005ce: f000 fd71    	bl	0x80010b4 <pqs_server_init_ranked> @ imm = #0xae2
 80005d2: 2800         	cmp	r0, #0x0
 80005d4: d001         	beq	0x80005da <pqs_consumer_run+0x1ae> @ imm = #0x2
 80005d6: 2615         	movs	r6, #0x15
 80005d8: e056         	b	0x8000688 <pqs_consumer_run+0x25c> @ imm = #0xac
 80005da: 48f0         	ldr	r0, [pc, #0x3c0]        @ 0x800099c <pqs_consumer_run+0x570>
 80005dc: 49f0         	ldr	r1, [pc, #0x3c0]        @ 0x80009a0 <pqs_consumer_run+0x574>
 80005de: f000 fd4f    	bl	0x8001080 <pqs_guard_init> @ imm = #0xa9e
 80005e2: 2800         	cmp	r0, #0x0
 80005e4: d001         	beq	0x80005ea <pqs_consumer_run+0x1be> @ imm = #0x2
 80005e6: 2616         	movs	r6, #0x16
 80005e8: e04e         	b	0x8000688 <pqs_consumer_run+0x25c> @ imm = #0x9c
 80005ea: 48ee         	ldr	r0, [pc, #0x3b8]        @ 0x80009a4 <pqs_consumer_run+0x578>
 80005ec: 9002         	str	r0, [sp, #0x8]
 80005ee: 2100         	movs	r1, #0x0
 80005f0: 9101         	str	r1, [sp, #0x4]
 80005f2: 4eed         	ldr	r6, [pc, #0x3b4]        @ 0x80009a8 <pqs_consumer_run+0x57c>
 80005f4: 9600         	str	r6, [sp]
 80005f6: 48e7         	ldr	r0, [pc, #0x39c]        @ 0x8000994 <pqs_consumer_run+0x568>
 80005f8: 4be3         	ldr	r3, [pc, #0x38c]        @ 0x8000988 <pqs_consumer_run+0x55c>
 80005fa: 460a         	mov	r2, r1
 80005fc: f000 fbb6    	bl	0x8000d6c <pqs_client_step> @ imm = #0x76c
 8000600: 2840         	cmp	r0, #0x40
 8000602: d13a         	bne	0x800067a <pqs_consumer_run+0x24e> @ imm = #0x74
 8000604: 9601         	str	r6, [sp, #0x4]
 8000606: 2040         	movs	r0, #0x40
 8000608: 9000         	str	r0, [sp]
 800060a: 48e4         	ldr	r0, [pc, #0x390]        @ 0x800099c <pqs_consumer_run+0x570>
 800060c: 49e0         	ldr	r1, [pc, #0x380]        @ 0x8000990 <pqs_consumer_run+0x564>
 800060e: 2201         	movs	r2, #0x1
 8000610: 4de4         	ldr	r5, [pc, #0x390]        @ 0x80009a4 <pqs_consumer_run+0x578>
 8000612: 462b         	mov	r3, r5
 8000614: f000 fb16    	bl	0x8000c44 <pqs_challenge> @ imm = #0x62c
 8000618: 2829         	cmp	r0, #0x29
 800061a: d130         	bne	0x800067e <pqs_consumer_run+0x252> @ imm = #0x60
 800061c: 9502         	str	r5, [sp, #0x8]
 800061e: 2029         	movs	r0, #0x29
 8000620: 9001         	str	r0, [sp, #0x4]
 8000622: 9600         	str	r6, [sp]
 8000624: 48db         	ldr	r0, [pc, #0x36c]        @ 0x8000994 <pqs_consumer_run+0x568>
 8000626: 2119         	movs	r1, #0x19
 8000628: 2200         	movs	r2, #0x0
 800062a: 4bd8         	ldr	r3, [pc, #0x360]        @ 0x800098c <pqs_consumer_run+0x560>
 800062c: f000 fb9e    	bl	0x8000d6c <pqs_client_step> @ imm = #0x73c
 8000630: 283d         	cmp	r0, #0x3d
 8000632: d126         	bne	0x8000682 <pqs_consumer_run+0x256> @ imm = #0x4c
 8000634: 9603         	str	r6, [sp, #0xc]
 8000636: 203d         	movs	r0, #0x3d
 8000638: 900b         	str	r0, [sp, #0x2c]
 800063a: 9002         	str	r0, [sp, #0x8]
 800063c: 9501         	str	r5, [sp, #0x4]
 800063e: 48d3         	ldr	r0, [pc, #0x34c]        @ 0x800098c <pqs_consumer_run+0x560>
 8000640: 9000         	str	r0, [sp]
 8000642: 48d5         	ldr	r0, [pc, #0x354]        @ 0x8000998 <pqs_consumer_run+0x56c>
 8000644: 49d5         	ldr	r1, [pc, #0x354]        @ 0x800099c <pqs_consumer_run+0x570>
 8000646: 4ad2         	ldr	r2, [pc, #0x348]        @ 0x8000990 <pqs_consumer_run+0x564>
 8000648: 2501         	movs	r5, #0x1
 800064a: 462b         	mov	r3, r5
 800064c: f000 fac0    	bl	0x8000bd0 <pqs_admit>   @ imm = #0x580
 8000650: 2824         	cmp	r0, #0x24
 8000652: d118         	bne	0x8000686 <pqs_consumer_run+0x25a> @ imm = #0x30
 8000654: 950e         	str	r5, [sp, #0x38]
 8000656: 48d3         	ldr	r0, [pc, #0x34c]        @ 0x80009a4 <pqs_consumer_run+0x578>
 8000658: 9002         	str	r0, [sp, #0x8]
 800065a: 2024         	movs	r0, #0x24
 800065c: 900a         	str	r0, [sp, #0x28]
 800065e: 9001         	str	r0, [sp, #0x4]
 8000660: 9600         	str	r6, [sp]
 8000662: 48cc         	ldr	r0, [pc, #0x330]        @ 0x8000994 <pqs_consumer_run+0x568>
 8000664: 2502         	movs	r5, #0x2
 8000666: 2600         	movs	r6, #0x0
 8000668: 4bc7         	ldr	r3, [pc, #0x31c]        @ 0x8000988 <pqs_consumer_run+0x55c>
 800066a: 4629         	mov	r1, r5
 800066c: 4632         	mov	r2, r6
 800066e: f000 fb7d    	bl	0x8000d6c <pqs_client_step> @ imm = #0x6fa
 8000672: 2800         	cmp	r0, #0x0
 8000674: d00b         	beq	0x800068e <pqs_consumer_run+0x262> @ imm = #0x16
 8000676: 2625         	movs	r6, #0x25
 8000678: e006         	b	0x8000688 <pqs_consumer_run+0x25c> @ imm = #0xc
 800067a: 2617         	movs	r6, #0x17
 800067c: e004         	b	0x8000688 <pqs_consumer_run+0x25c> @ imm = #0x8
 800067e: 261d         	movs	r6, #0x1d
 8000680: e002         	b	0x8000688 <pqs_consumer_run+0x25c> @ imm = #0x4
 8000682: 261e         	movs	r6, #0x1e
 8000684: e000         	b	0x8000688 <pqs_consumer_run+0x25c> @ imm = #0x0
 8000686: 2624         	movs	r6, #0x24
 8000688: 4630         	mov	r0, r6
 800068a: b00f         	add	sp, #0x3c
 800068c: bdf0         	pop	{r4, r5, r6, r7, pc}
 800068e: 9509         	str	r5, [sp, #0x24]
 8000690: 960d         	str	r6, [sp, #0x34]
 8000692: 4620         	mov	r0, r4
 8000694: 3826         	subs	r0, #0x26
 8000696: 9007         	str	r0, [sp, #0x1c]
 8000698: 4620         	mov	r0, r4
 800069a: 3825         	subs	r0, #0x25
 800069c: 9006         	str	r0, [sp, #0x18]
 800069e: 2033         	movs	r0, #0x33
 80006a0: 0100         	lsls	r0, r0, #0x4
 80006a2: 9005         	str	r0, [sp, #0x14]
 80006a4: 9d0e         	ldr	r5, [sp, #0x38]
 80006a6: 07e8         	lsls	r0, r5, #0x1f
 80006a8: 900e         	str	r0, [sp, #0x38]
 80006aa: d101         	bne	0x80006b0 <pqs_consumer_run+0x284> @ imm = #0x2
 80006ac: 9805         	ldr	r0, [sp, #0x14]
 80006ae: e001         	b	0x80006b4 <pqs_consumer_run+0x288> @ imm = #0x2
 80006b0: 9805         	ldr	r0, [sp, #0x14]
 80006b2: 3010         	adds	r0, #0x10
 80006b4: 4ebc         	ldr	r6, [pc, #0x2f0]        @ 0x80009a8 <pqs_consumer_run+0x57c>
 80006b6: 9d09         	ldr	r5, [sp, #0x24]
 80006b8: 9907         	ldr	r1, [sp, #0x1c]
 80006ba: 1808         	adds	r0, r1, r0
 80006bc: 9906         	ldr	r1, [sp, #0x18]
 80006be: f000 f9db    	bl	0x8000a78 <__aeabi_uidivmod> @ imm = #0x3b6
 80006c2: 900c         	str	r0, [sp, #0x30]
 80006c4: 980c         	ldr	r0, [sp, #0x30]
 80006c6: 4285         	cmp	r5, r0
 80006c8: d100         	bne	0x80006cc <pqs_consumer_run+0x2a0> @ imm = #0x0
 80006ca: 2520         	movs	r5, #0x20
 80006cc: 980e         	ldr	r0, [sp, #0x38]
 80006ce: 2800         	cmp	r0, #0x0
 80006d0: d01b         	beq	0x800070a <pqs_consumer_run+0x2de> @ imm = #0x36
 80006d2: 48b4         	ldr	r0, [pc, #0x2d0]        @ 0x80009a4 <pqs_consumer_run+0x578>
 80006d4: 9002         	str	r0, [sp, #0x8]
 80006d6: 980d         	ldr	r0, [sp, #0x34]
 80006d8: 9001         	str	r0, [sp, #0x4]
 80006da: 9600         	str	r6, [sp]
 80006dc: 2103         	movs	r1, #0x3
 80006de: 48ad         	ldr	r0, [pc, #0x2b4]        @ 0x8000994 <pqs_consumer_run+0x568>
 80006e0: 462a         	mov	r2, r5
 80006e2: 4ba9         	ldr	r3, [pc, #0x2a4]        @ 0x8000988 <pqs_consumer_run+0x55c>
 80006e4: f000 fb42    	bl	0x8000d6c <pqs_client_step> @ imm = #0x684
 80006e8: 262d         	movs	r6, #0x2d
 80006ea: 2801         	cmp	r0, #0x1
 80006ec: dbcc         	blt	0x8000688 <pqs_consumer_run+0x25c> @ imm = #-0x68
 80006ee: 42a0         	cmp	r0, r4
 80006f0: d8ca         	bhi	0x8000688 <pqs_consumer_run+0x25c> @ imm = #-0x6c
 80006f2: 4ead         	ldr	r6, [pc, #0x2b4]        @ 0x80009a8 <pqs_consumer_run+0x57c>
 80006f4: 9602         	str	r6, [sp, #0x8]
 80006f6: 9001         	str	r0, [sp, #0x4]
 80006f8: 48aa         	ldr	r0, [pc, #0x2a8]        @ 0x80009a4 <pqs_consumer_run+0x578>
 80006fa: 9000         	str	r0, [sp]
 80006fc: 2109         	movs	r1, #0x9
 80006fe: 2200         	movs	r2, #0x0
 8000700: 48a5         	ldr	r0, [pc, #0x294]        @ 0x8000998 <pqs_consumer_run+0x56c>
 8000702: 4ba0         	ldr	r3, [pc, #0x280]        @ 0x8000984 <pqs_consumer_run+0x558>
 8000704: f000 fd12    	bl	0x800112c <pqs_server_step> @ imm = #0xa24
 8000708: e01a         	b	0x8000740 <pqs_consumer_run+0x314> @ imm = #0x34
 800070a: 48a6         	ldr	r0, [pc, #0x298]        @ 0x80009a4 <pqs_consumer_run+0x578>
 800070c: 9002         	str	r0, [sp, #0x8]
 800070e: 980d         	ldr	r0, [sp, #0x34]
 8000710: 9001         	str	r0, [sp, #0x4]
 8000712: 9600         	str	r6, [sp]
 8000714: 210b         	movs	r1, #0xb
 8000716: 48a0         	ldr	r0, [pc, #0x280]        @ 0x8000998 <pqs_consumer_run+0x56c>
 8000718: 462a         	mov	r2, r5
 800071a: 4b9a         	ldr	r3, [pc, #0x268]        @ 0x8000984 <pqs_consumer_run+0x558>
 800071c: f000 fd06    	bl	0x800112c <pqs_server_step> @ imm = #0xa0c
 8000720: 262d         	movs	r6, #0x2d
 8000722: 2801         	cmp	r0, #0x1
 8000724: dbb0         	blt	0x8000688 <pqs_consumer_run+0x25c> @ imm = #-0xa0
 8000726: 42a0         	cmp	r0, r4
 8000728: d8ae         	bhi	0x8000688 <pqs_consumer_run+0x25c> @ imm = #-0xa4
 800072a: 4e9f         	ldr	r6, [pc, #0x27c]        @ 0x80009a8 <pqs_consumer_run+0x57c>
 800072c: 9602         	str	r6, [sp, #0x8]
 800072e: 9001         	str	r0, [sp, #0x4]
 8000730: 489c         	ldr	r0, [pc, #0x270]        @ 0x80009a4 <pqs_consumer_run+0x578>
 8000732: 9000         	str	r0, [sp]
 8000734: 2105         	movs	r1, #0x5
 8000736: 2200         	movs	r2, #0x0
 8000738: 4896         	ldr	r0, [pc, #0x258]        @ 0x8000994 <pqs_consumer_run+0x568>
 800073a: 4b93         	ldr	r3, [pc, #0x24c]        @ 0x8000988 <pqs_consumer_run+0x55c>
 800073c: f000 fb16    	bl	0x8000d6c <pqs_client_step> @ imm = #0x62c
 8000740: 2802         	cmp	r0, #0x2
 8000742: d300         	blo	0x8000746 <pqs_consumer_run+0x31a> @ imm = #0x0
 8000744: e0a9         	b	0x800089a <pqs_consumer_run+0x46e> @ imm = #0x152
 8000746: 2d5e         	cmp	r5, #0x5e
 8000748: d802         	bhi	0x8000750 <pqs_consumer_run+0x324> @ imm = #0x4
 800074a: 1c6d         	adds	r5, r5, #0x1
 800074c: 2800         	cmp	r0, #0x0
 800074e: d0b9         	beq	0x80006c4 <pqs_consumer_run+0x298> @ imm = #-0x8e
 8000750: 2801         	cmp	r0, #0x1
 8000752: d000         	beq	0x8000756 <pqs_consumer_run+0x32a> @ imm = #0x0
 8000754: e0a3         	b	0x800089e <pqs_consumer_run+0x472> @ imm = #0x146
 8000756: 980e         	ldr	r0, [sp, #0x38]
 8000758: 2800         	cmp	r0, #0x0
 800075a: 4d92         	ldr	r5, [pc, #0x248]        @ 0x80009a4 <pqs_consumer_run+0x578>
 800075c: d01c         	beq	0x8000798 <pqs_consumer_run+0x36c> @ imm = #0x38
 800075e: 9502         	str	r5, [sp, #0x8]
 8000760: 9a0d         	ldr	r2, [sp, #0x34]
 8000762: 9201         	str	r2, [sp, #0x4]
 8000764: 9600         	str	r6, [sp]
 8000766: 2112         	movs	r1, #0x12
 8000768: 488b         	ldr	r0, [pc, #0x22c]        @ 0x8000998 <pqs_consumer_run+0x56c>
 800076a: 4b86         	ldr	r3, [pc, #0x218]        @ 0x8000984 <pqs_consumer_run+0x558>
 800076c: f000 fcde    	bl	0x800112c <pqs_server_step> @ imm = #0x9bc
 8000770: 2824         	cmp	r0, #0x24
 8000772: d000         	beq	0x8000776 <pqs_consumer_run+0x34a> @ imm = #0x0
 8000774: e095         	b	0x80008a2 <pqs_consumer_run+0x476> @ imm = #0x12a
 8000776: 9602         	str	r6, [sp, #0x8]
 8000778: 980a         	ldr	r0, [sp, #0x28]
 800077a: 9001         	str	r0, [sp, #0x4]
 800077c: 9500         	str	r5, [sp]
 800077e: 2110         	movs	r1, #0x10
 8000780: 2200         	movs	r2, #0x0
 8000782: 4884         	ldr	r0, [pc, #0x210]        @ 0x8000994 <pqs_consumer_run+0x568>
 8000784: 4b80         	ldr	r3, [pc, #0x200]        @ 0x8000988 <pqs_consumer_run+0x55c>
 8000786: f000 faf1    	bl	0x8000d6c <pqs_client_step> @ imm = #0x5e2
 800078a: e01a         	b	0x80007c2 <pqs_consumer_run+0x396> @ imm = #0x34
 800078c: 70 00 00 20  	.word	0x20000070
 8000790: 10 00 00 20  	.word	0x20000010
 8000794: d0 00 00 20  	.word	0x200000d0
 8000798: 9502         	str	r5, [sp, #0x8]
 800079a: 9a0d         	ldr	r2, [sp, #0x34]
 800079c: 9201         	str	r2, [sp, #0x4]
 800079e: 9600         	str	r6, [sp]
 80007a0: 2111         	movs	r1, #0x11
 80007a2: 487c         	ldr	r0, [pc, #0x1f0]        @ 0x8000994 <pqs_consumer_run+0x568>
 80007a4: 4b78         	ldr	r3, [pc, #0x1e0]        @ 0x8000988 <pqs_consumer_run+0x55c>
 80007a6: f000 fae1    	bl	0x8000d6c <pqs_client_step> @ imm = #0x5c2
 80007aa: 2824         	cmp	r0, #0x24
 80007ac: d179         	bne	0x80008a2 <pqs_consumer_run+0x476> @ imm = #0xf2
 80007ae: 9602         	str	r6, [sp, #0x8]
 80007b0: 980a         	ldr	r0, [sp, #0x28]
 80007b2: 9001         	str	r0, [sp, #0x4]
 80007b4: 9500         	str	r5, [sp]
 80007b6: 2113         	movs	r1, #0x13
 80007b8: 2200         	movs	r2, #0x0
 80007ba: 4877         	ldr	r0, [pc, #0x1dc]        @ 0x8000998 <pqs_consumer_run+0x56c>
 80007bc: 4b71         	ldr	r3, [pc, #0x1c4]        @ 0x8000984 <pqs_consumer_run+0x558>
 80007be: f000 fcb5    	bl	0x800112c <pqs_server_step> @ imm = #0x96a
 80007c2: 2804         	cmp	r0, #0x4
 80007c4: d16f         	bne	0x80008a6 <pqs_consumer_run+0x47a> @ imm = #0xde
 80007c6: 7830         	ldrb	r0, [r6]
 80007c8: 4631         	mov	r1, r6
 80007ca: 2637         	movs	r6, #0x37
 80007cc: 2800         	cmp	r0, #0x0
 80007ce: d000         	beq	0x80007d2 <pqs_consumer_run+0x3a6> @ imm = #0x0
 80007d0: e75a         	b	0x8000688 <pqs_consumer_run+0x25c> @ imm = #-0x14c
 80007d2: 7848         	ldrb	r0, [r1, #0x1]
 80007d4: 2800         	cmp	r0, #0x0
 80007d6: d000         	beq	0x80007da <pqs_consumer_run+0x3ae> @ imm = #0x0
 80007d8: e756         	b	0x8000688 <pqs_consumer_run+0x25c> @ imm = #-0x154
 80007da: 7888         	ldrb	r0, [r1, #0x2]
 80007dc: 2800         	cmp	r0, #0x0
 80007de: d000         	beq	0x80007e2 <pqs_consumer_run+0x3b6> @ imm = #0x0
 80007e0: e752         	b	0x8000688 <pqs_consumer_run+0x25c> @ imm = #-0x15c
 80007e2: 78c8         	ldrb	r0, [r1, #0x3]
 80007e4: 2800         	cmp	r0, #0x0
 80007e6: d000         	beq	0x80007ea <pqs_consumer_run+0x3be> @ imm = #0x0
 80007e8: e74e         	b	0x8000688 <pqs_consumer_run+0x25c> @ imm = #-0x164
 80007ea: 980e         	ldr	r0, [sp, #0x38]
 80007ec: 2800         	cmp	r0, #0x0
 80007ee: d05c         	beq	0x80008aa <pqs_consumer_run+0x47e> @ imm = #0xb8
 80007f0: 4d6e         	ldr	r5, [pc, #0x1b8]        @ 0x80009ac <pqs_consumer_run+0x580>
 80007f2: 9502         	str	r5, [sp, #0x8]
 80007f4: 9a0d         	ldr	r2, [sp, #0x34]
 80007f6: 9201         	str	r2, [sp, #0x4]
 80007f8: 4e6b         	ldr	r6, [pc, #0x1ac]        @ 0x80009a8 <pqs_consumer_run+0x57c>
 80007fa: 9600         	str	r6, [sp]
 80007fc: 210b         	movs	r1, #0xb
 80007fe: 4e66         	ldr	r6, [pc, #0x198]        @ 0x8000998 <pqs_consumer_run+0x56c>
 8000800: 4630         	mov	r0, r6
 8000802: 4b60         	ldr	r3, [pc, #0x180]        @ 0x8000984 <pqs_consumer_run+0x558>
 8000804: f000 fc92    	bl	0x800112c <pqs_server_step> @ imm = #0x924
 8000808: 1d40         	adds	r0, r0, #0x5
 800080a: 4866         	ldr	r0, [pc, #0x198]        @ 0x80009a4 <pqs_consumer_run+0x578>
 800080c: d178         	bne	0x8000900 <pqs_consumer_run+0x4d4> @ imm = #0xf0
 800080e: 9502         	str	r5, [sp, #0x8]
 8000810: 9d0a         	ldr	r5, [sp, #0x28]
 8000812: 9501         	str	r5, [sp, #0x4]
 8000814: 9000         	str	r0, [sp]
 8000816: 211a         	movs	r1, #0x1a
 8000818: 2200         	movs	r2, #0x0
 800081a: 485e         	ldr	r0, [pc, #0x178]        @ 0x8000994 <pqs_consumer_run+0x568>
 800081c: 4b5a         	ldr	r3, [pc, #0x168]        @ 0x8000988 <pqs_consumer_run+0x55c>
 800081e: f000 faa5    	bl	0x8000d6c <pqs_client_step> @ imm = #0x54a
 8000822: 2824         	cmp	r0, #0x24
 8000824: d16e         	bne	0x8000904 <pqs_consumer_run+0x4d8> @ imm = #0xdc
 8000826: 4860         	ldr	r0, [pc, #0x180]        @ 0x80009a8 <pqs_consumer_run+0x57c>
 8000828: 9002         	str	r0, [sp, #0x8]
 800082a: 9501         	str	r5, [sp, #0x4]
 800082c: 485f         	ldr	r0, [pc, #0x17c]        @ 0x80009ac <pqs_consumer_run+0x580>
 800082e: 9000         	str	r0, [sp]
 8000830: 211c         	movs	r1, #0x1c
 8000832: 2500         	movs	r5, #0x0
 8000834: 4630         	mov	r0, r6
 8000836: 462a         	mov	r2, r5
 8000838: 4b52         	ldr	r3, [pc, #0x148]        @ 0x8000984 <pqs_consumer_run+0x558>
 800083a: f000 fc77    	bl	0x800112c <pqs_server_step> @ imm = #0x8ee
 800083e: 2824         	cmp	r0, #0x24
 8000840: d162         	bne	0x8000908 <pqs_consumer_run+0x4dc> @ imm = #0xc4
 8000842: 4630         	mov	r0, r6
 8000844: 4959         	ldr	r1, [pc, #0x164]        @ 0x80009ac <pqs_consumer_run+0x580>
 8000846: 9102         	str	r1, [sp, #0x8]
 8000848: 9501         	str	r5, [sp, #0x4]
 800084a: 4e56         	ldr	r6, [pc, #0x158]        @ 0x80009a4 <pqs_consumer_run+0x578>
 800084c: 9600         	str	r6, [sp]
 800084e: 210b         	movs	r1, #0xb
 8000850: 462a         	mov	r2, r5
 8000852: 4b4c         	ldr	r3, [pc, #0x130]        @ 0x8000984 <pqs_consumer_run+0x558>
 8000854: f000 fc6a    	bl	0x800112c <pqs_server_step> @ imm = #0x8d4
 8000858: 2801         	cmp	r0, #0x1
 800085a: db57         	blt	0x800090c <pqs_consumer_run+0x4e0> @ imm = #0xae
 800085c: 9602         	str	r6, [sp, #0x8]
 800085e: 9001         	str	r0, [sp, #0x4]
 8000860: 4852         	ldr	r0, [pc, #0x148]        @ 0x80009ac <pqs_consumer_run+0x580>
 8000862: 9000         	str	r0, [sp]
 8000864: 2105         	movs	r1, #0x5
 8000866: 2200         	movs	r2, #0x0
 8000868: 484a         	ldr	r0, [pc, #0x128]        @ 0x8000994 <pqs_consumer_run+0x568>
 800086a: 4615         	mov	r5, r2
 800086c: 4e46         	ldr	r6, [pc, #0x118]        @ 0x8000988 <pqs_consumer_run+0x55c>
 800086e: 4633         	mov	r3, r6
 8000870: f000 fa7c    	bl	0x8000d6c <pqs_client_step> @ imm = #0x4f8
 8000874: 1d40         	adds	r0, r0, #0x5
 8000876: d14b         	bne	0x8000910 <pqs_consumer_run+0x4e4> @ imm = #0x96
 8000878: 484a         	ldr	r0, [pc, #0x128]        @ 0x80009a4 <pqs_consumer_run+0x578>
 800087a: 9002         	str	r0, [sp, #0x8]
 800087c: 980a         	ldr	r0, [sp, #0x28]
 800087e: 9001         	str	r0, [sp, #0x4]
 8000880: 4849         	ldr	r0, [pc, #0x124]        @ 0x80009a8 <pqs_consumer_run+0x57c>
 8000882: 9000         	str	r0, [sp]
 8000884: 211b         	movs	r1, #0x1b
 8000886: 4843         	ldr	r0, [pc, #0x10c]        @ 0x8000994 <pqs_consumer_run+0x568>
 8000888: 462a         	mov	r2, r5
 800088a: 4633         	mov	r3, r6
 800088c: f000 fa6e    	bl	0x8000d6c <pqs_client_step> @ imm = #0x4dc
 8000890: 263f         	movs	r6, #0x3f
 8000892: 2800         	cmp	r0, #0x0
 8000894: d100         	bne	0x8000898 <pqs_consumer_run+0x46c> @ imm = #0x0
 8000896: e706         	b	0x80006a6 <pqs_consumer_run+0x27a> @ imm = #-0x1f4
 8000898: e6f6         	b	0x8000688 <pqs_consumer_run+0x25c> @ imm = #-0x214
 800089a: 2630         	movs	r6, #0x30
 800089c: e6f4         	b	0x8000688 <pqs_consumer_run+0x25c> @ imm = #-0x218
 800089e: 2632         	movs	r6, #0x32
 80008a0: e6f2         	b	0x8000688 <pqs_consumer_run+0x25c> @ imm = #-0x21c
 80008a2: 2634         	movs	r6, #0x34
 80008a4: e6f0         	b	0x8000688 <pqs_consumer_run+0x25c> @ imm = #-0x220
 80008a6: 2636         	movs	r6, #0x36
 80008a8: e6ee         	b	0x8000688 <pqs_consumer_run+0x25c> @ imm = #-0x224
 80008aa: 483e         	ldr	r0, [pc, #0xf8]         @ 0x80009a4 <pqs_consumer_run+0x578>
 80008ac: 9002         	str	r0, [sp, #0x8]
 80008ae: 9a0d         	ldr	r2, [sp, #0x34]
 80008b0: 9201         	str	r2, [sp, #0x4]
 80008b2: 483d         	ldr	r0, [pc, #0xf4]         @ 0x80009a8 <pqs_consumer_run+0x57c>
 80008b4: 9000         	str	r0, [sp]
 80008b6: 4837         	ldr	r0, [pc, #0xdc]         @ 0x8000994 <pqs_consumer_run+0x568>
 80008b8: 2107         	movs	r1, #0x7
 80008ba: 4b33         	ldr	r3, [pc, #0xcc]         @ 0x8000988 <pqs_consumer_run+0x55c>
 80008bc: f000 fa56    	bl	0x8000d6c <pqs_client_step> @ imm = #0x4ac
 80008c0: 2824         	cmp	r0, #0x24
 80008c2: d127         	bne	0x8000914 <pqs_consumer_run+0x4e8> @ imm = #0x4e
 80008c4: 4838         	ldr	r0, [pc, #0xe0]         @ 0x80009a8 <pqs_consumer_run+0x57c>
 80008c6: 9002         	str	r0, [sp, #0x8]
 80008c8: 980a         	ldr	r0, [sp, #0x28]
 80008ca: 9001         	str	r0, [sp, #0x4]
 80008cc: 4835         	ldr	r0, [pc, #0xd4]         @ 0x80009a4 <pqs_consumer_run+0x578>
 80008ce: 9000         	str	r0, [sp]
 80008d0: 4831         	ldr	r0, [pc, #0xc4]         @ 0x8000998 <pqs_consumer_run+0x56c>
 80008d2: 210d         	movs	r1, #0xd
 80008d4: 2200         	movs	r2, #0x0
 80008d6: 4b2b         	ldr	r3, [pc, #0xac]         @ 0x8000984 <pqs_consumer_run+0x558>
 80008d8: f000 fc28    	bl	0x800112c <pqs_server_step> @ imm = #0x850
 80008dc: 2824         	cmp	r0, #0x24
 80008de: d11b         	bne	0x8000918 <pqs_consumer_run+0x4ec> @ imm = #0x36
 80008e0: 4830         	ldr	r0, [pc, #0xc0]         @ 0x80009a4 <pqs_consumer_run+0x578>
 80008e2: 9002         	str	r0, [sp, #0x8]
 80008e4: 980a         	ldr	r0, [sp, #0x28]
 80008e6: 9001         	str	r0, [sp, #0x4]
 80008e8: 482f         	ldr	r0, [pc, #0xbc]         @ 0x80009a8 <pqs_consumer_run+0x57c>
 80008ea: 9000         	str	r0, [sp]
 80008ec: 4829         	ldr	r0, [pc, #0xa4]         @ 0x8000994 <pqs_consumer_run+0x568>
 80008ee: 2108         	movs	r1, #0x8
 80008f0: 2200         	movs	r2, #0x0
 80008f2: 4b25         	ldr	r3, [pc, #0x94]         @ 0x8000988 <pqs_consumer_run+0x55c>
 80008f4: f000 fa3a    	bl	0x8000d6c <pqs_client_step> @ imm = #0x474
 80008f8: 2800         	cmp	r0, #0x0
 80008fa: d00f         	beq	0x800091c <pqs_consumer_run+0x4f0> @ imm = #0x1e
 80008fc: 2644         	movs	r6, #0x44
 80008fe: e6c3         	b	0x8000688 <pqs_consumer_run+0x25c> @ imm = #-0x27a
 8000900: 2639         	movs	r6, #0x39
 8000902: e6c1         	b	0x8000688 <pqs_consumer_run+0x25c> @ imm = #-0x27e
 8000904: 263a         	movs	r6, #0x3a
 8000906: e6bf         	b	0x8000688 <pqs_consumer_run+0x25c> @ imm = #-0x282
 8000908: 263b         	movs	r6, #0x3b
 800090a: e6bd         	b	0x8000688 <pqs_consumer_run+0x25c> @ imm = #-0x286
 800090c: 9e0b         	ldr	r6, [sp, #0x2c]
 800090e: e6bb         	b	0x8000688 <pqs_consumer_run+0x25c> @ imm = #-0x28a
 8000910: 263e         	movs	r6, #0x3e
 8000912: e6b9         	b	0x8000688 <pqs_consumer_run+0x25c> @ imm = #-0x28e
 8000914: 2642         	movs	r6, #0x42
 8000916: e6b7         	b	0x8000688 <pqs_consumer_run+0x25c> @ imm = #-0x292
 8000918: 2643         	movs	r6, #0x43
 800091a: e6b5         	b	0x8000688 <pqs_consumer_run+0x25c> @ imm = #-0x296
 800091c: 4821         	ldr	r0, [pc, #0x84]         @ 0x80009a4 <pqs_consumer_run+0x578>
 800091e: 9002         	str	r0, [sp, #0x8]
 8000920: 2011         	movs	r0, #0x11
 8000922: 9001         	str	r0, [sp, #0x4]
 8000924: 4819         	ldr	r0, [pc, #0x64]         @ 0x800098c <pqs_consumer_run+0x560>
 8000926: 9000         	str	r0, [sp]
 8000928: 481a         	ldr	r0, [pc, #0x68]         @ 0x8000994 <pqs_consumer_run+0x568>
 800092a: 2114         	movs	r1, #0x14
 800092c: 2200         	movs	r2, #0x0
 800092e: 4b16         	ldr	r3, [pc, #0x58]         @ 0x8000988 <pqs_consumer_run+0x55c>
 8000930: f000 fa1c    	bl	0x8000d6c <pqs_client_step> @ imm = #0x438
 8000934: 282e         	cmp	r0, #0x2e
 8000936: d117         	bne	0x8000968 <pqs_consumer_run+0x53c> @ imm = #0x2e
 8000938: 481b         	ldr	r0, [pc, #0x6c]         @ 0x80009a8 <pqs_consumer_run+0x57c>
 800093a: 9002         	str	r0, [sp, #0x8]
 800093c: 202e         	movs	r0, #0x2e
 800093e: 9001         	str	r0, [sp, #0x4]
 8000940: 4818         	ldr	r0, [pc, #0x60]         @ 0x80009a4 <pqs_consumer_run+0x578>
 8000942: 9000         	str	r0, [sp]
 8000944: 4814         	ldr	r0, [pc, #0x50]         @ 0x8000998 <pqs_consumer_run+0x56c>
 8000946: 2115         	movs	r1, #0x15
 8000948: 2600         	movs	r6, #0x0
 800094a: 4b0e         	ldr	r3, [pc, #0x38]         @ 0x8000984 <pqs_consumer_run+0x558>
 800094c: 4632         	mov	r2, r6
 800094e: f000 fbed    	bl	0x800112c <pqs_server_step> @ imm = #0x7da
 8000952: 2811         	cmp	r0, #0x11
 8000954: d10a         	bne	0x800096c <pqs_consumer_run+0x540> @ imm = #0x14
 8000956: 4814         	ldr	r0, [pc, #0x50]         @ 0x80009a8 <pqs_consumer_run+0x57c>
 8000958: 490c         	ldr	r1, [pc, #0x30]         @ 0x800098c <pqs_consumer_run+0x560>
 800095a: 2211         	movs	r2, #0x11
 800095c: f7ff fbf0    	bl	0x8000140 <memcmp>      @ imm = #-0x820
 8000960: 2800         	cmp	r0, #0x0
 8000962: d005         	beq	0x8000970 <pqs_consumer_run+0x544> @ imm = #0xa
 8000964: 2647         	movs	r6, #0x47
 8000966: e68f         	b	0x8000688 <pqs_consumer_run+0x25c> @ imm = #-0x2e2
 8000968: 2645         	movs	r6, #0x45
 800096a: e68d         	b	0x8000688 <pqs_consumer_run+0x25c> @ imm = #-0x2e6
 800096c: 2646         	movs	r6, #0x46
 800096e: e68b         	b	0x8000688 <pqs_consumer_run+0x25c> @ imm = #-0x2ea
 8000970: 4808         	ldr	r0, [pc, #0x20]         @ 0x8000994 <pqs_consumer_run+0x568>
 8000972: f000 f9d7    	bl	0x8000d24 <pqs_client_retire> @ imm = #0x3ae
 8000976: 4808         	ldr	r0, [pc, #0x20]         @ 0x8000998 <pqs_consumer_run+0x56c>
 8000978: f000 fbb8    	bl	0x80010ec <pqs_server_retire> @ imm = #0x770
 800097c: 4807         	ldr	r0, [pc, #0x1c]         @ 0x800099c <pqs_consumer_run+0x570>
 800097e: f000 fb92    	bl	0x80010a6 <pqs_guard_retire> @ imm = #0x724
 8000982: e681         	b	0x8000688 <pqs_consumer_run+0x25c> @ imm = #-0x2fe
 8000984: 70 00 00 20  	.word	0x20000070
 8000988: 10 00 00 20  	.word	0x20000010
 800098c: d0 00 00 20  	.word	0x200000d0
 8000990: 30 01 00 20  	.word	0x20000130
 8000994: 50 01 00 20  	.word	0x20000150
 8000998: 50 11 00 20  	.word	0x20001150
 800099c: 50 1a 00 20  	.word	0x20001a50
 80009a0: 80 1a 00 20  	.word	0x20001a80
 80009a4: a0 1b 00 20  	.word	0x20001ba0
 80009a8: a0 1a 00 20  	.word	0x20001aa0
 80009ac: a0 1c 00 20  	.word	0x20001ca0

080009b0 <app_main>:
 80009b0: b5d0         	push	{r4, r6, r7, lr}
 80009b2: af02         	add	r7, sp, #0x8
 80009b4: 2040         	movs	r0, #0x40
 80009b6: f7ff fd39    	bl	0x800042c <pqs_consumer_run> @ imm = #-0x58e
 80009ba: 4c0a         	ldr	r4, [pc, #0x28]         @ 0x80009e4 <app_main+0x34>
 80009bc: 6020         	str	r0, [r4]
 80009be: 6820         	ldr	r0, [r4]
 80009c0: 2800         	cmp	r0, #0x0
 80009c2: d000         	beq	0x80009c6 <app_main+0x16> @ imm = #0x0
 80009c4: bdd0         	pop	{r4, r6, r7, pc}
 80009c6: 2080         	movs	r0, #0x80
 80009c8: f7ff fd30    	bl	0x800042c <pqs_consumer_run> @ imm = #-0x5a0
 80009cc: 6020         	str	r0, [r4]
 80009ce: 6820         	ldr	r0, [r4]
 80009d0: 2800         	cmp	r0, #0x0
 80009d2: d1f7         	bne	0x80009c4 <app_main+0x14> @ imm = #-0x12
 80009d4: 2001         	movs	r0, #0x1
 80009d6: 0200         	lsls	r0, r0, #0x8
 80009d8: f7ff fd28    	bl	0x800042c <pqs_consumer_run> @ imm = #-0x5b0
 80009dc: 6020         	str	r0, [r4]
 80009de: 6820         	ldr	r0, [r4]
 80009e0: bdd0         	pop	{r4, r6, r7, pc}
 80009e2: 46c0         	mov	r8, r8
 80009e4: 40 01 00 20  	.word	0x20000140

080009e8 <reset>:
 80009e8: b672         	cpsid i
 80009ea: 480c         	ldr	r0, [pc, #0x30]         @ 0x8000a1c <trap+0x2>
 80009ec: 490c         	ldr	r1, [pc, #0x30]         @ 0x8000a20 <trap+0x6>
 80009ee: 4a0d         	ldr	r2, [pc, #0x34]         @ 0x8000a24 <trap+0xa>
 80009f0: 4288         	cmp	r0, r1
 80009f2: d202         	bhs	0x80009fa <reset+0x12>  @ imm = #0x4
 80009f4: ca08         	ldm	r2!, {r3}
 80009f6: c008         	stm	r0!, {r3}
 80009f8: e7fa         	b	0x80009f0 <reset+0x8>   @ imm = #-0xc
 80009fa: 480b         	ldr	r0, [pc, #0x2c]         @ 0x8000a28 <trap+0xe>
 80009fc: 490b         	ldr	r1, [pc, #0x2c]         @ 0x8000a2c <trap+0x12>
 80009fe: 2300         	movs	r3, #0x0
 8000a00: 4288         	cmp	r0, r1
 8000a02: d201         	bhs	0x8000a08 <reset+0x20>  @ imm = #0x2
 8000a04: c008         	stm	r0!, {r3}
 8000a06: e7fb         	b	0x8000a00 <reset+0x18>  @ imm = #-0xa
 8000a08: 4809         	ldr	r0, [pc, #0x24]         @ 0x8000a30 <trap+0x16>
 8000a0a: 490a         	ldr	r1, [pc, #0x28]         @ 0x8000a34 <trap+0x1a>
 8000a0c: 4b0a         	ldr	r3, [pc, #0x28]         @ 0x8000a38 <trap+0x1e>
 8000a0e: 4288         	cmp	r0, r1
 8000a10: d201         	bhs	0x8000a16 <reset+0x2e>  @ imm = #0x2
 8000a12: c008         	stm	r0!, {r3}
 8000a14: e7fb         	b	0x8000a0e <reset+0x26>  @ imm = #-0xa
 8000a16: f7ff fb53    	bl	0x80000c0 <firmware>    @ imm = #-0x95a

08000a1a <trap>:
 8000a1a: e7fe         	b	0x8000a1a <trap>        @ imm = #-0x4
 8000a1c: 00 00 00 20  	.word	0x20000000
 8000a20: 00 00 00 20  	.word	0x20000000
 8000a24: 04 8d 00 08  	.word	0x08008d04
 8000a28: 00 00 00 20  	.word	0x20000000
 8000a2c: a0 1d 00 20  	.word	0x20001da0
 8000a30: a0 1d 00 20  	.word	0x20001da0
 8000a34: 00 40 00 20  	.word	0x20004000
 8000a38: a5 a5 a5 a5  	.word	0xa5a5a5a5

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

08000aa0 <divzero>:
 8000aa0: e7bb         	b	0x8000a1a <trap>        @ imm = #-0x8a

08000aa2 <__rustc::rust_begin_unwind>:
 8000aa2: b580         	push	{r7, lr}
 8000aa4: af00         	add	r7, sp, #0x0
 8000aa6: bf10         	yield
 8000aa8: e7fd         	b	0x8000aa6 <__rustc::rust_begin_unwind+0x4> @ imm = #-0x6
 8000aaa: d4d4         	bmi	0x8000a56 <__aeabi_llsl+0x1a> @ imm = #-0x58

08000aac <pq_slipstream_ffi::traffic>:
 8000aac: b5f0         	push	{r4, r5, r6, r7, lr}
 8000aae: af03         	add	r7, sp, #0xc
 8000ab0: b08b         	sub	sp, #0x2c
 8000ab2: 3a14         	subs	r2, #0x14
 8000ab4: 2a04         	cmp	r2, #0x4
 8000ab6: d865         	bhi	0x8000b84 <pq_slipstream_ffi::traffic+0xd8> @ imm = #0xca
 8000ab8: 460e         	mov	r6, r1
 8000aba: 9004         	str	r0, [sp, #0x10]
 8000abc: 68fd         	ldr	r5, [r7, #0xc]
 8000abe: 68bc         	ldr	r4, [r7, #0x8]
 8000ac0: 447a         	add	r2, pc
 8000ac2: 7912         	ldrb	r2, [r2, #0x4]
 8000ac4: 0052         	lsls	r2, r2, #0x1
 8000ac6: 4497         	add	pc, r2
 8000ac8: 02 30 13 1d  	.word	0x1d133002
 8000acc: 0d 00        	.short	0x000d
 8000ace: 2001         	movs	r0, #0x1
 8000ad0: 0200         	lsls	r0, r0, #0x8
 8000ad2: 9500         	str	r5, [sp]
 8000ad4: 9001         	str	r0, [sp, #0x4]
 8000ad6: 9804         	ldr	r0, [sp, #0x10]
 8000ad8: 4631         	mov	r1, r6
 8000ada: 461a         	mov	r2, r3
 8000adc: 4623         	mov	r3, r4
 8000ade: f004 f9af    	bl	0x8004e40 <<pq_slipstream::traffic::Channel>::seal> @ imm = #0x435e
 8000ae2: e056         	b	0x8000b92 <pq_slipstream_ffi::traffic+0xe6> @ imm = #0xac
 8000ae4: 4630         	mov	r0, r6
 8000ae6: 4619         	mov	r1, r3
 8000ae8: 4622         	mov	r2, r4
 8000aea: f004 f84b    	bl	0x8004b84 <<pq_slipstream::traffic::Channel>::acknowledge> @ imm = #0x4096
 8000aee: e002         	b	0x8000af6 <pq_slipstream_ffi::traffic+0x4a> @ imm = #0x4
 8000af0: 4630         	mov	r0, r6
 8000af2: f004 fa17    	bl	0x8004f24 <<pq_slipstream::traffic::Channel>::ratchet> @ imm = #0x442e
 8000af6: 43c1         	mvns	r1, r0
 8000af8: 0609         	lsls	r1, r1, #0x18
 8000afa: d046         	beq	0x8000b8a <pq_slipstream_ffi::traffic+0xde> @ imm = #0x8c
 8000afc: 9904         	ldr	r1, [sp, #0x10]
 8000afe: 7048         	strb	r0, [r1, #0x1]
 8000b00: 2001         	movs	r0, #0x1
 8000b02: e045         	b	0x8000b90 <pq_slipstream_ffi::traffic+0xe4> @ imm = #0x8a
 8000b04: ac05         	add	r4, sp, #0x14
 8000b06: 4620         	mov	r0, r4
 8000b08: 4631         	mov	r1, r6
 8000b0a: f004 fa37    	bl	0x8004f7c <<pq_slipstream::traffic::Channel>::receipt> @ imm = #0x446e
 8000b0e: 482b         	ldr	r0, [pc, #0xac]         @ 0x8000bbc <pq_slipstream_ffi::traffic+0x110>
 8000b10: 9000         	str	r0, [sp]
 8000b12: 2615         	movs	r6, #0x15
 8000b14: 4628         	mov	r0, r5
 8000b16: 4631         	mov	r1, r6
 8000b18: 4622         	mov	r2, r4
 8000b1a: 4633         	mov	r3, r6
 8000b1c: f000 fc04    	bl	0x8001328 <core::slice::copy_from_slice_impl::<u8>> @ imm = #0x808
 8000b20: 2000         	movs	r0, #0x0
 8000b22: 9904         	ldr	r1, [sp, #0x10]
 8000b24: 7008         	strb	r0, [r1]
 8000b26: 604e         	str	r6, [r1, #0x4]
 8000b28: e033         	b	0x8000b92 <pq_slipstream_ffi::traffic+0xe6> @ imm = #0x66
 8000b2a: 2001         	movs	r0, #0x1
 8000b2c: 9002         	str	r0, [sp, #0x8]
 8000b2e: 0202         	lsls	r2, r0, #0x8
 8000b30: 1c50         	adds	r0, r2, #0x1
 8000b32: 4284         	cmp	r4, r0
 8000b34: d235         	bhs	0x8000ba2 <pq_slipstream_ffi::traffic+0xf6> @ imm = #0x6a
 8000b36: 9203         	str	r2, [sp, #0xc]
 8000b38: 4822         	ldr	r0, [pc, #0x88]         @ 0x8000bc4 <pq_slipstream_ffi::traffic+0x118>
 8000b3a: 9000         	str	r0, [sp]
 8000b3c: 4628         	mov	r0, r5
 8000b3e: 4621         	mov	r1, r4
 8000b40: 461a         	mov	r2, r3
 8000b42: 4623         	mov	r3, r4
 8000b44: f000 fbf0    	bl	0x8001328 <core::slice::copy_from_slice_impl::<u8>> @ imm = #0x7e0
 8000b48: a805         	add	r0, sp, #0x14
 8000b4a: 4631         	mov	r1, r6
 8000b4c: 462a         	mov	r2, r5
 8000b4e: 4623         	mov	r3, r4
 8000b50: f004 f880    	bl	0x8004c54 <<pq_slipstream::traffic::Channel>::open> @ imm = #0x4100
 8000b54: 9805         	ldr	r0, [sp, #0x14]
 8000b56: 2800         	cmp	r0, #0x0
 8000b58: d01d         	beq	0x8000b96 <pq_slipstream_ffi::traffic+0xea> @ imm = #0x3a
 8000b5a: 9c06         	ldr	r4, [sp, #0x18]
 8000b5c: 4621         	mov	r1, r4
 8000b5e: 310d         	adds	r1, #0xd
 8000b60: 9a03         	ldr	r2, [sp, #0xc]
 8000b62: 4291         	cmp	r1, r2
 8000b64: d822         	bhi	0x8000bac <pq_slipstream_ffi::traffic+0x100> @ imm = #0x44
 8000b66: 200c         	movs	r0, #0xc
 8000b68: 43c0         	mvns	r0, r0
 8000b6a: 4284         	cmp	r4, r0
 8000b6c: d222         	bhs	0x8000bb4 <pq_slipstream_ffi::traffic+0x108> @ imm = #0x44
 8000b6e: 4629         	mov	r1, r5
 8000b70: 310d         	adds	r1, #0xd
 8000b72: 4628         	mov	r0, r5
 8000b74: 4622         	mov	r2, r4
 8000b76: f7ff fc05    	bl	0x8000384 <__aeabi_memmove> @ imm = #-0x7f6
 8000b7a: 2000         	movs	r0, #0x0
 8000b7c: 9904         	ldr	r1, [sp, #0x10]
 8000b7e: 7008         	strb	r0, [r1]
 8000b80: 604c         	str	r4, [r1, #0x4]
 8000b82: e006         	b	0x8000b92 <pq_slipstream_ffi::traffic+0xe6> @ imm = #0xc
 8000b84: 2101         	movs	r1, #0x1
 8000b86: 8001         	strh	r1, [r0]
 8000b88: e003         	b	0x8000b92 <pq_slipstream_ffi::traffic+0xe6> @ imm = #0x6
 8000b8a: 2000         	movs	r0, #0x0
 8000b8c: 9904         	ldr	r1, [sp, #0x10]
 8000b8e: 6048         	str	r0, [r1, #0x4]
 8000b90: 7008         	strb	r0, [r1]
 8000b92: b00b         	add	sp, #0x2c
 8000b94: bdf0         	pop	{r4, r5, r6, r7, pc}
 8000b96: 9806         	ldr	r0, [sp, #0x18]
 8000b98: 9904         	ldr	r1, [sp, #0x10]
 8000b9a: 9a02         	ldr	r2, [sp, #0x8]
 8000b9c: 700a         	strb	r2, [r1]
 8000b9e: 7048         	strb	r0, [r1, #0x1]
 8000ba0: e7f7         	b	0x8000b92 <pq_slipstream_ffi::traffic+0xe6> @ imm = #-0x12
 8000ba2: 2000         	movs	r0, #0x0
 8000ba4: 4b06         	ldr	r3, [pc, #0x18]         @ 0x8000bc0 <pq_slipstream_ffi::traffic+0x114>
 8000ba6: 4621         	mov	r1, r4
 8000ba8: f007 f97e    	bl	0x8007ea8 <core::slice::index::slice_index_fail> @ imm = #0x72fc
 8000bac: 2000         	movs	r0, #0x0
 8000bae: 4b07         	ldr	r3, [pc, #0x1c]         @ 0x8000bcc <pq_slipstream_ffi::traffic+0x120>
 8000bb0: f007 f97a    	bl	0x8007ea8 <core::slice::index::slice_index_fail> @ imm = #0x72f4
 8000bb4: 200d         	movs	r0, #0xd
 8000bb6: 4b04         	ldr	r3, [pc, #0x10]         @ 0x8000bc8 <pq_slipstream_ffi::traffic+0x11c>
 8000bb8: f007 f976    	bl	0x8007ea8 <core::slice::index::slice_index_fail> @ imm = #0x72ec
 8000bbc: f8 82 00 08  	.word	0x080082f8
 8000bc0: 08 83 00 08  	.word	0x08008308
 8000bc4: 18 83 00 08  	.word	0x08008318
 8000bc8: 38 83 00 08  	.word	0x08008338
 8000bcc: 28 83 00 08  	.word	0x08008328

08000bd0 <pqs_admit>:
 8000bd0: b5f0         	push	{r4, r5, r6, r7, lr}
 8000bd2: af03         	add	r7, sp, #0xc
 8000bd4: b08f         	sub	sp, #0x3c
 8000bd6: 4604         	mov	r4, r0
 8000bd8: 2000         	movs	r0, #0x0
 8000bda: 43c0         	mvns	r0, r0
 8000bdc: 900c         	str	r0, [sp, #0x30]
 8000bde: 2c00         	cmp	r4, #0x0
 8000be0: d02c         	beq	0x8000c3c <pqs_admit+0x6c> @ imm = #0x58
 8000be2: 2900         	cmp	r1, #0x0
 8000be4: d02a         	beq	0x8000c3c <pqs_admit+0x6c> @ imm = #0x54
 8000be6: 2a00         	cmp	r2, #0x0
 8000be8: d028         	beq	0x8000c3c <pqs_admit+0x6c> @ imm = #0x50
 8000bea: 68bd         	ldr	r5, [r7, #0x8]
 8000bec: 2d00         	cmp	r5, #0x0
 8000bee: d025         	beq	0x8000c3c <pqs_admit+0x6c> @ imm = #0x4a
 8000bf0: 68fe         	ldr	r6, [r7, #0xc]
 8000bf2: 2e00         	cmp	r6, #0x0
 8000bf4: d022         	beq	0x8000c3c <pqs_admit+0x6c> @ imm = #0x44
 8000bf6: 9407         	str	r4, [sp, #0x1c]
 8000bf8: 9108         	str	r1, [sp, #0x20]
 8000bfa: 9209         	str	r2, [sp, #0x24]
 8000bfc: 930b         	str	r3, [sp, #0x2c]
 8000bfe: 693c         	ldr	r4, [r7, #0x10]
 8000c00: 2001         	movs	r0, #0x1
 8000c02: 0203         	lsls	r3, r0, #0x8
 8000c04: 940a         	str	r4, [sp, #0x28]
 8000c06: 429c         	cmp	r4, r3
 8000c08: d818         	bhi	0x8000c3c <pqs_admit+0x6c> @ imm = #0x30
 8000c0a: 6979         	ldr	r1, [r7, #0x14]
 8000c0c: 2900         	cmp	r1, #0x0
 8000c0e: d015         	beq	0x8000c3c <pqs_admit+0x6c> @ imm = #0x2a
 8000c10: 900c         	str	r0, [sp, #0x30]
 8000c12: 980b         	ldr	r0, [sp, #0x2c]
 8000c14: aa00         	add	r2, sp, #0x0
 8000c16: c261         	stm	r2!, {r0, r5, r6}
 8000c18: 980a         	ldr	r0, [sp, #0x28]
 8000c1a: aa03         	add	r2, sp, #0xc
 8000c1c: c20b         	stm	r2!, {r0, r1, r3}
 8000c1e: ad0d         	add	r5, sp, #0x34
 8000c20: 4628         	mov	r0, r5
 8000c22: ab07         	add	r3, sp, #0x1c
 8000c24: cb0e         	ldm	r3, {r1, r2, r3}
 8000c26: f003 faf3    	bl	0x8004210 <<pq_slipstream::handshake::Server>::admit> @ imm = #0x35e6
 8000c2a: 7828         	ldrb	r0, [r5]
 8000c2c: 2800         	cmp	r0, #0x0
 8000c2e: d101         	bne	0x8000c34 <pqs_admit+0x64> @ imm = #0x2
 8000c30: 980e         	ldr	r0, [sp, #0x38]
 8000c32: e002         	b	0x8000c3a <pqs_admit+0x6a> @ imm = #0x4
 8000c34: 980c         	ldr	r0, [sp, #0x30]
 8000c36: 5628         	ldrsb	r0, [r5, r0]
 8000c38: 43c0         	mvns	r0, r0
 8000c3a: 900c         	str	r0, [sp, #0x30]
 8000c3c: 980c         	ldr	r0, [sp, #0x30]
 8000c3e: b00f         	add	sp, #0x3c
 8000c40: bdf0         	pop	{r4, r5, r6, r7, pc}
 8000c42: d4d4         	bmi	0x8000bee <pqs_admit+0x1e> @ imm = #-0x58

08000c44 <pqs_challenge>:
 8000c44: b5f0         	push	{r4, r5, r6, r7, lr}
 8000c46: af03         	add	r7, sp, #0xc
 8000c48: b099         	sub	sp, #0x64
 8000c4a: 4616         	mov	r6, r2
 8000c4c: 460a         	mov	r2, r1
 8000c4e: 4601         	mov	r1, r0
 8000c50: 2000         	movs	r0, #0x0
 8000c52: 43c4         	mvns	r4, r0
 8000c54: 2900         	cmp	r1, #0x0
 8000c56: d02a         	beq	0x8000cae <pqs_challenge+0x6a> @ imm = #0x54
 8000c58: 2a00         	cmp	r2, #0x0
 8000c5a: d028         	beq	0x8000cae <pqs_challenge+0x6a> @ imm = #0x50
 8000c5c: 2b00         	cmp	r3, #0x0
 8000c5e: d026         	beq	0x8000cae <pqs_challenge+0x6a> @ imm = #0x4c
 8000c60: 68b8         	ldr	r0, [r7, #0x8]
 8000c62: 2501         	movs	r5, #0x1
 8000c64: 9502         	str	r5, [sp, #0x8]
 8000c66: 022d         	lsls	r5, r5, #0x8
 8000c68: 42a8         	cmp	r0, r5
 8000c6a: d820         	bhi	0x8000cae <pqs_challenge+0x6a> @ imm = #0x40
 8000c6c: 68fd         	ldr	r5, [r7, #0xc]
 8000c6e: 2d00         	cmp	r5, #0x0
 8000c70: d01d         	beq	0x8000cae <pqs_challenge+0x6a> @ imm = #0x3a
 8000c72: 9300         	str	r3, [sp]
 8000c74: 9001         	str	r0, [sp, #0x4]
 8000c76: ac03         	add	r4, sp, #0xc
 8000c78: 4620         	mov	r0, r4
 8000c7a: 4633         	mov	r3, r6
 8000c7c: f003 feec    	bl	0x8004a58 <<pq_slipstream::wire::Guard>::challenge> @ imm = #0x3dd8
 8000c80: 7820         	ldrb	r0, [r4]
 8000c82: 2801         	cmp	r0, #0x1
 8000c84: d104         	bne	0x8000c90 <pqs_challenge+0x4c> @ imm = #0x8
 8000c86: a803         	add	r0, sp, #0xc
 8000c88: 9902         	ldr	r1, [sp, #0x8]
 8000c8a: 5640         	ldrsb	r0, [r0, r1]
 8000c8c: 43c4         	mvns	r4, r0
 8000c8e: e00e         	b	0x8000cae <pqs_challenge+0x6a> @ imm = #0x1c
 8000c90: 1c61         	adds	r1, r4, #0x1
 8000c92: ae0e         	add	r6, sp, #0x38
 8000c94: 2429         	movs	r4, #0x29
 8000c96: 4630         	mov	r0, r6
 8000c98: 4622         	mov	r2, r4
 8000c9a: f7ff fa68    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0xb30
 8000c9e: 4805         	ldr	r0, [pc, #0x14]         @ 0x8000cb4 <pqs_challenge+0x70>
 8000ca0: 9000         	str	r0, [sp]
 8000ca2: 4628         	mov	r0, r5
 8000ca4: 4621         	mov	r1, r4
 8000ca6: 4632         	mov	r2, r6
 8000ca8: 4623         	mov	r3, r4
 8000caa: f000 fb3d    	bl	0x8001328 <core::slice::copy_from_slice_impl::<u8>> @ imm = #0x67a
 8000cae: 4620         	mov	r0, r4
 8000cb0: b019         	add	sp, #0x64
 8000cb2: bdf0         	pop	{r4, r5, r6, r7, pc}
 8000cb4: f8 82 00 08  	.word	0x080082f8

08000cb8 <pqs_client_init>:
 8000cb8: b5f0         	push	{r4, r5, r6, r7, lr}
 8000cba: af03         	add	r7, sp, #0xc
 8000cbc: 4e18         	ldr	r6, [pc, #0x60]         @ 0x8000d20 <pqs_client_init+0x68>
 8000cbe: 44b5         	add	sp, r6
 8000cc0: 4604         	mov	r4, r0
 8000cc2: ab03         	add	r3, sp, #0xc
 8000cc4: 2500         	movs	r5, #0x0
 8000cc6: 43e8         	mvns	r0, r5
 8000cc8: 2c00         	cmp	r4, #0x0
 8000cca: d024         	beq	0x8000d16 <pqs_client_init+0x5e> @ imm = #0x48
 8000ccc: 2a00         	cmp	r2, #0x0
 8000cce: d022         	beq	0x8000d16 <pqs_client_init+0x5e> @ imm = #0x44
 8000cd0: 2940         	cmp	r1, #0x40
 8000cd2: 462e         	mov	r6, r5
 8000cd4: d009         	beq	0x8000cea <pqs_client_init+0x32> @ imm = #0x12
 8000cd6: 9302         	str	r3, [sp, #0x8]
 8000cd8: 2601         	movs	r6, #0x1
 8000cda: 0233         	lsls	r3, r6, #0x8
 8000cdc: 4299         	cmp	r1, r3
 8000cde: d002         	beq	0x8000ce6 <pqs_client_init+0x2e> @ imm = #0x4
 8000ce0: 2980         	cmp	r1, #0x80
 8000ce2: d001         	beq	0x8000ce8 <pqs_client_init+0x30> @ imm = #0x2
 8000ce4: e017         	b	0x8000d16 <pqs_client_init+0x5e> @ imm = #0x2e
 8000ce6: 2602         	movs	r6, #0x2
 8000ce8: 9b02         	ldr	r3, [sp, #0x8]
 8000cea: 1c58         	adds	r0, r3, #0x1
 8000cec: 9002         	str	r0, [sp, #0x8]
 8000cee: 2310         	movs	r3, #0x10
 8000cf0: 4611         	mov	r1, r2
 8000cf2: 461a         	mov	r2, r3
 8000cf4: f7ff fa3b    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0xb8a
 8000cf8: a803         	add	r0, sp, #0xc
 8000cfa: 7446         	strb	r6, [r0, #0x11]
 8000cfc: 7005         	strb	r5, [r0]
 8000cfe: ae08         	add	r6, sp, #0x20
 8000d00: 4630         	mov	r0, r6
 8000d02: 9902         	ldr	r1, [sp, #0x8]
 8000d04: f000 fe36    	bl	0x8001974 <<pq_slipstream::handshake::Client>::new> @ imm = #0xc6c
 8000d08: 2077         	movs	r0, #0x77
 8000d0a: 0142         	lsls	r2, r0, #0x5
 8000d0c: 4620         	mov	r0, r4
 8000d0e: 4631         	mov	r1, r6
 8000d10: f7ff fa87    	bl	0x8000222 <__aeabi_memcpy8> @ imm = #-0xaf2
 8000d14: 4628         	mov	r0, r5
 8000d16: 1ffe         	subs	r6, r7, #0x7
 8000d18: 3e05         	subs	r6, #0x5
 8000d1a: 46b5         	mov	sp, r6
 8000d1c: bdf0         	pop	{r4, r5, r6, r7, pc}
 8000d1e: 46c0         	mov	r8, r8
 8000d20: fc f0 ff ff  	.word	0xfffff0fc

08000d24 <pqs_client_retire>:
 8000d24: b5f0         	push	{r4, r5, r6, r7, lr}
 8000d26: af03         	add	r7, sp, #0xc
 8000d28: b081         	sub	sp, #0x4
 8000d2a: 2800         	cmp	r0, #0x0
 8000d2c: d016         	beq	0x8000d5c <pqs_client_retire+0x38> @ imm = #0x2c
 8000d2e: 4604         	mov	r4, r0
 8000d30: 480b         	ldr	r0, [pc, #0x2c]         @ 0x8000d60 <pqs_client_retire+0x3c>
 8000d32: 1825         	adds	r5, r4, r0
 8000d34: 480b         	ldr	r0, [pc, #0x2c]         @ 0x8000d64 <pqs_client_retire+0x40>
 8000d36: 1826         	adds	r6, r4, r0
 8000d38: 4620         	mov	r0, r4
 8000d3a: f006 fd08    	bl	0x800774e <<pq_slipstream::handshake::Client as core::ops::drop::Drop>::drop> @ imm = #0x6a10
 8000d3e: 7830         	ldrb	r0, [r6]
 8000d40: 2800         	cmp	r0, #0x0
 8000d42: d003         	beq	0x8000d4c <pqs_client_retire+0x28> @ imm = #0x6
 8000d44: 4808         	ldr	r0, [pc, #0x20]         @ 0x8000d68 <pqs_client_retire+0x44>
 8000d46: 1820         	adds	r0, r4, r0
 8000d48: f006 fcf4    	bl	0x8007734 <<pq_slipstream::wire::Admission as core::ops::drop::Drop>::drop> @ imm = #0x69e8
 8000d4c: 7828         	ldrb	r0, [r5]
 8000d4e: 2802         	cmp	r0, #0x2
 8000d50: d004         	beq	0x8000d5c <pqs_client_retire+0x38> @ imm = #0x8
 8000d52: 20cf         	movs	r0, #0xcf
 8000d54: 0100         	lsls	r0, r0, #0x4
 8000d56: 1820         	adds	r0, r4, r0
 8000d58: f006 fcd7    	bl	0x800770a <<pq_slipstream::traffic::Channel as core::ops::drop::Drop>::drop> @ imm = #0x69ae
 8000d5c: b001         	add	sp, #0x4
 8000d5e: bdf0         	pop	{r4, r5, r6, r7, pc}
 8000d60: 54 0d 00 00  	.word	0x00000d54
 8000d64: 86 0e 00 00  	.word	0x00000e86
 8000d68: 87 0e 00 00  	.word	0x00000e87

08000d6c <pqs_client_step>:
 8000d6c: b5f0         	push	{r4, r5, r6, r7, lr}
 8000d6e: af03         	add	r7, sp, #0xc
 8000d70: b0ab         	sub	sp, #0xac
 8000d72: 4606         	mov	r6, r0
 8000d74: 2500         	movs	r5, #0x0
 8000d76: 43e8         	mvns	r0, r5
 8000d78: 2e00         	cmp	r6, #0x0
 8000d7a: d100         	bne	0x8000d7e <pqs_client_step+0x12> @ imm = #0x0
 8000d7c: e173         	b	0x8001066 <pqs_client_step+0x2fa> @ imm = #0x2e6
 8000d7e: 2b00         	cmp	r3, #0x0
 8000d80: d100         	bne	0x8000d84 <pqs_client_step+0x18> @ imm = #0x0
 8000d82: e170         	b	0x8001066 <pqs_client_step+0x2fa> @ imm = #0x2e0
 8000d84: 460c         	mov	r4, r1
 8000d86: 68b9         	ldr	r1, [r7, #0x8]
 8000d88: 2900         	cmp	r1, #0x0
 8000d8a: d100         	bne	0x8000d8e <pqs_client_step+0x22> @ imm = #0x0
 8000d8c: e16b         	b	0x8001066 <pqs_client_step+0x2fa> @ imm = #0x2d6
 8000d8e: 9206         	str	r2, [sp, #0x18]
 8000d90: 9608         	str	r6, [sp, #0x20]
 8000d92: 68fa         	ldr	r2, [r7, #0xc]
 8000d94: 2601         	movs	r6, #0x1
 8000d96: 9604         	str	r6, [sp, #0x10]
 8000d98: 0236         	lsls	r6, r6, #0x8
 8000d9a: 9207         	str	r2, [sp, #0x1c]
 8000d9c: 42b2         	cmp	r2, r6
 8000d9e: d900         	bls	0x8000da2 <pqs_client_step+0x36> @ imm = #0x0
 8000da0: e161         	b	0x8001066 <pqs_client_step+0x2fa> @ imm = #0x2c2
 8000da2: 9105         	str	r1, [sp, #0x14]
 8000da4: 6939         	ldr	r1, [r7, #0x10]
 8000da6: 2900         	cmp	r1, #0x0
 8000da8: d100         	bne	0x8000dac <pqs_client_step+0x40> @ imm = #0x0
 8000daa: e15c         	b	0x8001066 <pqs_client_step+0x2fa> @ imm = #0x2b8
 8000dac: 9103         	str	r1, [sp, #0xc]
 8000dae: 2c1b         	cmp	r4, #0x1b
 8000db0: d900         	bls	0x8000db4 <pqs_client_step+0x48> @ imm = #0x0
 8000db2: e0f8         	b	0x8000fa6 <pqs_client_step+0x23a> @ imm = #0x1f0
 8000db4: 00a0         	lsls	r0, r4, #0x2
 8000db6: a101         	adr	r1, #4 <pqs_client_step+0x4f>
 8000db8: 5808         	ldr	r0, [r1, r0]
 8000dba: 4687         	mov	pc, r0
 8000dbc: 2d 0e 00 08  	.word	0x08000e2d
 8000dc0: f1 0e 00 08  	.word	0x08000ef1
 8000dc4: d9 0e 00 08  	.word	0x08000ed9
 8000dc8: c3 0e 00 08  	.word	0x08000ec3
 8000dcc: 67 0e 00 08  	.word	0x08000e67
 8000dd0: 8b 0e 00 08  	.word	0x08000e8b
 8000dd4: 1b 0f 00 08  	.word	0x08000f1b
 8000dd8: 29 0f 00 08  	.word	0x08000f29
 8000ddc: 8f 0f 00 08  	.word	0x08000f8f
 8000de0: a7 0f 00 08  	.word	0x08000fa7
 8000de4: a7 0f 00 08  	.word	0x08000fa7
 8000de8: a7 0f 00 08  	.word	0x08000fa7
 8000dec: a7 0f 00 08  	.word	0x08000fa7
 8000df0: a7 0f 00 08  	.word	0x08000fa7
 8000df4: a7 0f 00 08  	.word	0x08000fa7
 8000df8: a7 0f 00 08  	.word	0x08000fa7
 8000dfc: 59 0f 00 08  	.word	0x08000f59
 8000e00: 59 0e 00 08  	.word	0x08000e59
 8000e04: a7 0f 00 08  	.word	0x08000fa7
 8000e08: a7 0f 00 08  	.word	0x08000fa7
 8000e0c: a7 0f 00 08  	.word	0x08000fa7
 8000e10: a7 0f 00 08  	.word	0x08000fa7
 8000e14: a7 0f 00 08  	.word	0x08000fa7
 8000e18: a7 0f 00 08  	.word	0x08000fa7
 8000e1c: a7 0f 00 08  	.word	0x08000fa7
 8000e20: a1 0e 00 08  	.word	0x08000ea1
 8000e24: 77 0e 00 08  	.word	0x08000e77
 8000e28: 3f 0e 00 08  	.word	0x08000e3f
 8000e2c: ac0b         	add	r4, sp, #0x2c
 8000e2e: 4620         	mov	r0, r4
 8000e30: 9908         	ldr	r1, [sp, #0x20]
 8000e32: f000 fed7    	bl	0x8001be4 <<pq_slipstream::handshake::Client>::hello> @ imm = #0xdae
 8000e36: 488f         	ldr	r0, [pc, #0x23c]        @ 0x8001074 <pqs_client_step+0x308>
 8000e38: 9000         	str	r0, [sp]
 8000e3a: 2540         	movs	r5, #0x40
 8000e3c: e0f8         	b	0x8001030 <pqs_client_step+0x2c4> @ imm = #0x1f0
 8000e3e: 9808         	ldr	r0, [sp, #0x20]
 8000e40: 9905         	ldr	r1, [sp, #0x14]
 8000e42: 9a07         	ldr	r2, [sp, #0x1c]
 8000e44: f000 fd5c    	bl	0x8001900 <<pq_slipstream::handshake::Client>::accept_turn_ack> @ imm = #0xab8
 8000e48: 43c1         	mvns	r1, r0
 8000e4a: 0609         	lsls	r1, r1, #0x18
 8000e4c: d100         	bne	0x8000e50 <pqs_client_step+0xe4> @ imm = #0x0
 8000e4e: e0fe         	b	0x800104e <pqs_client_step+0x2e2> @ imm = #0x1fc
 8000e50: a909         	add	r1, sp, #0x24
 8000e52: 7048         	strb	r0, [r1, #0x1]
 8000e54: 9d04         	ldr	r5, [sp, #0x10]
 8000e56: e0fb         	b	0x8001050 <pqs_client_step+0x2e4> @ imm = #0x1f6
 8000e58: a809         	add	r0, sp, #0x24
 8000e5a: 9908         	ldr	r1, [sp, #0x20]
 8000e5c: 9a03         	ldr	r2, [sp, #0xc]
 8000e5e: 4633         	mov	r3, r6
 8000e60: f000 faf4    	bl	0x800144c <<pq_slipstream::handshake::Client>::reply_rank> @ imm = #0x5e8
 8000e64: e0f6         	b	0x8001054 <pqs_client_step+0x2e8> @ imm = #0x1ec
 8000e66: ac0b         	add	r4, sp, #0x2c
 8000e68: 4620         	mov	r0, r4
 8000e6a: 9908         	ldr	r1, [sp, #0x20]
 8000e6c: 9a05         	ldr	r2, [sp, #0x14]
 8000e6e: 9b07         	ldr	r3, [sp, #0x1c]
 8000e70: f000 ff88    	bl	0x8001d84 <<pq_slipstream::handshake::Client>::offer_ack> @ imm = #0xf10
 8000e74: e077         	b	0x8000f66 <pqs_client_step+0x1fa> @ imm = #0xee
 8000e76: 9803         	ldr	r0, [sp, #0xc]
 8000e78: 9000         	str	r0, [sp]
 8000e7a: 9601         	str	r6, [sp, #0x4]
 8000e7c: a809         	add	r0, sp, #0x24
 8000e7e: 9908         	ldr	r1, [sp, #0x20]
 8000e80: 9a05         	ldr	r2, [sp, #0x14]
 8000e82: 9b07         	ldr	r3, [sp, #0x1c]
 8000e84: f000 fe46    	bl	0x8001b14 <<pq_slipstream::handshake::Client>::turn> @ imm = #0xc8c
 8000e88: e0e4         	b	0x8001054 <pqs_client_step+0x2e8> @ imm = #0x1c8
 8000e8a: 9808         	ldr	r0, [sp, #0x20]
 8000e8c: 9905         	ldr	r1, [sp, #0x14]
 8000e8e: 9a07         	ldr	r2, [sp, #0x1c]
 8000e90: f000 fb58    	bl	0x8001544 <<pq_slipstream::handshake::Client>::accept_reply> @ imm = #0x6b0
 8000e94: 07c0         	lsls	r0, r0, #0x1f
 8000e96: d100         	bne	0x8000e9a <pqs_client_step+0x12e> @ imm = #0x0
 8000e98: e0a2         	b	0x8000fe0 <pqs_client_step+0x274> @ imm = #0x144
 8000e9a: a809         	add	r0, sp, #0x24
 8000e9c: 7041         	strb	r1, [r0, #0x1]
 8000e9e: e080         	b	0x8000fa2 <pqs_client_step+0x236> @ imm = #0x100
 8000ea0: 9807         	ldr	r0, [sp, #0x1c]
 8000ea2: 9000         	str	r0, [sp]
 8000ea4: ac0b         	add	r4, sp, #0x2c
 8000ea6: 4620         	mov	r0, r4
 8000ea8: 9908         	ldr	r1, [sp, #0x20]
 8000eaa: 461a         	mov	r2, r3
 8000eac: 9b05         	ldr	r3, [sp, #0x14]
 8000eae: f000 fcc5    	bl	0x800183c <<pq_slipstream::handshake::Client>::open_bounded> @ imm = #0x98a
 8000eb2: 7866         	ldrb	r6, [r4, #0x1]
 8000eb4: 7820         	ldrb	r0, [r4]
 8000eb6: 2800         	cmp	r0, #0x0
 8000eb8: d100         	bne	0x8000ebc <pqs_client_step+0x150> @ imm = #0x0
 8000eba: e098         	b	0x8000fee <pqs_client_step+0x282> @ imm = #0x130
 8000ebc: a809         	add	r0, sp, #0x24
 8000ebe: 7046         	strb	r6, [r0, #0x1]
 8000ec0: e028         	b	0x8000f14 <pqs_client_step+0x1a8> @ imm = #0x50
 8000ec2: 9a06         	ldr	r2, [sp, #0x18]
 8000ec4: 2aff         	cmp	r2, #0xff
 8000ec6: d900         	bls	0x8000eca <pqs_client_step+0x15e> @ imm = #0x0
 8000ec8: e084         	b	0x8000fd4 <pqs_client_step+0x268> @ imm = #0x108
 8000eca: 9600         	str	r6, [sp]
 8000ecc: a809         	add	r0, sp, #0x24
 8000ece: 9908         	ldr	r1, [sp, #0x20]
 8000ed0: 9b03         	ldr	r3, [sp, #0xc]
 8000ed2: f000 fea3    	bl	0x8001c1c <<pq_slipstream::handshake::Client>::offer> @ imm = #0xd46
 8000ed6: e0bd         	b	0x8001054 <pqs_client_step+0x2e8> @ imm = #0x17a
 8000ed8: 4618         	mov	r0, r3
 8000eda: 3040         	adds	r0, #0x40
 8000edc: 4619         	mov	r1, r3
 8000ede: 3120         	adds	r1, #0x20
 8000ee0: 9100         	str	r1, [sp]
 8000ee2: 9001         	str	r0, [sp, #0x4]
 8000ee4: 9808         	ldr	r0, [sp, #0x20]
 8000ee6: 9905         	ldr	r1, [sp, #0x14]
 8000ee8: 9a07         	ldr	r2, [sp, #0x1c]
 8000eea: f000 fec3    	bl	0x8001c74 <<pq_slipstream::handshake::Client>::ready> @ imm = #0xd86
 8000eee: e053         	b	0x8000f98 <pqs_client_step+0x22c> @ imm = #0xa6
 8000ef0: 9807         	ldr	r0, [sp, #0x1c]
 8000ef2: 9000         	str	r0, [sp]
 8000ef4: 9806         	ldr	r0, [sp, #0x18]
 8000ef6: 9001         	str	r0, [sp, #0x4]
 8000ef8: ac0b         	add	r4, sp, #0x2c
 8000efa: 4620         	mov	r0, r4
 8000efc: 9908         	ldr	r1, [sp, #0x20]
 8000efe: 461a         	mov	r2, r3
 8000f00: 9b05         	ldr	r3, [sp, #0x14]
 8000f02: f000 fd87    	bl	0x8001a14 <<pq_slipstream::handshake::Client>::open> @ imm = #0xb0e
 8000f06: 7865         	ldrb	r5, [r4, #0x1]
 8000f08: 7820         	ldrb	r0, [r4]
 8000f0a: 2800         	cmp	r0, #0x0
 8000f0c: d100         	bne	0x8000f10 <pqs_client_step+0x1a4> @ imm = #0x0
 8000f0e: e084         	b	0x800101a <pqs_client_step+0x2ae> @ imm = #0x108
 8000f10: a809         	add	r0, sp, #0x24
 8000f12: 7045         	strb	r5, [r0, #0x1]
 8000f14: 2101         	movs	r1, #0x1
 8000f16: 7001         	strb	r1, [r0]
 8000f18: e09c         	b	0x8001054 <pqs_client_step+0x2e8> @ imm = #0x138
 8000f1a: a809         	add	r0, sp, #0x24
 8000f1c: 9908         	ldr	r1, [sp, #0x20]
 8000f1e: 9a03         	ldr	r2, [sp, #0xc]
 8000f20: 4633         	mov	r3, r6
 8000f22: f000 ff4d    	bl	0x8001dc0 <<pq_slipstream::handshake::Client>::reply_ack> @ imm = #0xe9a
 8000f26: e095         	b	0x8001054 <pqs_client_step+0x2e8> @ imm = #0x12a
 8000f28: 4851         	ldr	r0, [pc, #0x144]        @ 0x8001070 <pqs_client_step+0x304>
 8000f2a: 9a08         	ldr	r2, [sp, #0x20]
 8000f2c: 1810         	adds	r0, r2, r0
 8000f2e: 7800         	ldrb	r0, [r0]
 8000f30: 210e         	movs	r1, #0xe
 8000f32: 4001         	ands	r1, r0
 8000f34: 2908         	cmp	r1, #0x8
 8000f36: d000         	beq	0x8000f3a <pqs_client_step+0x1ce> @ imm = #0x0
 8000f38: e085         	b	0x8001046 <pqs_client_step+0x2da> @ imm = #0x10a
 8000f3a: 484c         	ldr	r0, [pc, #0x130]        @ 0x800106c <pqs_client_step+0x300>
 8000f3c: 1810         	adds	r0, r2, r0
 8000f3e: 494f         	ldr	r1, [pc, #0x13c]        @ 0x800107c <pqs_client_step+0x310>
 8000f40: 1851         	adds	r1, r2, r1
 8000f42: 7805         	ldrb	r5, [r0]
 8000f44: ac0b         	add	r4, sp, #0x2c
 8000f46: 1c60         	adds	r0, r4, #0x1
 8000f48: 2223         	movs	r2, #0x23
 8000f4a: f7ff f910    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0xde0
 8000f4e: 7025         	strb	r5, [r4]
 8000f50: 4848         	ldr	r0, [pc, #0x120]        @ 0x8001074 <pqs_client_step+0x308>
 8000f52: 9000         	str	r0, [sp]
 8000f54: 2524         	movs	r5, #0x24
 8000f56: e06b         	b	0x8001030 <pqs_client_step+0x2c4> @ imm = #0xd6
 8000f58: ac0b         	add	r4, sp, #0x2c
 8000f5a: 4620         	mov	r0, r4
 8000f5c: 9908         	ldr	r1, [sp, #0x20]
 8000f5e: 9a05         	ldr	r2, [sp, #0x14]
 8000f60: 9b07         	ldr	r3, [sp, #0x1c]
 8000f62: f000 fa55    	bl	0x8001410 <<pq_slipstream::handshake::Client>::offer_rank> @ imm = #0x4aa
 8000f66: 7820         	ldrb	r0, [r4]
 8000f68: 2800         	cmp	r0, #0x0
 8000f6a: d006         	beq	0x8000f7a <pqs_client_step+0x20e> @ imm = #0xc
 8000f6c: a809         	add	r0, sp, #0x24
 8000f6e: 2101         	movs	r1, #0x1
 8000f70: 7001         	strb	r1, [r0]
 8000f72: a90b         	add	r1, sp, #0x2c
 8000f74: 7849         	ldrb	r1, [r1, #0x1]
 8000f76: 7041         	strb	r1, [r0, #0x1]
 8000f78: e06c         	b	0x8001054 <pqs_client_step+0x2e8> @ imm = #0xd8
 8000f7a: 980c         	ldr	r0, [sp, #0x30]
 8000f7c: ba00         	rev	r0, r0
 8000f7e: 901b         	str	r0, [sp, #0x6c]
 8000f80: 483c         	ldr	r0, [pc, #0xf0]         @ 0x8001074 <pqs_client_step+0x308>
 8000f82: 9000         	str	r0, [sp]
 8000f84: aa1b         	add	r2, sp, #0x6c
 8000f86: 2404         	movs	r4, #0x4
 8000f88: 9803         	ldr	r0, [sp, #0xc]
 8000f8a: 4621         	mov	r1, r4
 8000f8c: e03d         	b	0x800100a <pqs_client_step+0x29e> @ imm = #0x7a
 8000f8e: 9808         	ldr	r0, [sp, #0x20]
 8000f90: 9905         	ldr	r1, [sp, #0x14]
 8000f92: 9a07         	ldr	r2, [sp, #0x1c]
 8000f94: f000 faa6    	bl	0x80014e4 <<pq_slipstream::handshake::Client>::accept_done> @ imm = #0x54c
 8000f98: 43c1         	mvns	r1, r0
 8000f9a: 0609         	lsls	r1, r1, #0x18
 8000f9c: d01d         	beq	0x8000fda <pqs_client_step+0x26e> @ imm = #0x3a
 8000f9e: a909         	add	r1, sp, #0x24
 8000fa0: 7048         	strb	r0, [r1, #0x1]
 8000fa2: 2001         	movs	r0, #0x1
 8000fa4: e020         	b	0x8000fe8 <pqs_client_step+0x27c> @ imm = #0x40
 8000fa6: 4620         	mov	r0, r4
 8000fa8: 3814         	subs	r0, #0x14
 8000faa: 2805         	cmp	r0, #0x5
 8000fac: d212         	bhs	0x8000fd4 <pqs_client_step+0x268> @ imm = #0x24
 8000fae: ae0b         	add	r6, sp, #0x2c
 8000fb0: 4630         	mov	r0, r6
 8000fb2: 9908         	ldr	r1, [sp, #0x20]
 8000fb4: f000 fecc    	bl	0x8001d50 <<pq_slipstream::handshake::Client>::channel> @ imm = #0xd98
 8000fb8: 7830         	ldrb	r0, [r6]
 8000fba: 2801         	cmp	r0, #0x1
 8000fbc: d0d6         	beq	0x8000f6c <pqs_client_step+0x200> @ imm = #-0x54
 8000fbe: 990c         	ldr	r1, [sp, #0x30]
 8000fc0: 9807         	ldr	r0, [sp, #0x1c]
 8000fc2: 9000         	str	r0, [sp]
 8000fc4: 9803         	ldr	r0, [sp, #0xc]
 8000fc6: 9001         	str	r0, [sp, #0x4]
 8000fc8: a809         	add	r0, sp, #0x24
 8000fca: 4622         	mov	r2, r4
 8000fcc: 9b05         	ldr	r3, [sp, #0x14]
 8000fce: f7ff fd6d    	bl	0x8000aac <pq_slipstream_ffi::traffic> @ imm = #-0x526
 8000fd2: e03f         	b	0x8001054 <pqs_client_step+0x2e8> @ imm = #0x7e
 8000fd4: a809         	add	r0, sp, #0x24
 8000fd6: 2101         	movs	r1, #0x1
 8000fd8: e037         	b	0x800104a <pqs_client_step+0x2de> @ imm = #0x6e
 8000fda: 2000         	movs	r0, #0x0
 8000fdc: 900a         	str	r0, [sp, #0x28]
 8000fde: e003         	b	0x8000fe8 <pqs_client_step+0x27c> @ imm = #0x6
 8000fe0: 2001         	movs	r0, #0x1
 8000fe2: 4001         	ands	r1, r0
 8000fe4: 910a         	str	r1, [sp, #0x28]
 8000fe6: 2000         	movs	r0, #0x0
 8000fe8: a909         	add	r1, sp, #0x24
 8000fea: 7008         	strb	r0, [r1]
 8000fec: e032         	b	0x8001054 <pqs_client_step+0x2e8> @ imm = #0x64
 8000fee: ad1b         	add	r5, sp, #0x6c
 8000ff0: 1c68         	adds	r0, r5, #0x1
 8000ff2: a90b         	add	r1, sp, #0x2c
 8000ff4: 1c89         	adds	r1, r1, #0x2
 8000ff6: 243d         	movs	r4, #0x3d
 8000ff8: 4622         	mov	r2, r4
 8000ffa: f7ff f8b8    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0xe90
 8000ffe: 702e         	strb	r6, [r5]
 8001000: 481c         	ldr	r0, [pc, #0x70]         @ 0x8001074 <pqs_client_step+0x308>
 8001002: 9000         	str	r0, [sp]
 8001004: 9803         	ldr	r0, [sp, #0xc]
 8001006: 4621         	mov	r1, r4
 8001008: 462a         	mov	r2, r5
 800100a: 4623         	mov	r3, r4
 800100c: f000 f98c    	bl	0x8001328 <core::slice::copy_from_slice_impl::<u8>> @ imm = #0x318
 8001010: a809         	add	r0, sp, #0x24
 8001012: 2100         	movs	r1, #0x0
 8001014: 7001         	strb	r1, [r0]
 8001016: 940a         	str	r4, [sp, #0x28]
 8001018: e01c         	b	0x8001054 <pqs_client_step+0x2e8> @ imm = #0x38
 800101a: ac1b         	add	r4, sp, #0x6c
 800101c: 1c60         	adds	r0, r4, #0x1
 800101e: a90b         	add	r1, sp, #0x2c
 8001020: 1c89         	adds	r1, r1, #0x2
 8001022: 223c         	movs	r2, #0x3c
 8001024: f7ff f8a3    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0xeba
 8001028: 7025         	strb	r5, [r4]
 800102a: 4812         	ldr	r0, [pc, #0x48]         @ 0x8001074 <pqs_client_step+0x308>
 800102c: 9000         	str	r0, [sp]
 800102e: 253d         	movs	r5, #0x3d
 8001030: 9803         	ldr	r0, [sp, #0xc]
 8001032: 4629         	mov	r1, r5
 8001034: 4622         	mov	r2, r4
 8001036: 462b         	mov	r3, r5
 8001038: f000 f976    	bl	0x8001328 <core::slice::copy_from_slice_impl::<u8>> @ imm = #0x2ec
 800103c: a809         	add	r0, sp, #0x24
 800103e: 2100         	movs	r1, #0x0
 8001040: 7001         	strb	r1, [r0]
 8001042: 950a         	str	r5, [sp, #0x28]
 8001044: e006         	b	0x8001054 <pqs_client_step+0x2e8> @ imm = #0xc
 8001046: a809         	add	r0, sp, #0x24
 8001048: 490b         	ldr	r1, [pc, #0x2c]         @ 0x8001078 <pqs_client_step+0x30c>
 800104a: 8001         	strh	r1, [r0]
 800104c: e002         	b	0x8001054 <pqs_client_step+0x2e8> @ imm = #0x4
 800104e: 950a         	str	r5, [sp, #0x28]
 8001050: a809         	add	r0, sp, #0x24
 8001052: 7005         	strb	r5, [r0]
 8001054: a809         	add	r0, sp, #0x24
 8001056: 7801         	ldrb	r1, [r0]
 8001058: 2900         	cmp	r1, #0x0
 800105a: d101         	bne	0x8001060 <pqs_client_step+0x2f4> @ imm = #0x2
 800105c: 980a         	ldr	r0, [sp, #0x28]
 800105e: e002         	b	0x8001066 <pqs_client_step+0x2fa> @ imm = #0x4
 8001060: 2101         	movs	r1, #0x1
 8001062: 5640         	ldrsb	r0, [r0, r1]
 8001064: 43c0         	mvns	r0, r0
 8001066: b02b         	add	sp, #0xac
 8001068: bdf0         	pop	{r4, r5, r6, r7, pc}
 800106a: 46c0         	mov	r8, r8
 800106c: 2c 0e 00 00  	.word	0x00000e2c
 8001070: 85 0e 00 00  	.word	0x00000e85
 8001074: f8 82 00 08  	.word	0x080082f8
 8001078: 01 04 00 00  	.word	0x00000401
 800107c: 2d 0e 00 00  	.word	0x00000e2d

08001080 <pqs_guard_init>:
 8001080: b5b0         	push	{r4, r5, r7, lr}
 8001082: af02         	add	r7, sp, #0x8
 8001084: 4604         	mov	r4, r0
 8001086: 2500         	movs	r5, #0x0
 8001088: 43e8         	mvns	r0, r5
 800108a: 2c00         	cmp	r4, #0x0
 800108c: d00a         	beq	0x80010a4 <pqs_guard_init+0x24> @ imm = #0x14
 800108e: 2900         	cmp	r1, #0x0
 8001090: d008         	beq	0x80010a4 <pqs_guard_init+0x24> @ imm = #0x10
 8001092: 2220         	movs	r2, #0x20
 8001094: 4620         	mov	r0, r4
 8001096: f7ff f975    	bl	0x8000384 <__aeabi_memmove> @ imm = #-0xd16
 800109a: 2026         	movs	r0, #0x26
 800109c: 5425         	strb	r5, [r4, r0]
 800109e: 84a5         	strh	r5, [r4, #0x24]
 80010a0: 6225         	str	r5, [r4, #0x20]
 80010a2: 4628         	mov	r0, r5
 80010a4: bdb0         	pop	{r4, r5, r7, pc}

080010a6 <pqs_guard_retire>:
 80010a6: b580         	push	{r7, lr}
 80010a8: af00         	add	r7, sp, #0x0
 80010aa: 2800         	cmp	r0, #0x0
 80010ac: d001         	beq	0x80010b2 <pqs_guard_retire+0xc> @ imm = #0x2
 80010ae: f006 fb1f    	bl	0x80076f0 <<pq_slipstream::wire::Guard as core::ops::drop::Drop>::drop> @ imm = #0x663e
 80010b2: bd80         	pop	{r7, pc}

080010b4 <pqs_server_init_ranked>:
 80010b4: b5f0         	push	{r4, r5, r6, r7, lr}
 80010b6: af03         	add	r7, sp, #0xc
 80010b8: 4e0b         	ldr	r6, [pc, #0x2c]         @ 0x80010e8 <pqs_server_init_ranked+0x34>
 80010ba: 44b5         	add	sp, r6
 80010bc: 2400         	movs	r4, #0x0
 80010be: 2800         	cmp	r0, #0x0
 80010c0: d00a         	beq	0x80010d8 <pqs_server_init_ranked+0x24> @ imm = #0x14
 80010c2: 4605         	mov	r5, r0
 80010c4: ae02         	add	r6, sp, #0x8
 80010c6: 4630         	mov	r0, r6
 80010c8: f002 fe18    	bl	0x8003cfc <<pq_slipstream::handshake::Server as core::default::Default>::default> @ imm = #0x2c30
 80010cc: 4a05         	ldr	r2, [pc, #0x14]         @ 0x80010e4 <pqs_server_init_ranked+0x30>
 80010ce: 4628         	mov	r0, r5
 80010d0: 4631         	mov	r1, r6
 80010d2: f7ff f8a6    	bl	0x8000222 <__aeabi_memcpy8> @ imm = #-0xeb4
 80010d6: e000         	b	0x80010da <pqs_server_init_ranked+0x26> @ imm = #0x0
 80010d8: 43e4         	mvns	r4, r4
 80010da: 4620         	mov	r0, r4
 80010dc: 1ffe         	subs	r6, r7, #0x7
 80010de: 3e05         	subs	r6, #0x5
 80010e0: 46b5         	mov	sp, r6
 80010e2: bdf0         	pop	{r4, r5, r6, r7, pc}
 80010e4: 58 08 00 00  	.word	0x00000858
 80010e8: 9c f7 ff ff  	.word	0xfffff79c

080010ec <pqs_server_retire>:
 80010ec: b5b0         	push	{r4, r5, r7, lr}
 80010ee: af02         	add	r7, sp, #0x8
 80010f0: 2800         	cmp	r0, #0x0
 80010f2: d013         	beq	0x800111c <pqs_server_retire+0x30> @ imm = #0x26
 80010f4: 4604         	mov	r4, r0
 80010f6: 480a         	ldr	r0, [pc, #0x28]         @ 0x8001120 <pqs_server_retire+0x34>
 80010f8: 1825         	adds	r5, r4, r0
 80010fa: 480a         	ldr	r0, [pc, #0x28]         @ 0x8001124 <pqs_server_retire+0x38>
 80010fc: 1820         	adds	r0, r4, r0
 80010fe: 7800         	ldrb	r0, [r0]
 8001100: 2800         	cmp	r0, #0x0
 8001102: d003         	beq	0x800110c <pqs_server_retire+0x20> @ imm = #0x6
 8001104: 4808         	ldr	r0, [pc, #0x20]         @ 0x8001128 <pqs_server_retire+0x3c>
 8001106: 1820         	adds	r0, r4, r0
 8001108: f006 fb14    	bl	0x8007734 <<pq_slipstream::wire::Admission as core::ops::drop::Drop>::drop> @ imm = #0x6628
 800110c: 7828         	ldrb	r0, [r5]
 800110e: 2802         	cmp	r0, #0x2
 8001110: d004         	beq	0x800111c <pqs_server_retire+0x30> @ imm = #0x8
 8001112: 200d         	movs	r0, #0xd
 8001114: 01c0         	lsls	r0, r0, #0x7
 8001116: 1820         	adds	r0, r4, r0
 8001118: f006 faf7    	bl	0x800770a <<pq_slipstream::traffic::Channel as core::ops::drop::Drop>::drop> @ imm = #0x65ee
 800111c: bdb0         	pop	{r4, r5, r7, pc}
 800111e: 46c0         	mov	r8, r8
 8001120: e4 06 00 00  	.word	0x000006e4
 8001124: 05 08 00 00  	.word	0x00000805
 8001128: 06 08 00 00  	.word	0x00000806

0800112c <pqs_server_step>:
 800112c: b5f0         	push	{r4, r5, r6, r7, lr}
 800112e: af03         	add	r7, sp, #0xc
 8001130: b09f         	sub	sp, #0x7c
 8001132: 4606         	mov	r6, r0
 8001134: 2400         	movs	r4, #0x0
 8001136: 43e0         	mvns	r0, r4
 8001138: 2e00         	cmp	r6, #0x0
 800113a: d100         	bne	0x800113e <pqs_server_step+0x12> @ imm = #0x0
 800113c: e0f0         	b	0x8001320 <pqs_server_step+0x1f4> @ imm = #0x1e0
 800113e: 2b00         	cmp	r3, #0x0
 8001140: d100         	bne	0x8001144 <pqs_server_step+0x18> @ imm = #0x0
 8001142: e0ed         	b	0x8001320 <pqs_server_step+0x1f4> @ imm = #0x1da
 8001144: 68bd         	ldr	r5, [r7, #0x8]
 8001146: 2d00         	cmp	r5, #0x0
 8001148: d100         	bne	0x800114c <pqs_server_step+0x20> @ imm = #0x0
 800114a: e0e9         	b	0x8001320 <pqs_server_step+0x1f4> @ imm = #0x1d2
 800114c: 9608         	str	r6, [sp, #0x20]
 800114e: 9109         	str	r1, [sp, #0x24]
 8001150: 9507         	str	r5, [sp, #0x1c]
 8001152: 68fe         	ldr	r6, [r7, #0xc]
 8001154: 2501         	movs	r5, #0x1
 8001156: 0229         	lsls	r1, r5, #0x8
 8001158: 9606         	str	r6, [sp, #0x18]
 800115a: 428e         	cmp	r6, r1
 800115c: d900         	bls	0x8001160 <pqs_server_step+0x34> @ imm = #0x0
 800115e: e0df         	b	0x8001320 <pqs_server_step+0x1f4> @ imm = #0x1be
 8001160: 9504         	str	r5, [sp, #0x10]
 8001162: 693d         	ldr	r5, [r7, #0x10]
 8001164: 9505         	str	r5, [sp, #0x14]
 8001166: 2d00         	cmp	r5, #0x0
 8001168: d100         	bne	0x800116c <pqs_server_step+0x40> @ imm = #0x0
 800116a: e0d9         	b	0x8001320 <pqs_server_step+0x1f4> @ imm = #0x1b2
 800116c: 460d         	mov	r5, r1
 800116e: 9403         	str	r4, [sp, #0xc]
 8001170: 9909         	ldr	r1, [sp, #0x24]
 8001172: 4608         	mov	r0, r1
 8001174: 3809         	subs	r0, #0x9
 8001176: 2813         	cmp	r0, #0x13
 8001178: d846         	bhi	0x8001208 <pqs_server_step+0xdc> @ imm = #0x8c
 800117a: 46c0         	mov	r8, r8
 800117c: 4478         	add	r0, pc
 800117e: 7900         	ldrb	r0, [r0, #0x4]
 8001180: 0040         	lsls	r0, r0, #0x1
 8001182: 4487         	add	pc, r0
 8001184: 09 26 18 50  	.word	0x50182609
 8001188: 58 1e 2d 41  	.word	0x412d1e58
 800118c: 41 3a 71 41  	.word	0x41713a41
 8001190: 41 41 41 41  	.word	0x41414141
 8001194: 41 41 41 67  	.word	0x67414141
 8001198: 4618         	mov	r0, r3
 800119a: 3020         	adds	r0, #0x20
 800119c: 9000         	str	r0, [sp]
 800119e: 9808         	ldr	r0, [sp, #0x20]
 80011a0: 9907         	ldr	r1, [sp, #0x1c]
 80011a2: 9a06         	ldr	r2, [sp, #0x18]
 80011a4: f002 fea0    	bl	0x8003ee8 <<pq_slipstream::handshake::Server>::accept_offer> @ imm = #0x2d40
 80011a8: 07c0         	lsls	r0, r0, #0x1f
 80011aa: d100         	bne	0x80011ae <pqs_server_step+0x82> @ imm = #0x0
 80011ac: e084         	b	0x80012b8 <pqs_server_step+0x18c> @ imm = #0x108
 80011ae: a80a         	add	r0, sp, #0x28
 80011b0: 7041         	strb	r1, [r0, #0x1]
 80011b2: 9904         	ldr	r1, [sp, #0x10]
 80011b4: e084         	b	0x80012c0 <pqs_server_step+0x194> @ imm = #0x108
 80011b6: 2aff         	cmp	r2, #0xff
 80011b8: 9908         	ldr	r1, [sp, #0x20]
 80011ba: d977         	bls	0x80012ac <pqs_server_step+0x180> @ imm = #0xee
 80011bc: a80a         	add	r0, sp, #0x28
 80011be: 9904         	ldr	r1, [sp, #0x10]
 80011c0: e083         	b	0x80012ca <pqs_server_step+0x19e> @ imm = #0x106
 80011c2: 9808         	ldr	r0, [sp, #0x20]
 80011c4: f003 f928    	bl	0x8004418 <<pq_slipstream::handshake::Server>::occupied> @ imm = #0x3250
 80011c8: a90a         	add	r1, sp, #0x28
 80011ca: 9a03         	ldr	r2, [sp, #0xc]
 80011cc: 700a         	strb	r2, [r1]
 80011ce: 900b         	str	r0, [sp, #0x2c]
 80011d0: e09d         	b	0x800130e <pqs_server_step+0x1e2> @ imm = #0x13a
 80011d2: a80a         	add	r0, sp, #0x28
 80011d4: 9908         	ldr	r1, [sp, #0x20]
 80011d6: 9a05         	ldr	r2, [sp, #0x14]
 80011d8: 462b         	mov	r3, r5
 80011da: f003 f927    	bl	0x800442c <<pq_slipstream::handshake::Server>::offer_ack> @ imm = #0x324e
 80011de: e096         	b	0x800130e <pqs_server_step+0x1e2> @ imm = #0x12c
 80011e0: ac15         	add	r4, sp, #0x54
 80011e2: 4620         	mov	r0, r4
 80011e4: 9908         	ldr	r1, [sp, #0x20]
 80011e6: f002 ffff    	bl	0x80041e8 <<pq_slipstream::handshake::Server>::peer> @ imm = #0x2ffe
 80011ea: 7820         	ldrb	r0, [r4]
 80011ec: 2800         	cmp	r0, #0x0
 80011ee: d145         	bne	0x800127c <pqs_server_step+0x150> @ imm = #0x8a
 80011f0: 9a16         	ldr	r2, [sp, #0x58]
 80011f2: 484c         	ldr	r0, [pc, #0x130]        @ 0x8001324 <pqs_server_step+0x1f8>
 80011f4: 9000         	str	r0, [sp]
 80011f6: 2410         	movs	r4, #0x10
 80011f8: e04e         	b	0x8001298 <pqs_server_step+0x16c> @ imm = #0x9c
 80011fa: a80a         	add	r0, sp, #0x28
 80011fc: 9908         	ldr	r1, [sp, #0x20]
 80011fe: 9a05         	ldr	r2, [sp, #0x14]
 8001200: 462b         	mov	r3, r5
 8001202: f002 fda7    	bl	0x8003d54 <<pq_slipstream::handshake::Server>::offer_rank> @ imm = #0x2b4e
 8001206: e082         	b	0x800130e <pqs_server_step+0x1e2> @ imm = #0x104
 8001208: 4608         	mov	r0, r1
 800120a: 3814         	subs	r0, #0x14
 800120c: 2805         	cmp	r0, #0x5
 800120e: d25a         	bhs	0x80012c6 <pqs_server_step+0x19a> @ imm = #0xb4
 8001210: ae15         	add	r6, sp, #0x54
 8001212: 4630         	mov	r0, r6
 8001214: 9908         	ldr	r1, [sp, #0x20]
 8001216: f003 f85b    	bl	0x80042d0 <<pq_slipstream::handshake::Server>::channel> @ imm = #0x30b6
 800121a: 7830         	ldrb	r0, [r6]
 800121c: 2801         	cmp	r0, #0x1
 800121e: d16c         	bne	0x80012fa <pqs_server_step+0x1ce> @ imm = #0xd8
 8001220: a80a         	add	r0, sp, #0x28
 8001222: 2101         	movs	r1, #0x1
 8001224: e02c         	b	0x8001280 <pqs_server_step+0x154> @ imm = #0x58
 8001226: ac15         	add	r4, sp, #0x54
 8001228: 4620         	mov	r0, r4
 800122a: 9908         	ldr	r1, [sp, #0x20]
 800122c: 9a07         	ldr	r2, [sp, #0x1c]
 800122e: 9b06         	ldr	r3, [sp, #0x18]
 8001230: f003 f922    	bl	0x8004478 <<pq_slipstream::handshake::Server>::reply_ack> @ imm = #0x3244
 8001234: e01f         	b	0x8001276 <pqs_server_step+0x14a> @ imm = #0x3e
 8001236: ac15         	add	r4, sp, #0x54
 8001238: 4620         	mov	r0, r4
 800123a: 9908         	ldr	r1, [sp, #0x20]
 800123c: 9a07         	ldr	r2, [sp, #0x1c]
 800123e: 9b06         	ldr	r3, [sp, #0x18]
 8001240: f002 ff94    	bl	0x800416c <<pq_slipstream::handshake::Server>::accept_finish> @ imm = #0x2f28
 8001244: 7865         	ldrb	r5, [r4, #0x1]
 8001246: 7820         	ldrb	r0, [r4]
 8001248: 2800         	cmp	r0, #0x0
 800124a: d040         	beq	0x80012ce <pqs_server_step+0x1a2> @ imm = #0x80
 800124c: a80a         	add	r0, sp, #0x28
 800124e: 7045         	strb	r5, [r0, #0x1]
 8001250: 9904         	ldr	r1, [sp, #0x10]
 8001252: e036         	b	0x80012c2 <pqs_server_step+0x196> @ imm = #0x6c
 8001254: 9805         	ldr	r0, [sp, #0x14]
 8001256: 9000         	str	r0, [sp]
 8001258: 9501         	str	r5, [sp, #0x4]
 800125a: a80a         	add	r0, sp, #0x28
 800125c: 9908         	ldr	r1, [sp, #0x20]
 800125e: 9a07         	ldr	r2, [sp, #0x1c]
 8001260: 9b06         	ldr	r3, [sp, #0x18]
 8001262: f002 fdef    	bl	0x8003e44 <<pq_slipstream::handshake::Server>::accept_turn> @ imm = #0x2bde
 8001266: e052         	b	0x800130e <pqs_server_step+0x1e2> @ imm = #0xa4
 8001268: ac15         	add	r4, sp, #0x54
 800126a: 4620         	mov	r0, r4
 800126c: 9908         	ldr	r1, [sp, #0x20]
 800126e: 9a07         	ldr	r2, [sp, #0x1c]
 8001270: 9b06         	ldr	r3, [sp, #0x18]
 8001272: f002 fdcb    	bl	0x8003e0c <<pq_slipstream::handshake::Server>::reply_rank> @ imm = #0x2b96
 8001276: 7820         	ldrb	r0, [r4]
 8001278: 2800         	cmp	r0, #0x0
 800127a: d006         	beq	0x800128a <pqs_server_step+0x15e> @ imm = #0xc
 800127c: a80a         	add	r0, sp, #0x28
 800127e: 9904         	ldr	r1, [sp, #0x10]
 8001280: 7001         	strb	r1, [r0]
 8001282: a915         	add	r1, sp, #0x54
 8001284: 7849         	ldrb	r1, [r1, #0x1]
 8001286: 7041         	strb	r1, [r0, #0x1]
 8001288: e041         	b	0x800130e <pqs_server_step+0x1e2> @ imm = #0x82
 800128a: 9816         	ldr	r0, [sp, #0x58]
 800128c: ba00         	rev	r0, r0
 800128e: 900c         	str	r0, [sp, #0x30]
 8001290: 4824         	ldr	r0, [pc, #0x90]         @ 0x8001324 <pqs_server_step+0x1f8>
 8001292: 9000         	str	r0, [sp]
 8001294: aa0c         	add	r2, sp, #0x30
 8001296: 2404         	movs	r4, #0x4
 8001298: 9805         	ldr	r0, [sp, #0x14]
 800129a: 4621         	mov	r1, r4
 800129c: 4623         	mov	r3, r4
 800129e: f000 f843    	bl	0x8001328 <core::slice::copy_from_slice_impl::<u8>> @ imm = #0x86
 80012a2: a80a         	add	r0, sp, #0x28
 80012a4: 9903         	ldr	r1, [sp, #0xc]
 80012a6: 7001         	strb	r1, [r0]
 80012a8: 940b         	str	r4, [sp, #0x2c]
 80012aa: e030         	b	0x800130e <pqs_server_step+0x1e2> @ imm = #0x60
 80012ac: 9500         	str	r5, [sp]
 80012ae: a80a         	add	r0, sp, #0x28
 80012b0: 9b05         	ldr	r3, [sp, #0x14]
 80012b2: f002 ffe1    	bl	0x8004278 <<pq_slipstream::handshake::Server>::reply> @ imm = #0x2fc2
 80012b6: e02a         	b	0x800130e <pqs_server_step+0x1e2> @ imm = #0x54
 80012b8: 9804         	ldr	r0, [sp, #0x10]
 80012ba: 4001         	ands	r1, r0
 80012bc: 910b         	str	r1, [sp, #0x2c]
 80012be: 9903         	ldr	r1, [sp, #0xc]
 80012c0: a80a         	add	r0, sp, #0x28
 80012c2: 7001         	strb	r1, [r0]
 80012c4: e023         	b	0x800130e <pqs_server_step+0x1e2> @ imm = #0x46
 80012c6: a80a         	add	r0, sp, #0x28
 80012c8: 2101         	movs	r1, #0x1
 80012ca: 8001         	strh	r1, [r0]
 80012cc: e01f         	b	0x800130e <pqs_server_step+0x1e2> @ imm = #0x3e
 80012ce: ac0c         	add	r4, sp, #0x30
 80012d0: 1c60         	adds	r0, r4, #0x1
 80012d2: a915         	add	r1, sp, #0x54
 80012d4: 1c89         	adds	r1, r1, #0x2
 80012d6: 2223         	movs	r2, #0x23
 80012d8: f7fe ff49    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x116e
 80012dc: 7025         	strb	r5, [r4]
 80012de: 4811         	ldr	r0, [pc, #0x44]         @ 0x8001324 <pqs_server_step+0x1f8>
 80012e0: 9000         	str	r0, [sp]
 80012e2: 2524         	movs	r5, #0x24
 80012e4: 9805         	ldr	r0, [sp, #0x14]
 80012e6: 4629         	mov	r1, r5
 80012e8: 4622         	mov	r2, r4
 80012ea: 462b         	mov	r3, r5
 80012ec: f000 f81c    	bl	0x8001328 <core::slice::copy_from_slice_impl::<u8>> @ imm = #0x38
 80012f0: a80a         	add	r0, sp, #0x28
 80012f2: 9903         	ldr	r1, [sp, #0xc]
 80012f4: 7001         	strb	r1, [r0]
 80012f6: 950b         	str	r5, [sp, #0x2c]
 80012f8: e009         	b	0x800130e <pqs_server_step+0x1e2> @ imm = #0x12
 80012fa: 9916         	ldr	r1, [sp, #0x58]
 80012fc: 9806         	ldr	r0, [sp, #0x18]
 80012fe: 9000         	str	r0, [sp]
 8001300: 9805         	ldr	r0, [sp, #0x14]
 8001302: 9001         	str	r0, [sp, #0x4]
 8001304: a80a         	add	r0, sp, #0x28
 8001306: 9a09         	ldr	r2, [sp, #0x24]
 8001308: 9b07         	ldr	r3, [sp, #0x1c]
 800130a: f7ff fbcf    	bl	0x8000aac <pq_slipstream_ffi::traffic> @ imm = #-0x862
 800130e: a80a         	add	r0, sp, #0x28
 8001310: 7801         	ldrb	r1, [r0]
 8001312: 2900         	cmp	r1, #0x0
 8001314: d101         	bne	0x800131a <pqs_server_step+0x1ee> @ imm = #0x2
 8001316: 980b         	ldr	r0, [sp, #0x2c]
 8001318: e002         	b	0x8001320 <pqs_server_step+0x1f4> @ imm = #0x4
 800131a: 2101         	movs	r1, #0x1
 800131c: 5640         	ldrsb	r0, [r0, r1]
 800131e: 43c0         	mvns	r0, r0
 8001320: b01f         	add	sp, #0x7c
 8001322: bdf0         	pop	{r4, r5, r6, r7, pc}
 8001324: f8 82 00 08  	.word	0x080082f8

08001328 <core::slice::copy_from_slice_impl::<u8>>:
 8001328: b5d0         	push	{r4, r6, r7, lr}
 800132a: af02         	add	r7, sp, #0x8
 800132c: 460c         	mov	r4, r1
 800132e: 4299         	cmp	r1, r3
 8001330: d104         	bne	0x800133c <core::slice::copy_from_slice_impl::<u8>+0x14> @ imm = #0x8
 8001332: 4611         	mov	r1, r2
 8001334: 4622         	mov	r2, r4
 8001336: f7fe ff1a    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x11cc
 800133a: bdd0         	pop	{r4, r6, r7, pc}
 800133c: 68ba         	ldr	r2, [r7, #0x8]
 800133e: 4620         	mov	r0, r4
 8001340: 4619         	mov	r1, r3
 8001342: f006 fe89    	bl	0x8008058 <core::slice::copy_from_slice_impl::len_mismatch_fail> @ imm = #0x6d12
 8001346: d4d4         	bmi	0x80012f2 <pqs_server_step+0x1c6> @ imm = #-0x58

08001348 <<pq_slipstream::mlkem::CipherSink>::encode>:
 8001348: b5f0         	push	{r4, r5, r6, r7, lr}
 800134a: af03         	add	r7, sp, #0xc
 800134c: b089         	sub	sp, #0x24
 800134e: 9202         	str	r2, [sp, #0x8]
 8001350: 4604         	mov	r4, r0
 8001352: 9303         	str	r3, [sp, #0xc]
 8001354: b2da         	uxtb	r2, r3
 8001356: 2300         	movs	r3, #0x0
 8001358: 43d8         	mvns	r0, r3
 800135a: 9201         	str	r2, [sp, #0x4]
 800135c: 4090         	lsls	r0, r2
 800135e: 43c0         	mvns	r0, r0
 8001360: 9000         	str	r0, [sp]
 8001362: 6825         	ldr	r5, [r4]
 8001364: 6860         	ldr	r0, [r4, #0x4]
 8001366: 2203         	movs	r2, #0x3
 8001368: 0212         	lsls	r2, r2, #0x8
 800136a: 9208         	str	r2, [sp, #0x20]
 800136c: 461a         	mov	r2, r3
 800136e: 461c         	mov	r4, r3
 8001370: 9307         	str	r3, [sp, #0x1c]
 8001372: 9b02         	ldr	r3, [sp, #0x8]
 8001374: 9404         	str	r4, [sp, #0x10]
 8001376: 5b1b         	ldrh	r3, [r3, r4]
 8001378: 9c01         	ldr	r4, [sp, #0x4]
 800137a: 40a3         	lsls	r3, r4
 800137c: 240d         	movs	r4, #0xd
 800137e: 9406         	str	r4, [sp, #0x18]
 8001380: 01e6         	lsls	r6, r4, #0x7
 8001382: 199b         	adds	r3, r3, r6
 8001384: 0a1e         	lsrs	r6, r3, #0x8
 8001386: 4c1e         	ldr	r4, [pc, #0x78]         @ 0x8001400 <<pq_slipstream::mlkem::CipherSink>::encode+0xb8>
 8001388: 4366         	muls	r6, r4, r6
 800138a: 0cb4         	lsrs	r4, r6, #0x12
 800138c: 9405         	str	r4, [sp, #0x14]
 800138e: 4e1d         	ldr	r6, [pc, #0x74]         @ 0x8001404 <<pq_slipstream::mlkem::CipherSink>::encode+0xbc>
 8001390: 4366         	muls	r6, r4, r6
 8001392: 18f3         	adds	r3, r6, r3
 8001394: 9c06         	ldr	r4, [sp, #0x18]
 8001396: 0226         	lsls	r6, r4, #0x8
 8001398: 1af3         	subs	r3, r6, r3
 800139a: b29b         	uxth	r3, r3
 800139c: 0bdb         	lsrs	r3, r3, #0xf
 800139e: 9c05         	ldr	r4, [sp, #0x14]
 80013a0: 191b         	adds	r3, r3, r4
 80013a2: 9c00         	ldr	r4, [sp]
 80013a4: 4023         	ands	r3, r4
 80013a6: b2d6         	uxtb	r6, r2
 80013a8: 40b3         	lsls	r3, r6
 80013aa: 9c07         	ldr	r4, [sp, #0x1c]
 80013ac: 4323         	orrs	r3, r4
 80013ae: 9c03         	ldr	r4, [sp, #0xc]
 80013b0: 1912         	adds	r2, r2, r4
 80013b2: b2d6         	uxtb	r6, r2
 80013b4: 2e08         	cmp	r6, #0x8
 80013b6: d314         	blo	0x80013e2 <<pq_slipstream::mlkem::CipherSink>::encode+0x9a> @ imm = #0x28
 80013b8: 2d00         	cmp	r5, #0x0
 80013ba: d008         	beq	0x80013ce <<pq_slipstream::mlkem::CipherSink>::encode+0x86> @ imm = #0x10
 80013bc: 9c08         	ldr	r4, [sp, #0x20]
 80013be: 42a1         	cmp	r1, r4
 80013c0: d217         	bhs	0x80013f2 <<pq_slipstream::mlkem::CipherSink>::encode+0xaa> @ imm = #0x2e
 80013c2: 5c6e         	ldrb	r6, [r5, r1]
 80013c4: 405e         	eors	r6, r3
 80013c6: 7804         	ldrb	r4, [r0]
 80013c8: 4334         	orrs	r4, r6
 80013ca: 7004         	strb	r4, [r0]
 80013cc: e003         	b	0x80013d6 <<pq_slipstream::mlkem::CipherSink>::encode+0x8e> @ imm = #0x6
 80013ce: 9c08         	ldr	r4, [sp, #0x20]
 80013d0: 42a1         	cmp	r1, r4
 80013d2: d210         	bhs	0x80013f6 <<pq_slipstream::mlkem::CipherSink>::encode+0xae> @ imm = #0x20
 80013d4: 5443         	strb	r3, [r0, r1]
 80013d6: 0a1b         	lsrs	r3, r3, #0x8
 80013d8: 1c49         	adds	r1, r1, #0x1
 80013da: 3a08         	subs	r2, #0x8
 80013dc: b2d6         	uxtb	r6, r2
 80013de: 2e07         	cmp	r6, #0x7
 80013e0: d8ea         	bhi	0x80013b8 <<pq_slipstream::mlkem::CipherSink>::encode+0x70> @ imm = #-0x2c
 80013e2: 9c04         	ldr	r4, [sp, #0x10]
 80013e4: 1ca4         	adds	r4, r4, #0x2
 80013e6: 2601         	movs	r6, #0x1
 80013e8: 0276         	lsls	r6, r6, #0x9
 80013ea: 42b4         	cmp	r4, r6
 80013ec: d1c0         	bne	0x8001370 <<pq_slipstream::mlkem::CipherSink>::encode+0x28> @ imm = #-0x80
 80013ee: b009         	add	sp, #0x24
 80013f0: bdf0         	pop	{r4, r5, r6, r7, pc}
 80013f2: 4a05         	ldr	r2, [pc, #0x14]         @ 0x8001408 <<pq_slipstream::mlkem::CipherSink>::encode+0xc0>
 80013f4: e000         	b	0x80013f8 <<pq_slipstream::mlkem::CipherSink>::encode+0xb0> @ imm = #0x0
 80013f6: 4a05         	ldr	r2, [pc, #0x14]         @ 0x800140c <<pq_slipstream::mlkem::CipherSink>::encode+0xc4>
 80013f8: 4608         	mov	r0, r1
 80013fa: 9908         	ldr	r1, [sp, #0x20]
 80013fc: f006 f9ce    	bl	0x800779c <core::panicking::panic_bounds_check> @ imm = #0x639c
 8001400: be 4e 00 00  	.word	0x00004ebe
 8001404: ff f2 00 00  	.word	0x0000f2ff
 8001408: 80 83 00 08  	.word	0x08008380
 800140c: 70 83 00 08  	.word	0x08008370

08001410 <<pq_slipstream::handshake::Client>::offer_rank>:
 8001410: b5b0         	push	{r4, r5, r7, lr}
 8001412: af02         	add	r7, sp, #0x8
 8001414: b084         	sub	sp, #0x10
 8001416: 4c0a         	ldr	r4, [pc, #0x28]         @ 0x8001440 <<pq_slipstream::handshake::Client>::offer_rank+0x30>
 8001418: 5d0c         	ldrb	r4, [r1, r4]
 800141a: 2c00         	cmp	r4, #0x0
 800141c: d00b         	beq	0x8001436 <<pq_slipstream::handshake::Client>::offer_rank+0x26> @ imm = #0x16
 800141e: 240d         	movs	r4, #0xd
 8001420: 01a5         	lsls	r5, r4, #0x6
 8001422: 9200         	str	r2, [sp]
 8001424: 9301         	str	r3, [sp, #0x4]
 8001426: 9502         	str	r5, [sp, #0x8]
 8001428: 4a07         	ldr	r2, [pc, #0x1c]         @ 0x8001448 <<pq_slipstream::handshake::Client>::offer_rank+0x38>
 800142a: 1889         	adds	r1, r1, r2
 800142c: 2311         	movs	r3, #0x11
 800142e: 4622         	mov	r2, r4
 8001430: f004 fe54    	bl	0x80060dc <pq_slipstream::handshake::check_rank> @ imm = #0x4ca8
 8001434: e001         	b	0x800143a <<pq_slipstream::handshake::Client>::offer_rank+0x2a> @ imm = #0x2
 8001436: 4903         	ldr	r1, [pc, #0xc]          @ 0x8001444 <<pq_slipstream::handshake::Client>::offer_rank+0x34>
 8001438: 8001         	strh	r1, [r0]
 800143a: b004         	add	sp, #0x10
 800143c: bdb0         	pop	{r4, r5, r7, pc}
 800143e: 46c0         	mov	r8, r8
 8001440: 86 0e 00 00  	.word	0x00000e86
 8001444: 01 04 00 00  	.word	0x00000401
 8001448: 87 0e 00 00  	.word	0x00000e87

0800144c <<pq_slipstream::handshake::Client>::reply_rank>:
 800144c: b5f0         	push	{r4, r5, r6, r7, lr}
 800144e: af03         	add	r7, sp, #0xc
 8001450: b089         	sub	sp, #0x24
 8001452: 460d         	mov	r5, r1
 8001454: 4920         	ldr	r1, [pc, #0x80]         @ 0x80014d8 <<pq_slipstream::handshake::Client>::reply_rank+0x8c>
 8001456: 186c         	adds	r4, r5, r1
 8001458: 7861         	ldrb	r1, [r4, #0x1]
 800145a: 2909         	cmp	r1, #0x9
 800145c: d835         	bhi	0x80014ca <<pq_slipstream::handshake::Client>::reply_rank+0x7e> @ imm = #0x6a
 800145e: 2601         	movs	r6, #0x1
 8001460: 408e         	lsls	r6, r1
 8001462: 21c9         	movs	r1, #0xc9
 8001464: 0089         	lsls	r1, r1, #0x2
 8001466: 420e         	tst	r6, r1
 8001468: d02f         	beq	0x80014ca <<pq_slipstream::handshake::Client>::reply_rank+0x7e> @ imm = #0x5e
 800146a: 78a1         	ldrb	r1, [r4, #0x2]
 800146c: 2900         	cmp	r1, #0x0
 800146e: d02c         	beq	0x80014ca <<pq_slipstream::handshake::Client>::reply_rank+0x7e> @ imm = #0x58
 8001470: 9008         	str	r0, [sp, #0x20]
 8001472: 4918         	ldr	r1, [pc, #0x60]         @ 0x80014d4 <<pq_slipstream::handshake::Client>::reply_rank+0x88>
 8001474: 1868         	adds	r0, r5, r1
 8001476: 9006         	str	r0, [sp, #0x18]
 8001478: 7820         	ldrb	r0, [r4]
 800147a: 211f         	movs	r1, #0x1f
 800147c: 9107         	str	r1, [sp, #0x1c]
 800147e: 4008         	ands	r0, r1
 8001480: 9305         	str	r3, [sp, #0x14]
 8001482: 2440         	movs	r4, #0x40
 8001484: 4084         	lsls	r4, r0
 8001486: 3c25         	subs	r4, #0x25
 8001488: 2033         	movs	r0, #0x33
 800148a: 9204         	str	r2, [sp, #0x10]
 800148c: 0106         	lsls	r6, r0, #0x4
 800148e: 4630         	mov	r0, r6
 8001490: 4621         	mov	r1, r4
 8001492: f7ff faf1    	bl	0x8000a78 <__aeabi_uidivmod> @ imm = #-0xa1e
 8001496: 9906         	ldr	r1, [sp, #0x18]
 8001498: 6809         	ldr	r1, [r1]
 800149a: 9a04         	ldr	r2, [sp, #0x10]
 800149c: 9201         	str	r2, [sp, #0x4]
 800149e: 9a05         	ldr	r2, [sp, #0x14]
 80014a0: 9202         	str	r2, [sp, #0x8]
 80014a2: 4344         	muls	r4, r0, r4
 80014a4: 42b4         	cmp	r4, r6
 80014a6: d000         	beq	0x80014aa <<pq_slipstream::handshake::Client>::reply_rank+0x5e> @ imm = #0x0
 80014a8: 1c40         	adds	r0, r0, #0x1
 80014aa: 9a07         	ldr	r2, [sp, #0x1c]
 80014ac: 4010         	ands	r0, r2
 80014ae: 2200         	movs	r2, #0x0
 80014b0: 43d2         	mvns	r2, r2
 80014b2: 4082         	lsls	r2, r0
 80014b4: 4051         	eors	r1, r2
 80014b6: 43c8         	mvns	r0, r1
 80014b8: 9000         	str	r0, [sp]
 80014ba: 4809         	ldr	r0, [pc, #0x24]         @ 0x80014e0 <<pq_slipstream::handshake::Client>::reply_rank+0x94>
 80014bc: 1829         	adds	r1, r5, r0
 80014be: 220e         	movs	r2, #0xe
 80014c0: 2312         	movs	r3, #0x12
 80014c2: 9808         	ldr	r0, [sp, #0x20]
 80014c4: f004 fe85    	bl	0x80061d2 <pq_slipstream::handshake::rank> @ imm = #0x4d0a
 80014c8: e001         	b	0x80014ce <<pq_slipstream::handshake::Client>::reply_rank+0x82> @ imm = #0x2
 80014ca: 4904         	ldr	r1, [pc, #0x10]         @ 0x80014dc <<pq_slipstream::handshake::Client>::reply_rank+0x90>
 80014cc: 8001         	strh	r1, [r0]
 80014ce: b009         	add	sp, #0x24
 80014d0: bdf0         	pop	{r4, r5, r6, r7, pc}
 80014d2: 46c0         	mov	r8, r8
 80014d4: d4 0d 00 00  	.word	0x00000dd4
 80014d8: 84 0e 00 00  	.word	0x00000e84
 80014dc: 01 04 00 00  	.word	0x00000401
 80014e0: 87 0e 00 00  	.word	0x00000e87

080014e4 <<pq_slipstream::handshake::Client>::accept_done>:
 80014e4: b5f0         	push	{r4, r5, r6, r7, lr}
 80014e6: af03         	add	r7, sp, #0xc
 80014e8: b083         	sub	sp, #0xc
 80014ea: 4603         	mov	r3, r0
 80014ec: 4c14         	ldr	r4, [pc, #0x50]         @ 0x8001540 <<pq_slipstream::handshake::Client>::accept_done+0x5c>
 80014ee: 5d00         	ldrb	r0, [r0, r4]
 80014f0: 250e         	movs	r5, #0xe
 80014f2: 4005         	ands	r5, r0
 80014f4: 2d08         	cmp	r5, #0x8
 80014f6: d11f         	bne	0x8001538 <<pq_slipstream::handshake::Client>::accept_done+0x54> @ imm = #0x3e
 80014f8: 2001         	movs	r0, #0x1
 80014fa: 2a24         	cmp	r2, #0x24
 80014fc: d11d         	bne	0x800153a <<pq_slipstream::handshake::Client>::accept_done+0x56> @ imm = #0x3a
 80014fe: 9001         	str	r0, [sp, #0x4]
 8001500: 1918         	adds	r0, r3, r4
 8001502: 9000         	str	r0, [sp]
 8001504: 24e5         	movs	r4, #0xe5
 8001506: 0124         	lsls	r4, r4, #0x4
 8001508: 1918         	adds	r0, r3, r4
 800150a: 2423         	movs	r4, #0x23
 800150c: 43e5         	mvns	r5, r4
 800150e: 2400         	movs	r4, #0x0
 8001510: 1946         	adds	r6, r0, r5
 8001512: 2224         	movs	r2, #0x24
 8001514: 5cb6         	ldrb	r6, [r6, r2]
 8001516: 194b         	adds	r3, r1, r5
 8001518: 5c9a         	ldrb	r2, [r3, r2]
 800151a: 4072         	eors	r2, r6
 800151c: 4314         	orrs	r4, r2
 800151e: 1c6d         	adds	r5, r5, #0x1
 8001520: d3f6         	blo	0x8001510 <<pq_slipstream::handshake::Client>::accept_done+0x2c> @ imm = #-0x14
 8001522: a802         	add	r0, sp, #0x8
 8001524: 7004         	strb	r4, [r0]
 8001526: 7800         	ldrb	r0, [r0]
 8001528: 2800         	cmp	r0, #0x0
 800152a: 9801         	ldr	r0, [sp, #0x4]
 800152c: d105         	bne	0x800153a <<pq_slipstream::handshake::Client>::accept_done+0x56> @ imm = #0xa
 800152e: 2009         	movs	r0, #0x9
 8001530: 9900         	ldr	r1, [sp]
 8001532: 7008         	strb	r0, [r1]
 8001534: 20ff         	movs	r0, #0xff
 8001536: e000         	b	0x800153a <<pq_slipstream::handshake::Client>::accept_done+0x56> @ imm = #0x0
 8001538: 2004         	movs	r0, #0x4
 800153a: b003         	add	sp, #0xc
 800153c: bdf0         	pop	{r4, r5, r6, r7, pc}
 800153e: 46c0         	mov	r8, r8
 8001540: 85 0e 00 00  	.word	0x00000e85

08001544 <<pq_slipstream::handshake::Client>::accept_reply>:
 8001544: b5f0         	push	{r4, r5, r6, r7, lr}
 8001546: af03         	add	r7, sp, #0xc
 8001548: b0d3         	sub	sp, #0x14c
 800154a: 460d         	mov	r5, r1
 800154c: 4bb4         	ldr	r3, [pc, #0x2d0]        @ 0x8001820 <<pq_slipstream::handshake::Client>::accept_reply+0x2dc>
 800154e: 900b         	str	r0, [sp, #0x2c]
 8001550: 5cc4         	ldrb	r4, [r0, r3]
 8001552: 2104         	movs	r1, #0x4
 8001554: 2601         	movs	r6, #0x1
 8001556: 2c09         	cmp	r4, #0x9
 8001558: d857         	bhi	0x800160a <<pq_slipstream::handshake::Client>::accept_reply+0xc6> @ imm = #0xae
 800155a: 960a         	str	r6, [sp, #0x28]
 800155c: 2601         	movs	r6, #0x1
 800155e: 9608         	str	r6, [sp, #0x20]
 8001560: 40a6         	lsls	r6, r4
 8001562: 24c9         	movs	r4, #0xc9
 8001564: 00a4         	lsls	r4, r4, #0x2
 8001566: 4226         	tst	r6, r4
 8001568: d01d         	beq	0x80015a6 <<pq_slipstream::handshake::Client>::accept_reply+0x62> @ imm = #0x3a
 800156a: 9c0b         	ldr	r4, [sp, #0x2c]
 800156c: 18e1         	adds	r1, r4, r3
 800156e: 7848         	ldrb	r0, [r1, #0x1]
 8001570: 2800         	cmp	r0, #0x0
 8001572: d100         	bne	0x8001576 <<pq_slipstream::handshake::Client>::accept_reply+0x32> @ imm = #0x0
 8001574: e150         	b	0x8001818 <<pq_slipstream::handshake::Client>::accept_reply+0x2d4> @ imm = #0x2a0
 8001576: 9109         	str	r1, [sp, #0x24]
 8001578: 48ac         	ldr	r0, [pc, #0x2b0]        @ 0x800182c <<pq_slipstream::handshake::Client>::accept_reply+0x2e8>
 800157a: 1826         	adds	r6, r4, r0
 800157c: 2019         	movs	r0, #0x19
 800157e: 0140         	lsls	r0, r0, #0x5
 8001580: 9006         	str	r0, [sp, #0x18]
 8001582: 3010         	adds	r0, #0x10
 8001584: 2127         	movs	r1, #0x27
 8001586: 0189         	lsls	r1, r1, #0x6
 8001588: 4623         	mov	r3, r4
 800158a: 1864         	adds	r4, r4, r1
 800158c: 9200         	str	r2, [sp]
 800158e: 9401         	str	r4, [sp, #0x4]
 8001590: 9002         	str	r0, [sp, #0x8]
 8001592: 48a8         	ldr	r0, [pc, #0x2a0]        @ 0x8001834 <<pq_slipstream::handshake::Client>::accept_reply+0x2f0>
 8001594: 1818         	adds	r0, r3, r0
 8001596: 2206         	movs	r2, #0x6
 8001598: 9607         	str	r6, [sp, #0x1c]
 800159a: 4631         	mov	r1, r6
 800159c: 462b         	mov	r3, r5
 800159e: f002 ff89    	bl	0x80044b4 <<pq_slipstream::wire::Assembly>::accept> @ imm = #0x2f12
 80015a2: 07c0         	lsls	r0, r0, #0x1f
 80015a4: d002         	beq	0x80015ac <<pq_slipstream::handshake::Client>::accept_reply+0x68> @ imm = #0x4
 80015a6: 460d         	mov	r5, r1
 80015a8: 980a         	ldr	r0, [sp, #0x28]
 80015aa: e030         	b	0x800160e <<pq_slipstream::handshake::Client>::accept_reply+0xca> @ imm = #0x60
 80015ac: 07c9         	lsls	r1, r1, #0x1f
 80015ae: 2000         	movs	r0, #0x0
 80015b0: 2900         	cmp	r1, #0x0
 80015b2: d028         	beq	0x8001606 <<pq_slipstream::handshake::Client>::accept_reply+0xc2> @ imm = #0x50
 80015b4: 9a09         	ldr	r2, [sp, #0x24]
 80015b6: 7811         	ldrb	r1, [r2]
 80015b8: 2905         	cmp	r1, #0x5
 80015ba: 9d08         	ldr	r5, [sp, #0x20]
 80015bc: d001         	beq	0x80015c2 <<pq_slipstream::handshake::Client>::accept_reply+0x7e> @ imm = #0x2
 80015be: 2902         	cmp	r1, #0x2
 80015c0: d125         	bne	0x800160e <<pq_slipstream::handshake::Client>::accept_reply+0xca> @ imm = #0x4a
 80015c2: 200a         	movs	r0, #0xa
 80015c4: 7010         	strb	r0, [r2]
 80015c6: 200d         	movs	r0, #0xd
 80015c8: 0180         	lsls	r0, r0, #0x6
 80015ca: 990b         	ldr	r1, [sp, #0x2c]
 80015cc: 180e         	adds	r6, r1, r0
 80015ce: a80c         	add	r0, sp, #0x30
 80015d0: 9008         	str	r0, [sp, #0x20]
 80015d2: 4631         	mov	r1, r6
 80015d4: 4622         	mov	r2, r4
 80015d6: f005 fb75    	bl	0x8006cc4 <pq_slipstream::primitives::curve::x25519_shared> @ imm = #0x56ea
 80015da: 2520         	movs	r5, #0x20
 80015dc: 4630         	mov	r0, r6
 80015de: 4629         	mov	r1, r5
 80015e0: f7fe fe90    	bl	0x8000304 <__aeabi_memclr8> @ imm = #-0x12e0
 80015e4: 9505         	str	r5, [sp, #0x14]
 80015e6: 9527         	str	r5, [sp, #0x9c]
 80015e8: 9626         	str	r6, [sp, #0x98]
 80015ea: a826         	add	r0, sp, #0x98
 80015ec: 9808         	ldr	r0, [sp, #0x20]
 80015ee: 7800         	ldrb	r0, [r0]
 80015f0: 2801         	cmp	r0, #0x1
 80015f2: d10f         	bne	0x8001614 <<pq_slipstream::handshake::Client>::accept_reply+0xd0> @ imm = #0x1e
 80015f4: a815         	add	r0, sp, #0x54
 80015f6: 2108         	movs	r1, #0x8
 80015f8: 7041         	strb	r1, [r0, #0x1]
 80015fa: 201b         	movs	r0, #0x1b
 80015fc: 0140         	lsls	r0, r0, #0x5
 80015fe: 990b         	ldr	r1, [sp, #0x2c]
 8001600: 180d         	adds	r5, r1, r0
 8001602: 9e0a         	ldr	r6, [sp, #0x28]
 8001604: e049         	b	0x800169a <<pq_slipstream::handshake::Client>::accept_reply+0x156> @ imm = #0x92
 8001606: 4605         	mov	r5, r0
 8001608: e001         	b	0x800160e <<pq_slipstream::handshake::Client>::accept_reply+0xca> @ imm = #0x2
 800160a: 460d         	mov	r5, r1
 800160c: 4630         	mov	r0, r6
 800160e: 4629         	mov	r1, r5
 8001610: b053         	add	sp, #0x14c
 8001612: bdf0         	pop	{r4, r5, r6, r7, pc}
 8001614: ad26         	add	r5, sp, #0x98
 8001616: 1c68         	adds	r0, r5, #0x1
 8001618: a90c         	add	r1, sp, #0x30
 800161a: 1c49         	adds	r1, r1, #0x1
 800161c: 2620         	movs	r6, #0x20
 800161e: 9003         	str	r0, [sp, #0xc]
 8001620: 4632         	mov	r2, r6
 8001622: f7fe fda4    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x14b8
 8001626: 2000         	movs	r0, #0x0
 8001628: 7028         	strb	r0, [r5]
 800162a: ad49         	add	r5, sp, #0x124
 800162c: 4628         	mov	r0, r5
 800162e: 9608         	str	r6, [sp, #0x20]
 8001630: 4631         	mov	r1, r6
 8001632: f7fe fe45    	bl	0x80002c0 <__aeabi_memclr4> @ imm = #-0x1376
 8001636: 201b         	movs	r0, #0x1b
 8001638: 0140         	lsls	r0, r0, #0x5
 800163a: 990b         	ldr	r1, [sp, #0x2c]
 800163c: 1808         	adds	r0, r1, r0
 800163e: 224f         	movs	r2, #0x4f
 8001640: 0152         	lsls	r2, r2, #0x5
 8001642: 1889         	adds	r1, r1, r2
 8001644: 9004         	str	r0, [sp, #0x10]
 8001646: 462a         	mov	r2, r5
 8001648: f004 f8f4    	bl	0x8005834 <pq_slipstream::mlkem::decaps> @ imm = #0x41e8
 800164c: b2c0         	uxtb	r0, r0
 800164e: 2802         	cmp	r0, #0x2
 8001650: d10d         	bne	0x800166e <<pq_slipstream::handshake::Client>::accept_reply+0x12a> @ imm = #0x1a
 8001652: a849         	add	r0, sp, #0x124
 8001654: 9906         	ldr	r1, [sp, #0x18]
 8001656: 9100         	str	r1, [sp]
 8001658: 9903         	ldr	r1, [sp, #0xc]
 800165a: 9101         	str	r1, [sp, #0x4]
 800165c: 9002         	str	r0, [sp, #0x8]
 800165e: a815         	add	r0, sp, #0x54
 8001660: 9907         	ldr	r1, [sp, #0x1c]
 8001662: 9a0b         	ldr	r2, [sp, #0x2c]
 8001664: 4623         	mov	r3, r4
 8001666: f004 fe07    	bl	0x8006278 <pq_slipstream::handshake::secrets> @ imm = #0x4c0e
 800166a: 9e15         	ldr	r6, [sp, #0x54]
 800166c: e003         	b	0x8001676 <<pq_slipstream::handshake::Client>::accept_reply+0x132> @ imm = #0x6
 800166e: a815         	add	r0, sp, #0x54
 8001670: 2108         	movs	r1, #0x8
 8001672: 7041         	strb	r1, [r0, #0x1]
 8001674: 9e0a         	ldr	r6, [sp, #0x28]
 8001676: ac41         	add	r4, sp, #0x104
 8001678: 4620         	mov	r0, r4
 800167a: 9d08         	ldr	r5, [sp, #0x20]
 800167c: 4629         	mov	r1, r5
 800167e: f7fe fe1f    	bl	0x80002c0 <__aeabi_memclr4> @ imm = #-0x13c2
 8001682: 9552         	str	r5, [sp, #0x148]
 8001684: 9451         	str	r4, [sp, #0x144]
 8001686: a851         	add	r0, sp, #0x144
 8001688: ac49         	add	r4, sp, #0x124
 800168a: 4620         	mov	r0, r4
 800168c: 4629         	mov	r1, r5
 800168e: f7fe fe17    	bl	0x80002c0 <__aeabi_memclr4> @ imm = #-0x13d2
 8001692: 9552         	str	r5, [sp, #0x148]
 8001694: 9451         	str	r4, [sp, #0x144]
 8001696: a851         	add	r0, sp, #0x144
 8001698: 9d04         	ldr	r5, [sp, #0x10]
 800169a: 2033         	movs	r0, #0x33
 800169c: 0144         	lsls	r4, r0, #0x5
 800169e: 4628         	mov	r0, r5
 80016a0: 4621         	mov	r1, r4
 80016a2: f7fe fdeb    	bl	0x800027c <__aeabi_memclr> @ imm = #-0x142a
 80016a6: 9427         	str	r4, [sp, #0x9c]
 80016a8: 9526         	str	r5, [sp, #0x98]
 80016aa: a826         	add	r0, sp, #0x98
 80016ac: a815         	add	r0, sp, #0x54
 80016ae: 07f1         	lsls	r1, r6, #0x1f
 80016b0: d011         	beq	0x80016d6 <<pq_slipstream::handshake::Client>::accept_reply+0x192> @ imm = #0x22
 80016b2: a815         	add	r0, sp, #0x54
 80016b4: 7845         	ldrb	r5, [r0, #0x1]
 80016b6: 9c09         	ldr	r4, [sp, #0x24]
 80016b8: 7860         	ldrb	r0, [r4, #0x1]
 80016ba: 2800         	cmp	r0, #0x0
 80016bc: d008         	beq	0x80016d0 <<pq_slipstream::handshake::Client>::accept_reply+0x18c> @ imm = #0x10
 80016be: 9807         	ldr	r0, [sp, #0x1c]
 80016c0: 9e05         	ldr	r6, [sp, #0x14]
 80016c2: 4631         	mov	r1, r6
 80016c4: f7fe fdda    	bl	0x800027c <__aeabi_memclr> @ imm = #-0x144c
 80016c8: 9627         	str	r6, [sp, #0x9c]
 80016ca: 9807         	ldr	r0, [sp, #0x1c]
 80016cc: 9026         	str	r0, [sp, #0x98]
 80016ce: a826         	add	r0, sp, #0x98
 80016d0: 2000         	movs	r0, #0x0
 80016d2: 7060         	strb	r0, [r4, #0x1]
 80016d4: e768         	b	0x80015a8 <<pq_slipstream::handshake::Client>::accept_reply+0x64> @ imm = #-0x130
 80016d6: 4953         	ldr	r1, [pc, #0x14c]        @ 0x8001824 <<pq_slipstream::handshake::Client>::accept_reply+0x2e0>
 80016d8: 4a53         	ldr	r2, [pc, #0x14c]        @ 0x8001828 <<pq_slipstream::handshake::Client>::accept_reply+0x2e4>
 80016da: 9c0b         	ldr	r4, [sp, #0x2c]
 80016dc: 1861         	adds	r1, r4, r1
 80016de: 9108         	str	r1, [sp, #0x20]
 80016e0: 18a1         	adds	r1, r4, r2
 80016e2: 9106         	str	r1, [sp, #0x18]
 80016e4: 1c41         	adds	r1, r0, #0x1
 80016e6: a841         	add	r0, sp, #0x104
 80016e8: 2520         	movs	r5, #0x20
 80016ea: 462a         	mov	r2, r5
 80016ec: f7fe fd3f    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x1582
 80016f0: a915         	add	r1, sp, #0x54
 80016f2: 3121         	adds	r1, #0x21
 80016f4: a849         	add	r0, sp, #0x124
 80016f6: 462e         	mov	r6, r5
 80016f8: 462a         	mov	r2, r5
 80016fa: f7fe fd38    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x1590
 80016fe: 2067         	movs	r0, #0x67
 8001700: 0140         	lsls	r0, r0, #0x5
 8001702: 1820         	adds	r0, r4, r0
 8001704: 210f         	movs	r1, #0xf
 8001706: 43ca         	mvns	r2, r1
 8001708: 2100         	movs	r1, #0x0
 800170a: ab49         	add	r3, sp, #0x124
 800170c: 189b         	adds	r3, r3, r2
 800170e: 7c1b         	ldrb	r3, [r3, #0x10]
 8001710: 1884         	adds	r4, r0, r2
 8001712: 7c24         	ldrb	r4, [r4, #0x10]
 8001714: 405c         	eors	r4, r3
 8001716: 4321         	orrs	r1, r4
 8001718: 1c52         	adds	r2, r2, #0x1
 800171a: d3f6         	blo	0x800170a <<pq_slipstream::handshake::Client>::accept_reply+0x1c6> @ imm = #-0x14
 800171c: a826         	add	r0, sp, #0x98
 800171e: 7001         	strb	r1, [r0]
 8001720: 7805         	ldrb	r5, [r0]
 8001722: ac49         	add	r4, sp, #0x124
 8001724: 4620         	mov	r0, r4
 8001726: 4631         	mov	r1, r6
 8001728: f7fe fdca    	bl	0x80002c0 <__aeabi_memclr4> @ imm = #-0x146c
 800172c: 9627         	str	r6, [sp, #0x9c]
 800172e: 9426         	str	r4, [sp, #0x98]
 8001730: a826         	add	r0, sp, #0x98
 8001732: 2d00         	cmp	r5, #0x0
 8001734: d017         	beq	0x8001766 <<pq_slipstream::handshake::Client>::accept_reply+0x222> @ imm = #0x2e
 8001736: ac41         	add	r4, sp, #0x104
 8001738: 4620         	mov	r0, r4
 800173a: 4631         	mov	r1, r6
 800173c: f7fe fdc0    	bl	0x80002c0 <__aeabi_memclr4> @ imm = #-0x1480
 8001740: 9627         	str	r6, [sp, #0x9c]
 8001742: 9426         	str	r4, [sp, #0x98]
 8001744: a826         	add	r0, sp, #0x98
 8001746: 9d09         	ldr	r5, [sp, #0x24]
 8001748: 7868         	ldrb	r0, [r5, #0x1]
 800174a: 2800         	cmp	r0, #0x0
 800174c: d007         	beq	0x800175e <<pq_slipstream::handshake::Client>::accept_reply+0x21a> @ imm = #0xe
 800174e: 9c07         	ldr	r4, [sp, #0x1c]
 8001750: 4620         	mov	r0, r4
 8001752: 4631         	mov	r1, r6
 8001754: f7fe fd92    	bl	0x800027c <__aeabi_memclr> @ imm = #-0x14dc
 8001758: 9627         	str	r6, [sp, #0x9c]
 800175a: 9426         	str	r4, [sp, #0x98]
 800175c: a826         	add	r0, sp, #0x98
 800175e: 2000         	movs	r0, #0x0
 8001760: 7068         	strb	r0, [r5, #0x1]
 8001762: 2501         	movs	r5, #0x1
 8001764: e720         	b	0x80015a8 <<pq_slipstream::handshake::Client>::accept_reply+0x64> @ imm = #-0x1c0
 8001766: ac26         	add	r4, sp, #0x98
 8001768: aa41         	add	r2, sp, #0x104
 800176a: 9205         	str	r2, [sp, #0x14]
 800176c: 2307         	movs	r3, #0x7
 800176e: 4620         	mov	r0, r4
 8001770: 9907         	ldr	r1, [sp, #0x1c]
 8001772: f004 fd49    	bl	0x8006208 <pq_slipstream::handshake::confirm> @ imm = #0x4a92
 8001776: 4830         	ldr	r0, [pc, #0xc0]         @ 0x8001838 <<pq_slipstream::handshake::Client>::accept_reply+0x2f4>
 8001778: 9d0b         	ldr	r5, [sp, #0x2c]
 800177a: 1828         	adds	r0, r5, r0
 800177c: cc0e         	ldm	r4!, {r1, r2, r3}
 800177e: c00e         	stm	r0!, {r1, r2, r3}
 8001780: cc0e         	ldm	r4!, {r1, r2, r3}
 8001782: c00e         	stm	r0!, {r1, r2, r3}
 8001784: cc0e         	ldm	r4!, {r1, r2, r3}
 8001786: c00e         	stm	r0!, {r1, r2, r3}
 8001788: ac26         	add	r4, sp, #0x98
 800178a: 2308         	movs	r3, #0x8
 800178c: 4620         	mov	r0, r4
 800178e: 9907         	ldr	r1, [sp, #0x1c]
 8001790: 9a05         	ldr	r2, [sp, #0x14]
 8001792: 9307         	str	r3, [sp, #0x1c]
 8001794: f004 fd38    	bl	0x8006208 <pq_slipstream::handshake::confirm> @ imm = #0x4a70
 8001798: 20e5         	movs	r0, #0xe5
 800179a: 0100         	lsls	r0, r0, #0x4
 800179c: 1828         	adds	r0, r5, r0
 800179e: cc0e         	ldm	r4!, {r1, r2, r3}
 80017a0: c00e         	stm	r0!, {r1, r2, r3}
 80017a2: cc0e         	ldm	r4!, {r1, r2, r3}
 80017a4: c00e         	stm	r0!, {r1, r2, r3}
 80017a6: cc0e         	ldm	r4!, {r1, r2, r3}
 80017a8: c00e         	stm	r0!, {r1, r2, r3}
 80017aa: 462c         	mov	r4, r5
 80017ac: 9806         	ldr	r0, [sp, #0x18]
 80017ae: 7800         	ldrb	r0, [r0]
 80017b0: 211f         	movs	r1, #0x1f
 80017b2: 4001         	ands	r1, r0
 80017b4: 2340         	movs	r3, #0x40
 80017b6: 408b         	lsls	r3, r1
 80017b8: a826         	add	r0, sp, #0x98
 80017ba: 9905         	ldr	r1, [sp, #0x14]
 80017bc: 9a0a         	ldr	r2, [sp, #0x28]
 80017be: f003 fa05    	bl	0x8004bcc <<pq_slipstream::traffic::Channel>::new> @ imm = #0x340a
 80017c2: 20cf         	movs	r0, #0xcf
 80017c4: 0100         	lsls	r0, r0, #0x4
 80017c6: 182d         	adds	r5, r5, r0
 80017c8: 9808         	ldr	r0, [sp, #0x20]
 80017ca: 7800         	ldrb	r0, [r0]
 80017cc: 2802         	cmp	r0, #0x2
 80017ce: d010         	beq	0x80017f2 <<pq_slipstream::handshake::Client>::accept_reply+0x2ae> @ imm = #0x20
 80017d0: 4628         	mov	r0, r5
 80017d2: 4631         	mov	r1, r6
 80017d4: f7fe fd96    	bl	0x8000304 <__aeabi_memclr8> @ imm = #-0x14d4
 80017d8: 9652         	str	r6, [sp, #0x148]
 80017da: 9551         	str	r5, [sp, #0x144]
 80017dc: a851         	add	r0, sp, #0x144
 80017de: 20d1         	movs	r0, #0xd1
 80017e0: 0100         	lsls	r0, r0, #0x4
 80017e2: 1824         	adds	r4, r4, r0
 80017e4: 4620         	mov	r0, r4
 80017e6: 4631         	mov	r1, r6
 80017e8: f7fe fd8c    	bl	0x8000304 <__aeabi_memclr8> @ imm = #-0x14e8
 80017ec: 9652         	str	r6, [sp, #0x148]
 80017ee: 9451         	str	r4, [sp, #0x144]
 80017f0: a851         	add	r0, sp, #0x144
 80017f2: a926         	add	r1, sp, #0x98
 80017f4: 2268         	movs	r2, #0x68
 80017f6: 4628         	mov	r0, r5
 80017f8: f7fe fd13    	bl	0x8000222 <__aeabi_memcpy8> @ imm = #-0x15da
 80017fc: ac41         	add	r4, sp, #0x104
 80017fe: 4620         	mov	r0, r4
 8001800: 4631         	mov	r1, r6
 8001802: f7fe fd5d    	bl	0x80002c0 <__aeabi_memclr4> @ imm = #-0x1546
 8001806: 9627         	str	r6, [sp, #0x9c]
 8001808: 9426         	str	r4, [sp, #0x98]
 800180a: a826         	add	r0, sp, #0x98
 800180c: 9809         	ldr	r0, [sp, #0x24]
 800180e: 9907         	ldr	r1, [sp, #0x1c]
 8001810: 7001         	strb	r1, [r0]
 8001812: 2000         	movs	r0, #0x0
 8001814: 2501         	movs	r5, #0x1
 8001816: e6fa         	b	0x800160e <<pq_slipstream::handshake::Client>::accept_reply+0xca> @ imm = #-0x20c
 8001818: 4805         	ldr	r0, [pc, #0x14]         @ 0x8001830 <<pq_slipstream::handshake::Client>::accept_reply+0x2ec>
 800181a: f005 ffe7    	bl	0x80077ec <core::option::unwrap_failed> @ imm = #0x5fce
 800181e: 46c0         	mov	r8, r8
 8001820: 85 0e 00 00  	.word	0x00000e85
 8001824: 54 0d 00 00  	.word	0x00000d54
 8001828: 84 0e 00 00  	.word	0x00000e84
 800182c: 87 0e 00 00  	.word	0x00000e87
 8001830: 90 83 00 08  	.word	0x08008390
 8001834: 58 0d 00 00  	.word	0x00000d58
 8001838: 2c 0e 00 00  	.word	0x00000e2c

0800183c <<pq_slipstream::handshake::Client>::open_bounded>:
 800183c: b5f0         	push	{r4, r5, r6, r7, lr}
 800183e: af03         	add	r7, sp, #0xc
 8001840: b099         	sub	sp, #0x64
 8001842: 461d         	mov	r5, r3
 8001844: 460e         	mov	r6, r1
 8001846: 4b2c         	ldr	r3, [pc, #0xb0]         @ 0x80018f8 <<pq_slipstream::handshake::Client>::open_bounded+0xbc>
 8001848: 5cc9         	ldrb	r1, [r1, r3]
 800184a: 2900         	cmp	r1, #0x0
 800184c: d104         	bne	0x8001858 <<pq_slipstream::handshake::Client>::open_bounded+0x1c> @ imm = #0x8
 800184e: 4929         	ldr	r1, [pc, #0xa4]         @ 0x80018f4 <<pq_slipstream::handshake::Client>::open_bounded+0xb8>
 8001850: 1871         	adds	r1, r6, r1
 8001852: 7809         	ldrb	r1, [r1]
 8001854: 2900         	cmp	r1, #0x0
 8001856: d005         	beq	0x8001864 <<pq_slipstream::handshake::Client>::open_bounded+0x28> @ imm = #0xa
 8001858: 2101         	movs	r1, #0x1
 800185a: 7001         	strb	r1, [r0]
 800185c: 2104         	movs	r1, #0x4
 800185e: 7041         	strb	r1, [r0, #0x1]
 8001860: b019         	add	sp, #0x64
 8001862: bdf0         	pop	{r4, r5, r6, r7, pc}
 8001864: 9208         	str	r2, [sp, #0x20]
 8001866: 9005         	str	r0, [sp, #0x14]
 8001868: 18f1         	adds	r1, r6, r3
 800186a: 68bc         	ldr	r4, [r7, #0x8]
 800186c: 4823         	ldr	r0, [pc, #0x8c]         @ 0x80018fc <<pq_slipstream::handshake::Client>::open_bounded+0xc0>
 800186e: 1830         	adds	r0, r6, r0
 8001870: 9104         	str	r1, [sp, #0x10]
 8001872: 788b         	ldrb	r3, [r1, #0x2]
 8001874: 4629         	mov	r1, r5
 8001876: 4622         	mov	r2, r4
 8001878: f001 ff86    	bl	0x8003788 <<pq_slipstream::wire::Admission>::validate_retry> @ imm = #0x1f0c
 800187c: 43c0         	mvns	r0, r0
 800187e: 0600         	lsls	r0, r0, #0x18
 8001880: d005         	beq	0x800188e <<pq_slipstream::handshake::Client>::open_bounded+0x52> @ imm = #0xa
 8001882: 2001         	movs	r0, #0x1
 8001884: 9905         	ldr	r1, [sp, #0x14]
 8001886: 7008         	strb	r0, [r1]
 8001888: 2000         	movs	r0, #0x0
 800188a: 7048         	strb	r0, [r1, #0x1]
 800188c: e7e8         	b	0x8001860 <<pq_slipstream::handshake::Client>::open_bounded+0x24> @ imm = #-0x30
 800188e: 9406         	str	r4, [sp, #0x18]
 8001890: 9507         	str	r5, [sp, #0x1c]
 8001892: 2001         	movs	r0, #0x1
 8001894: 9003         	str	r0, [sp, #0xc]
 8001896: 9904         	ldr	r1, [sp, #0x10]
 8001898: 7008         	strb	r0, [r1]
 800189a: a809         	add	r0, sp, #0x24
 800189c: 1c40         	adds	r0, r0, #0x1
 800189e: 9004         	str	r0, [sp, #0x10]
 80018a0: 2400         	movs	r4, #0x0
 80018a2: 9806         	ldr	r0, [sp, #0x18]
 80018a4: 9000         	str	r0, [sp]
 80018a6: 9401         	str	r4, [sp, #0x4]
 80018a8: ad09         	add	r5, sp, #0x24
 80018aa: 4628         	mov	r0, r5
 80018ac: 4631         	mov	r1, r6
 80018ae: 9a08         	ldr	r2, [sp, #0x20]
 80018b0: 9b07         	ldr	r3, [sp, #0x1c]
 80018b2: f000 f8af    	bl	0x8001a14 <<pq_slipstream::handshake::Client>::open> @ imm = #0x15e
 80018b6: 7828         	ldrb	r0, [r5]
 80018b8: 07c0         	lsls	r0, r0, #0x1f
 80018ba: d00b         	beq	0x80018d4 <<pq_slipstream::handshake::Client>::open_bounded+0x98> @ imm = #0x16
 80018bc: a809         	add	r0, sp, #0x24
 80018be: 7840         	ldrb	r0, [r0, #0x1]
 80018c0: 2802         	cmp	r0, #0x2
 80018c2: d111         	bne	0x80018e8 <<pq_slipstream::handshake::Client>::open_bounded+0xac> @ imm = #0x22
 80018c4: 1c64         	adds	r4, r4, #0x1
 80018c6: 2c40         	cmp	r4, #0x40
 80018c8: d1eb         	bne	0x80018a2 <<pq_slipstream::handshake::Client>::open_bounded+0x66> @ imm = #-0x2a
 80018ca: 2001         	movs	r0, #0x1
 80018cc: 9905         	ldr	r1, [sp, #0x14]
 80018ce: 7008         	strb	r0, [r1]
 80018d0: 2002         	movs	r0, #0x2
 80018d2: e7da         	b	0x800188a <<pq_slipstream::handshake::Client>::open_bounded+0x4e> @ imm = #-0x4c
 80018d4: 9d05         	ldr	r5, [sp, #0x14]
 80018d6: 1c68         	adds	r0, r5, #0x1
 80018d8: 223d         	movs	r2, #0x3d
 80018da: 9904         	ldr	r1, [sp, #0x10]
 80018dc: f7fe fc47    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x1772
 80018e0: 1c60         	adds	r0, r4, #0x1
 80018e2: 2100         	movs	r1, #0x0
 80018e4: 223e         	movs	r2, #0x3e
 80018e6: e002         	b	0x80018ee <<pq_slipstream::handshake::Client>::open_bounded+0xb2> @ imm = #0x4
 80018e8: 9a03         	ldr	r2, [sp, #0xc]
 80018ea: 4611         	mov	r1, r2
 80018ec: 9d05         	ldr	r5, [sp, #0x14]
 80018ee: 54a8         	strb	r0, [r5, r2]
 80018f0: 7029         	strb	r1, [r5]
 80018f2: e7b5         	b	0x8001860 <<pq_slipstream::handshake::Client>::open_bounded+0x24> @ imm = #-0x96
 80018f4: 85 0e 00 00  	.word	0x00000e85
 80018f8: d8 0e 00 00  	.word	0x00000ed8
 80018fc: 74 0e 00 00  	.word	0x00000e74

08001900 <<pq_slipstream::handshake::Client>::accept_turn_ack>:
 8001900: b5f0         	push	{r4, r5, r6, r7, lr}
 8001902: af03         	add	r7, sp, #0xc
 8001904: b085         	sub	sp, #0x14
 8001906: 4605         	mov	r5, r0
 8001908: 4818         	ldr	r0, [pc, #0x60]         @ 0x800196c <<pq_slipstream::handshake::Client>::accept_turn_ack+0x6c>
 800190a: 5c2c         	ldrb	r4, [r5, r0]
 800190c: 2004         	movs	r0, #0x4
 800190e: 2c01         	cmp	r4, #0x1
 8001910: d128         	bne	0x8001964 <<pq_slipstream::handshake::Client>::accept_turn_ack+0x64> @ imm = #0x50
 8001912: 4c15         	ldr	r4, [pc, #0x54]         @ 0x8001968 <<pq_slipstream::handshake::Client>::accept_turn_ack+0x68>
 8001914: 192c         	adds	r4, r5, r4
 8001916: 7823         	ldrb	r3, [r4]
 8001918: 2b09         	cmp	r3, #0x9
 800191a: d823         	bhi	0x8001964 <<pq_slipstream::handshake::Client>::accept_turn_ack+0x64> @ imm = #0x46
 800191c: 9102         	str	r1, [sp, #0x8]
 800191e: 2601         	movs	r6, #0x1
 8001920: 9301         	str	r3, [sp, #0x4]
 8001922: 409e         	lsls	r6, r3
 8001924: 2333         	movs	r3, #0x33
 8001926: 011b         	lsls	r3, r3, #0x4
 8001928: 421e         	tst	r6, r3
 800192a: d01b         	beq	0x8001964 <<pq_slipstream::handshake::Client>::accept_turn_ack+0x64> @ imm = #0x36
 800192c: 7863         	ldrb	r3, [r4, #0x1]
 800192e: 2b00         	cmp	r3, #0x0
 8001930: d018         	beq	0x8001964 <<pq_slipstream::handshake::Client>::accept_turn_ack+0x64> @ imm = #0x30
 8001932: 9200         	str	r2, [sp]
 8001934: 480e         	ldr	r0, [pc, #0x38]         @ 0x8001970 <<pq_slipstream::handshake::Client>::accept_turn_ack+0x70>
 8001936: 1829         	adds	r1, r5, r0
 8001938: a803         	add	r0, sp, #0xc
 800193a: 2210         	movs	r2, #0x10
 800193c: 9b02         	ldr	r3, [sp, #0x8]
 800193e: f001 ff63    	bl	0x8003808 <<pq_slipstream::wire::Admission>::check> @ imm = #0x1ec6
 8001942: 9803         	ldr	r0, [sp, #0xc]
 8001944: 2800         	cmp	r0, #0x0
 8001946: d004         	beq	0x8001952 <<pq_slipstream::handshake::Client>::accept_turn_ack+0x52> @ imm = #0x8
 8001948: 9804         	ldr	r0, [sp, #0x10]
 800194a: 2800         	cmp	r0, #0x0
 800194c: d004         	beq	0x8001958 <<pq_slipstream::handshake::Client>::accept_turn_ack+0x58> @ imm = #0x8
 800194e: 2000         	movs	r0, #0x0
 8001950: e008         	b	0x8001964 <<pq_slipstream::handshake::Client>::accept_turn_ack+0x64> @ imm = #0x10
 8001952: a803         	add	r0, sp, #0xc
 8001954: 7900         	ldrb	r0, [r0, #0x4]
 8001956: e005         	b	0x8001964 <<pq_slipstream::handshake::Client>::accept_turn_ack+0x64> @ imm = #0xa
 8001958: 20ff         	movs	r0, #0xff
 800195a: 9901         	ldr	r1, [sp, #0x4]
 800195c: 2904         	cmp	r1, #0x4
 800195e: d101         	bne	0x8001964 <<pq_slipstream::handshake::Client>::accept_turn_ack+0x64> @ imm = #0x2
 8001960: 2105         	movs	r1, #0x5
 8001962: 7021         	strb	r1, [r4]
 8001964: b005         	add	sp, #0x14
 8001966: bdf0         	pop	{r4, r5, r6, r7, pc}
 8001968: 85 0e 00 00  	.word	0x00000e85
 800196c: d9 0e 00 00  	.word	0x00000ed9
 8001970: 87 0e 00 00  	.word	0x00000e87

08001974 <<pq_slipstream::handshake::Client>::new>:
 8001974: b5f0         	push	{r4, r5, r6, r7, lr}
 8001976: af03         	add	r7, sp, #0xc
 8001978: b081         	sub	sp, #0x4
 800197a: 9100         	str	r1, [sp]
 800197c: 4604         	mov	r4, r0
 800197e: 200d         	movs	r0, #0xd
 8001980: 0186         	lsls	r6, r0, #0x6
 8001982: 19a0         	adds	r0, r4, r6
 8001984: 2120         	movs	r1, #0x20
 8001986: f7fe fcbd    	bl	0x8000304 <__aeabi_memclr8> @ imm = #-0x1686
 800198a: 201b         	movs	r0, #0x1b
 800198c: 0140         	lsls	r0, r0, #0x5
 800198e: 1820         	adds	r0, r4, r0
 8001990: 2533         	movs	r5, #0x33
 8001992: 0169         	lsls	r1, r5, #0x5
 8001994: f7fe fcb6    	bl	0x8000304 <__aeabi_memclr8> @ imm = #-0x1694
 8001998: 4620         	mov	r0, r4
 800199a: 4631         	mov	r1, r6
 800199c: f7fe fcb2    	bl	0x8000304 <__aeabi_memclr8> @ imm = #-0x169c
 80019a0: 2027         	movs	r0, #0x27
 80019a2: 0180         	lsls	r0, r0, #0x6
 80019a4: 1820         	adds	r0, r4, r0
 80019a6: 0129         	lsls	r1, r5, #0x4
 80019a8: f7fe fcac    	bl	0x8000304 <__aeabi_memclr8> @ imm = #-0x16a8
 80019ac: 20e5         	movs	r0, #0xe5
 80019ae: 0100         	lsls	r0, r0, #0x4
 80019b0: 1820         	adds	r0, r4, r0
 80019b2: 2624         	movs	r6, #0x24
 80019b4: 4631         	mov	r1, r6
 80019b6: f7fe fca5    	bl	0x8000304 <__aeabi_memclr8> @ imm = #-0x16b6
 80019ba: 4810         	ldr	r0, [pc, #0x40]         @ 0x80019fc <<pq_slipstream::handshake::Client>::new+0x88>
 80019bc: 1820         	adds	r0, r4, r0
 80019be: 2211         	movs	r2, #0x11
 80019c0: 9900         	ldr	r1, [sp]
 80019c2: f7fe fbd4    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x1858
 80019c6: 2001         	movs	r0, #0x1
 80019c8: 0200         	lsls	r0, r0, #0x8
 80019ca: 490d         	ldr	r1, [pc, #0x34]         @ 0x8001a00 <<pq_slipstream::handshake::Client>::new+0x8c>
 80019cc: 5260         	strh	r0, [r4, r1]
 80019ce: 480d         	ldr	r0, [pc, #0x34]         @ 0x8001a04 <<pq_slipstream::handshake::Client>::new+0x90>
 80019d0: 2200         	movs	r2, #0x0
 80019d2: 5422         	strb	r2, [r4, r0]
 80019d4: 1861         	adds	r1, r4, r1
 80019d6: 708a         	strb	r2, [r1, #0x2]
 80019d8: 1820         	adds	r0, r4, r0
 80019da: 7042         	strb	r2, [r0, #0x1]
 80019dc: 480a         	ldr	r0, [pc, #0x28]         @ 0x8001a08 <<pq_slipstream::handshake::Client>::new+0x94>
 80019de: 1820         	adds	r0, r4, r0
 80019e0: 21d2         	movs	r1, #0xd2
 80019e2: f7fe fc8f    	bl	0x8000304 <__aeabi_memclr8> @ imm = #-0x16e2
 80019e6: 4809         	ldr	r0, [pc, #0x24]         @ 0x8001a0c <<pq_slipstream::handshake::Client>::new+0x98>
 80019e8: 1820         	adds	r0, r4, r0
 80019ea: 4631         	mov	r1, r6
 80019ec: f7fe fc68    	bl	0x80002c0 <__aeabi_memclr4> @ imm = #-0x1730
 80019f0: 4807         	ldr	r0, [pc, #0x1c]         @ 0x8001a10 <<pq_slipstream::handshake::Client>::new+0x9c>
 80019f2: 2102         	movs	r1, #0x2
 80019f4: 5421         	strb	r1, [r4, r0]
 80019f6: b001         	add	sp, #0x4
 80019f8: bdf0         	pop	{r4, r5, r6, r7, pc}
 80019fa: 46c0         	mov	r8, r8
 80019fc: 74 0e 00 00  	.word	0x00000e74
 8001a00: d8 0e 00 00  	.word	0x00000ed8
 8001a04: 85 0e 00 00  	.word	0x00000e85
 8001a08: 58 0d 00 00  	.word	0x00000d58
 8001a0c: 2c 0e 00 00  	.word	0x00000e2c
 8001a10: 54 0d 00 00  	.word	0x00000d54

08001a14 <<pq_slipstream::handshake::Client>::open>:
 8001a14: b5f0         	push	{r4, r5, r6, r7, lr}
 8001a16: af03         	add	r7, sp, #0xc
 8001a18: b0dd         	sub	sp, #0x174
 8001a1a: 460d         	mov	r5, r1
 8001a1c: 4939         	ldr	r1, [pc, #0xe4]         @ 0x8001b04 <<pq_slipstream::handshake::Client>::open+0xf0>
 8001a1e: 5c69         	ldrb	r1, [r5, r1]
 8001a20: 2902         	cmp	r1, #0x2
 8001a22: d216         	bhs	0x8001a52 <<pq_slipstream::handshake::Client>::open+0x3e> @ imm = #0x2c
 8001a24: 461e         	mov	r6, r3
 8001a26: 9204         	str	r2, [sp, #0x10]
 8001a28: 9005         	str	r0, [sp, #0x14]
 8001a2a: 4837         	ldr	r0, [pc, #0xdc]         @ 0x8001b08 <<pq_slipstream::handshake::Client>::open+0xf4>
 8001a2c: 182a         	adds	r2, r5, r0
 8001a2e: 68bc         	ldr	r4, [r7, #0x8]
 8001a30: 4936         	ldr	r1, [pc, #0xd8]         @ 0x8001b0c <<pq_slipstream::handshake::Client>::open+0xf8>
 8001a32: 1868         	adds	r0, r5, r1
 8001a34: 7813         	ldrb	r3, [r2]
 8001a36: 9003         	str	r0, [sp, #0xc]
 8001a38: 4631         	mov	r1, r6
 8001a3a: 4622         	mov	r2, r4
 8001a3c: f001 fea4    	bl	0x8003788 <<pq_slipstream::wire::Admission>::validate_retry> @ imm = #0x1d48
 8001a40: 43c0         	mvns	r0, r0
 8001a42: 0600         	lsls	r0, r0, #0x18
 8001a44: d00b         	beq	0x8001a5e <<pq_slipstream::handshake::Client>::open+0x4a> @ imm = #0x16
 8001a46: 2001         	movs	r0, #0x1
 8001a48: 9905         	ldr	r1, [sp, #0x14]
 8001a4a: 7008         	strb	r0, [r1]
 8001a4c: 2000         	movs	r0, #0x0
 8001a4e: 7048         	strb	r0, [r1, #0x1]
 8001a50: e003         	b	0x8001a5a <<pq_slipstream::handshake::Client>::open+0x46> @ imm = #0x6
 8001a52: 2101         	movs	r1, #0x1
 8001a54: 7001         	strb	r1, [r0]
 8001a56: 2104         	movs	r1, #0x4
 8001a58: 7041         	strb	r1, [r0, #0x1]
 8001a5a: b05d         	add	sp, #0x174
 8001a5c: bdf0         	pop	{r4, r5, r6, r7, pc}
 8001a5e: 68f8         	ldr	r0, [r7, #0xc]
 8001a60: 9400         	str	r4, [sp]
 8001a62: 9001         	str	r0, [sp, #0x4]
 8001a64: ac2a         	add	r4, sp, #0xa8
 8001a66: 4620         	mov	r0, r4
 8001a68: 9903         	ldr	r1, [sp, #0xc]
 8001a6a: 9a04         	ldr	r2, [sp, #0x10]
 8001a6c: 4633         	mov	r3, r6
 8001a6e: f002 f8ab    	bl	0x8003bc8 <<pq_slipstream::wire::Admission>::make_open> @ imm = #0x2156
 8001a72: 7862         	ldrb	r2, [r4, #0x1]
 8001a74: 7820         	ldrb	r0, [r4]
 8001a76: 2801         	cmp	r0, #0x1
 8001a78: d104         	bne	0x8001a84 <<pq_slipstream::handshake::Client>::open+0x70> @ imm = #0x8
 8001a7a: 2001         	movs	r0, #0x1
 8001a7c: 9905         	ldr	r1, [sp, #0x14]
 8001a7e: 7008         	strb	r0, [r1]
 8001a80: 704a         	strb	r2, [r1, #0x1]
 8001a82: e7ea         	b	0x8001a5a <<pq_slipstream::handshake::Client>::open+0x46> @ imm = #-0x2c
 8001a84: 9203         	str	r2, [sp, #0xc]
 8001a86: 481f         	ldr	r0, [pc, #0x7c]         @ 0x8001b04 <<pq_slipstream::handshake::Client>::open+0xf0>
 8001a88: 1828         	adds	r0, r5, r0
 8001a8a: 9004         	str	r0, [sp, #0x10]
 8001a8c: a82a         	add	r0, sp, #0xa8
 8001a8e: 1c81         	adds	r1, r0, #0x2
 8001a90: ac06         	add	r4, sp, #0x18
 8001a92: 9402         	str	r4, [sp, #0x8]
 8001a94: 228d         	movs	r2, #0x8d
 8001a96: 4620         	mov	r0, r4
 8001a98: f7fe fb69    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x192e
 8001a9c: a84e         	add	r0, sp, #0x138
 8001a9e: 4621         	mov	r1, r4
 8001aa0: c91c         	ldm	r1!, {r2, r3, r4}
 8001aa2: c01c         	stm	r0!, {r2, r3, r4}
 8001aa4: c95c         	ldm	r1!, {r2, r3, r4, r6}
 8001aa6: c05c         	stm	r0!, {r2, r3, r4, r6}
 8001aa8: c95c         	ldm	r1!, {r2, r3, r4, r6}
 8001aaa: c05c         	stm	r0!, {r2, r3, r4, r6}
 8001aac: c95c         	ldm	r1!, {r2, r3, r4, r6}
 8001aae: c05c         	stm	r0!, {r2, r3, r4, r6}
 8001ab0: 9902         	ldr	r1, [sp, #0x8]
 8001ab2: 313c         	adds	r1, #0x3c
 8001ab4: a82a         	add	r0, sp, #0xa8
 8001ab6: 2251         	movs	r2, #0x51
 8001ab8: f7fe fb86    	bl	0x80001c8 <__aeabi_memcpy4> @ imm = #-0x18f4
 8001abc: 9804         	ldr	r0, [sp, #0x10]
 8001abe: 7840         	ldrb	r0, [r0, #0x1]
 8001ac0: 2800         	cmp	r0, #0x0
 8001ac2: d009         	beq	0x8001ad8 <<pq_slipstream::handshake::Client>::open+0xc4> @ imm = #0x12
 8001ac4: 4812         	ldr	r0, [pc, #0x48]         @ 0x8001b10 <<pq_slipstream::handshake::Client>::open+0xfc>
 8001ac6: 182c         	adds	r4, r5, r0
 8001ac8: 2620         	movs	r6, #0x20
 8001aca: 4620         	mov	r0, r4
 8001acc: 4631         	mov	r1, r6
 8001ace: f7fe fbd5    	bl	0x800027c <__aeabi_memclr> @ imm = #-0x1856
 8001ad2: 9607         	str	r6, [sp, #0x1c]
 8001ad4: 9406         	str	r4, [sp, #0x18]
 8001ad6: a806         	add	r0, sp, #0x18
 8001ad8: 2401         	movs	r4, #0x1
 8001ada: 9e04         	ldr	r6, [sp, #0x10]
 8001adc: 7074         	strb	r4, [r6, #0x1]
 8001ade: 480c         	ldr	r0, [pc, #0x30]         @ 0x8001b10 <<pq_slipstream::handshake::Client>::open+0xfc>
 8001ae0: 1828         	adds	r0, r5, r0
 8001ae2: a92a         	add	r1, sp, #0xa8
 8001ae4: 2251         	movs	r2, #0x51
 8001ae6: f7fe fb42    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x197c
 8001aea: 9d05         	ldr	r5, [sp, #0x14]
 8001aec: 9803         	ldr	r0, [sp, #0xc]
 8001aee: 7068         	strb	r0, [r5, #0x1]
 8001af0: 7034         	strb	r4, [r6]
 8001af2: 1ca8         	adds	r0, r5, #0x2
 8001af4: a94e         	add	r1, sp, #0x138
 8001af6: 223c         	movs	r2, #0x3c
 8001af8: f7fe fb39    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x198e
 8001afc: 2000         	movs	r0, #0x0
 8001afe: 7028         	strb	r0, [r5]
 8001b00: e7ab         	b	0x8001a5a <<pq_slipstream::handshake::Client>::open+0x46> @ imm = #-0xaa
 8001b02: 46c0         	mov	r8, r8
 8001b04: 85 0e 00 00  	.word	0x00000e85
 8001b08: da 0e 00 00  	.word	0x00000eda
 8001b0c: 74 0e 00 00  	.word	0x00000e74
 8001b10: 87 0e 00 00  	.word	0x00000e87

08001b14 <<pq_slipstream::handshake::Client>::turn>:
 8001b14: b5f0         	push	{r4, r5, r6, r7, lr}
 8001b16: af03         	add	r7, sp, #0xc
 8001b18: b089         	sub	sp, #0x24
 8001b1a: 9306         	str	r3, [sp, #0x18]
 8001b1c: 9205         	str	r2, [sp, #0x14]
 8001b1e: 4606         	mov	r6, r0
 8001b20: 4a2d         	ldr	r2, [pc, #0xb4]         @ 0x8001bd8 <<pq_slipstream::handshake::Client>::turn+0xc4>
 8001b22: 5c8d         	ldrb	r5, [r1, r2]
 8001b24: 2d09         	cmp	r5, #0x9
 8001b26: d82a         	bhi	0x8001b7e <<pq_slipstream::handshake::Client>::turn+0x6a> @ imm = #0x54
 8001b28: 2401         	movs	r4, #0x1
 8001b2a: 4633         	mov	r3, r6
 8001b2c: 4626         	mov	r6, r4
 8001b2e: 40ae         	lsls	r6, r5
 8001b30: 2067         	movs	r0, #0x67
 8001b32: 00c0         	lsls	r0, r0, #0x3
 8001b34: 4206         	tst	r6, r0
 8001b36: 461e         	mov	r6, r3
 8001b38: d021         	beq	0x8001b7e <<pq_slipstream::handshake::Client>::turn+0x6a> @ imm = #0x42
 8001b3a: 4828         	ldr	r0, [pc, #0xa0]         @ 0x8001bdc <<pq_slipstream::handshake::Client>::turn+0xc8>
 8001b3c: 1808         	adds	r0, r1, r0
 8001b3e: 7800         	ldrb	r0, [r0]
 8001b40: 2800         	cmp	r0, #0x0
 8001b42: d01c         	beq	0x8001b7e <<pq_slipstream::handshake::Client>::turn+0x6a> @ imm = #0x38
 8001b44: 188a         	adds	r2, r1, r2
 8001b46: 7850         	ldrb	r0, [r2, #0x1]
 8001b48: 2800         	cmp	r0, #0x0
 8001b4a: d01c         	beq	0x8001b86 <<pq_slipstream::handshake::Client>::turn+0x72> @ imm = #0x38
 8001b4c: 9203         	str	r2, [sp, #0xc]
 8001b4e: 200d         	movs	r0, #0xd
 8001b50: 9004         	str	r0, [sp, #0x10]
 8001b52: 0180         	lsls	r0, r0, #0x6
 8001b54: 9a05         	ldr	r2, [sp, #0x14]
 8001b56: 9200         	str	r2, [sp]
 8001b58: 9a06         	ldr	r2, [sp, #0x18]
 8001b5a: 9201         	str	r2, [sp, #0x4]
 8001b5c: 9002         	str	r0, [sp, #0x8]
 8001b5e: 4820         	ldr	r0, [pc, #0x80]         @ 0x8001be0 <<pq_slipstream::handshake::Client>::turn+0xcc>
 8001b60: 1809         	adds	r1, r1, r0
 8001b62: a807         	add	r0, sp, #0x1c
 8001b64: 9006         	str	r0, [sp, #0x18]
 8001b66: 2311         	movs	r3, #0x11
 8001b68: 9105         	str	r1, [sp, #0x14]
 8001b6a: 9a04         	ldr	r2, [sp, #0x10]
 8001b6c: f004 fab6    	bl	0x80060dc <pq_slipstream::handshake::check_rank> @ imm = #0x456c
 8001b70: 9806         	ldr	r0, [sp, #0x18]
 8001b72: 7800         	ldrb	r0, [r0]
 8001b74: 2801         	cmp	r0, #0x1
 8001b76: d009         	beq	0x8001b8c <<pq_slipstream::handshake::Client>::turn+0x78> @ imm = #0x12
 8001b78: 9808         	ldr	r0, [sp, #0x20]
 8001b7a: 2800         	cmp	r0, #0x0
 8001b7c: d00c         	beq	0x8001b98 <<pq_slipstream::handshake::Client>::turn+0x84> @ imm = #0x18
 8001b7e: 2004         	movs	r0, #0x4
 8001b80: 7070         	strb	r0, [r6, #0x1]
 8001b82: 2401         	movs	r4, #0x1
 8001b84: e005         	b	0x8001b92 <<pq_slipstream::handshake::Client>::turn+0x7e> @ imm = #0xa
 8001b86: a807         	add	r0, sp, #0x1c
 8001b88: 2104         	movs	r1, #0x4
 8001b8a: 7041         	strb	r1, [r0, #0x1]
 8001b8c: a807         	add	r0, sp, #0x1c
 8001b8e: 7840         	ldrb	r0, [r0, #0x1]
 8001b90: 7070         	strb	r0, [r6, #0x1]
 8001b92: 7034         	strb	r4, [r6]
 8001b94: b009         	add	sp, #0x24
 8001b96: bdf0         	pop	{r4, r5, r6, r7, pc}
 8001b98: 68f8         	ldr	r0, [r7, #0xc]
 8001b9a: 68b9         	ldr	r1, [r7, #0x8]
 8001b9c: 2400         	movs	r4, #0x0
 8001b9e: 9400         	str	r4, [sp]
 8001ba0: 9101         	str	r1, [sp, #0x4]
 8001ba2: 9002         	str	r0, [sp, #0x8]
 8001ba4: a807         	add	r0, sp, #0x1c
 8001ba6: 9006         	str	r0, [sp, #0x18]
 8001ba8: 220f         	movs	r2, #0xf
 8001baa: 2301         	movs	r3, #0x1
 8001bac: 9905         	ldr	r1, [sp, #0x14]
 8001bae: 9305         	str	r3, [sp, #0x14]
 8001bb0: f001 fec4    	bl	0x800393c <<pq_slipstream::wire::Admission>::control> @ imm = #0x1d88
 8001bb4: 9806         	ldr	r0, [sp, #0x18]
 8001bb6: 7800         	ldrb	r0, [r0]
 8001bb8: 2801         	cmp	r0, #0x1
 8001bba: d104         	bne	0x8001bc6 <<pq_slipstream::handshake::Client>::turn+0xb2> @ imm = #0x8
 8001bbc: a807         	add	r0, sp, #0x1c
 8001bbe: 7840         	ldrb	r0, [r0, #0x1]
 8001bc0: 7070         	strb	r0, [r6, #0x1]
 8001bc2: 9c05         	ldr	r4, [sp, #0x14]
 8001bc4: e7e5         	b	0x8001b92 <<pq_slipstream::handshake::Client>::turn+0x7e> @ imm = #-0x36
 8001bc6: 9808         	ldr	r0, [sp, #0x20]
 8001bc8: 2d03         	cmp	r5, #0x3
 8001bca: d102         	bne	0x8001bd2 <<pq_slipstream::handshake::Client>::turn+0xbe> @ imm = #0x4
 8001bcc: 2104         	movs	r1, #0x4
 8001bce: 9a03         	ldr	r2, [sp, #0xc]
 8001bd0: 7011         	strb	r1, [r2]
 8001bd2: 6070         	str	r0, [r6, #0x4]
 8001bd4: e7dd         	b	0x8001b92 <<pq_slipstream::handshake::Client>::turn+0x7e> @ imm = #-0x46
 8001bd6: 46c0         	mov	r8, r8
 8001bd8: 85 0e 00 00  	.word	0x00000e85
 8001bdc: d9 0e 00 00  	.word	0x00000ed9
 8001be0: 87 0e 00 00  	.word	0x00000e87

08001be4 <<pq_slipstream::handshake::Client>::hello>:
 8001be4: b5f0         	push	{r4, r5, r6, r7, lr}
 8001be6: af03         	add	r7, sp, #0xc
 8001be8: b081         	sub	sp, #0x4
 8001bea: 460d         	mov	r5, r1
 8001bec: 4604         	mov	r4, r0
 8001bee: 3014         	adds	r0, #0x14
 8001bf0: 212c         	movs	r1, #0x2c
 8001bf2: f7fe fb43    	bl	0x800027c <__aeabi_memclr> @ imm = #-0x197a
 8001bf6: 4807         	ldr	r0, [pc, #0x1c]         @ 0x8001c14 <<pq_slipstream::handshake::Client>::hello+0x30>
 8001bf8: 5c2e         	ldrb	r6, [r5, r0]
 8001bfa: 4807         	ldr	r0, [pc, #0x1c]         @ 0x8001c18 <<pq_slipstream::handshake::Client>::hello+0x34>
 8001bfc: 1829         	adds	r1, r5, r0
 8001bfe: 1d20         	adds	r0, r4, #0x4
 8001c00: 2210         	movs	r2, #0x10
 8001c02: f7fe fab4    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x1a98
 8001c06: 70e6         	strb	r6, [r4, #0x3]
 8001c08: 2001         	movs	r0, #0x1
 8001c0a: 70a0         	strb	r0, [r4, #0x2]
 8001c0c: 7060         	strb	r0, [r4, #0x1]
 8001c0e: 7020         	strb	r0, [r4]
 8001c10: b001         	add	sp, #0x4
 8001c12: bdf0         	pop	{r4, r5, r6, r7, pc}
 8001c14: 84 0e 00 00  	.word	0x00000e84
 8001c18: 74 0e 00 00  	.word	0x00000e74

08001c1c <<pq_slipstream::handshake::Client>::offer>:
 8001c1c: b5f0         	push	{r4, r5, r6, r7, lr}
 8001c1e: af03         	add	r7, sp, #0xc
 8001c20: b085         	sub	sp, #0x14
 8001c22: 460c         	mov	r4, r1
 8001c24: 490f         	ldr	r1, [pc, #0x3c]         @ 0x8001c64 <<pq_slipstream::handshake::Client>::offer+0x48>
 8001c26: 5c65         	ldrb	r5, [r4, r1]
 8001c28: 260e         	movs	r6, #0xe
 8001c2a: 402e         	ands	r6, r5
 8001c2c: 2e02         	cmp	r6, #0x2
 8001c2e: d111         	bne	0x8001c54 <<pq_slipstream::handshake::Client>::offer+0x38> @ imm = #0x22
 8001c30: 1861         	adds	r1, r4, r1
 8001c32: 7849         	ldrb	r1, [r1, #0x1]
 8001c34: 2900         	cmp	r1, #0x0
 8001c36: d011         	beq	0x8001c5c <<pq_slipstream::handshake::Client>::offer+0x40> @ imm = #0x22
 8001c38: 68b9         	ldr	r1, [r7, #0x8]
 8001c3a: 250d         	movs	r5, #0xd
 8001c3c: 01ad         	lsls	r5, r5, #0x6
 8001c3e: 9500         	str	r5, [sp]
 8001c40: 9201         	str	r2, [sp, #0x4]
 8001c42: 9302         	str	r3, [sp, #0x8]
 8001c44: 9103         	str	r1, [sp, #0xc]
 8001c46: 490a         	ldr	r1, [pc, #0x28]         @ 0x8001c70 <<pq_slipstream::handshake::Client>::offer+0x54>
 8001c48: 1861         	adds	r1, r4, r1
 8001c4a: 2205         	movs	r2, #0x5
 8001c4c: 4623         	mov	r3, r4
 8001c4e: f001 febd    	bl	0x80039cc <<pq_slipstream::wire::Admission>::fragment> @ imm = #0x1d7a
 8001c52: e001         	b	0x8001c58 <<pq_slipstream::handshake::Client>::offer+0x3c> @ imm = #0x2
 8001c54: 4904         	ldr	r1, [pc, #0x10]         @ 0x8001c68 <<pq_slipstream::handshake::Client>::offer+0x4c>
 8001c56: 8001         	strh	r1, [r0]
 8001c58: b005         	add	sp, #0x14
 8001c5a: bdf0         	pop	{r4, r5, r6, r7, pc}
 8001c5c: 4803         	ldr	r0, [pc, #0xc]          @ 0x8001c6c <<pq_slipstream::handshake::Client>::offer+0x50>
 8001c5e: f005 fdc5    	bl	0x80077ec <core::option::unwrap_failed> @ imm = #0x5b8a
 8001c62: 46c0         	mov	r8, r8
 8001c64: 85 0e 00 00  	.word	0x00000e85
 8001c68: 01 04 00 00  	.word	0x00000401
 8001c6c: a0 83 00 08  	.word	0x080083a0
 8001c70: 87 0e 00 00  	.word	0x00000e87

08001c74 <<pq_slipstream::handshake::Client>::ready>:
 8001c74: b5f0         	push	{r4, r5, r6, r7, lr}
 8001c76: af03         	add	r7, sp, #0xc
 8001c78: b099         	sub	sp, #0x64
 8001c7a: 460d         	mov	r5, r1
 8001c7c: 4604         	mov	r4, r0
 8001c7e: 4832         	ldr	r0, [pc, #0xc8]         @ 0x8001d48 <<pq_slipstream::handshake::Client>::ready+0xd4>
 8001c80: 1821         	adds	r1, r4, r0
 8001c82: 7848         	ldrb	r0, [r1, #0x1]
 8001c84: 2801         	cmp	r0, #0x1
 8001c86: d112         	bne	0x8001cae <<pq_slipstream::handshake::Client>::ready+0x3a> @ imm = #0x24
 8001c88: 9108         	str	r1, [sp, #0x20]
 8001c8a: 9307         	str	r3, [sp, #0x1c]
 8001c8c: 9200         	str	r2, [sp]
 8001c8e: 482f         	ldr	r0, [pc, #0xbc]         @ 0x8001d4c <<pq_slipstream::handshake::Client>::ready+0xd8>
 8001c90: 1821         	adds	r1, r4, r0
 8001c92: a811         	add	r0, sp, #0x44
 8001c94: 2604         	movs	r6, #0x4
 8001c96: 4632         	mov	r2, r6
 8001c98: 462b         	mov	r3, r5
 8001c9a: f001 fdb5    	bl	0x8003808 <<pq_slipstream::wire::Admission>::check> @ imm = #0x1b6a
 8001c9e: 9811         	ldr	r0, [sp, #0x44]
 8001ca0: 2800         	cmp	r0, #0x0
 8001ca2: d006         	beq	0x8001cb2 <<pq_slipstream::handshake::Client>::ready+0x3e> @ imm = #0xc
 8001ca4: 9812         	ldr	r0, [sp, #0x48]
 8001ca6: 2800         	cmp	r0, #0x0
 8001ca8: d006         	beq	0x8001cb8 <<pq_slipstream::handshake::Client>::ready+0x44> @ imm = #0xc
 8001caa: 2600         	movs	r6, #0x0
 8001cac: e010         	b	0x8001cd0 <<pq_slipstream::handshake::Client>::ready+0x5c> @ imm = #0x20
 8001cae: 2604         	movs	r6, #0x4
 8001cb0: e00e         	b	0x8001cd0 <<pq_slipstream::handshake::Client>::ready+0x5c> @ imm = #0x1c
 8001cb2: a811         	add	r0, sp, #0x44
 8001cb4: 7906         	ldrb	r6, [r0, #0x4]
 8001cb6: e00b         	b	0x8001cd0 <<pq_slipstream::handshake::Client>::ready+0x5c> @ imm = #0x16
 8001cb8: 9808         	ldr	r0, [sp, #0x20]
 8001cba: 7800         	ldrb	r0, [r0]
 8001cbc: 2809         	cmp	r0, #0x9
 8001cbe: d807         	bhi	0x8001cd0 <<pq_slipstream::handshake::Client>::ready+0x5c> @ imm = #0xe
 8001cc0: 23ff         	movs	r3, #0xff
 8001cc2: 2101         	movs	r1, #0x1
 8001cc4: 4081         	lsls	r1, r0
 8001cc6: 22cf         	movs	r2, #0xcf
 8001cc8: 0092         	lsls	r2, r2, #0x2
 8001cca: 4211         	tst	r1, r2
 8001ccc: d003         	beq	0x8001cd6 <<pq_slipstream::handshake::Client>::ready+0x62> @ imm = #0x6
 8001cce: 461e         	mov	r6, r3
 8001cd0: 4630         	mov	r0, r6
 8001cd2: b019         	add	sp, #0x64
 8001cd4: bdf0         	pop	{r4, r5, r6, r7, pc}
 8001cd6: 2801         	cmp	r0, #0x1
 8001cd8: d1fa         	bne	0x8001cd0 <<pq_slipstream::handshake::Client>::ready+0x5c> @ imm = #-0xc
 8001cda: 481a         	ldr	r0, [pc, #0x68]         @ 0x8001d44 <<pq_slipstream::handshake::Client>::ready+0xd0>
 8001cdc: 1820         	adds	r0, r4, r0
 8001cde: 9005         	str	r0, [sp, #0x14]
 8001ce0: 68f8         	ldr	r0, [r7, #0xc]
 8001ce2: 9004         	str	r0, [sp, #0x10]
 8001ce4: 68b8         	ldr	r0, [r7, #0x8]
 8001ce6: 9003         	str	r0, [sp, #0xc]
 8001ce8: 200d         	movs	r0, #0xd
 8001cea: 0180         	lsls	r0, r0, #0x6
 8001cec: 1820         	adds	r0, r4, r0
 8001cee: 2220         	movs	r2, #0x20
 8001cf0: 9907         	ldr	r1, [sp, #0x1c]
 8001cf2: 9302         	str	r3, [sp, #0x8]
 8001cf4: f7fe fa3b    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x1b8a
 8001cf8: ae11         	add	r6, sp, #0x44
 8001cfa: 1c70         	adds	r0, r6, #0x1
 8001cfc: 211f         	movs	r1, #0x1f
 8001cfe: f7fe fabd    	bl	0x800027c <__aeabi_memclr> @ imm = #-0x1a86
 8001d02: 2009         	movs	r0, #0x9
 8001d04: 7030         	strb	r0, [r6]
 8001d06: a809         	add	r0, sp, #0x24
 8001d08: 9006         	str	r0, [sp, #0x18]
 8001d0a: 9907         	ldr	r1, [sp, #0x1c]
 8001d0c: 4632         	mov	r2, r6
 8001d0e: f004 fffb    	bl	0x8006d08 <pq_slipstream::primitives::curve::x25519> @ imm = #0x4ff6
 8001d12: 4620         	mov	r0, r4
 8001d14: 9d06         	ldr	r5, [sp, #0x18]
 8001d16: cd4e         	ldm	r5!, {r1, r2, r3, r6}
 8001d18: c04e         	stm	r0!, {r1, r2, r3, r6}
 8001d1a: 9506         	str	r5, [sp, #0x18]
 8001d1c: 9d06         	ldr	r5, [sp, #0x18]
 8001d1e: cd4e         	ldm	r5!, {r1, r2, r3, r6}
 8001d20: c04e         	stm	r0!, {r1, r2, r3, r6}
 8001d22: 201b         	movs	r0, #0x1b
 8001d24: 0140         	lsls	r0, r0, #0x5
 8001d26: 1823         	adds	r3, r4, r0
 8001d28: 3420         	adds	r4, #0x20
 8001d2a: 9803         	ldr	r0, [sp, #0xc]
 8001d2c: 9904         	ldr	r1, [sp, #0x10]
 8001d2e: 4622         	mov	r2, r4
 8001d30: f003 fe72    	bl	0x8005a18 <pq_slipstream::mlkem::keygen> @ imm = #0x3ce4
 8001d34: 9805         	ldr	r0, [sp, #0x14]
 8001d36: 7800         	ldrb	r0, [r0]
 8001d38: 1c80         	adds	r0, r0, #0x2
 8001d3a: 9908         	ldr	r1, [sp, #0x20]
 8001d3c: 7008         	strb	r0, [r1]
 8001d3e: 9e02         	ldr	r6, [sp, #0x8]
 8001d40: e7c6         	b	0x8001cd0 <<pq_slipstream::handshake::Client>::ready+0x5c> @ imm = #-0x74
 8001d42: 46c0         	mov	r8, r8
 8001d44: d9 0e 00 00  	.word	0x00000ed9
 8001d48: 85 0e 00 00  	.word	0x00000e85
 8001d4c: 87 0e 00 00  	.word	0x00000e87

08001d50 <<pq_slipstream::handshake::Client>::channel>:
 8001d50: b580         	push	{r7, lr}
 8001d52: af00         	add	r7, sp, #0x0
 8001d54: 4a0a         	ldr	r2, [pc, #0x28]         @ 0x8001d80 <<pq_slipstream::handshake::Client>::channel+0x30>
 8001d56: 5c8a         	ldrb	r2, [r1, r2]
 8001d58: 2a09         	cmp	r2, #0x9
 8001d5a: d104         	bne	0x8001d66 <<pq_slipstream::handshake::Client>::channel+0x16> @ imm = #0x8
 8001d5c: 4a07         	ldr	r2, [pc, #0x1c]         @ 0x8001d7c <<pq_slipstream::handshake::Client>::channel+0x2c>
 8001d5e: 188a         	adds	r2, r1, r2
 8001d60: 7812         	ldrb	r2, [r2]
 8001d62: 2a02         	cmp	r2, #0x2
 8001d64: d103         	bne	0x8001d6e <<pq_slipstream::handshake::Client>::channel+0x1e> @ imm = #0x6
 8001d66: 2104         	movs	r1, #0x4
 8001d68: 7041         	strb	r1, [r0, #0x1]
 8001d6a: 2101         	movs	r1, #0x1
 8001d6c: e004         	b	0x8001d78 <<pq_slipstream::handshake::Client>::channel+0x28> @ imm = #0x8
 8001d6e: 22cf         	movs	r2, #0xcf
 8001d70: 0112         	lsls	r2, r2, #0x4
 8001d72: 1889         	adds	r1, r1, r2
 8001d74: 6041         	str	r1, [r0, #0x4]
 8001d76: 2100         	movs	r1, #0x0
 8001d78: 7001         	strb	r1, [r0]
 8001d7a: bd80         	pop	{r7, pc}
 8001d7c: 54 0d 00 00  	.word	0x00000d54
 8001d80: 85 0e 00 00  	.word	0x00000e85

08001d84 <<pq_slipstream::handshake::Client>::offer_ack>:
 8001d84: b5d0         	push	{r4, r6, r7, lr}
 8001d86: af02         	add	r7, sp, #0x8
 8001d88: b082         	sub	sp, #0x8
 8001d8a: 4614         	mov	r4, r2
 8001d8c: 4a09         	ldr	r2, [pc, #0x24]         @ 0x8001db4 <<pq_slipstream::handshake::Client>::offer_ack+0x30>
 8001d8e: 5c8a         	ldrb	r2, [r1, r2]
 8001d90: 2a00         	cmp	r2, #0x0
 8001d92: d00a         	beq	0x8001daa <<pq_slipstream::handshake::Client>::offer_ack+0x26> @ imm = #0x14
 8001d94: 220d         	movs	r2, #0xd
 8001d96: 0192         	lsls	r2, r2, #0x6
 8001d98: 9300         	str	r3, [sp]
 8001d9a: 9201         	str	r2, [sp, #0x4]
 8001d9c: 4a07         	ldr	r2, [pc, #0x1c]         @ 0x8001dbc <<pq_slipstream::handshake::Client>::offer_ack+0x38>
 8001d9e: 1889         	adds	r1, r1, r2
 8001da0: 2209         	movs	r2, #0x9
 8001da2: 4623         	mov	r3, r4
 8001da4: f004 f9d8    	bl	0x8006158 <pq_slipstream::handshake::check_bitmap> @ imm = #0x43b0
 8001da8: e001         	b	0x8001dae <<pq_slipstream::handshake::Client>::offer_ack+0x2a> @ imm = #0x2
 8001daa: 4903         	ldr	r1, [pc, #0xc]          @ 0x8001db8 <<pq_slipstream::handshake::Client>::offer_ack+0x34>
 8001dac: 8001         	strh	r1, [r0]
 8001dae: b002         	add	sp, #0x8
 8001db0: bdd0         	pop	{r4, r6, r7, pc}
 8001db2: 46c0         	mov	r8, r8
 8001db4: 86 0e 00 00  	.word	0x00000e86
 8001db8: 01 04 00 00  	.word	0x00000401
 8001dbc: 87 0e 00 00  	.word	0x00000e87

08001dc0 <<pq_slipstream::handshake::Client>::reply_ack>:
 8001dc0: b5f0         	push	{r4, r5, r6, r7, lr}
 8001dc2: af03         	add	r7, sp, #0xc
 8001dc4: b085         	sub	sp, #0x14
 8001dc6: 4c12         	ldr	r4, [pc, #0x48]         @ 0x8001e10 <<pq_slipstream::handshake::Client>::reply_ack+0x50>
 8001dc8: 5d0d         	ldrb	r5, [r1, r4]
 8001dca: 2d09         	cmp	r5, #0x9
 8001dcc: d819         	bhi	0x8001e02 <<pq_slipstream::handshake::Client>::reply_ack+0x42> @ imm = #0x32
 8001dce: 2601         	movs	r6, #0x1
 8001dd0: 40ae         	lsls	r6, r5
 8001dd2: 25c9         	movs	r5, #0xc9
 8001dd4: 00ad         	lsls	r5, r5, #0x2
 8001dd6: 422e         	tst	r6, r5
 8001dd8: d013         	beq	0x8001e02 <<pq_slipstream::handshake::Client>::reply_ack+0x42> @ imm = #0x26
 8001dda: 190c         	adds	r4, r1, r4
 8001ddc: 7864         	ldrb	r4, [r4, #0x1]
 8001dde: 2c00         	cmp	r4, #0x0
 8001de0: d00f         	beq	0x8001e02 <<pq_slipstream::handshake::Client>::reply_ack+0x42> @ imm = #0x1e
 8001de2: 4c0a         	ldr	r4, [pc, #0x28]         @ 0x8001e0c <<pq_slipstream::handshake::Client>::reply_ack+0x4c>
 8001de4: 190c         	adds	r4, r1, r4
 8001de6: 6824         	ldr	r4, [r4]
 8001de8: ba24         	rev	r4, r4
 8001dea: 9404         	str	r4, [sp, #0x10]
 8001dec: 2404         	movs	r4, #0x4
 8001dee: 9400         	str	r4, [sp]
 8001df0: 9201         	str	r2, [sp, #0x4]
 8001df2: 9302         	str	r3, [sp, #0x8]
 8001df4: 4a08         	ldr	r2, [pc, #0x20]         @ 0x8001e18 <<pq_slipstream::handshake::Client>::reply_ack+0x58>
 8001df6: 1889         	adds	r1, r1, r2
 8001df8: 220a         	movs	r2, #0xa
 8001dfa: ab04         	add	r3, sp, #0x10
 8001dfc: f001 fd9e    	bl	0x800393c <<pq_slipstream::wire::Admission>::control> @ imm = #0x1b3c
 8001e00: e001         	b	0x8001e06 <<pq_slipstream::handshake::Client>::reply_ack+0x46> @ imm = #0x2
 8001e02: 4904         	ldr	r1, [pc, #0x10]         @ 0x8001e14 <<pq_slipstream::handshake::Client>::reply_ack+0x54>
 8001e04: 8001         	strh	r1, [r0]
 8001e06: b005         	add	sp, #0x14
 8001e08: bdf0         	pop	{r4, r5, r6, r7, pc}
 8001e0a: 46c0         	mov	r8, r8
 8001e0c: d8 0d 00 00  	.word	0x00000dd8
 8001e10: 85 0e 00 00  	.word	0x00000e85
 8001e14: 01 04 00 00  	.word	0x00000401
 8001e18: 87 0e 00 00  	.word	0x00000e87

08001e1c <<pq_slipstream::primitives::aead::Poly1305>::block>:
 8001e1c: b5f0         	push	{r4, r5, r6, r7, lr}
 8001e1e: af03         	add	r7, sp, #0xc
 8001e20: b0bf         	sub	sp, #0xfc
 8001e22: 4604         	mov	r4, r0
 8001e24: 2000         	movs	r0, #0x0
 8001e26: 9029         	str	r0, [sp, #0xa4]
 8001e28: 9027         	str	r0, [sp, #0x9c]
 8001e2a: 9025         	str	r0, [sp, #0x94]
 8001e2c: 9023         	str	r0, [sp, #0x8c]
 8001e2e: 901f         	str	r0, [sp, #0x7c]
 8001e30: 9021         	str	r0, [sp, #0x84]
 8001e32: 7a4e         	ldrb	r6, [r1, #0x9]
 8001e34: 7a8a         	ldrb	r2, [r1, #0xa]
 8001e36: 0212         	lsls	r2, r2, #0x8
 8001e38: 1992         	adds	r2, r2, r6
 8001e3a: 7acb         	ldrb	r3, [r1, #0xb]
 8001e3c: 041b         	lsls	r3, r3, #0x10
 8001e3e: 7b0d         	ldrb	r5, [r1, #0xc]
 8001e40: 062d         	lsls	r5, r5, #0x18
 8001e42: 18eb         	adds	r3, r5, r3
 8001e44: 189a         	adds	r2, r3, r2
 8001e46: 0992         	lsrs	r2, r2, #0x6
 8001e48: 9226         	str	r2, [sp, #0x98]
 8001e4a: 780a         	ldrb	r2, [r1]
 8001e4c: 784b         	ldrb	r3, [r1, #0x1]
 8001e4e: 021b         	lsls	r3, r3, #0x8
 8001e50: 189b         	adds	r3, r3, r2
 8001e52: 788a         	ldrb	r2, [r1, #0x2]
 8001e54: 0415         	lsls	r5, r2, #0x10
 8001e56: 78c8         	ldrb	r0, [r1, #0x3]
 8001e58: 901e         	str	r0, [sp, #0x78]
 8001e5a: 0600         	lsls	r0, r0, #0x18
 8001e5c: 1940         	adds	r0, r0, r5
 8001e5e: 18c0         	adds	r0, r0, r3
 8001e60: 233f         	movs	r3, #0x3f
 8001e62: 069b         	lsls	r3, r3, #0x1a
 8001e64: 4398         	bics	r0, r3
 8001e66: 9020         	str	r0, [sp, #0x80]
 8001e68: 7b88         	ldrb	r0, [r1, #0xe]
 8001e6a: 0400         	lsls	r0, r0, #0x10
 8001e6c: 7bcb         	ldrb	r3, [r1, #0xf]
 8001e6e: 061b         	lsls	r3, r3, #0x18
 8001e70: 1818         	adds	r0, r3, r0
 8001e72: 7b4b         	ldrb	r3, [r1, #0xd]
 8001e74: 021b         	lsls	r3, r3, #0x8
 8001e76: 18c0         	adds	r0, r0, r3
 8001e78: 0a00         	lsrs	r0, r0, #0x8
 8001e7a: 2301         	movs	r3, #0x1
 8001e7c: 061b         	lsls	r3, r3, #0x18
 8001e7e: 18c0         	adds	r0, r0, r3
 8001e80: 9028         	str	r0, [sp, #0xa0]
 8001e82: 798b         	ldrb	r3, [r1, #0x6]
 8001e84: 79c8         	ldrb	r0, [r1, #0x7]
 8001e86: 0200         	lsls	r0, r0, #0x8
 8001e88: 18c0         	adds	r0, r0, r3
 8001e8a: 7a0d         	ldrb	r5, [r1, #0x8]
 8001e8c: 042d         	lsls	r5, r5, #0x10
 8001e8e: 0632         	lsls	r2, r6, #0x18
 8001e90: 1952         	adds	r2, r2, r5
 8001e92: 1810         	adds	r0, r2, r0
 8001e94: 0080         	lsls	r0, r0, #0x2
 8001e96: 0980         	lsrs	r0, r0, #0x6
 8001e98: 9024         	str	r0, [sp, #0x90]
 8001e9a: 7908         	ldrb	r0, [r1, #0x4]
 8001e9c: 0200         	lsls	r0, r0, #0x8
 8001e9e: 9a1e         	ldr	r2, [sp, #0x78]
 8001ea0: 1880         	adds	r0, r0, r2
 8001ea2: 7949         	ldrb	r1, [r1, #0x5]
 8001ea4: 0409         	lsls	r1, r1, #0x10
 8001ea6: 061a         	lsls	r2, r3, #0x18
 8001ea8: 1851         	adds	r1, r2, r1
 8001eaa: 1808         	adds	r0, r1, r0
 8001eac: 0100         	lsls	r0, r0, #0x4
 8001eae: 0980         	lsrs	r0, r0, #0x6
 8001eb0: 9022         	str	r0, [sp, #0x88]
 8001eb2: 4620         	mov	r0, r4
 8001eb4: 3038         	adds	r0, #0x38
 8001eb6: 9009         	str	r0, [sp, #0x24]
 8001eb8: 2038         	movs	r0, #0x38
 8001eba: 1822         	adds	r2, r4, r0
 8001ebc: a934         	add	r1, sp, #0xd0
 8001ebe: 1809         	adds	r1, r1, r0
 8001ec0: 3938         	subs	r1, #0x38
 8001ec2: 5823         	ldr	r3, [r4, r0]
 8001ec4: ad20         	add	r5, sp, #0x80
 8001ec6: 182d         	adds	r5, r5, r0
 8001ec8: 3d38         	subs	r5, #0x38
 8001eca: 682e         	ldr	r6, [r5]
 8001ecc: 686d         	ldr	r5, [r5, #0x4]
 8001ece: 18f3         	adds	r3, r6, r3
 8001ed0: 600b         	str	r3, [r1]
 8001ed2: 6852         	ldr	r2, [r2, #0x4]
 8001ed4: 416a         	adcs	r2, r5
 8001ed6: 604a         	str	r2, [r1, #0x4]
 8001ed8: 3008         	adds	r0, #0x8
 8001eda: 2860         	cmp	r0, #0x60
 8001edc: d1ed         	bne	0x8001eba <<pq_slipstream::primitives::aead::Poly1305>::block+0x9e> @ imm = #-0x26
 8001ede: 9835         	ldr	r0, [sp, #0xd4]
 8001ee0: 901d         	str	r0, [sp, #0x74]
 8001ee2: 9834         	ldr	r0, [sp, #0xd0]
 8001ee4: 9012         	str	r0, [sp, #0x48]
 8001ee6: 9839         	ldr	r0, [sp, #0xe4]
 8001ee8: 901b         	str	r0, [sp, #0x6c]
 8001eea: 9838         	ldr	r0, [sp, #0xe0]
 8001eec: 9016         	str	r0, [sp, #0x58]
 8001eee: 9837         	ldr	r0, [sp, #0xdc]
 8001ef0: 901e         	str	r0, [sp, #0x78]
 8001ef2: 9836         	ldr	r0, [sp, #0xd8]
 8001ef4: 901c         	str	r0, [sp, #0x70]
 8001ef6: 9d3d         	ldr	r5, [sp, #0xf4]
 8001ef8: 950b         	str	r5, [sp, #0x2c]
 8001efa: 9e3c         	ldr	r6, [sp, #0xf0]
 8001efc: 960a         	str	r6, [sp, #0x28]
 8001efe: 9b3b         	ldr	r3, [sp, #0xec]
 8001f00: 9311         	str	r3, [sp, #0x44]
 8001f02: 9a3a         	ldr	r2, [sp, #0xe8]
 8001f04: 9218         	str	r2, [sp, #0x60]
 8001f06: 6b20         	ldr	r0, [r4, #0x30]
 8001f08: 9010         	str	r0, [sp, #0x40]
 8001f0a: 6b61         	ldr	r1, [r4, #0x34]
 8001f0c: 910d         	str	r1, [sp, #0x34]
 8001f0e: f7fe fa1b    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x1bca
 8001f12: 9017         	str	r0, [sp, #0x5c]
 8001f14: 9119         	str	r1, [sp, #0x64]
 8001f16: 6aa0         	ldr	r0, [r4, #0x28]
 8001f18: 900c         	str	r0, [sp, #0x30]
 8001f1a: 6ae1         	ldr	r1, [r4, #0x2c]
 8001f1c: 911a         	str	r1, [sp, #0x68]
 8001f1e: 4632         	mov	r2, r6
 8001f20: 462b         	mov	r3, r5
 8001f22: f7fe fa11    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x1bde
 8001f26: 9a17         	ldr	r2, [sp, #0x5c]
 8001f28: 1810         	adds	r0, r2, r0
 8001f2a: 9a19         	ldr	r2, [sp, #0x64]
 8001f2c: 4151         	adcs	r1, r2
 8001f2e: 2205         	movs	r2, #0x5
 8001f30: 920f         	str	r2, [sp, #0x3c]
 8001f32: 9b1f         	ldr	r3, [sp, #0x7c]
 8001f34: f7fe fa08    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x1bf0
 8001f38: 9007         	str	r0, [sp, #0x1c]
 8001f3a: 9108         	str	r1, [sp, #0x20]
 8001f3c: 69a0         	ldr	r0, [r4, #0x18]
 8001f3e: 900e         	str	r0, [sp, #0x38]
 8001f40: 69e1         	ldr	r1, [r4, #0x1c]
 8001f42: 9117         	str	r1, [sp, #0x5c]
 8001f44: 9a1c         	ldr	r2, [sp, #0x70]
 8001f46: 9b1e         	ldr	r3, [sp, #0x78]
 8001f48: f7fe f9fe    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x1c04
 8001f4c: 9014         	str	r0, [sp, #0x50]
 8001f4e: 9115         	str	r1, [sp, #0x54]
 8001f50: 6920         	ldr	r0, [r4, #0x10]
 8001f52: 9019         	str	r0, [sp, #0x64]
 8001f54: 6961         	ldr	r1, [r4, #0x14]
 8001f56: 9113         	str	r1, [sp, #0x4c]
 8001f58: 9e16         	ldr	r6, [sp, #0x58]
 8001f5a: 4632         	mov	r2, r6
 8001f5c: 9b1b         	ldr	r3, [sp, #0x6c]
 8001f5e: f7fe f9f3    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x1c1a
 8001f62: 460d         	mov	r5, r1
 8001f64: 9914         	ldr	r1, [sp, #0x50]
 8001f66: 1808         	adds	r0, r1, r0
 8001f68: 9006         	str	r0, [sp, #0x18]
 8001f6a: 9815         	ldr	r0, [sp, #0x54]
 8001f6c: 4145         	adcs	r5, r0
 8001f6e: 6a20         	ldr	r0, [r4, #0x20]
 8001f70: 9015         	str	r0, [sp, #0x54]
 8001f72: 6a61         	ldr	r1, [r4, #0x24]
 8001f74: 9114         	str	r1, [sp, #0x50]
 8001f76: 9c12         	ldr	r4, [sp, #0x48]
 8001f78: 4622         	mov	r2, r4
 8001f7a: 9b1d         	ldr	r3, [sp, #0x74]
 8001f7c: f7fe f9e4    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x1c38
 8001f80: 9a06         	ldr	r2, [sp, #0x18]
 8001f82: 1810         	adds	r0, r2, r0
 8001f84: 9005         	str	r0, [sp, #0x14]
 8001f86: 4169         	adcs	r1, r5
 8001f88: 9106         	str	r1, [sp, #0x18]
 8001f8a: 980e         	ldr	r0, [sp, #0x38]
 8001f8c: 9917         	ldr	r1, [sp, #0x5c]
 8001f8e: 4632         	mov	r2, r6
 8001f90: 9b1b         	ldr	r3, [sp, #0x6c]
 8001f92: f7fe f9d9    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x1c4e
 8001f96: 4606         	mov	r6, r0
 8001f98: 9104         	str	r1, [sp, #0x10]
 8001f9a: 9819         	ldr	r0, [sp, #0x64]
 8001f9c: 9913         	ldr	r1, [sp, #0x4c]
 8001f9e: 9a18         	ldr	r2, [sp, #0x60]
 8001fa0: 9b11         	ldr	r3, [sp, #0x44]
 8001fa2: f7fe f9d1    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x1c5e
 8001fa6: 460d         	mov	r5, r1
 8001fa8: 1830         	adds	r0, r6, r0
 8001faa: 9003         	str	r0, [sp, #0xc]
 8001fac: 9804         	ldr	r0, [sp, #0x10]
 8001fae: 4145         	adcs	r5, r0
 8001fb0: 9815         	ldr	r0, [sp, #0x54]
 8001fb2: 9914         	ldr	r1, [sp, #0x50]
 8001fb4: 9a1c         	ldr	r2, [sp, #0x70]
 8001fb6: 9b1e         	ldr	r3, [sp, #0x78]
 8001fb8: f7fe f9c6    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x1c74
 8001fbc: 460e         	mov	r6, r1
 8001fbe: 9903         	ldr	r1, [sp, #0xc]
 8001fc0: 1808         	adds	r0, r1, r0
 8001fc2: 9004         	str	r0, [sp, #0x10]
 8001fc4: 416e         	adcs	r6, r5
 8001fc6: 980c         	ldr	r0, [sp, #0x30]
 8001fc8: 991a         	ldr	r1, [sp, #0x68]
 8001fca: 4622         	mov	r2, r4
 8001fcc: 9b1d         	ldr	r3, [sp, #0x74]
 8001fce: f7fe f9bb    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x1c8a
 8001fd2: 460d         	mov	r5, r1
 8001fd4: 9904         	ldr	r1, [sp, #0x10]
 8001fd6: 1808         	adds	r0, r1, r0
 8001fd8: 9004         	str	r0, [sp, #0x10]
 8001fda: 4175         	adcs	r5, r6
 8001fdc: 9e0a         	ldr	r6, [sp, #0x28]
 8001fde: 4630         	mov	r0, r6
 8001fe0: 9c0b         	ldr	r4, [sp, #0x2c]
 8001fe2: 4621         	mov	r1, r4
 8001fe4: 9a10         	ldr	r2, [sp, #0x40]
 8001fe6: 9b0d         	ldr	r3, [sp, #0x34]
 8001fe8: f7fe f9ae    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x1ca4
 8001fec: 9a0f         	ldr	r2, [sp, #0x3c]
 8001fee: 9b1f         	ldr	r3, [sp, #0x7c]
 8001ff0: f7fe f9aa    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x1cac
 8001ff4: 9a04         	ldr	r2, [sp, #0x10]
 8001ff6: 1810         	adds	r0, r2, r0
 8001ff8: 9003         	str	r0, [sp, #0xc]
 8001ffa: 4169         	adcs	r1, r5
 8001ffc: 9104         	str	r1, [sp, #0x10]
 8001ffe: 980e         	ldr	r0, [sp, #0x38]
 8002000: 9917         	ldr	r1, [sp, #0x5c]
 8002002: 9a18         	ldr	r2, [sp, #0x60]
 8002004: 9b11         	ldr	r3, [sp, #0x44]
 8002006: f7fe f99f    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x1cc2
 800200a: 9001         	str	r0, [sp, #0x4]
 800200c: 9102         	str	r1, [sp, #0x8]
 800200e: 9819         	ldr	r0, [sp, #0x64]
 8002010: 9913         	ldr	r1, [sp, #0x4c]
 8002012: 4632         	mov	r2, r6
 8002014: 4623         	mov	r3, r4
 8002016: f7fe f997    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x1cd2
 800201a: 460d         	mov	r5, r1
 800201c: 9901         	ldr	r1, [sp, #0x4]
 800201e: 180c         	adds	r4, r1, r0
 8002020: 9802         	ldr	r0, [sp, #0x8]
 8002022: 4145         	adcs	r5, r0
 8002024: 9815         	ldr	r0, [sp, #0x54]
 8002026: 9914         	ldr	r1, [sp, #0x50]
 8002028: 9a16         	ldr	r2, [sp, #0x58]
 800202a: 9b1b         	ldr	r3, [sp, #0x6c]
 800202c: f7fe f98c    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x1ce8
 8002030: 460e         	mov	r6, r1
 8002032: 1820         	adds	r0, r4, r0
 8002034: 9002         	str	r0, [sp, #0x8]
 8002036: 416e         	adcs	r6, r5
 8002038: 9c0c         	ldr	r4, [sp, #0x30]
 800203a: 4620         	mov	r0, r4
 800203c: 991a         	ldr	r1, [sp, #0x68]
 800203e: 9a1c         	ldr	r2, [sp, #0x70]
 8002040: 9b1e         	ldr	r3, [sp, #0x78]
 8002042: f7fe f981    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x1cfe
 8002046: 460d         	mov	r5, r1
 8002048: 9902         	ldr	r1, [sp, #0x8]
 800204a: 1808         	adds	r0, r1, r0
 800204c: 9002         	str	r0, [sp, #0x8]
 800204e: 4175         	adcs	r5, r6
 8002050: 9810         	ldr	r0, [sp, #0x40]
 8002052: 9e0d         	ldr	r6, [sp, #0x34]
 8002054: 4631         	mov	r1, r6
 8002056: 9a12         	ldr	r2, [sp, #0x48]
 8002058: 9b1d         	ldr	r3, [sp, #0x74]
 800205a: f7fe f975    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x1d16
 800205e: 9a02         	ldr	r2, [sp, #0x8]
 8002060: 1810         	adds	r0, r2, r0
 8002062: 9032         	str	r0, [sp, #0xc8]
 8002064: 9803         	ldr	r0, [sp, #0xc]
 8002066: 9030         	str	r0, [sp, #0xc0]
 8002068: 4169         	adcs	r1, r5
 800206a: 9807         	ldr	r0, [sp, #0x1c]
 800206c: 9a05         	ldr	r2, [sp, #0x14]
 800206e: 1810         	adds	r0, r2, r0
 8002070: 902e         	str	r0, [sp, #0xb8]
 8002072: 9133         	str	r1, [sp, #0xcc]
 8002074: 9804         	ldr	r0, [sp, #0x10]
 8002076: 9031         	str	r0, [sp, #0xc4]
 8002078: 9808         	ldr	r0, [sp, #0x20]
 800207a: 9906         	ldr	r1, [sp, #0x18]
 800207c: 4141         	adcs	r1, r0
 800207e: 912f         	str	r1, [sp, #0xbc]
 8002080: 4620         	mov	r0, r4
 8002082: 991a         	ldr	r1, [sp, #0x68]
 8002084: 9a18         	ldr	r2, [sp, #0x60]
 8002086: 9b11         	ldr	r3, [sp, #0x44]
 8002088: f7fe f95e    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x1d44
 800208c: 4604         	mov	r4, r0
 800208e: 9108         	str	r1, [sp, #0x20]
 8002090: 9815         	ldr	r0, [sp, #0x54]
 8002092: 9914         	ldr	r1, [sp, #0x50]
 8002094: 9a0a         	ldr	r2, [sp, #0x28]
 8002096: 9b0b         	ldr	r3, [sp, #0x2c]
 8002098: f7fe f956    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x1d54
 800209c: 460d         	mov	r5, r1
 800209e: 1824         	adds	r4, r4, r0
 80020a0: 9808         	ldr	r0, [sp, #0x20]
 80020a2: 4145         	adcs	r5, r0
 80020a4: 9810         	ldr	r0, [sp, #0x40]
 80020a6: 4631         	mov	r1, r6
 80020a8: 9a16         	ldr	r2, [sp, #0x58]
 80020aa: 9b1b         	ldr	r3, [sp, #0x6c]
 80020ac: f7fe f94c    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x1d68
 80020b0: 1820         	adds	r0, r4, r0
 80020b2: 4169         	adcs	r1, r5
 80020b4: 9a0f         	ldr	r2, [sp, #0x3c]
 80020b6: 9b1f         	ldr	r3, [sp, #0x7c]
 80020b8: f7fe f946    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x1d74
 80020bc: 9007         	str	r0, [sp, #0x1c]
 80020be: 9108         	str	r1, [sp, #0x20]
 80020c0: 9c0e         	ldr	r4, [sp, #0x38]
 80020c2: 4620         	mov	r0, r4
 80020c4: 9917         	ldr	r1, [sp, #0x5c]
 80020c6: 9a12         	ldr	r2, [sp, #0x48]
 80020c8: 9b1d         	ldr	r3, [sp, #0x74]
 80020ca: f7fe f93d    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x1d86
 80020ce: 4605         	mov	r5, r0
 80020d0: 460e         	mov	r6, r1
 80020d2: 9819         	ldr	r0, [sp, #0x64]
 80020d4: 9913         	ldr	r1, [sp, #0x4c]
 80020d6: 9a1c         	ldr	r2, [sp, #0x70]
 80020d8: 9b1e         	ldr	r3, [sp, #0x78]
 80020da: f7fe f935    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x1d96
 80020de: 1828         	adds	r0, r5, r0
 80020e0: 4171         	adcs	r1, r6
 80020e2: 9a07         	ldr	r2, [sp, #0x1c]
 80020e4: 1880         	adds	r0, r0, r2
 80020e6: 902c         	str	r0, [sp, #0xb0]
 80020e8: 9808         	ldr	r0, [sp, #0x20]
 80020ea: 4141         	adcs	r1, r0
 80020ec: 912d         	str	r1, [sp, #0xb4]
 80020ee: 9815         	ldr	r0, [sp, #0x54]
 80020f0: 9914         	ldr	r1, [sp, #0x50]
 80020f2: 9a18         	ldr	r2, [sp, #0x60]
 80020f4: 9b11         	ldr	r3, [sp, #0x44]
 80020f6: f7fe f927    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x1db2
 80020fa: 4606         	mov	r6, r0
 80020fc: 9118         	str	r1, [sp, #0x60]
 80020fe: 4620         	mov	r0, r4
 8002100: 9917         	ldr	r1, [sp, #0x5c]
 8002102: 9a0a         	ldr	r2, [sp, #0x28]
 8002104: 9b0b         	ldr	r3, [sp, #0x2c]
 8002106: f7fe f91f    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x1dc2
 800210a: 460d         	mov	r5, r1
 800210c: 1834         	adds	r4, r6, r0
 800210e: 9818         	ldr	r0, [sp, #0x60]
 8002110: 4145         	adcs	r5, r0
 8002112: 980c         	ldr	r0, [sp, #0x30]
 8002114: 991a         	ldr	r1, [sp, #0x68]
 8002116: 9a16         	ldr	r2, [sp, #0x58]
 8002118: 9b1b         	ldr	r3, [sp, #0x6c]
 800211a: f7fe f915    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x1dd6
 800211e: 460e         	mov	r6, r1
 8002120: 1824         	adds	r4, r4, r0
 8002122: 416e         	adcs	r6, r5
 8002124: 9810         	ldr	r0, [sp, #0x40]
 8002126: 990d         	ldr	r1, [sp, #0x34]
 8002128: 9a1c         	ldr	r2, [sp, #0x70]
 800212a: 9b1e         	ldr	r3, [sp, #0x78]
 800212c: f7fe f90c    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x1de8
 8002130: 1820         	adds	r0, r4, r0
 8002132: 4171         	adcs	r1, r6
 8002134: 9a0f         	ldr	r2, [sp, #0x3c]
 8002136: 9c1f         	ldr	r4, [sp, #0x7c]
 8002138: 4623         	mov	r3, r4
 800213a: f7fe f905    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x1df6
 800213e: 4605         	mov	r5, r0
 8002140: 460e         	mov	r6, r1
 8002142: 9819         	ldr	r0, [sp, #0x64]
 8002144: 9913         	ldr	r1, [sp, #0x4c]
 8002146: 9a12         	ldr	r2, [sp, #0x48]
 8002148: 9b1d         	ldr	r3, [sp, #0x74]
 800214a: f7fe f8fd    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x1e06
 800214e: 1828         	adds	r0, r5, r0
 8002150: 902a         	str	r0, [sp, #0xa8]
 8002152: 4171         	adcs	r1, r6
 8002154: 4626         	mov	r6, r4
 8002156: 912b         	str	r1, [sp, #0xac]
 8002158: 4d1d         	ldr	r5, [pc, #0x74]         @ 0x80021d0 <<pq_slipstream::primitives::aead::Poly1305>::block+0x3b4>
 800215a: 4620         	mov	r0, r4
 800215c: 901e         	str	r0, [sp, #0x78]
 800215e: 992b         	ldr	r1, [sp, #0xac]
 8002160: 9a2a         	ldr	r2, [sp, #0xa8]
 8002162: 4630         	mov	r0, r6
 8002164: 4613         	mov	r3, r2
 8002166: 402b         	ands	r3, r5
 8002168: ac2a         	add	r4, sp, #0xa8
 800216a: 5023         	str	r3, [r4, r0]
 800216c: 1823         	adds	r3, r4, r0
 800216e: 605e         	str	r6, [r3, #0x4]
 8002170: 0e92         	lsrs	r2, r2, #0x1a
 8002172: 018c         	lsls	r4, r1, #0x6
 8002174: 1912         	adds	r2, r2, r4
 8002176: 689c         	ldr	r4, [r3, #0x8]
 8002178: 0e8e         	lsrs	r6, r1, #0x1a
 800217a: 18a2         	adds	r2, r4, r2
 800217c: 609a         	str	r2, [r3, #0x8]
 800217e: 68d9         	ldr	r1, [r3, #0xc]
 8002180: 4171         	adcs	r1, r6
 8002182: 9e1f         	ldr	r6, [sp, #0x7c]
 8002184: 60d9         	str	r1, [r3, #0xc]
 8002186: 3008         	adds	r0, #0x8
 8002188: 2820         	cmp	r0, #0x20
 800218a: d1eb         	bne	0x8002164 <<pq_slipstream::primitives::aead::Poly1305>::block+0x348> @ imm = #-0x2a
 800218c: 9832         	ldr	r0, [sp, #0xc8]
 800218e: 0e81         	lsrs	r1, r0, #0x1a
 8002190: 4028         	ands	r0, r5
 8002192: 9032         	str	r0, [sp, #0xc8]
 8002194: 9a33         	ldr	r2, [sp, #0xcc]
 8002196: 0190         	lsls	r0, r2, #0x6
 8002198: 1808         	adds	r0, r1, r0
 800219a: 2300         	movs	r3, #0x0
 800219c: 9333         	str	r3, [sp, #0xcc]
 800219e: 0e91         	lsrs	r1, r2, #0x1a
 80021a0: 2205         	movs	r2, #0x5
 80021a2: f7fe f8d1    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x1e5e
 80021a6: 9a2a         	ldr	r2, [sp, #0xa8]
 80021a8: 1880         	adds	r0, r0, r2
 80021aa: 902a         	str	r0, [sp, #0xa8]
 80021ac: 982b         	ldr	r0, [sp, #0xac]
 80021ae: 4148         	adcs	r0, r1
 80021b0: 902b         	str	r0, [sp, #0xac]
 80021b2: 981e         	ldr	r0, [sp, #0x78]
 80021b4: 1c40         	adds	r0, r0, #0x1
 80021b6: 2803         	cmp	r0, #0x3
 80021b8: d1d0         	bne	0x800215c <<pq_slipstream::primitives::aead::Poly1305>::block+0x340> @ imm = #-0x60
 80021ba: a82a         	add	r0, sp, #0xa8
 80021bc: 9d09         	ldr	r5, [sp, #0x24]
 80021be: c80e         	ldm	r0!, {r1, r2, r3}
 80021c0: c50e         	stm	r5!, {r1, r2, r3}
 80021c2: c80e         	ldm	r0!, {r1, r2, r3}
 80021c4: c50e         	stm	r5!, {r1, r2, r3}
 80021c6: c81e         	ldm	r0!, {r1, r2, r3, r4}
 80021c8: c51e         	stm	r5!, {r1, r2, r3, r4}
 80021ca: b03f         	add	sp, #0xfc
 80021cc: bdf0         	pop	{r4, r5, r6, r7, pc}
 80021ce: 46c0         	mov	r8, r8
 80021d0: ff ff ff 03  	.word	0x03ffffff

080021d4 <<pq_slipstream::primitives::aead::Poly1305>::padded>:
 80021d4: b5f0         	push	{r4, r5, r6, r7, lr}
 80021d6: af03         	add	r7, sp, #0xc
 80021d8: b087         	sub	sp, #0x1c
 80021da: 9102         	str	r1, [sp, #0x8]
 80021dc: 4604         	mov	r4, r0
 80021de: 200f         	movs	r0, #0xf
 80021e0: 4010         	ands	r0, r2
 80021e2: 9000         	str	r0, [sp]
 80021e4: 4812         	ldr	r0, [pc, #0x48]         @ 0x8002230 <<pq_slipstream::primitives::aead::Poly1305>::padded+0x5c>
 80021e6: 4010         	ands	r0, r2
 80021e8: 9001         	str	r0, [sp, #0x4]
 80021ea: d008         	beq	0x80021fe <<pq_slipstream::primitives::aead::Poly1305>::padded+0x2a> @ imm = #0x10
 80021ec: 9d01         	ldr	r5, [sp, #0x4]
 80021ee: 9e02         	ldr	r6, [sp, #0x8]
 80021f0: 4620         	mov	r0, r4
 80021f2: 4631         	mov	r1, r6
 80021f4: f7ff fe12    	bl	0x8001e1c <<pq_slipstream::primitives::aead::Poly1305>::block> @ imm = #-0x3dc
 80021f8: 3610         	adds	r6, #0x10
 80021fa: 3d10         	subs	r5, #0x10
 80021fc: d1f8         	bne	0x80021f0 <<pq_slipstream::primitives::aead::Poly1305>::padded+0x1c> @ imm = #-0x10
 80021fe: 9d00         	ldr	r5, [sp]
 8002200: 2d00         	cmp	r5, #0x0
 8002202: d012         	beq	0x800222a <<pq_slipstream::primitives::aead::Poly1305>::padded+0x56> @ imm = #0x24
 8002204: 9802         	ldr	r0, [sp, #0x8]
 8002206: 9901         	ldr	r1, [sp, #0x4]
 8002208: 1840         	adds	r0, r0, r1
 800220a: 9002         	str	r0, [sp, #0x8]
 800220c: ae03         	add	r6, sp, #0xc
 800220e: 1970         	adds	r0, r6, r5
 8002210: 2110         	movs	r1, #0x10
 8002212: 1b49         	subs	r1, r1, r5
 8002214: f7fe f832    	bl	0x800027c <__aeabi_memclr> @ imm = #-0x1f9c
 8002218: 4630         	mov	r0, r6
 800221a: 9902         	ldr	r1, [sp, #0x8]
 800221c: 462a         	mov	r2, r5
 800221e: f7fd ffa6    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x20b4
 8002222: 4620         	mov	r0, r4
 8002224: 4631         	mov	r1, r6
 8002226: f7ff fdf9    	bl	0x8001e1c <<pq_slipstream::primitives::aead::Poly1305>::block> @ imm = #-0x40e
 800222a: b007         	add	sp, #0x1c
 800222c: bdf0         	pop	{r4, r5, r6, r7, pc}
 800222e: 46c0         	mov	r8, r8
 8002230: f0 ff ff 7f  	.word	0x7ffffff0

08002234 <<pq_slipstream::primitives::curve::Field>::add>:
 8002234: b5f0         	push	{r4, r5, r6, r7, lr}
 8002236: af03         	add	r7, sp, #0xc
 8002238: b09b         	sub	sp, #0x6c
 800223a: 9000         	str	r0, [sp]
 800223c: 2400         	movs	r4, #0x0
 800223e: 9401         	str	r4, [sp, #0x4]
 8002240: a806         	add	r0, sp, #0x18
 8002242: 9002         	str	r0, [sp, #0x8]
 8002244: 1906         	adds	r6, r0, r4
 8002246: 6808         	ldr	r0, [r1]
 8002248: 9004         	str	r0, [sp, #0x10]
 800224a: 6848         	ldr	r0, [r1, #0x4]
 800224c: 9005         	str	r0, [sp, #0x14]
 800224e: 6810         	ldr	r0, [r2]
 8002250: 9003         	str	r0, [sp, #0xc]
 8002252: 6850         	ldr	r0, [r2, #0x4]
 8002254: 9b04         	ldr	r3, [sp, #0x10]
 8002256: 9d03         	ldr	r5, [sp, #0xc]
 8002258: 18eb         	adds	r3, r5, r3
 800225a: 9d02         	ldr	r5, [sp, #0x8]
 800225c: 512b         	str	r3, [r5, r4]
 800225e: 9b01         	ldr	r3, [sp, #0x4]
 8002260: 60f3         	str	r3, [r6, #0xc]
 8002262: 60b3         	str	r3, [r6, #0x8]
 8002264: 9b05         	ldr	r3, [sp, #0x14]
 8002266: 4158         	adcs	r0, r3
 8002268: 6070         	str	r0, [r6, #0x4]
 800226a: 3108         	adds	r1, #0x8
 800226c: 3208         	adds	r2, #0x8
 800226e: 3410         	adds	r4, #0x10
 8002270: 2c50         	cmp	r4, #0x50
 8002272: d1e5         	bne	0x8002240 <<pq_slipstream::primitives::curve::Field>::add+0xc> @ imm = #-0x36
 8002274: a906         	add	r1, sp, #0x18
 8002276: 9800         	ldr	r0, [sp]
 8002278: f001 f8d8    	bl	0x800342c <<pq_slipstream::primitives::curve::Field>::carry> @ imm = #0x11b0
 800227c: b01b         	add	sp, #0x6c
 800227e: bdf0         	pop	{r4, r5, r6, r7, pc}

08002280 <<pq_slipstream::primitives::curve::Field>::mul>:
 8002280: b5f0         	push	{r4, r5, r6, r7, lr}
 8002282: af03         	add	r7, sp, #0xc
 8002284: b0d3         	sub	sp, #0x14c
 8002286: 900e         	str	r0, [sp, #0x38]
 8002288: 2000         	movs	r0, #0x0
 800228a: 4603         	mov	r3, r0
 800228c: 680c         	ldr	r4, [r1]
 800228e: ad3e         	add	r5, sp, #0xf8
 8002290: 50ec         	str	r4, [r5, r3]
 8002292: 18ec         	adds	r4, r5, r3
 8002294: 684d         	ldr	r5, [r1, #0x4]
 8002296: 6065         	str	r5, [r4, #0x4]
 8002298: 60a0         	str	r0, [r4, #0x8]
 800229a: 60e0         	str	r0, [r4, #0xc]
 800229c: 3108         	adds	r1, #0x8
 800229e: 3310         	adds	r3, #0x10
 80022a0: 2b50         	cmp	r3, #0x50
 80022a2: d1f3         	bne	0x800228c <<pq_slipstream::primitives::curve::Field>::mul+0xc> @ imm = #-0x1a
 80022a4: 9851         	ldr	r0, [sp, #0x144]
 80022a6: 9021         	str	r0, [sp, #0x84]
 80022a8: 9850         	ldr	r0, [sp, #0x140]
 80022aa: 9020         	str	r0, [sp, #0x80]
 80022ac: 984f         	ldr	r0, [sp, #0x13c]
 80022ae: 902f         	str	r0, [sp, #0xbc]
 80022b0: 984e         	ldr	r0, [sp, #0x138]
 80022b2: 9033         	str	r0, [sp, #0xcc]
 80022b4: 984d         	ldr	r0, [sp, #0x134]
 80022b6: 9023         	str	r0, [sp, #0x8c]
 80022b8: 984c         	ldr	r0, [sp, #0x130]
 80022ba: 9022         	str	r0, [sp, #0x88]
 80022bc: 984b         	ldr	r0, [sp, #0x12c]
 80022be: 9030         	str	r0, [sp, #0xc0]
 80022c0: 984a         	ldr	r0, [sp, #0x128]
 80022c2: 9034         	str	r0, [sp, #0xd0]
 80022c4: 9849         	ldr	r0, [sp, #0x124]
 80022c6: 9025         	str	r0, [sp, #0x94]
 80022c8: 9848         	ldr	r0, [sp, #0x120]
 80022ca: 9024         	str	r0, [sp, #0x90]
 80022cc: 9847         	ldr	r0, [sp, #0x11c]
 80022ce: 9031         	str	r0, [sp, #0xc4]
 80022d0: 9846         	ldr	r0, [sp, #0x118]
 80022d2: 9035         	str	r0, [sp, #0xd4]
 80022d4: 9845         	ldr	r0, [sp, #0x114]
 80022d6: 9027         	str	r0, [sp, #0x9c]
 80022d8: 9844         	ldr	r0, [sp, #0x110]
 80022da: 9026         	str	r0, [sp, #0x98]
 80022dc: 9843         	ldr	r0, [sp, #0x10c]
 80022de: 9037         	str	r0, [sp, #0xdc]
 80022e0: 9842         	ldr	r0, [sp, #0x108]
 80022e2: 9036         	str	r0, [sp, #0xd8]
 80022e4: 9841         	ldr	r0, [sp, #0x104]
 80022e6: 9029         	str	r0, [sp, #0xa4]
 80022e8: 9840         	ldr	r0, [sp, #0x100]
 80022ea: 9028         	str	r0, [sp, #0xa0]
 80022ec: 983f         	ldr	r0, [sp, #0xfc]
 80022ee: 9032         	str	r0, [sp, #0xc8]
 80022f0: 983e         	ldr	r0, [sp, #0xf8]
 80022f2: 9038         	str	r0, [sp, #0xe0]
 80022f4: 2000         	movs	r0, #0x0
 80022f6: 4601         	mov	r1, r0
 80022f8: 6813         	ldr	r3, [r2]
 80022fa: ac3e         	add	r4, sp, #0xf8
 80022fc: 5063         	str	r3, [r4, r1]
 80022fe: 1863         	adds	r3, r4, r1
 8002300: 6854         	ldr	r4, [r2, #0x4]
 8002302: 605c         	str	r4, [r3, #0x4]
 8002304: 6098         	str	r0, [r3, #0x8]
 8002306: 60d8         	str	r0, [r3, #0xc]
 8002308: 3208         	adds	r2, #0x8
 800230a: 3110         	adds	r1, #0x10
 800230c: 2950         	cmp	r1, #0x50
 800230e: d1f3         	bne	0x80022f8 <<pq_slipstream::primitives::curve::Field>::mul+0x78> @ imm = #-0x1a
 8002310: 9d42         	ldr	r5, [sp, #0x108]
 8002312: 2600         	movs	r6, #0x0
 8002314: 4628         	mov	r0, r5
 8002316: 952d         	str	r5, [sp, #0xb4]
 8002318: 4631         	mov	r1, r6
 800231a: 9c33         	ldr	r4, [sp, #0xcc]
 800231c: 4622         	mov	r2, r4
 800231e: 4633         	mov	r3, r6
 8002320: f7fe f812    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x1fdc
 8002324: 903c         	str	r0, [sp, #0xf0]
 8002326: 913b         	str	r1, [sp, #0xec]
 8002328: 9843         	ldr	r0, [sp, #0x10c]
 800232a: 903d         	str	r0, [sp, #0xf4]
 800232c: 4631         	mov	r1, r6
 800232e: 4622         	mov	r2, r4
 8002330: 4633         	mov	r3, r6
 8002332: f7fe f809    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x1fee
 8002336: 460c         	mov	r4, r1
 8002338: 993b         	ldr	r1, [sp, #0xec]
 800233a: 1840         	adds	r0, r0, r1
 800233c: 903b         	str	r0, [sp, #0xec]
 800233e: 4174         	adcs	r4, r6
 8002340: 4628         	mov	r0, r5
 8002342: 4631         	mov	r1, r6
 8002344: 9d2f         	ldr	r5, [sp, #0xbc]
 8002346: 462a         	mov	r2, r5
 8002348: 4633         	mov	r3, r6
 800234a: f7fd fffd    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2006
 800234e: 9a3b         	ldr	r2, [sp, #0xec]
 8002350: 1880         	adds	r0, r0, r2
 8002352: 9039         	str	r0, [sp, #0xe4]
 8002354: 4171         	adcs	r1, r6
 8002356: 1860         	adds	r0, r4, r1
 8002358: 903b         	str	r0, [sp, #0xec]
 800235a: 4634         	mov	r4, r6
 800235c: 4174         	adcs	r4, r6
 800235e: 983d         	ldr	r0, [sp, #0xf4]
 8002360: 4631         	mov	r1, r6
 8002362: 462a         	mov	r2, r5
 8002364: 4633         	mov	r3, r6
 8002366: f7fd ffef    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2022
 800236a: 9a3b         	ldr	r2, [sp, #0xec]
 800236c: 1880         	adds	r0, r0, r2
 800236e: 903b         	str	r0, [sp, #0xec]
 8002370: 4161         	adcs	r1, r4
 8002372: 913a         	str	r1, [sp, #0xe8]
 8002374: 9a44         	ldr	r2, [sp, #0x110]
 8002376: 921d         	str	r2, [sp, #0x74]
 8002378: 9b45         	ldr	r3, [sp, #0x114]
 800237a: 931c         	str	r3, [sp, #0x70]
 800237c: 9833         	ldr	r0, [sp, #0xcc]
 800237e: 4629         	mov	r1, r5
 8002380: f7fd ffe2    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x203c
 8002384: 4604         	mov	r4, r0
 8002386: 460d         	mov	r5, r1
 8002388: 9820         	ldr	r0, [sp, #0x80]
 800238a: 9921         	ldr	r1, [sp, #0x84]
 800238c: 9a2d         	ldr	r2, [sp, #0xb4]
 800238e: 9b3d         	ldr	r3, [sp, #0xf4]
 8002390: f7fd ffda    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x204c
 8002394: 1900         	adds	r0, r0, r4
 8002396: 4169         	adcs	r1, r5
 8002398: 9a3b         	ldr	r2, [sp, #0xec]
 800239a: 1810         	adds	r0, r2, r0
 800239c: 902c         	str	r0, [sp, #0xb0]
 800239e: 983a         	ldr	r0, [sp, #0xe8]
 80023a0: 4141         	adcs	r1, r0
 80023a2: 912b         	str	r1, [sp, #0xac]
 80023a4: 9d46         	ldr	r5, [sp, #0x118]
 80023a6: 4628         	mov	r0, r5
 80023a8: 952e         	str	r5, [sp, #0xb8]
 80023aa: 4631         	mov	r1, r6
 80023ac: 9c34         	ldr	r4, [sp, #0xd0]
 80023ae: 4622         	mov	r2, r4
 80023b0: 4633         	mov	r3, r6
 80023b2: f7fd ffc9    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x206e
 80023b6: 902a         	str	r0, [sp, #0xa8]
 80023b8: 913a         	str	r1, [sp, #0xe8]
 80023ba: 9847         	ldr	r0, [sp, #0x11c]
 80023bc: 903b         	str	r0, [sp, #0xec]
 80023be: 4631         	mov	r1, r6
 80023c0: 4622         	mov	r2, r4
 80023c2: 4633         	mov	r3, r6
 80023c4: f7fd ffc0    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2080
 80023c8: 460c         	mov	r4, r1
 80023ca: 993a         	ldr	r1, [sp, #0xe8]
 80023cc: 1840         	adds	r0, r0, r1
 80023ce: 903a         	str	r0, [sp, #0xe8]
 80023d0: 4174         	adcs	r4, r6
 80023d2: 4628         	mov	r0, r5
 80023d4: 4631         	mov	r1, r6
 80023d6: 9a30         	ldr	r2, [sp, #0xc0]
 80023d8: 4633         	mov	r3, r6
 80023da: f7fd ffb5    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2096
 80023de: 9a3a         	ldr	r2, [sp, #0xe8]
 80023e0: 1880         	adds	r0, r0, r2
 80023e2: 903a         	str	r0, [sp, #0xe8]
 80023e4: 4171         	adcs	r1, r6
 80023e6: 1860         	adds	r0, r4, r1
 80023e8: 901f         	str	r0, [sp, #0x7c]
 80023ea: 4635         	mov	r5, r6
 80023ec: 4175         	adcs	r5, r6
 80023ee: 983b         	ldr	r0, [sp, #0xec]
 80023f0: 4631         	mov	r1, r6
 80023f2: 9c30         	ldr	r4, [sp, #0xc0]
 80023f4: 4622         	mov	r2, r4
 80023f6: 4633         	mov	r3, r6
 80023f8: f7fd ffa6    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x20b4
 80023fc: 9a1f         	ldr	r2, [sp, #0x7c]
 80023fe: 1880         	adds	r0, r0, r2
 8002400: 901b         	str	r0, [sp, #0x6c]
 8002402: 4169         	adcs	r1, r5
 8002404: 460d         	mov	r5, r1
 8002406: 9a48         	ldr	r2, [sp, #0x120]
 8002408: 921f         	str	r2, [sp, #0x7c]
 800240a: 9b49         	ldr	r3, [sp, #0x124]
 800240c: 931e         	str	r3, [sp, #0x78]
 800240e: 9834         	ldr	r0, [sp, #0xd0]
 8002410: 4621         	mov	r1, r4
 8002412: f7fd ff99    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x20ce
 8002416: 901a         	str	r0, [sp, #0x68]
 8002418: 460c         	mov	r4, r1
 800241a: 9822         	ldr	r0, [sp, #0x88]
 800241c: 9923         	ldr	r1, [sp, #0x8c]
 800241e: 9a2e         	ldr	r2, [sp, #0xb8]
 8002420: 9b3b         	ldr	r3, [sp, #0xec]
 8002422: f7fd ff91    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x20de
 8002426: 460a         	mov	r2, r1
 8002428: 991a         	ldr	r1, [sp, #0x68]
 800242a: 1840         	adds	r0, r0, r1
 800242c: 4162         	adcs	r2, r4
 800242e: 991b         	ldr	r1, [sp, #0x6c]
 8002430: 180b         	adds	r3, r1, r0
 8002432: 416a         	adcs	r2, r5
 8002434: 983c         	ldr	r0, [sp, #0xf0]
 8002436: 992a         	ldr	r1, [sp, #0xa8]
 8002438: 1808         	adds	r0, r1, r0
 800243a: 9019         	str	r0, [sp, #0x64]
 800243c: 983a         	ldr	r0, [sp, #0xe8]
 800243e: 9939         	ldr	r1, [sp, #0xe4]
 8002440: 4148         	adcs	r0, r1
 8002442: 903a         	str	r0, [sp, #0xe8]
 8002444: 982c         	ldr	r0, [sp, #0xb0]
 8002446: 4143         	adcs	r3, r0
 8002448: 932c         	str	r3, [sp, #0xb0]
 800244a: 982b         	ldr	r0, [sp, #0xac]
 800244c: 4142         	adcs	r2, r0
 800244e: 9239         	str	r2, [sp, #0xe4]
 8002450: 9d4a         	ldr	r5, [sp, #0x128]
 8002452: 4628         	mov	r0, r5
 8002454: 952b         	str	r5, [sp, #0xac]
 8002456: 4631         	mov	r1, r6
 8002458: 9c35         	ldr	r4, [sp, #0xd4]
 800245a: 4622         	mov	r2, r4
 800245c: 4633         	mov	r3, r6
 800245e: f7fd ff73    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x211a
 8002462: 9018         	str	r0, [sp, #0x60]
 8002464: 912a         	str	r1, [sp, #0xa8]
 8002466: 984b         	ldr	r0, [sp, #0x12c]
 8002468: 903c         	str	r0, [sp, #0xf0]
 800246a: 4631         	mov	r1, r6
 800246c: 4622         	mov	r2, r4
 800246e: 4633         	mov	r3, r6
 8002470: f7fd ff6a    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x212c
 8002474: 460c         	mov	r4, r1
 8002476: 992a         	ldr	r1, [sp, #0xa8]
 8002478: 1840         	adds	r0, r0, r1
 800247a: 902a         	str	r0, [sp, #0xa8]
 800247c: 4174         	adcs	r4, r6
 800247e: 4628         	mov	r0, r5
 8002480: 4631         	mov	r1, r6
 8002482: 9a31         	ldr	r2, [sp, #0xc4]
 8002484: 4633         	mov	r3, r6
 8002486: f7fd ff5f    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2142
 800248a: 9a2a         	ldr	r2, [sp, #0xa8]
 800248c: 1880         	adds	r0, r0, r2
 800248e: 902a         	str	r0, [sp, #0xa8]
 8002490: 4171         	adcs	r1, r6
 8002492: 1860         	adds	r0, r4, r1
 8002494: 901b         	str	r0, [sp, #0x6c]
 8002496: 4635         	mov	r5, r6
 8002498: 4175         	adcs	r5, r6
 800249a: 983c         	ldr	r0, [sp, #0xf0]
 800249c: 4631         	mov	r1, r6
 800249e: 9c31         	ldr	r4, [sp, #0xc4]
 80024a0: 4622         	mov	r2, r4
 80024a2: 4633         	mov	r3, r6
 80024a4: f7fd ff50    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2160
 80024a8: 9a1b         	ldr	r2, [sp, #0x6c]
 80024aa: 1880         	adds	r0, r0, r2
 80024ac: 9017         	str	r0, [sp, #0x5c]
 80024ae: 4169         	adcs	r1, r5
 80024b0: 460d         	mov	r5, r1
 80024b2: 9a4c         	ldr	r2, [sp, #0x130]
 80024b4: 921b         	str	r2, [sp, #0x6c]
 80024b6: 9b4d         	ldr	r3, [sp, #0x134]
 80024b8: 931a         	str	r3, [sp, #0x68]
 80024ba: 9835         	ldr	r0, [sp, #0xd4]
 80024bc: 4621         	mov	r1, r4
 80024be: f7fd ff43    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x217a
 80024c2: 9016         	str	r0, [sp, #0x58]
 80024c4: 460c         	mov	r4, r1
 80024c6: 9824         	ldr	r0, [sp, #0x90]
 80024c8: 9925         	ldr	r1, [sp, #0x94]
 80024ca: 9a2b         	ldr	r2, [sp, #0xac]
 80024cc: 9b3c         	ldr	r3, [sp, #0xf0]
 80024ce: f7fd ff3b    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x218a
 80024d2: 460a         	mov	r2, r1
 80024d4: 9916         	ldr	r1, [sp, #0x58]
 80024d6: 1840         	adds	r0, r0, r1
 80024d8: 4162         	adcs	r2, r4
 80024da: 9917         	ldr	r1, [sp, #0x5c]
 80024dc: 180b         	adds	r3, r1, r0
 80024de: 416a         	adcs	r2, r5
 80024e0: 9819         	ldr	r0, [sp, #0x64]
 80024e2: 9918         	ldr	r1, [sp, #0x60]
 80024e4: 1840         	adds	r0, r0, r1
 80024e6: 9017         	str	r0, [sp, #0x5c]
 80024e8: 983a         	ldr	r0, [sp, #0xe8]
 80024ea: 992a         	ldr	r1, [sp, #0xa8]
 80024ec: 4141         	adcs	r1, r0
 80024ee: 912a         	str	r1, [sp, #0xa8]
 80024f0: 982c         	ldr	r0, [sp, #0xb0]
 80024f2: 4143         	adcs	r3, r0
 80024f4: 9316         	str	r3, [sp, #0x58]
 80024f6: 9839         	ldr	r0, [sp, #0xe4]
 80024f8: 4142         	adcs	r2, r0
 80024fa: 923a         	str	r2, [sp, #0xe8]
 80024fc: 9d4e         	ldr	r5, [sp, #0x138]
 80024fe: 4628         	mov	r0, r5
 8002500: 952c         	str	r5, [sp, #0xb0]
 8002502: 4631         	mov	r1, r6
 8002504: 9c36         	ldr	r4, [sp, #0xd8]
 8002506: 4622         	mov	r2, r4
 8002508: 4633         	mov	r3, r6
 800250a: f7fd ff1d    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x21c6
 800250e: 9015         	str	r0, [sp, #0x54]
 8002510: 9119         	str	r1, [sp, #0x64]
 8002512: 984f         	ldr	r0, [sp, #0x13c]
 8002514: 9039         	str	r0, [sp, #0xe4]
 8002516: 4631         	mov	r1, r6
 8002518: 4622         	mov	r2, r4
 800251a: 4633         	mov	r3, r6
 800251c: f7fd ff14    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x21d8
 8002520: 460c         	mov	r4, r1
 8002522: 9919         	ldr	r1, [sp, #0x64]
 8002524: 1840         	adds	r0, r0, r1
 8002526: 9019         	str	r0, [sp, #0x64]
 8002528: 4174         	adcs	r4, r6
 800252a: 4628         	mov	r0, r5
 800252c: 4631         	mov	r1, r6
 800252e: 9a37         	ldr	r2, [sp, #0xdc]
 8002530: 4633         	mov	r3, r6
 8002532: f7fd ff09    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x21ee
 8002536: 9a19         	ldr	r2, [sp, #0x64]
 8002538: 1880         	adds	r0, r0, r2
 800253a: 9014         	str	r0, [sp, #0x50]
 800253c: 4171         	adcs	r1, r6
 800253e: 1860         	adds	r0, r4, r1
 8002540: 9019         	str	r0, [sp, #0x64]
 8002542: 4635         	mov	r5, r6
 8002544: 4175         	adcs	r5, r6
 8002546: 9839         	ldr	r0, [sp, #0xe4]
 8002548: 4631         	mov	r1, r6
 800254a: 9c37         	ldr	r4, [sp, #0xdc]
 800254c: 4622         	mov	r2, r4
 800254e: 4633         	mov	r3, r6
 8002550: f7fd fefa    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x220c
 8002554: 9a19         	ldr	r2, [sp, #0x64]
 8002556: 1880         	adds	r0, r0, r2
 8002558: 9013         	str	r0, [sp, #0x4c]
 800255a: 4169         	adcs	r1, r5
 800255c: 9112         	str	r1, [sp, #0x48]
 800255e: 9a50         	ldr	r2, [sp, #0x140]
 8002560: 9219         	str	r2, [sp, #0x64]
 8002562: 9b51         	ldr	r3, [sp, #0x144]
 8002564: 9318         	str	r3, [sp, #0x60]
 8002566: 9836         	ldr	r0, [sp, #0xd8]
 8002568: 4621         	mov	r1, r4
 800256a: f7fd feed    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2226
 800256e: 4605         	mov	r5, r0
 8002570: 460c         	mov	r4, r1
 8002572: 9826         	ldr	r0, [sp, #0x98]
 8002574: 9927         	ldr	r1, [sp, #0x9c]
 8002576: 9a2c         	ldr	r2, [sp, #0xb0]
 8002578: 9b39         	ldr	r3, [sp, #0xe4]
 800257a: f7fd fee5    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2236
 800257e: 1940         	adds	r0, r0, r5
 8002580: 4161         	adcs	r1, r4
 8002582: 9a13         	ldr	r2, [sp, #0x4c]
 8002584: 1810         	adds	r0, r2, r0
 8002586: 9a12         	ldr	r2, [sp, #0x48]
 8002588: 4151         	adcs	r1, r2
 800258a: 9a17         	ldr	r2, [sp, #0x5c]
 800258c: 9b15         	ldr	r3, [sp, #0x54]
 800258e: 18d2         	adds	r2, r2, r3
 8002590: 9217         	str	r2, [sp, #0x5c]
 8002592: 9a2a         	ldr	r2, [sp, #0xa8]
 8002594: 9d14         	ldr	r5, [sp, #0x50]
 8002596: 4155         	adcs	r5, r2
 8002598: 9a16         	ldr	r2, [sp, #0x58]
 800259a: 4150         	adcs	r0, r2
 800259c: 9a3a         	ldr	r2, [sp, #0xe8]
 800259e: 4151         	adcs	r1, r2
 80025a0: 2413         	movs	r4, #0x13
 80025a2: 4622         	mov	r2, r4
 80025a4: 4633         	mov	r3, r6
 80025a6: f7fd fecf    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2262
 80025aa: 903a         	str	r0, [sp, #0xe8]
 80025ac: 9115         	str	r1, [sp, #0x54]
 80025ae: 4628         	mov	r0, r5
 80025b0: 4631         	mov	r1, r6
 80025b2: 4622         	mov	r2, r4
 80025b4: 4625         	mov	r5, r4
 80025b6: 9412         	str	r4, [sp, #0x48]
 80025b8: 4633         	mov	r3, r6
 80025ba: f7fd fec5    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2276
 80025be: 902a         	str	r0, [sp, #0xa8]
 80025c0: 460c         	mov	r4, r1
 80025c2: 9817         	ldr	r0, [sp, #0x5c]
 80025c4: 4631         	mov	r1, r6
 80025c6: 462a         	mov	r2, r5
 80025c8: 4633         	mov	r3, r6
 80025ca: f7fd febd    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2286
 80025ce: 900b         	str	r0, [sp, #0x2c]
 80025d0: 982a         	ldr	r0, [sp, #0xa8]
 80025d2: 1840         	adds	r0, r0, r1
 80025d4: 900c         	str	r0, [sp, #0x30]
 80025d6: 4174         	adcs	r4, r6
 80025d8: 983a         	ldr	r0, [sp, #0xe8]
 80025da: 1820         	adds	r0, r4, r0
 80025dc: 900d         	str	r0, [sp, #0x34]
 80025de: 9815         	ldr	r0, [sp, #0x54]
 80025e0: 4170         	adcs	r0, r6
 80025e2: 9015         	str	r0, [sp, #0x54]
 80025e4: 9d2e         	ldr	r5, [sp, #0xb8]
 80025e6: 4628         	mov	r0, r5
 80025e8: 4631         	mov	r1, r6
 80025ea: 9c33         	ldr	r4, [sp, #0xcc]
 80025ec: 4622         	mov	r2, r4
 80025ee: 4633         	mov	r3, r6
 80025f0: f7fd feaa    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x22ac
 80025f4: 902a         	str	r0, [sp, #0xa8]
 80025f6: 913a         	str	r1, [sp, #0xe8]
 80025f8: 983b         	ldr	r0, [sp, #0xec]
 80025fa: 4631         	mov	r1, r6
 80025fc: 4622         	mov	r2, r4
 80025fe: 4633         	mov	r3, r6
 8002600: f7fd fea2    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x22bc
 8002604: 460c         	mov	r4, r1
 8002606: 993a         	ldr	r1, [sp, #0xe8]
 8002608: 1840         	adds	r0, r0, r1
 800260a: 903a         	str	r0, [sp, #0xe8]
 800260c: 4174         	adcs	r4, r6
 800260e: 4628         	mov	r0, r5
 8002610: 4631         	mov	r1, r6
 8002612: 9d2f         	ldr	r5, [sp, #0xbc]
 8002614: 462a         	mov	r2, r5
 8002616: 4633         	mov	r3, r6
 8002618: f7fd fe96    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x22d4
 800261c: 9a3a         	ldr	r2, [sp, #0xe8]
 800261e: 1880         	adds	r0, r0, r2
 8002620: 9017         	str	r0, [sp, #0x5c]
 8002622: 4171         	adcs	r1, r6
 8002624: 1860         	adds	r0, r4, r1
 8002626: 903a         	str	r0, [sp, #0xe8]
 8002628: 4634         	mov	r4, r6
 800262a: 4174         	adcs	r4, r6
 800262c: 983b         	ldr	r0, [sp, #0xec]
 800262e: 4631         	mov	r1, r6
 8002630: 462a         	mov	r2, r5
 8002632: 4633         	mov	r3, r6
 8002634: f7fd fe88    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x22f0
 8002638: 9a3a         	ldr	r2, [sp, #0xe8]
 800263a: 1880         	adds	r0, r0, r2
 800263c: 903a         	str	r0, [sp, #0xe8]
 800263e: 4161         	adcs	r1, r4
 8002640: 9114         	str	r1, [sp, #0x50]
 8002642: 9833         	ldr	r0, [sp, #0xcc]
 8002644: 4629         	mov	r1, r5
 8002646: 9a1f         	ldr	r2, [sp, #0x7c]
 8002648: 9b1e         	ldr	r3, [sp, #0x78]
 800264a: f7fd fe7d    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2306
 800264e: 4604         	mov	r4, r0
 8002650: 460d         	mov	r5, r1
 8002652: 9820         	ldr	r0, [sp, #0x80]
 8002654: 9921         	ldr	r1, [sp, #0x84]
 8002656: 9a2e         	ldr	r2, [sp, #0xb8]
 8002658: 9b3b         	ldr	r3, [sp, #0xec]
 800265a: f7fd fe75    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2316
 800265e: 1900         	adds	r0, r0, r4
 8002660: 4169         	adcs	r1, r5
 8002662: 9a3a         	ldr	r2, [sp, #0xe8]
 8002664: 1810         	adds	r0, r2, r0
 8002666: 9016         	str	r0, [sp, #0x58]
 8002668: 9814         	ldr	r0, [sp, #0x50]
 800266a: 4141         	adcs	r1, r0
 800266c: 9114         	str	r1, [sp, #0x50]
 800266e: 9d2b         	ldr	r5, [sp, #0xac]
 8002670: 4628         	mov	r0, r5
 8002672: 4631         	mov	r1, r6
 8002674: 9c34         	ldr	r4, [sp, #0xd0]
 8002676: 4622         	mov	r2, r4
 8002678: 4633         	mov	r3, r6
 800267a: f7fd fe65    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2336
 800267e: 9013         	str	r0, [sp, #0x4c]
 8002680: 913a         	str	r1, [sp, #0xe8]
 8002682: 983c         	ldr	r0, [sp, #0xf0]
 8002684: 4631         	mov	r1, r6
 8002686: 4622         	mov	r2, r4
 8002688: 4633         	mov	r3, r6
 800268a: f7fd fe5d    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2346
 800268e: 460c         	mov	r4, r1
 8002690: 993a         	ldr	r1, [sp, #0xe8]
 8002692: 1840         	adds	r0, r0, r1
 8002694: 903a         	str	r0, [sp, #0xe8]
 8002696: 4174         	adcs	r4, r6
 8002698: 4628         	mov	r0, r5
 800269a: 4631         	mov	r1, r6
 800269c: 9a30         	ldr	r2, [sp, #0xc0]
 800269e: 4633         	mov	r3, r6
 80026a0: f7fd fe52    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x235c
 80026a4: 9a3a         	ldr	r2, [sp, #0xe8]
 80026a6: 1880         	adds	r0, r0, r2
 80026a8: 903a         	str	r0, [sp, #0xe8]
 80026aa: 4171         	adcs	r1, r6
 80026ac: 1860         	adds	r0, r4, r1
 80026ae: 9011         	str	r0, [sp, #0x44]
 80026b0: 4635         	mov	r5, r6
 80026b2: 4175         	adcs	r5, r6
 80026b4: 983c         	ldr	r0, [sp, #0xf0]
 80026b6: 4631         	mov	r1, r6
 80026b8: 9c30         	ldr	r4, [sp, #0xc0]
 80026ba: 4622         	mov	r2, r4
 80026bc: 4633         	mov	r3, r6
 80026be: f7fd fe43    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x237a
 80026c2: 9a11         	ldr	r2, [sp, #0x44]
 80026c4: 1880         	adds	r0, r0, r2
 80026c6: 9011         	str	r0, [sp, #0x44]
 80026c8: 4169         	adcs	r1, r5
 80026ca: 460d         	mov	r5, r1
 80026cc: 9834         	ldr	r0, [sp, #0xd0]
 80026ce: 4621         	mov	r1, r4
 80026d0: 9a1b         	ldr	r2, [sp, #0x6c]
 80026d2: 9b1a         	ldr	r3, [sp, #0x68]
 80026d4: f7fd fe38    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2390
 80026d8: 9010         	str	r0, [sp, #0x40]
 80026da: 460c         	mov	r4, r1
 80026dc: 9822         	ldr	r0, [sp, #0x88]
 80026de: 9923         	ldr	r1, [sp, #0x8c]
 80026e0: 9a2b         	ldr	r2, [sp, #0xac]
 80026e2: 9b3c         	ldr	r3, [sp, #0xf0]
 80026e4: f7fd fe30    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x23a0
 80026e8: 460a         	mov	r2, r1
 80026ea: 9910         	ldr	r1, [sp, #0x40]
 80026ec: 1840         	adds	r0, r0, r1
 80026ee: 4162         	adcs	r2, r4
 80026f0: 9911         	ldr	r1, [sp, #0x44]
 80026f2: 180b         	adds	r3, r1, r0
 80026f4: 416a         	adcs	r2, r5
 80026f6: 982a         	ldr	r0, [sp, #0xa8]
 80026f8: 9913         	ldr	r1, [sp, #0x4c]
 80026fa: 1808         	adds	r0, r1, r0
 80026fc: 902a         	str	r0, [sp, #0xa8]
 80026fe: 983a         	ldr	r0, [sp, #0xe8]
 8002700: 9917         	ldr	r1, [sp, #0x5c]
 8002702: 4148         	adcs	r0, r1
 8002704: 903a         	str	r0, [sp, #0xe8]
 8002706: 9816         	ldr	r0, [sp, #0x58]
 8002708: 4143         	adcs	r3, r0
 800270a: 9316         	str	r3, [sp, #0x58]
 800270c: 9814         	ldr	r0, [sp, #0x50]
 800270e: 4142         	adcs	r2, r0
 8002710: 9217         	str	r2, [sp, #0x5c]
 8002712: 9d2c         	ldr	r5, [sp, #0xb0]
 8002714: 4628         	mov	r0, r5
 8002716: 4631         	mov	r1, r6
 8002718: 9c35         	ldr	r4, [sp, #0xd4]
 800271a: 4622         	mov	r2, r4
 800271c: 4633         	mov	r3, r6
 800271e: f7fd fe13    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x23da
 8002722: 9014         	str	r0, [sp, #0x50]
 8002724: 9113         	str	r1, [sp, #0x4c]
 8002726: 9839         	ldr	r0, [sp, #0xe4]
 8002728: 4631         	mov	r1, r6
 800272a: 4622         	mov	r2, r4
 800272c: 4633         	mov	r3, r6
 800272e: f7fd fe0b    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x23ea
 8002732: 460c         	mov	r4, r1
 8002734: 9913         	ldr	r1, [sp, #0x4c]
 8002736: 1840         	adds	r0, r0, r1
 8002738: 9013         	str	r0, [sp, #0x4c]
 800273a: 4174         	adcs	r4, r6
 800273c: 4628         	mov	r0, r5
 800273e: 4631         	mov	r1, r6
 8002740: 9a31         	ldr	r2, [sp, #0xc4]
 8002742: 4633         	mov	r3, r6
 8002744: f7fd fe00    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2400
 8002748: 9a13         	ldr	r2, [sp, #0x4c]
 800274a: 1880         	adds	r0, r0, r2
 800274c: 9013         	str	r0, [sp, #0x4c]
 800274e: 4171         	adcs	r1, r6
 8002750: 1860         	adds	r0, r4, r1
 8002752: 9011         	str	r0, [sp, #0x44]
 8002754: 4635         	mov	r5, r6
 8002756: 4175         	adcs	r5, r6
 8002758: 9839         	ldr	r0, [sp, #0xe4]
 800275a: 4631         	mov	r1, r6
 800275c: 9c31         	ldr	r4, [sp, #0xc4]
 800275e: 4622         	mov	r2, r4
 8002760: 4633         	mov	r3, r6
 8002762: f7fd fdf1    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x241e
 8002766: 9a11         	ldr	r2, [sp, #0x44]
 8002768: 1880         	adds	r0, r0, r2
 800276a: 9011         	str	r0, [sp, #0x44]
 800276c: 4169         	adcs	r1, r5
 800276e: 460d         	mov	r5, r1
 8002770: 9835         	ldr	r0, [sp, #0xd4]
 8002772: 4621         	mov	r1, r4
 8002774: 9a19         	ldr	r2, [sp, #0x64]
 8002776: 9b18         	ldr	r3, [sp, #0x60]
 8002778: f7fd fde6    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2434
 800277c: 9010         	str	r0, [sp, #0x40]
 800277e: 460c         	mov	r4, r1
 8002780: 9824         	ldr	r0, [sp, #0x90]
 8002782: 9925         	ldr	r1, [sp, #0x94]
 8002784: 9a2c         	ldr	r2, [sp, #0xb0]
 8002786: 9b39         	ldr	r3, [sp, #0xe4]
 8002788: f7fd fdde    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2444
 800278c: 9a10         	ldr	r2, [sp, #0x40]
 800278e: 1880         	adds	r0, r0, r2
 8002790: 4161         	adcs	r1, r4
 8002792: 9a11         	ldr	r2, [sp, #0x44]
 8002794: 1810         	adds	r0, r2, r0
 8002796: 4169         	adcs	r1, r5
 8002798: 9a2a         	ldr	r2, [sp, #0xa8]
 800279a: 9b14         	ldr	r3, [sp, #0x50]
 800279c: 18d2         	adds	r2, r2, r3
 800279e: 922a         	str	r2, [sp, #0xa8]
 80027a0: 9a3a         	ldr	r2, [sp, #0xe8]
 80027a2: 9d13         	ldr	r5, [sp, #0x4c]
 80027a4: 4155         	adcs	r5, r2
 80027a6: 9a16         	ldr	r2, [sp, #0x58]
 80027a8: 4150         	adcs	r0, r2
 80027aa: 9a17         	ldr	r2, [sp, #0x5c]
 80027ac: 4151         	adcs	r1, r2
 80027ae: 9c12         	ldr	r4, [sp, #0x48]
 80027b0: 4622         	mov	r2, r4
 80027b2: 4633         	mov	r3, r6
 80027b4: f7fd fdc8    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2470
 80027b8: 903a         	str	r0, [sp, #0xe8]
 80027ba: 9113         	str	r1, [sp, #0x4c]
 80027bc: 4628         	mov	r0, r5
 80027be: 4631         	mov	r1, r6
 80027c0: 4622         	mov	r2, r4
 80027c2: 4633         	mov	r3, r6
 80027c4: f7fd fdc0    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2480
 80027c8: 9017         	str	r0, [sp, #0x5c]
 80027ca: 460d         	mov	r5, r1
 80027cc: 982a         	ldr	r0, [sp, #0xa8]
 80027ce: 4631         	mov	r1, r6
 80027d0: 4622         	mov	r2, r4
 80027d2: 4633         	mov	r3, r6
 80027d4: f7fd fdb8    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2490
 80027d8: 9011         	str	r0, [sp, #0x44]
 80027da: 9817         	ldr	r0, [sp, #0x5c]
 80027dc: 1840         	adds	r0, r0, r1
 80027de: 9010         	str	r0, [sp, #0x40]
 80027e0: 4175         	adcs	r5, r6
 80027e2: 983a         	ldr	r0, [sp, #0xe8]
 80027e4: 1828         	adds	r0, r5, r0
 80027e6: 900f         	str	r0, [sp, #0x3c]
 80027e8: 9813         	ldr	r0, [sp, #0x4c]
 80027ea: 4170         	adcs	r0, r6
 80027ec: 9013         	str	r0, [sp, #0x4c]
 80027ee: 9d3e         	ldr	r5, [sp, #0xf8]
 80027f0: 4628         	mov	r0, r5
 80027f2: 952a         	str	r5, [sp, #0xa8]
 80027f4: 4631         	mov	r1, r6
 80027f6: 9c36         	ldr	r4, [sp, #0xd8]
 80027f8: 4622         	mov	r2, r4
 80027fa: 4633         	mov	r3, r6
 80027fc: f7fd fda4    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x24b8
 8002800: 900a         	str	r0, [sp, #0x28]
 8002802: 9117         	str	r1, [sp, #0x5c]
 8002804: 983f         	ldr	r0, [sp, #0xfc]
 8002806: 903a         	str	r0, [sp, #0xe8]
 8002808: 4631         	mov	r1, r6
 800280a: 4622         	mov	r2, r4
 800280c: 4633         	mov	r3, r6
 800280e: f7fd fd9b    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x24ca
 8002812: 460c         	mov	r4, r1
 8002814: 9917         	ldr	r1, [sp, #0x5c]
 8002816: 1840         	adds	r0, r0, r1
 8002818: 9017         	str	r0, [sp, #0x5c]
 800281a: 4174         	adcs	r4, r6
 800281c: 4628         	mov	r0, r5
 800281e: 4631         	mov	r1, r6
 8002820: 9a37         	ldr	r2, [sp, #0xdc]
 8002822: 4633         	mov	r3, r6
 8002824: f7fd fd90    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x24e0
 8002828: 9a17         	ldr	r2, [sp, #0x5c]
 800282a: 1880         	adds	r0, r0, r2
 800282c: 9009         	str	r0, [sp, #0x24]
 800282e: 4171         	adcs	r1, r6
 8002830: 1860         	adds	r0, r4, r1
 8002832: 9017         	str	r0, [sp, #0x5c]
 8002834: 4635         	mov	r5, r6
 8002836: 4175         	adcs	r5, r6
 8002838: 983a         	ldr	r0, [sp, #0xe8]
 800283a: 4631         	mov	r1, r6
 800283c: 9c37         	ldr	r4, [sp, #0xdc]
 800283e: 4622         	mov	r2, r4
 8002840: 4633         	mov	r3, r6
 8002842: f7fd fd81    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x24fe
 8002846: 9a17         	ldr	r2, [sp, #0x5c]
 8002848: 1880         	adds	r0, r0, r2
 800284a: 9014         	str	r0, [sp, #0x50]
 800284c: 4169         	adcs	r1, r5
 800284e: 9107         	str	r1, [sp, #0x1c]
 8002850: 9a40         	ldr	r2, [sp, #0x100]
 8002852: 9217         	str	r2, [sp, #0x5c]
 8002854: 9b41         	ldr	r3, [sp, #0x104]
 8002856: 9316         	str	r3, [sp, #0x58]
 8002858: 9836         	ldr	r0, [sp, #0xd8]
 800285a: 4621         	mov	r1, r4
 800285c: f7fd fd74    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2518
 8002860: 4605         	mov	r5, r0
 8002862: 460c         	mov	r4, r1
 8002864: 9826         	ldr	r0, [sp, #0x98]
 8002866: 9927         	ldr	r1, [sp, #0x9c]
 8002868: 9a2a         	ldr	r2, [sp, #0xa8]
 800286a: 9b3a         	ldr	r3, [sp, #0xe8]
 800286c: f7fd fd6c    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2528
 8002870: 1940         	adds	r0, r0, r5
 8002872: 4161         	adcs	r1, r4
 8002874: 9a14         	ldr	r2, [sp, #0x50]
 8002876: 1810         	adds	r0, r2, r0
 8002878: 9008         	str	r0, [sp, #0x20]
 800287a: 9807         	ldr	r0, [sp, #0x1c]
 800287c: 4141         	adcs	r1, r0
 800287e: 9107         	str	r1, [sp, #0x1c]
 8002880: 9d2d         	ldr	r5, [sp, #0xb4]
 8002882: 4628         	mov	r0, r5
 8002884: 4631         	mov	r1, r6
 8002886: 9c38         	ldr	r4, [sp, #0xe0]
 8002888: 4622         	mov	r2, r4
 800288a: 4633         	mov	r3, r6
 800288c: f7fd fd5c    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2548
 8002890: 9006         	str	r0, [sp, #0x18]
 8002892: 9114         	str	r1, [sp, #0x50]
 8002894: 983d         	ldr	r0, [sp, #0xf4]
 8002896: 4631         	mov	r1, r6
 8002898: 4622         	mov	r2, r4
 800289a: 4633         	mov	r3, r6
 800289c: f7fd fd54    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2558
 80028a0: 460c         	mov	r4, r1
 80028a2: 9914         	ldr	r1, [sp, #0x50]
 80028a4: 1840         	adds	r0, r0, r1
 80028a6: 9014         	str	r0, [sp, #0x50]
 80028a8: 4174         	adcs	r4, r6
 80028aa: 4628         	mov	r0, r5
 80028ac: 4631         	mov	r1, r6
 80028ae: 9a32         	ldr	r2, [sp, #0xc8]
 80028b0: 4633         	mov	r3, r6
 80028b2: f7fd fd49    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x256e
 80028b6: 9a14         	ldr	r2, [sp, #0x50]
 80028b8: 1880         	adds	r0, r0, r2
 80028ba: 9014         	str	r0, [sp, #0x50]
 80028bc: 4171         	adcs	r1, r6
 80028be: 1860         	adds	r0, r4, r1
 80028c0: 9005         	str	r0, [sp, #0x14]
 80028c2: 4635         	mov	r5, r6
 80028c4: 4175         	adcs	r5, r6
 80028c6: 983d         	ldr	r0, [sp, #0xf4]
 80028c8: 4631         	mov	r1, r6
 80028ca: 9c32         	ldr	r4, [sp, #0xc8]
 80028cc: 4622         	mov	r2, r4
 80028ce: 4633         	mov	r3, r6
 80028d0: f7fd fd3a    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x258c
 80028d4: 9a05         	ldr	r2, [sp, #0x14]
 80028d6: 1880         	adds	r0, r0, r2
 80028d8: 9005         	str	r0, [sp, #0x14]
 80028da: 4169         	adcs	r1, r5
 80028dc: 9104         	str	r1, [sp, #0x10]
 80028de: 9838         	ldr	r0, [sp, #0xe0]
 80028e0: 4621         	mov	r1, r4
 80028e2: 9a1d         	ldr	r2, [sp, #0x74]
 80028e4: 9b1c         	ldr	r3, [sp, #0x70]
 80028e6: f7fd fd2f    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x25a2
 80028ea: 4605         	mov	r5, r0
 80028ec: 460c         	mov	r4, r1
 80028ee: 9828         	ldr	r0, [sp, #0xa0]
 80028f0: 9929         	ldr	r1, [sp, #0xa4]
 80028f2: 9a2d         	ldr	r2, [sp, #0xb4]
 80028f4: 9b3d         	ldr	r3, [sp, #0xf4]
 80028f6: f7fd fd27    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x25b2
 80028fa: 1940         	adds	r0, r0, r5
 80028fc: 4161         	adcs	r1, r4
 80028fe: 9a05         	ldr	r2, [sp, #0x14]
 8002900: 1813         	adds	r3, r2, r0
 8002902: 9804         	ldr	r0, [sp, #0x10]
 8002904: 4141         	adcs	r1, r0
 8002906: 980a         	ldr	r0, [sp, #0x28]
 8002908: 9a06         	ldr	r2, [sp, #0x18]
 800290a: 1810         	adds	r0, r2, r0
 800290c: 9a14         	ldr	r2, [sp, #0x50]
 800290e: 9c09         	ldr	r4, [sp, #0x24]
 8002910: 4162         	adcs	r2, r4
 8002912: 9c08         	ldr	r4, [sp, #0x20]
 8002914: 4163         	adcs	r3, r4
 8002916: 9c07         	ldr	r4, [sp, #0x1c]
 8002918: 4161         	adcs	r1, r4
 800291a: 9c11         	ldr	r4, [sp, #0x44]
 800291c: 1900         	adds	r0, r0, r4
 800291e: 9008         	str	r0, [sp, #0x20]
 8002920: 9810         	ldr	r0, [sp, #0x40]
 8002922: 4142         	adcs	r2, r0
 8002924: 9214         	str	r2, [sp, #0x50]
 8002926: 980f         	ldr	r0, [sp, #0x3c]
 8002928: 4143         	adcs	r3, r0
 800292a: 930a         	str	r3, [sp, #0x28]
 800292c: 9813         	ldr	r0, [sp, #0x4c]
 800292e: 4141         	adcs	r1, r0
 8002930: 9109         	str	r1, [sp, #0x24]
 8002932: 9d2b         	ldr	r5, [sp, #0xac]
 8002934: 4628         	mov	r0, r5
 8002936: 4631         	mov	r1, r6
 8002938: 9c33         	ldr	r4, [sp, #0xcc]
 800293a: 4622         	mov	r2, r4
 800293c: 4633         	mov	r3, r6
 800293e: f7fd fd03    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x25fa
 8002942: 9013         	str	r0, [sp, #0x4c]
 8002944: 9111         	str	r1, [sp, #0x44]
 8002946: 983c         	ldr	r0, [sp, #0xf0]
 8002948: 4631         	mov	r1, r6
 800294a: 4622         	mov	r2, r4
 800294c: 4633         	mov	r3, r6
 800294e: f7fd fcfb    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x260a
 8002952: 460c         	mov	r4, r1
 8002954: 9911         	ldr	r1, [sp, #0x44]
 8002956: 1840         	adds	r0, r0, r1
 8002958: 9011         	str	r0, [sp, #0x44]
 800295a: 4174         	adcs	r4, r6
 800295c: 4628         	mov	r0, r5
 800295e: 4631         	mov	r1, r6
 8002960: 9a2f         	ldr	r2, [sp, #0xbc]
 8002962: 4633         	mov	r3, r6
 8002964: f7fd fcf0    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2620
 8002968: 9a11         	ldr	r2, [sp, #0x44]
 800296a: 1880         	adds	r0, r0, r2
 800296c: 9011         	str	r0, [sp, #0x44]
 800296e: 4171         	adcs	r1, r6
 8002970: 1860         	adds	r0, r4, r1
 8002972: 9010         	str	r0, [sp, #0x40]
 8002974: 4635         	mov	r5, r6
 8002976: 4175         	adcs	r5, r6
 8002978: 983c         	ldr	r0, [sp, #0xf0]
 800297a: 4631         	mov	r1, r6
 800297c: 9c2f         	ldr	r4, [sp, #0xbc]
 800297e: 4622         	mov	r2, r4
 8002980: 4633         	mov	r3, r6
 8002982: f7fd fce1    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x263e
 8002986: 9a10         	ldr	r2, [sp, #0x40]
 8002988: 1880         	adds	r0, r0, r2
 800298a: 9010         	str	r0, [sp, #0x40]
 800298c: 4169         	adcs	r1, r5
 800298e: 910f         	str	r1, [sp, #0x3c]
 8002990: 9833         	ldr	r0, [sp, #0xcc]
 8002992: 4621         	mov	r1, r4
 8002994: 9a1b         	ldr	r2, [sp, #0x6c]
 8002996: 9b1a         	ldr	r3, [sp, #0x68]
 8002998: f7fd fcd6    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2654
 800299c: 4605         	mov	r5, r0
 800299e: 460c         	mov	r4, r1
 80029a0: 9820         	ldr	r0, [sp, #0x80]
 80029a2: 9921         	ldr	r1, [sp, #0x84]
 80029a4: 9a2b         	ldr	r2, [sp, #0xac]
 80029a6: 9b3c         	ldr	r3, [sp, #0xf0]
 80029a8: f7fd fcce    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2664
 80029ac: 1940         	adds	r0, r0, r5
 80029ae: 4161         	adcs	r1, r4
 80029b0: 9a10         	ldr	r2, [sp, #0x40]
 80029b2: 1810         	adds	r0, r2, r0
 80029b4: 9010         	str	r0, [sp, #0x40]
 80029b6: 980f         	ldr	r0, [sp, #0x3c]
 80029b8: 4141         	adcs	r1, r0
 80029ba: 910f         	str	r1, [sp, #0x3c]
 80029bc: 9d2c         	ldr	r5, [sp, #0xb0]
 80029be: 4628         	mov	r0, r5
 80029c0: 4631         	mov	r1, r6
 80029c2: 9c34         	ldr	r4, [sp, #0xd0]
 80029c4: 4622         	mov	r2, r4
 80029c6: 4633         	mov	r3, r6
 80029c8: f7fd fcbe    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2684
 80029cc: 9007         	str	r0, [sp, #0x1c]
 80029ce: 9106         	str	r1, [sp, #0x18]
 80029d0: 9839         	ldr	r0, [sp, #0xe4]
 80029d2: 4631         	mov	r1, r6
 80029d4: 4622         	mov	r2, r4
 80029d6: 4633         	mov	r3, r6
 80029d8: f7fd fcb6    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2694
 80029dc: 460c         	mov	r4, r1
 80029de: 9906         	ldr	r1, [sp, #0x18]
 80029e0: 1840         	adds	r0, r0, r1
 80029e2: 9006         	str	r0, [sp, #0x18]
 80029e4: 4174         	adcs	r4, r6
 80029e6: 4628         	mov	r0, r5
 80029e8: 4631         	mov	r1, r6
 80029ea: 9a30         	ldr	r2, [sp, #0xc0]
 80029ec: 4633         	mov	r3, r6
 80029ee: f7fd fcab    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x26aa
 80029f2: 9a06         	ldr	r2, [sp, #0x18]
 80029f4: 1880         	adds	r0, r0, r2
 80029f6: 9006         	str	r0, [sp, #0x18]
 80029f8: 4171         	adcs	r1, r6
 80029fa: 1860         	adds	r0, r4, r1
 80029fc: 9005         	str	r0, [sp, #0x14]
 80029fe: 4635         	mov	r5, r6
 8002a00: 4175         	adcs	r5, r6
 8002a02: 9839         	ldr	r0, [sp, #0xe4]
 8002a04: 4631         	mov	r1, r6
 8002a06: 9c30         	ldr	r4, [sp, #0xc0]
 8002a08: 4622         	mov	r2, r4
 8002a0a: 4633         	mov	r3, r6
 8002a0c: f7fd fc9c    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x26c8
 8002a10: 9a05         	ldr	r2, [sp, #0x14]
 8002a12: 1880         	adds	r0, r0, r2
 8002a14: 9005         	str	r0, [sp, #0x14]
 8002a16: 4169         	adcs	r1, r5
 8002a18: 9104         	str	r1, [sp, #0x10]
 8002a1a: 9834         	ldr	r0, [sp, #0xd0]
 8002a1c: 4621         	mov	r1, r4
 8002a1e: 9a19         	ldr	r2, [sp, #0x64]
 8002a20: 9b18         	ldr	r3, [sp, #0x60]
 8002a22: f7fd fc91    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x26de
 8002a26: 4605         	mov	r5, r0
 8002a28: 460c         	mov	r4, r1
 8002a2a: 9822         	ldr	r0, [sp, #0x88]
 8002a2c: 9923         	ldr	r1, [sp, #0x8c]
 8002a2e: 9a2c         	ldr	r2, [sp, #0xb0]
 8002a30: 9b39         	ldr	r3, [sp, #0xe4]
 8002a32: f7fd fc89    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x26ee
 8002a36: 1940         	adds	r0, r0, r5
 8002a38: 4161         	adcs	r1, r4
 8002a3a: 9a05         	ldr	r2, [sp, #0x14]
 8002a3c: 1810         	adds	r0, r2, r0
 8002a3e: 9a04         	ldr	r2, [sp, #0x10]
 8002a40: 4151         	adcs	r1, r2
 8002a42: 9a13         	ldr	r2, [sp, #0x4c]
 8002a44: 9b07         	ldr	r3, [sp, #0x1c]
 8002a46: 189a         	adds	r2, r3, r2
 8002a48: 9213         	str	r2, [sp, #0x4c]
 8002a4a: 9a11         	ldr	r2, [sp, #0x44]
 8002a4c: 9d06         	ldr	r5, [sp, #0x18]
 8002a4e: 4155         	adcs	r5, r2
 8002a50: 9a10         	ldr	r2, [sp, #0x40]
 8002a52: 4150         	adcs	r0, r2
 8002a54: 9a0f         	ldr	r2, [sp, #0x3c]
 8002a56: 4151         	adcs	r1, r2
 8002a58: 9c12         	ldr	r4, [sp, #0x48]
 8002a5a: 4622         	mov	r2, r4
 8002a5c: 4633         	mov	r3, r6
 8002a5e: f7fd fc73    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x271a
 8002a62: 9010         	str	r0, [sp, #0x40]
 8002a64: 9111         	str	r1, [sp, #0x44]
 8002a66: 4628         	mov	r0, r5
 8002a68: 4631         	mov	r1, r6
 8002a6a: 4622         	mov	r2, r4
 8002a6c: 4633         	mov	r3, r6
 8002a6e: f7fd fc6b    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x272a
 8002a72: 900f         	str	r0, [sp, #0x3c]
 8002a74: 460d         	mov	r5, r1
 8002a76: 9813         	ldr	r0, [sp, #0x4c]
 8002a78: 4631         	mov	r1, r6
 8002a7a: 4622         	mov	r2, r4
 8002a7c: 4633         	mov	r3, r6
 8002a7e: f7fd fc63    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x273a
 8002a82: 9007         	str	r0, [sp, #0x1c]
 8002a84: 980f         	ldr	r0, [sp, #0x3c]
 8002a86: 1840         	adds	r0, r0, r1
 8002a88: 900f         	str	r0, [sp, #0x3c]
 8002a8a: 4175         	adcs	r5, r6
 8002a8c: 9810         	ldr	r0, [sp, #0x40]
 8002a8e: 1828         	adds	r0, r5, r0
 8002a90: 9006         	str	r0, [sp, #0x18]
 8002a92: 9811         	ldr	r0, [sp, #0x44]
 8002a94: 4170         	adcs	r0, r6
 8002a96: 9011         	str	r0, [sp, #0x44]
 8002a98: 9d2a         	ldr	r5, [sp, #0xa8]
 8002a9a: 4628         	mov	r0, r5
 8002a9c: 4631         	mov	r1, r6
 8002a9e: 9c35         	ldr	r4, [sp, #0xd4]
 8002aa0: 4622         	mov	r2, r4
 8002aa2: 4633         	mov	r3, r6
 8002aa4: f7fd fc50    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2760
 8002aa8: 9013         	str	r0, [sp, #0x4c]
 8002aaa: 9110         	str	r1, [sp, #0x40]
 8002aac: 983a         	ldr	r0, [sp, #0xe8]
 8002aae: 4631         	mov	r1, r6
 8002ab0: 4622         	mov	r2, r4
 8002ab2: 4633         	mov	r3, r6
 8002ab4: f7fd fc48    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2770
 8002ab8: 460c         	mov	r4, r1
 8002aba: 9910         	ldr	r1, [sp, #0x40]
 8002abc: 1840         	adds	r0, r0, r1
 8002abe: 9010         	str	r0, [sp, #0x40]
 8002ac0: 4174         	adcs	r4, r6
 8002ac2: 4628         	mov	r0, r5
 8002ac4: 4631         	mov	r1, r6
 8002ac6: 9d31         	ldr	r5, [sp, #0xc4]
 8002ac8: 462a         	mov	r2, r5
 8002aca: 4633         	mov	r3, r6
 8002acc: f7fd fc3c    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2788
 8002ad0: 9a10         	ldr	r2, [sp, #0x40]
 8002ad2: 1880         	adds	r0, r0, r2
 8002ad4: 9005         	str	r0, [sp, #0x14]
 8002ad6: 4171         	adcs	r1, r6
 8002ad8: 1860         	adds	r0, r4, r1
 8002ada: 9010         	str	r0, [sp, #0x40]
 8002adc: 4634         	mov	r4, r6
 8002ade: 4174         	adcs	r4, r6
 8002ae0: 983a         	ldr	r0, [sp, #0xe8]
 8002ae2: 4631         	mov	r1, r6
 8002ae4: 462a         	mov	r2, r5
 8002ae6: 4633         	mov	r3, r6
 8002ae8: f7fd fc2e    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x27a4
 8002aec: 9a10         	ldr	r2, [sp, #0x40]
 8002aee: 1880         	adds	r0, r0, r2
 8002af0: 9010         	str	r0, [sp, #0x40]
 8002af2: 4161         	adcs	r1, r4
 8002af4: 9103         	str	r1, [sp, #0xc]
 8002af6: 9835         	ldr	r0, [sp, #0xd4]
 8002af8: 4629         	mov	r1, r5
 8002afa: 9a17         	ldr	r2, [sp, #0x5c]
 8002afc: 9b16         	ldr	r3, [sp, #0x58]
 8002afe: f7fd fc23    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x27ba
 8002b02: 4604         	mov	r4, r0
 8002b04: 460d         	mov	r5, r1
 8002b06: 9824         	ldr	r0, [sp, #0x90]
 8002b08: 9925         	ldr	r1, [sp, #0x94]
 8002b0a: 9a2a         	ldr	r2, [sp, #0xa8]
 8002b0c: 9b3a         	ldr	r3, [sp, #0xe8]
 8002b0e: f7fd fc1b    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x27ca
 8002b12: 1900         	adds	r0, r0, r4
 8002b14: 4169         	adcs	r1, r5
 8002b16: 9a10         	ldr	r2, [sp, #0x40]
 8002b18: 1810         	adds	r0, r2, r0
 8002b1a: 9004         	str	r0, [sp, #0x10]
 8002b1c: 9803         	ldr	r0, [sp, #0xc]
 8002b1e: 4141         	adcs	r1, r0
 8002b20: 9102         	str	r1, [sp, #0x8]
 8002b22: 9d2d         	ldr	r5, [sp, #0xb4]
 8002b24: 4628         	mov	r0, r5
 8002b26: 4631         	mov	r1, r6
 8002b28: 9c36         	ldr	r4, [sp, #0xd8]
 8002b2a: 4622         	mov	r2, r4
 8002b2c: 4633         	mov	r3, r6
 8002b2e: f7fd fc0b    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x27ea
 8002b32: 9003         	str	r0, [sp, #0xc]
 8002b34: 9110         	str	r1, [sp, #0x40]
 8002b36: 983d         	ldr	r0, [sp, #0xf4]
 8002b38: 4631         	mov	r1, r6
 8002b3a: 4622         	mov	r2, r4
 8002b3c: 4633         	mov	r3, r6
 8002b3e: f7fd fc03    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x27fa
 8002b42: 460c         	mov	r4, r1
 8002b44: 9910         	ldr	r1, [sp, #0x40]
 8002b46: 1840         	adds	r0, r0, r1
 8002b48: 9010         	str	r0, [sp, #0x40]
 8002b4a: 4174         	adcs	r4, r6
 8002b4c: 4628         	mov	r0, r5
 8002b4e: 4631         	mov	r1, r6
 8002b50: 9a37         	ldr	r2, [sp, #0xdc]
 8002b52: 4633         	mov	r3, r6
 8002b54: f7fd fbf8    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2810
 8002b58: 9a10         	ldr	r2, [sp, #0x40]
 8002b5a: 1880         	adds	r0, r0, r2
 8002b5c: 9010         	str	r0, [sp, #0x40]
 8002b5e: 4171         	adcs	r1, r6
 8002b60: 1860         	adds	r0, r4, r1
 8002b62: 9001         	str	r0, [sp, #0x4]
 8002b64: 4635         	mov	r5, r6
 8002b66: 4175         	adcs	r5, r6
 8002b68: 983d         	ldr	r0, [sp, #0xf4]
 8002b6a: 4631         	mov	r1, r6
 8002b6c: 9c37         	ldr	r4, [sp, #0xdc]
 8002b6e: 4622         	mov	r2, r4
 8002b70: 4633         	mov	r3, r6
 8002b72: f7fd fbe9    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x282e
 8002b76: 9a01         	ldr	r2, [sp, #0x4]
 8002b78: 1880         	adds	r0, r0, r2
 8002b7a: 9001         	str	r0, [sp, #0x4]
 8002b7c: 4169         	adcs	r1, r5
 8002b7e: 460d         	mov	r5, r1
 8002b80: 9836         	ldr	r0, [sp, #0xd8]
 8002b82: 4621         	mov	r1, r4
 8002b84: 9a1d         	ldr	r2, [sp, #0x74]
 8002b86: 9b1c         	ldr	r3, [sp, #0x70]
 8002b88: f7fd fbde    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2844
 8002b8c: 9000         	str	r0, [sp]
 8002b8e: 460c         	mov	r4, r1
 8002b90: 9826         	ldr	r0, [sp, #0x98]
 8002b92: 9927         	ldr	r1, [sp, #0x9c]
 8002b94: 9a2d         	ldr	r2, [sp, #0xb4]
 8002b96: 9b3d         	ldr	r3, [sp, #0xf4]
 8002b98: f7fd fbd6    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2854
 8002b9c: 460a         	mov	r2, r1
 8002b9e: 9900         	ldr	r1, [sp]
 8002ba0: 1840         	adds	r0, r0, r1
 8002ba2: 4162         	adcs	r2, r4
 8002ba4: 9901         	ldr	r1, [sp, #0x4]
 8002ba6: 180b         	adds	r3, r1, r0
 8002ba8: 416a         	adcs	r2, r5
 8002baa: 9813         	ldr	r0, [sp, #0x4c]
 8002bac: 9903         	ldr	r1, [sp, #0xc]
 8002bae: 1808         	adds	r0, r1, r0
 8002bb0: 9003         	str	r0, [sp, #0xc]
 8002bb2: 9810         	ldr	r0, [sp, #0x40]
 8002bb4: 9905         	ldr	r1, [sp, #0x14]
 8002bb6: 4148         	adcs	r0, r1
 8002bb8: 9010         	str	r0, [sp, #0x40]
 8002bba: 9804         	ldr	r0, [sp, #0x10]
 8002bbc: 4143         	adcs	r3, r0
 8002bbe: 9304         	str	r3, [sp, #0x10]
 8002bc0: 9802         	ldr	r0, [sp, #0x8]
 8002bc2: 4142         	adcs	r2, r0
 8002bc4: 9205         	str	r2, [sp, #0x14]
 8002bc6: 9d2e         	ldr	r5, [sp, #0xb8]
 8002bc8: 4628         	mov	r0, r5
 8002bca: 4631         	mov	r1, r6
 8002bcc: 9c38         	ldr	r4, [sp, #0xe0]
 8002bce: 4622         	mov	r2, r4
 8002bd0: 4633         	mov	r3, r6
 8002bd2: f7fd fbb9    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x288e
 8002bd6: 9002         	str	r0, [sp, #0x8]
 8002bd8: 9113         	str	r1, [sp, #0x4c]
 8002bda: 983b         	ldr	r0, [sp, #0xec]
 8002bdc: 4631         	mov	r1, r6
 8002bde: 4622         	mov	r2, r4
 8002be0: 4633         	mov	r3, r6
 8002be2: f7fd fbb1    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x289e
 8002be6: 460c         	mov	r4, r1
 8002be8: 9913         	ldr	r1, [sp, #0x4c]
 8002bea: 1840         	adds	r0, r0, r1
 8002bec: 9013         	str	r0, [sp, #0x4c]
 8002bee: 4174         	adcs	r4, r6
 8002bf0: 4628         	mov	r0, r5
 8002bf2: 4631         	mov	r1, r6
 8002bf4: 9a32         	ldr	r2, [sp, #0xc8]
 8002bf6: 4633         	mov	r3, r6
 8002bf8: f7fd fba6    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x28b4
 8002bfc: 9a13         	ldr	r2, [sp, #0x4c]
 8002bfe: 1880         	adds	r0, r0, r2
 8002c00: 9013         	str	r0, [sp, #0x4c]
 8002c02: 4171         	adcs	r1, r6
 8002c04: 1860         	adds	r0, r4, r1
 8002c06: 9001         	str	r0, [sp, #0x4]
 8002c08: 4635         	mov	r5, r6
 8002c0a: 4175         	adcs	r5, r6
 8002c0c: 983b         	ldr	r0, [sp, #0xec]
 8002c0e: 4631         	mov	r1, r6
 8002c10: 9c32         	ldr	r4, [sp, #0xc8]
 8002c12: 4622         	mov	r2, r4
 8002c14: 4633         	mov	r3, r6
 8002c16: f7fd fb97    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x28d2
 8002c1a: 9a01         	ldr	r2, [sp, #0x4]
 8002c1c: 1880         	adds	r0, r0, r2
 8002c1e: 9001         	str	r0, [sp, #0x4]
 8002c20: 4169         	adcs	r1, r5
 8002c22: 460d         	mov	r5, r1
 8002c24: 9838         	ldr	r0, [sp, #0xe0]
 8002c26: 4621         	mov	r1, r4
 8002c28: 9a1f         	ldr	r2, [sp, #0x7c]
 8002c2a: 9b1e         	ldr	r3, [sp, #0x78]
 8002c2c: f7fd fb8c    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x28e8
 8002c30: 9000         	str	r0, [sp]
 8002c32: 460c         	mov	r4, r1
 8002c34: 9828         	ldr	r0, [sp, #0xa0]
 8002c36: 9929         	ldr	r1, [sp, #0xa4]
 8002c38: 9a2e         	ldr	r2, [sp, #0xb8]
 8002c3a: 9b3b         	ldr	r3, [sp, #0xec]
 8002c3c: f7fd fb84    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x28f8
 8002c40: 9a00         	ldr	r2, [sp]
 8002c42: 1880         	adds	r0, r0, r2
 8002c44: 4161         	adcs	r1, r4
 8002c46: 9a01         	ldr	r2, [sp, #0x4]
 8002c48: 1813         	adds	r3, r2, r0
 8002c4a: 4169         	adcs	r1, r5
 8002c4c: 9803         	ldr	r0, [sp, #0xc]
 8002c4e: 9a02         	ldr	r2, [sp, #0x8]
 8002c50: 1880         	adds	r0, r0, r2
 8002c52: 9a13         	ldr	r2, [sp, #0x4c]
 8002c54: 9c10         	ldr	r4, [sp, #0x40]
 8002c56: 4162         	adcs	r2, r4
 8002c58: 9c04         	ldr	r4, [sp, #0x10]
 8002c5a: 4163         	adcs	r3, r4
 8002c5c: 9c05         	ldr	r4, [sp, #0x14]
 8002c5e: 4161         	adcs	r1, r4
 8002c60: 9c07         	ldr	r4, [sp, #0x1c]
 8002c62: 1900         	adds	r0, r0, r4
 8002c64: 9046         	str	r0, [sp, #0x118]
 8002c66: 980f         	ldr	r0, [sp, #0x3c]
 8002c68: 4142         	adcs	r2, r0
 8002c6a: 9213         	str	r2, [sp, #0x4c]
 8002c6c: 9806         	ldr	r0, [sp, #0x18]
 8002c6e: 4143         	adcs	r3, r0
 8002c70: 9306         	str	r3, [sp, #0x18]
 8002c72: 9811         	ldr	r0, [sp, #0x44]
 8002c74: 4141         	adcs	r1, r0
 8002c76: 9107         	str	r1, [sp, #0x1c]
 8002c78: 9d2a         	ldr	r5, [sp, #0xa8]
 8002c7a: 4628         	mov	r0, r5
 8002c7c: 4631         	mov	r1, r6
 8002c7e: 9c34         	ldr	r4, [sp, #0xd0]
 8002c80: 4622         	mov	r2, r4
 8002c82: 4633         	mov	r3, r6
 8002c84: f7fd fb60    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2940
 8002c88: 9010         	str	r0, [sp, #0x40]
 8002c8a: 9111         	str	r1, [sp, #0x44]
 8002c8c: 983a         	ldr	r0, [sp, #0xe8]
 8002c8e: 4631         	mov	r1, r6
 8002c90: 4622         	mov	r2, r4
 8002c92: 4633         	mov	r3, r6
 8002c94: f7fd fb58    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2950
 8002c98: 460c         	mov	r4, r1
 8002c9a: 9911         	ldr	r1, [sp, #0x44]
 8002c9c: 1840         	adds	r0, r0, r1
 8002c9e: 9011         	str	r0, [sp, #0x44]
 8002ca0: 4174         	adcs	r4, r6
 8002ca2: 4628         	mov	r0, r5
 8002ca4: 4631         	mov	r1, r6
 8002ca6: 9d30         	ldr	r5, [sp, #0xc0]
 8002ca8: 462a         	mov	r2, r5
 8002caa: 4633         	mov	r3, r6
 8002cac: f7fd fb4c    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2968
 8002cb0: 9a11         	ldr	r2, [sp, #0x44]
 8002cb2: 1880         	adds	r0, r0, r2
 8002cb4: 900f         	str	r0, [sp, #0x3c]
 8002cb6: 4171         	adcs	r1, r6
 8002cb8: 1860         	adds	r0, r4, r1
 8002cba: 9011         	str	r0, [sp, #0x44]
 8002cbc: 4634         	mov	r4, r6
 8002cbe: 4174         	adcs	r4, r6
 8002cc0: 983a         	ldr	r0, [sp, #0xe8]
 8002cc2: 4631         	mov	r1, r6
 8002cc4: 462a         	mov	r2, r5
 8002cc6: 4633         	mov	r3, r6
 8002cc8: f7fd fb3e    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2984
 8002ccc: 9a11         	ldr	r2, [sp, #0x44]
 8002cce: 1880         	adds	r0, r0, r2
 8002cd0: 9011         	str	r0, [sp, #0x44]
 8002cd2: 4161         	adcs	r1, r4
 8002cd4: 9104         	str	r1, [sp, #0x10]
 8002cd6: 9834         	ldr	r0, [sp, #0xd0]
 8002cd8: 4629         	mov	r1, r5
 8002cda: 9a17         	ldr	r2, [sp, #0x5c]
 8002cdc: 9b16         	ldr	r3, [sp, #0x58]
 8002cde: f7fd fb33    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x299a
 8002ce2: 4604         	mov	r4, r0
 8002ce4: 460d         	mov	r5, r1
 8002ce6: 9822         	ldr	r0, [sp, #0x88]
 8002ce8: 9923         	ldr	r1, [sp, #0x8c]
 8002cea: 9a2a         	ldr	r2, [sp, #0xa8]
 8002cec: 9b3a         	ldr	r3, [sp, #0xe8]
 8002cee: f7fd fb2b    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x29aa
 8002cf2: 1900         	adds	r0, r0, r4
 8002cf4: 4169         	adcs	r1, r5
 8002cf6: 9a11         	ldr	r2, [sp, #0x44]
 8002cf8: 1810         	adds	r0, r2, r0
 8002cfa: 9005         	str	r0, [sp, #0x14]
 8002cfc: 9804         	ldr	r0, [sp, #0x10]
 8002cfe: 4141         	adcs	r1, r0
 8002d00: 9104         	str	r1, [sp, #0x10]
 8002d02: 9d2d         	ldr	r5, [sp, #0xb4]
 8002d04: 4628         	mov	r0, r5
 8002d06: 4631         	mov	r1, r6
 8002d08: 9c35         	ldr	r4, [sp, #0xd4]
 8002d0a: 4622         	mov	r2, r4
 8002d0c: 4633         	mov	r3, r6
 8002d0e: f7fd fb1b    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x29ca
 8002d12: 9003         	str	r0, [sp, #0xc]
 8002d14: 9111         	str	r1, [sp, #0x44]
 8002d16: 983d         	ldr	r0, [sp, #0xf4]
 8002d18: 4631         	mov	r1, r6
 8002d1a: 4622         	mov	r2, r4
 8002d1c: 4633         	mov	r3, r6
 8002d1e: f7fd fb13    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x29da
 8002d22: 460c         	mov	r4, r1
 8002d24: 9911         	ldr	r1, [sp, #0x44]
 8002d26: 1840         	adds	r0, r0, r1
 8002d28: 9011         	str	r0, [sp, #0x44]
 8002d2a: 4174         	adcs	r4, r6
 8002d2c: 4628         	mov	r0, r5
 8002d2e: 4631         	mov	r1, r6
 8002d30: 9a31         	ldr	r2, [sp, #0xc4]
 8002d32: 4633         	mov	r3, r6
 8002d34: f7fd fb08    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x29f0
 8002d38: 9a11         	ldr	r2, [sp, #0x44]
 8002d3a: 1880         	adds	r0, r0, r2
 8002d3c: 9011         	str	r0, [sp, #0x44]
 8002d3e: 4171         	adcs	r1, r6
 8002d40: 1860         	adds	r0, r4, r1
 8002d42: 9002         	str	r0, [sp, #0x8]
 8002d44: 4635         	mov	r5, r6
 8002d46: 4175         	adcs	r5, r6
 8002d48: 983d         	ldr	r0, [sp, #0xf4]
 8002d4a: 4631         	mov	r1, r6
 8002d4c: 9c31         	ldr	r4, [sp, #0xc4]
 8002d4e: 4622         	mov	r2, r4
 8002d50: 4633         	mov	r3, r6
 8002d52: f7fd faf9    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2a0e
 8002d56: 9a02         	ldr	r2, [sp, #0x8]
 8002d58: 1880         	adds	r0, r0, r2
 8002d5a: 9002         	str	r0, [sp, #0x8]
 8002d5c: 4169         	adcs	r1, r5
 8002d5e: 460d         	mov	r5, r1
 8002d60: 9835         	ldr	r0, [sp, #0xd4]
 8002d62: 4621         	mov	r1, r4
 8002d64: 9a1d         	ldr	r2, [sp, #0x74]
 8002d66: 9b1c         	ldr	r3, [sp, #0x70]
 8002d68: f7fd faee    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2a24
 8002d6c: 9001         	str	r0, [sp, #0x4]
 8002d6e: 460c         	mov	r4, r1
 8002d70: 9824         	ldr	r0, [sp, #0x90]
 8002d72: 9925         	ldr	r1, [sp, #0x94]
 8002d74: 9a2d         	ldr	r2, [sp, #0xb4]
 8002d76: 9b3d         	ldr	r3, [sp, #0xf4]
 8002d78: f7fd fae6    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2a34
 8002d7c: 460a         	mov	r2, r1
 8002d7e: 9901         	ldr	r1, [sp, #0x4]
 8002d80: 1840         	adds	r0, r0, r1
 8002d82: 4162         	adcs	r2, r4
 8002d84: 9902         	ldr	r1, [sp, #0x8]
 8002d86: 180b         	adds	r3, r1, r0
 8002d88: 416a         	adcs	r2, r5
 8002d8a: 9810         	ldr	r0, [sp, #0x40]
 8002d8c: 9903         	ldr	r1, [sp, #0xc]
 8002d8e: 1808         	adds	r0, r1, r0
 8002d90: 9010         	str	r0, [sp, #0x40]
 8002d92: 9811         	ldr	r0, [sp, #0x44]
 8002d94: 990f         	ldr	r1, [sp, #0x3c]
 8002d96: 4148         	adcs	r0, r1
 8002d98: 9011         	str	r0, [sp, #0x44]
 8002d9a: 9805         	ldr	r0, [sp, #0x14]
 8002d9c: 4143         	adcs	r3, r0
 8002d9e: 9303         	str	r3, [sp, #0xc]
 8002da0: 9804         	ldr	r0, [sp, #0x10]
 8002da2: 4142         	adcs	r2, r0
 8002da4: 9204         	str	r2, [sp, #0x10]
 8002da6: 9d2e         	ldr	r5, [sp, #0xb8]
 8002da8: 4628         	mov	r0, r5
 8002daa: 4631         	mov	r1, r6
 8002dac: 9c36         	ldr	r4, [sp, #0xd8]
 8002dae: 4622         	mov	r2, r4
 8002db0: 4633         	mov	r3, r6
 8002db2: f7fd fac9    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2a6e
 8002db6: 9005         	str	r0, [sp, #0x14]
 8002db8: 910f         	str	r1, [sp, #0x3c]
 8002dba: 983b         	ldr	r0, [sp, #0xec]
 8002dbc: 4631         	mov	r1, r6
 8002dbe: 4622         	mov	r2, r4
 8002dc0: 4633         	mov	r3, r6
 8002dc2: f7fd fac1    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2a7e
 8002dc6: 460c         	mov	r4, r1
 8002dc8: 990f         	ldr	r1, [sp, #0x3c]
 8002dca: 1840         	adds	r0, r0, r1
 8002dcc: 900f         	str	r0, [sp, #0x3c]
 8002dce: 4174         	adcs	r4, r6
 8002dd0: 4628         	mov	r0, r5
 8002dd2: 4631         	mov	r1, r6
 8002dd4: 9a37         	ldr	r2, [sp, #0xdc]
 8002dd6: 4633         	mov	r3, r6
 8002dd8: f7fd fab6    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2a94
 8002ddc: 9a0f         	ldr	r2, [sp, #0x3c]
 8002dde: 1880         	adds	r0, r0, r2
 8002de0: 900f         	str	r0, [sp, #0x3c]
 8002de2: 4171         	adcs	r1, r6
 8002de4: 1860         	adds	r0, r4, r1
 8002de6: 9002         	str	r0, [sp, #0x8]
 8002de8: 4635         	mov	r5, r6
 8002dea: 4175         	adcs	r5, r6
 8002dec: 983b         	ldr	r0, [sp, #0xec]
 8002dee: 4631         	mov	r1, r6
 8002df0: 9c37         	ldr	r4, [sp, #0xdc]
 8002df2: 4622         	mov	r2, r4
 8002df4: 4633         	mov	r3, r6
 8002df6: f7fd faa7    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2ab2
 8002dfa: 9a02         	ldr	r2, [sp, #0x8]
 8002dfc: 1880         	adds	r0, r0, r2
 8002dfe: 9002         	str	r0, [sp, #0x8]
 8002e00: 4169         	adcs	r1, r5
 8002e02: 460d         	mov	r5, r1
 8002e04: 9836         	ldr	r0, [sp, #0xd8]
 8002e06: 4621         	mov	r1, r4
 8002e08: 9a1f         	ldr	r2, [sp, #0x7c]
 8002e0a: 9b1e         	ldr	r3, [sp, #0x78]
 8002e0c: f7fd fa9c    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2ac8
 8002e10: 9001         	str	r0, [sp, #0x4]
 8002e12: 460c         	mov	r4, r1
 8002e14: 9826         	ldr	r0, [sp, #0x98]
 8002e16: 9927         	ldr	r1, [sp, #0x9c]
 8002e18: 9a2e         	ldr	r2, [sp, #0xb8]
 8002e1a: 9b3b         	ldr	r3, [sp, #0xec]
 8002e1c: f7fd fa94    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2ad8
 8002e20: 460a         	mov	r2, r1
 8002e22: 9901         	ldr	r1, [sp, #0x4]
 8002e24: 1840         	adds	r0, r0, r1
 8002e26: 4162         	adcs	r2, r4
 8002e28: 9902         	ldr	r1, [sp, #0x8]
 8002e2a: 180b         	adds	r3, r1, r0
 8002e2c: 416a         	adcs	r2, r5
 8002e2e: 9810         	ldr	r0, [sp, #0x40]
 8002e30: 9905         	ldr	r1, [sp, #0x14]
 8002e32: 1840         	adds	r0, r0, r1
 8002e34: 9005         	str	r0, [sp, #0x14]
 8002e36: 9811         	ldr	r0, [sp, #0x44]
 8002e38: 990f         	ldr	r1, [sp, #0x3c]
 8002e3a: 4141         	adcs	r1, r0
 8002e3c: 910f         	str	r1, [sp, #0x3c]
 8002e3e: 9803         	ldr	r0, [sp, #0xc]
 8002e40: 4143         	adcs	r3, r0
 8002e42: 9303         	str	r3, [sp, #0xc]
 8002e44: 9804         	ldr	r0, [sp, #0x10]
 8002e46: 4142         	adcs	r2, r0
 8002e48: 9211         	str	r2, [sp, #0x44]
 8002e4a: 9d2b         	ldr	r5, [sp, #0xac]
 8002e4c: 4628         	mov	r0, r5
 8002e4e: 4631         	mov	r1, r6
 8002e50: 9c38         	ldr	r4, [sp, #0xe0]
 8002e52: 4622         	mov	r2, r4
 8002e54: 4633         	mov	r3, r6
 8002e56: f7fd fa77    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2b12
 8002e5a: 9004         	str	r0, [sp, #0x10]
 8002e5c: 9110         	str	r1, [sp, #0x40]
 8002e5e: 983c         	ldr	r0, [sp, #0xf0]
 8002e60: 4631         	mov	r1, r6
 8002e62: 4622         	mov	r2, r4
 8002e64: 4633         	mov	r3, r6
 8002e66: f7fd fa6f    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2b22
 8002e6a: 460c         	mov	r4, r1
 8002e6c: 9910         	ldr	r1, [sp, #0x40]
 8002e6e: 1840         	adds	r0, r0, r1
 8002e70: 9010         	str	r0, [sp, #0x40]
 8002e72: 4174         	adcs	r4, r6
 8002e74: 4628         	mov	r0, r5
 8002e76: 4631         	mov	r1, r6
 8002e78: 9a32         	ldr	r2, [sp, #0xc8]
 8002e7a: 4633         	mov	r3, r6
 8002e7c: f7fd fa64    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2b38
 8002e80: 9a10         	ldr	r2, [sp, #0x40]
 8002e82: 1880         	adds	r0, r0, r2
 8002e84: 9010         	str	r0, [sp, #0x40]
 8002e86: 4171         	adcs	r1, r6
 8002e88: 1860         	adds	r0, r4, r1
 8002e8a: 9002         	str	r0, [sp, #0x8]
 8002e8c: 4635         	mov	r5, r6
 8002e8e: 4175         	adcs	r5, r6
 8002e90: 983c         	ldr	r0, [sp, #0xf0]
 8002e92: 4631         	mov	r1, r6
 8002e94: 9c32         	ldr	r4, [sp, #0xc8]
 8002e96: 4622         	mov	r2, r4
 8002e98: 4633         	mov	r3, r6
 8002e9a: f7fd fa55    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2b56
 8002e9e: 9a02         	ldr	r2, [sp, #0x8]
 8002ea0: 1880         	adds	r0, r0, r2
 8002ea2: 9002         	str	r0, [sp, #0x8]
 8002ea4: 4169         	adcs	r1, r5
 8002ea6: 9101         	str	r1, [sp, #0x4]
 8002ea8: 9838         	ldr	r0, [sp, #0xe0]
 8002eaa: 4621         	mov	r1, r4
 8002eac: 9a1b         	ldr	r2, [sp, #0x6c]
 8002eae: 9b1a         	ldr	r3, [sp, #0x68]
 8002eb0: f7fd fa4a    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2b6c
 8002eb4: 4605         	mov	r5, r0
 8002eb6: 460c         	mov	r4, r1
 8002eb8: 9828         	ldr	r0, [sp, #0xa0]
 8002eba: 9929         	ldr	r1, [sp, #0xa4]
 8002ebc: 9a2b         	ldr	r2, [sp, #0xac]
 8002ebe: 9b3c         	ldr	r3, [sp, #0xf0]
 8002ec0: f7fd fa42    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2b7c
 8002ec4: 1940         	adds	r0, r0, r5
 8002ec6: 4161         	adcs	r1, r4
 8002ec8: 9a02         	ldr	r2, [sp, #0x8]
 8002eca: 1813         	adds	r3, r2, r0
 8002ecc: 9801         	ldr	r0, [sp, #0x4]
 8002ece: 4141         	adcs	r1, r0
 8002ed0: 9805         	ldr	r0, [sp, #0x14]
 8002ed2: 9a04         	ldr	r2, [sp, #0x10]
 8002ed4: 1880         	adds	r0, r0, r2
 8002ed6: 9005         	str	r0, [sp, #0x14]
 8002ed8: 9810         	ldr	r0, [sp, #0x40]
 8002eda: 9a0f         	ldr	r2, [sp, #0x3c]
 8002edc: 4150         	adcs	r0, r2
 8002ede: 9010         	str	r0, [sp, #0x40]
 8002ee0: 9803         	ldr	r0, [sp, #0xc]
 8002ee2: 4143         	adcs	r3, r0
 8002ee4: 9303         	str	r3, [sp, #0xc]
 8002ee6: 9811         	ldr	r0, [sp, #0x44]
 8002ee8: 4141         	adcs	r1, r0
 8002eea: 9104         	str	r1, [sp, #0x10]
 8002eec: 982f         	ldr	r0, [sp, #0xbc]
 8002eee: 4631         	mov	r1, r6
 8002ef0: 9c2c         	ldr	r4, [sp, #0xb0]
 8002ef2: 4622         	mov	r2, r4
 8002ef4: 4633         	mov	r3, r6
 8002ef6: f7fd fa27    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2bb2
 8002efa: 9002         	str	r0, [sp, #0x8]
 8002efc: 9111         	str	r1, [sp, #0x44]
 8002efe: 9d33         	ldr	r5, [sp, #0xcc]
 8002f00: 4628         	mov	r0, r5
 8002f02: 4631         	mov	r1, r6
 8002f04: 4622         	mov	r2, r4
 8002f06: 4633         	mov	r3, r6
 8002f08: f7fd fa1e    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2bc4
 8002f0c: 900f         	str	r0, [sp, #0x3c]
 8002f0e: 9802         	ldr	r0, [sp, #0x8]
 8002f10: 1840         	adds	r0, r0, r1
 8002f12: 9002         	str	r0, [sp, #0x8]
 8002f14: 9811         	ldr	r0, [sp, #0x44]
 8002f16: 4170         	adcs	r0, r6
 8002f18: 9011         	str	r0, [sp, #0x44]
 8002f1a: 4628         	mov	r0, r5
 8002f1c: 4631         	mov	r1, r6
 8002f1e: 9c39         	ldr	r4, [sp, #0xe4]
 8002f20: 4622         	mov	r2, r4
 8002f22: 4633         	mov	r3, r6
 8002f24: f7fd fa10    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2be0
 8002f28: 9a02         	ldr	r2, [sp, #0x8]
 8002f2a: 1880         	adds	r0, r0, r2
 8002f2c: 9002         	str	r0, [sp, #0x8]
 8002f2e: 4171         	adcs	r1, r6
 8002f30: 9811         	ldr	r0, [sp, #0x44]
 8002f32: 1840         	adds	r0, r0, r1
 8002f34: 9011         	str	r0, [sp, #0x44]
 8002f36: 4635         	mov	r5, r6
 8002f38: 4175         	adcs	r5, r6
 8002f3a: 982f         	ldr	r0, [sp, #0xbc]
 8002f3c: 4631         	mov	r1, r6
 8002f3e: 4622         	mov	r2, r4
 8002f40: 4633         	mov	r3, r6
 8002f42: f7fd fa01    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2bfe
 8002f46: 9a11         	ldr	r2, [sp, #0x44]
 8002f48: 1880         	adds	r0, r0, r2
 8002f4a: 9011         	str	r0, [sp, #0x44]
 8002f4c: 4169         	adcs	r1, r5
 8002f4e: 9101         	str	r1, [sp, #0x4]
 8002f50: 982c         	ldr	r0, [sp, #0xb0]
 8002f52: 4621         	mov	r1, r4
 8002f54: 9a20         	ldr	r2, [sp, #0x80]
 8002f56: 9b21         	ldr	r3, [sp, #0x84]
 8002f58: f7fd f9f6    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2c14
 8002f5c: 4605         	mov	r5, r0
 8002f5e: 460c         	mov	r4, r1
 8002f60: 9819         	ldr	r0, [sp, #0x64]
 8002f62: 9918         	ldr	r1, [sp, #0x60]
 8002f64: 9a33         	ldr	r2, [sp, #0xcc]
 8002f66: 9b2f         	ldr	r3, [sp, #0xbc]
 8002f68: f7fd f9ee    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2c24
 8002f6c: 1940         	adds	r0, r0, r5
 8002f6e: 4161         	adcs	r1, r4
 8002f70: 9a11         	ldr	r2, [sp, #0x44]
 8002f72: 1810         	adds	r0, r2, r0
 8002f74: 9a01         	ldr	r2, [sp, #0x4]
 8002f76: 4151         	adcs	r1, r2
 8002f78: 9d12         	ldr	r5, [sp, #0x48]
 8002f7a: 462a         	mov	r2, r5
 8002f7c: 4633         	mov	r3, r6
 8002f7e: f7fd f9e3    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2c3a
 8002f82: 9001         	str	r0, [sp, #0x4]
 8002f84: 9111         	str	r1, [sp, #0x44]
 8002f86: 9802         	ldr	r0, [sp, #0x8]
 8002f88: 4631         	mov	r1, r6
 8002f8a: 462a         	mov	r2, r5
 8002f8c: 4633         	mov	r3, r6
 8002f8e: f7fd f9db    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2c4a
 8002f92: 9002         	str	r0, [sp, #0x8]
 8002f94: 460c         	mov	r4, r1
 8002f96: 980f         	ldr	r0, [sp, #0x3c]
 8002f98: 4631         	mov	r1, r6
 8002f9a: 462a         	mov	r2, r5
 8002f9c: 4633         	mov	r3, r6
 8002f9e: f7fd f9d3    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2c5a
 8002fa2: 9a02         	ldr	r2, [sp, #0x8]
 8002fa4: 1853         	adds	r3, r2, r1
 8002fa6: 4174         	adcs	r4, r6
 8002fa8: 9901         	ldr	r1, [sp, #0x4]
 8002faa: 1862         	adds	r2, r4, r1
 8002fac: 9911         	ldr	r1, [sp, #0x44]
 8002fae: 4171         	adcs	r1, r6
 8002fb0: 9c05         	ldr	r4, [sp, #0x14]
 8002fb2: 1820         	adds	r0, r4, r0
 8002fb4: 900f         	str	r0, [sp, #0x3c]
 8002fb6: 9810         	ldr	r0, [sp, #0x40]
 8002fb8: 4143         	adcs	r3, r0
 8002fba: 9310         	str	r3, [sp, #0x40]
 8002fbc: 9803         	ldr	r0, [sp, #0xc]
 8002fbe: 4142         	adcs	r2, r0
 8002fc0: 9212         	str	r2, [sp, #0x48]
 8002fc2: 9804         	ldr	r0, [sp, #0x10]
 8002fc4: 4141         	adcs	r1, r0
 8002fc6: 9111         	str	r1, [sp, #0x44]
 8002fc8: 9d2a         	ldr	r5, [sp, #0xa8]
 8002fca: 4628         	mov	r0, r5
 8002fcc: 4631         	mov	r1, r6
 8002fce: 9c33         	ldr	r4, [sp, #0xcc]
 8002fd0: 4622         	mov	r2, r4
 8002fd2: 4633         	mov	r3, r6
 8002fd4: f7fd f9b8    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2c90
 8002fd8: 9005         	str	r0, [sp, #0x14]
 8002fda: 9104         	str	r1, [sp, #0x10]
 8002fdc: 983a         	ldr	r0, [sp, #0xe8]
 8002fde: 4631         	mov	r1, r6
 8002fe0: 4622         	mov	r2, r4
 8002fe2: 4633         	mov	r3, r6
 8002fe4: f7fd f9b0    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2ca0
 8002fe8: 460c         	mov	r4, r1
 8002fea: 9904         	ldr	r1, [sp, #0x10]
 8002fec: 1840         	adds	r0, r0, r1
 8002fee: 9004         	str	r0, [sp, #0x10]
 8002ff0: 4174         	adcs	r4, r6
 8002ff2: 4628         	mov	r0, r5
 8002ff4: 4631         	mov	r1, r6
 8002ff6: 9a2f         	ldr	r2, [sp, #0xbc]
 8002ff8: 4633         	mov	r3, r6
 8002ffa: f7fd f9a5    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2cb6
 8002ffe: 9a04         	ldr	r2, [sp, #0x10]
 8003000: 1880         	adds	r0, r0, r2
 8003002: 9004         	str	r0, [sp, #0x10]
 8003004: 4171         	adcs	r1, r6
 8003006: 1860         	adds	r0, r4, r1
 8003008: 9003         	str	r0, [sp, #0xc]
 800300a: 4635         	mov	r5, r6
 800300c: 4175         	adcs	r5, r6
 800300e: 983a         	ldr	r0, [sp, #0xe8]
 8003010: 4631         	mov	r1, r6
 8003012: 9c2f         	ldr	r4, [sp, #0xbc]
 8003014: 4622         	mov	r2, r4
 8003016: 4633         	mov	r3, r6
 8003018: f7fd f996    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2cd4
 800301c: 9a03         	ldr	r2, [sp, #0xc]
 800301e: 1880         	adds	r0, r0, r2
 8003020: 9003         	str	r0, [sp, #0xc]
 8003022: 4169         	adcs	r1, r5
 8003024: 9102         	str	r1, [sp, #0x8]
 8003026: 9833         	ldr	r0, [sp, #0xcc]
 8003028: 4621         	mov	r1, r4
 800302a: 9a17         	ldr	r2, [sp, #0x5c]
 800302c: 9b16         	ldr	r3, [sp, #0x58]
 800302e: f7fd f98b    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2cea
 8003032: 4605         	mov	r5, r0
 8003034: 460c         	mov	r4, r1
 8003036: 9820         	ldr	r0, [sp, #0x80]
 8003038: 9921         	ldr	r1, [sp, #0x84]
 800303a: 9a2a         	ldr	r2, [sp, #0xa8]
 800303c: 9b3a         	ldr	r3, [sp, #0xe8]
 800303e: f7fd f983    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2cfa
 8003042: 1940         	adds	r0, r0, r5
 8003044: 4161         	adcs	r1, r4
 8003046: 9a03         	ldr	r2, [sp, #0xc]
 8003048: 1810         	adds	r0, r2, r0
 800304a: 902f         	str	r0, [sp, #0xbc]
 800304c: 9802         	ldr	r0, [sp, #0x8]
 800304e: 4141         	adcs	r1, r0
 8003050: 9121         	str	r1, [sp, #0x84]
 8003052: 9d2d         	ldr	r5, [sp, #0xb4]
 8003054: 4628         	mov	r0, r5
 8003056: 4631         	mov	r1, r6
 8003058: 9c34         	ldr	r4, [sp, #0xd0]
 800305a: 4622         	mov	r2, r4
 800305c: 4633         	mov	r3, r6
 800305e: f7fd f973    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2d1a
 8003062: 9020         	str	r0, [sp, #0x80]
 8003064: 9133         	str	r1, [sp, #0xcc]
 8003066: 983d         	ldr	r0, [sp, #0xf4]
 8003068: 4631         	mov	r1, r6
 800306a: 4622         	mov	r2, r4
 800306c: 4633         	mov	r3, r6
 800306e: f7fd f96b    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2d2a
 8003072: 460c         	mov	r4, r1
 8003074: 9933         	ldr	r1, [sp, #0xcc]
 8003076: 1840         	adds	r0, r0, r1
 8003078: 9033         	str	r0, [sp, #0xcc]
 800307a: 4174         	adcs	r4, r6
 800307c: 4628         	mov	r0, r5
 800307e: 4631         	mov	r1, r6
 8003080: 9d30         	ldr	r5, [sp, #0xc0]
 8003082: 462a         	mov	r2, r5
 8003084: 4633         	mov	r3, r6
 8003086: f7fd f95f    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2d42
 800308a: 9a33         	ldr	r2, [sp, #0xcc]
 800308c: 1880         	adds	r0, r0, r2
 800308e: 9033         	str	r0, [sp, #0xcc]
 8003090: 4171         	adcs	r1, r6
 8003092: 1860         	adds	r0, r4, r1
 8003094: 9003         	str	r0, [sp, #0xc]
 8003096: 4634         	mov	r4, r6
 8003098: 4174         	adcs	r4, r6
 800309a: 983d         	ldr	r0, [sp, #0xf4]
 800309c: 4631         	mov	r1, r6
 800309e: 462a         	mov	r2, r5
 80030a0: 4633         	mov	r3, r6
 80030a2: f7fd f951    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2d5e
 80030a6: 460d         	mov	r5, r1
 80030a8: 9903         	ldr	r1, [sp, #0xc]
 80030aa: 1840         	adds	r0, r0, r1
 80030ac: 9003         	str	r0, [sp, #0xc]
 80030ae: 4165         	adcs	r5, r4
 80030b0: 9834         	ldr	r0, [sp, #0xd0]
 80030b2: 9930         	ldr	r1, [sp, #0xc0]
 80030b4: 9a1d         	ldr	r2, [sp, #0x74]
 80030b6: 9b1c         	ldr	r3, [sp, #0x70]
 80030b8: f7fd f946    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2d74
 80030bc: 4604         	mov	r4, r0
 80030be: 9134         	str	r1, [sp, #0xd0]
 80030c0: 9822         	ldr	r0, [sp, #0x88]
 80030c2: 9923         	ldr	r1, [sp, #0x8c]
 80030c4: 9a2d         	ldr	r2, [sp, #0xb4]
 80030c6: 9b3d         	ldr	r3, [sp, #0xf4]
 80030c8: f7fd f93e    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2d84
 80030cc: 460a         	mov	r2, r1
 80030ce: 1900         	adds	r0, r0, r4
 80030d0: 9934         	ldr	r1, [sp, #0xd0]
 80030d2: 414a         	adcs	r2, r1
 80030d4: 9903         	ldr	r1, [sp, #0xc]
 80030d6: 180b         	adds	r3, r1, r0
 80030d8: 416a         	adcs	r2, r5
 80030da: 9805         	ldr	r0, [sp, #0x14]
 80030dc: 9920         	ldr	r1, [sp, #0x80]
 80030de: 1808         	adds	r0, r1, r0
 80030e0: 903d         	str	r0, [sp, #0xf4]
 80030e2: 9833         	ldr	r0, [sp, #0xcc]
 80030e4: 9904         	ldr	r1, [sp, #0x10]
 80030e6: 4148         	adcs	r0, r1
 80030e8: 9033         	str	r0, [sp, #0xcc]
 80030ea: 982f         	ldr	r0, [sp, #0xbc]
 80030ec: 4143         	adcs	r3, r0
 80030ee: 932f         	str	r3, [sp, #0xbc]
 80030f0: 9821         	ldr	r0, [sp, #0x84]
 80030f2: 4142         	adcs	r2, r0
 80030f4: 9230         	str	r2, [sp, #0xc0]
 80030f6: 9d2e         	ldr	r5, [sp, #0xb8]
 80030f8: 4628         	mov	r0, r5
 80030fa: 4631         	mov	r1, r6
 80030fc: 9c35         	ldr	r4, [sp, #0xd4]
 80030fe: 4622         	mov	r2, r4
 8003100: 4633         	mov	r3, r6
 8003102: f7fd f921    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2dbe
 8003106: 902d         	str	r0, [sp, #0xb4]
 8003108: 9134         	str	r1, [sp, #0xd0]
 800310a: 983b         	ldr	r0, [sp, #0xec]
 800310c: 4631         	mov	r1, r6
 800310e: 4622         	mov	r2, r4
 8003110: 4633         	mov	r3, r6
 8003112: f7fd f919    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2dce
 8003116: 460c         	mov	r4, r1
 8003118: 9934         	ldr	r1, [sp, #0xd0]
 800311a: 1840         	adds	r0, r0, r1
 800311c: 9034         	str	r0, [sp, #0xd0]
 800311e: 4174         	adcs	r4, r6
 8003120: 4628         	mov	r0, r5
 8003122: 4631         	mov	r1, r6
 8003124: 9a31         	ldr	r2, [sp, #0xc4]
 8003126: 4633         	mov	r3, r6
 8003128: f7fd f90e    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2de4
 800312c: 9a34         	ldr	r2, [sp, #0xd0]
 800312e: 1880         	adds	r0, r0, r2
 8003130: 9034         	str	r0, [sp, #0xd0]
 8003132: 4171         	adcs	r1, r6
 8003134: 1860         	adds	r0, r4, r1
 8003136: 9023         	str	r0, [sp, #0x8c]
 8003138: 4635         	mov	r5, r6
 800313a: 4175         	adcs	r5, r6
 800313c: 983b         	ldr	r0, [sp, #0xec]
 800313e: 4631         	mov	r1, r6
 8003140: 9c31         	ldr	r4, [sp, #0xc4]
 8003142: 4622         	mov	r2, r4
 8003144: 4633         	mov	r3, r6
 8003146: f7fd f8ff    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2e02
 800314a: 9a23         	ldr	r2, [sp, #0x8c]
 800314c: 1880         	adds	r0, r0, r2
 800314e: 9023         	str	r0, [sp, #0x8c]
 8003150: 4169         	adcs	r1, r5
 8003152: 460d         	mov	r5, r1
 8003154: 9835         	ldr	r0, [sp, #0xd4]
 8003156: 4621         	mov	r1, r4
 8003158: 9a1f         	ldr	r2, [sp, #0x7c]
 800315a: 9b1e         	ldr	r3, [sp, #0x78]
 800315c: f7fd f8f4    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2e18
 8003160: 9035         	str	r0, [sp, #0xd4]
 8003162: 460c         	mov	r4, r1
 8003164: 9824         	ldr	r0, [sp, #0x90]
 8003166: 9925         	ldr	r1, [sp, #0x94]
 8003168: 9a2e         	ldr	r2, [sp, #0xb8]
 800316a: 9b3b         	ldr	r3, [sp, #0xec]
 800316c: f7fd f8ec    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2e28
 8003170: 460a         	mov	r2, r1
 8003172: 9935         	ldr	r1, [sp, #0xd4]
 8003174: 1840         	adds	r0, r0, r1
 8003176: 4162         	adcs	r2, r4
 8003178: 9923         	ldr	r1, [sp, #0x8c]
 800317a: 180b         	adds	r3, r1, r0
 800317c: 416a         	adcs	r2, r5
 800317e: 983d         	ldr	r0, [sp, #0xf4]
 8003180: 992d         	ldr	r1, [sp, #0xb4]
 8003182: 1840         	adds	r0, r0, r1
 8003184: 903b         	str	r0, [sp, #0xec]
 8003186: 9833         	ldr	r0, [sp, #0xcc]
 8003188: 9934         	ldr	r1, [sp, #0xd0]
 800318a: 4141         	adcs	r1, r0
 800318c: 9134         	str	r1, [sp, #0xd0]
 800318e: 982f         	ldr	r0, [sp, #0xbc]
 8003190: 4143         	adcs	r3, r0
 8003192: 9333         	str	r3, [sp, #0xcc]
 8003194: 9830         	ldr	r0, [sp, #0xc0]
 8003196: 4142         	adcs	r2, r0
 8003198: 9235         	str	r2, [sp, #0xd4]
 800319a: 9d2b         	ldr	r5, [sp, #0xac]
 800319c: 4628         	mov	r0, r5
 800319e: 4631         	mov	r1, r6
 80031a0: 9c36         	ldr	r4, [sp, #0xd8]
 80031a2: 4622         	mov	r2, r4
 80031a4: 4633         	mov	r3, r6
 80031a6: f7fd f8cf    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2e62
 80031aa: 9031         	str	r0, [sp, #0xc4]
 80031ac: 913d         	str	r1, [sp, #0xf4]
 80031ae: 983c         	ldr	r0, [sp, #0xf0]
 80031b0: 4631         	mov	r1, r6
 80031b2: 4622         	mov	r2, r4
 80031b4: 4633         	mov	r3, r6
 80031b6: f7fd f8c7    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2e72
 80031ba: 460c         	mov	r4, r1
 80031bc: 993d         	ldr	r1, [sp, #0xf4]
 80031be: 1840         	adds	r0, r0, r1
 80031c0: 903d         	str	r0, [sp, #0xf4]
 80031c2: 4174         	adcs	r4, r6
 80031c4: 4628         	mov	r0, r5
 80031c6: 4631         	mov	r1, r6
 80031c8: 9a37         	ldr	r2, [sp, #0xdc]
 80031ca: 4633         	mov	r3, r6
 80031cc: f7fd f8bc    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2e88
 80031d0: 9a3d         	ldr	r2, [sp, #0xf4]
 80031d2: 1880         	adds	r0, r0, r2
 80031d4: 903d         	str	r0, [sp, #0xf4]
 80031d6: 4171         	adcs	r1, r6
 80031d8: 1860         	adds	r0, r4, r1
 80031da: 9030         	str	r0, [sp, #0xc0]
 80031dc: 4635         	mov	r5, r6
 80031de: 4175         	adcs	r5, r6
 80031e0: 983c         	ldr	r0, [sp, #0xf0]
 80031e2: 4631         	mov	r1, r6
 80031e4: 9c37         	ldr	r4, [sp, #0xdc]
 80031e6: 4622         	mov	r2, r4
 80031e8: 4633         	mov	r3, r6
 80031ea: f7fd f8ad    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2ea6
 80031ee: 9a30         	ldr	r2, [sp, #0xc0]
 80031f0: 1880         	adds	r0, r0, r2
 80031f2: 9030         	str	r0, [sp, #0xc0]
 80031f4: 4169         	adcs	r1, r5
 80031f6: 460d         	mov	r5, r1
 80031f8: 9836         	ldr	r0, [sp, #0xd8]
 80031fa: 4621         	mov	r1, r4
 80031fc: 9a1b         	ldr	r2, [sp, #0x6c]
 80031fe: 9b1a         	ldr	r3, [sp, #0x68]
 8003200: f7fd f8a2    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2ebc
 8003204: 9037         	str	r0, [sp, #0xdc]
 8003206: 460c         	mov	r4, r1
 8003208: 9826         	ldr	r0, [sp, #0x98]
 800320a: 9927         	ldr	r1, [sp, #0x9c]
 800320c: 9a2b         	ldr	r2, [sp, #0xac]
 800320e: 9b3c         	ldr	r3, [sp, #0xf0]
 8003210: f7fd f89a    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2ecc
 8003214: 460a         	mov	r2, r1
 8003216: 9937         	ldr	r1, [sp, #0xdc]
 8003218: 1840         	adds	r0, r0, r1
 800321a: 4162         	adcs	r2, r4
 800321c: 9930         	ldr	r1, [sp, #0xc0]
 800321e: 180b         	adds	r3, r1, r0
 8003220: 416a         	adcs	r2, r5
 8003222: 983b         	ldr	r0, [sp, #0xec]
 8003224: 9931         	ldr	r1, [sp, #0xc4]
 8003226: 1840         	adds	r0, r0, r1
 8003228: 9036         	str	r0, [sp, #0xd8]
 800322a: 983d         	ldr	r0, [sp, #0xf4]
 800322c: 9934         	ldr	r1, [sp, #0xd0]
 800322e: 4148         	adcs	r0, r1
 8003230: 903d         	str	r0, [sp, #0xf4]
 8003232: 9833         	ldr	r0, [sp, #0xcc]
 8003234: 4143         	adcs	r3, r0
 8003236: 9337         	str	r3, [sp, #0xdc]
 8003238: 9835         	ldr	r0, [sp, #0xd4]
 800323a: 4142         	adcs	r2, r0
 800323c: 923b         	str	r2, [sp, #0xec]
 800323e: 9d2c         	ldr	r5, [sp, #0xb0]
 8003240: 4628         	mov	r0, r5
 8003242: 4631         	mov	r1, r6
 8003244: 9c38         	ldr	r4, [sp, #0xe0]
 8003246: 4622         	mov	r2, r4
 8003248: 4633         	mov	r3, r6
 800324a: f7fd f87d    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2f06
 800324e: 9035         	str	r0, [sp, #0xd4]
 8003250: 913c         	str	r1, [sp, #0xf0]
 8003252: 9839         	ldr	r0, [sp, #0xe4]
 8003254: 4631         	mov	r1, r6
 8003256: 4622         	mov	r2, r4
 8003258: 4633         	mov	r3, r6
 800325a: f7fd f875    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2f16
 800325e: 460c         	mov	r4, r1
 8003260: 993c         	ldr	r1, [sp, #0xf0]
 8003262: 1840         	adds	r0, r0, r1
 8003264: 903c         	str	r0, [sp, #0xf0]
 8003266: 4174         	adcs	r4, r6
 8003268: 4628         	mov	r0, r5
 800326a: 4631         	mov	r1, r6
 800326c: 9a32         	ldr	r2, [sp, #0xc8]
 800326e: 4633         	mov	r3, r6
 8003270: f7fd f86a    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2f2c
 8003274: 9a3c         	ldr	r2, [sp, #0xf0]
 8003276: 1880         	adds	r0, r0, r2
 8003278: 903c         	str	r0, [sp, #0xf0]
 800327a: 4171         	adcs	r1, r6
 800327c: 1860         	adds	r0, r4, r1
 800327e: 9034         	str	r0, [sp, #0xd0]
 8003280: 4635         	mov	r5, r6
 8003282: 4175         	adcs	r5, r6
 8003284: 9839         	ldr	r0, [sp, #0xe4]
 8003286: 4631         	mov	r1, r6
 8003288: 9c32         	ldr	r4, [sp, #0xc8]
 800328a: 4622         	mov	r2, r4
 800328c: 4633         	mov	r3, r6
 800328e: f7fd f85b    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2f4a
 8003292: 9a34         	ldr	r2, [sp, #0xd0]
 8003294: 1880         	adds	r0, r0, r2
 8003296: 9034         	str	r0, [sp, #0xd0]
 8003298: 4169         	adcs	r1, r5
 800329a: 460d         	mov	r5, r1
 800329c: 9838         	ldr	r0, [sp, #0xe0]
 800329e: 4621         	mov	r1, r4
 80032a0: 9a19         	ldr	r2, [sp, #0x64]
 80032a2: 9b18         	ldr	r3, [sp, #0x60]
 80032a4: f7fd f850    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2f60
 80032a8: 9033         	str	r0, [sp, #0xcc]
 80032aa: 460c         	mov	r4, r1
 80032ac: 9828         	ldr	r0, [sp, #0xa0]
 80032ae: 9929         	ldr	r1, [sp, #0xa4]
 80032b0: 9a2c         	ldr	r2, [sp, #0xb0]
 80032b2: 9b39         	ldr	r3, [sp, #0xe4]
 80032b4: f7fd f848    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2f70
 80032b8: 9a33         	ldr	r2, [sp, #0xcc]
 80032ba: 1880         	adds	r0, r0, r2
 80032bc: 4161         	adcs	r1, r4
 80032be: 9a34         	ldr	r2, [sp, #0xd0]
 80032c0: 1812         	adds	r2, r2, r0
 80032c2: 4169         	adcs	r1, r5
 80032c4: 460b         	mov	r3, r1
 80032c6: 9836         	ldr	r0, [sp, #0xd8]
 80032c8: 9935         	ldr	r1, [sp, #0xd4]
 80032ca: 1840         	adds	r0, r0, r1
 80032cc: 904e         	str	r0, [sp, #0x138]
 80032ce: 980f         	ldr	r0, [sp, #0x3c]
 80032d0: 904a         	str	r0, [sp, #0x128]
 80032d2: 9808         	ldr	r0, [sp, #0x20]
 80032d4: 9042         	str	r0, [sp, #0x108]
 80032d6: 983d         	ldr	r0, [sp, #0xf4]
 80032d8: 993c         	ldr	r1, [sp, #0xf0]
 80032da: 4141         	adcs	r1, r0
 80032dc: 913c         	str	r1, [sp, #0xf0]
 80032de: 9837         	ldr	r0, [sp, #0xdc]
 80032e0: 4142         	adcs	r2, r0
 80032e2: 923d         	str	r2, [sp, #0xf4]
 80032e4: 983b         	ldr	r0, [sp, #0xec]
 80032e6: 4143         	adcs	r3, r0
 80032e8: 933b         	str	r3, [sp, #0xec]
 80032ea: 9d2a         	ldr	r5, [sp, #0xa8]
 80032ec: 4628         	mov	r0, r5
 80032ee: 4631         	mov	r1, r6
 80032f0: 9c38         	ldr	r4, [sp, #0xe0]
 80032f2: 4622         	mov	r2, r4
 80032f4: 4633         	mov	r3, r6
 80032f6: f7fd f827    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2fb2
 80032fa: 9039         	str	r0, [sp, #0xe4]
 80032fc: 9137         	str	r1, [sp, #0xdc]
 80032fe: 983a         	ldr	r0, [sp, #0xe8]
 8003300: 4631         	mov	r1, r6
 8003302: 4622         	mov	r2, r4
 8003304: 4633         	mov	r3, r6
 8003306: f7fd f81f    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2fc2
 800330a: 460c         	mov	r4, r1
 800330c: 9937         	ldr	r1, [sp, #0xdc]
 800330e: 1840         	adds	r0, r0, r1
 8003310: 9037         	str	r0, [sp, #0xdc]
 8003312: 4174         	adcs	r4, r6
 8003314: 4628         	mov	r0, r5
 8003316: 4631         	mov	r1, r6
 8003318: 9d32         	ldr	r5, [sp, #0xc8]
 800331a: 462a         	mov	r2, r5
 800331c: 4633         	mov	r3, r6
 800331e: f7fd f813    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2fda
 8003322: 9a37         	ldr	r2, [sp, #0xdc]
 8003324: 1880         	adds	r0, r0, r2
 8003326: 9037         	str	r0, [sp, #0xdc]
 8003328: 4171         	adcs	r1, r6
 800332a: 1860         	adds	r0, r4, r1
 800332c: 9036         	str	r0, [sp, #0xd8]
 800332e: 4634         	mov	r4, r6
 8003330: 4174         	adcs	r4, r6
 8003332: 983a         	ldr	r0, [sp, #0xe8]
 8003334: 4631         	mov	r1, r6
 8003336: 462a         	mov	r2, r5
 8003338: 4633         	mov	r3, r6
 800333a: f7fd f805    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x2ff6
 800333e: 460e         	mov	r6, r1
 8003340: 9936         	ldr	r1, [sp, #0xd8]
 8003342: 1840         	adds	r0, r0, r1
 8003344: 9036         	str	r0, [sp, #0xd8]
 8003346: 4166         	adcs	r6, r4
 8003348: 9838         	ldr	r0, [sp, #0xe0]
 800334a: 4629         	mov	r1, r5
 800334c: 9a17         	ldr	r2, [sp, #0x5c]
 800334e: 9b16         	ldr	r3, [sp, #0x58]
 8003350: f7fc fffa    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x300c
 8003354: 4604         	mov	r4, r0
 8003356: 460d         	mov	r5, r1
 8003358: aa28         	add	r2, sp, #0xa0
 800335a: ca07         	ldm	r2, {r0, r1, r2}
 800335c: 9b3a         	ldr	r3, [sp, #0xe8]
 800335e: f7fc fff3    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x301a
 8003362: 1900         	adds	r0, r0, r4
 8003364: 4169         	adcs	r1, r5
 8003366: 9a36         	ldr	r2, [sp, #0xd8]
 8003368: 1810         	adds	r0, r2, r0
 800336a: 4171         	adcs	r1, r6
 800336c: 9a0b         	ldr	r2, [sp, #0x2c]
 800336e: 9b39         	ldr	r3, [sp, #0xe4]
 8003370: 18d2         	adds	r2, r2, r3
 8003372: 923e         	str	r2, [sp, #0xf8]
 8003374: 9a3c         	ldr	r2, [sp, #0xf0]
 8003376: 924f         	str	r2, [sp, #0x13c]
 8003378: 9a10         	ldr	r2, [sp, #0x40]
 800337a: 924b         	str	r2, [sp, #0x12c]
 800337c: 9a13         	ldr	r2, [sp, #0x4c]
 800337e: 9247         	str	r2, [sp, #0x11c]
 8003380: 9a14         	ldr	r2, [sp, #0x50]
 8003382: 9243         	str	r2, [sp, #0x10c]
 8003384: 9a0c         	ldr	r2, [sp, #0x30]
 8003386: 9b37         	ldr	r3, [sp, #0xdc]
 8003388: 4153         	adcs	r3, r2
 800338a: 933f         	str	r3, [sp, #0xfc]
 800338c: 9a3d         	ldr	r2, [sp, #0xf4]
 800338e: 9250         	str	r2, [sp, #0x140]
 8003390: 9a3b         	ldr	r2, [sp, #0xec]
 8003392: 9251         	str	r2, [sp, #0x144]
 8003394: 9a12         	ldr	r2, [sp, #0x48]
 8003396: 924c         	str	r2, [sp, #0x130]
 8003398: 9a06         	ldr	r2, [sp, #0x18]
 800339a: 9248         	str	r2, [sp, #0x120]
 800339c: 9a11         	ldr	r2, [sp, #0x44]
 800339e: 924d         	str	r2, [sp, #0x134]
 80033a0: 9a07         	ldr	r2, [sp, #0x1c]
 80033a2: 9249         	str	r2, [sp, #0x124]
 80033a4: 9a0a         	ldr	r2, [sp, #0x28]
 80033a6: 9244         	str	r2, [sp, #0x110]
 80033a8: 9a09         	ldr	r2, [sp, #0x24]
 80033aa: 9245         	str	r2, [sp, #0x114]
 80033ac: 9a0d         	ldr	r2, [sp, #0x34]
 80033ae: 4150         	adcs	r0, r2
 80033b0: 9040         	str	r0, [sp, #0x100]
 80033b2: 9815         	ldr	r0, [sp, #0x54]
 80033b4: 4141         	adcs	r1, r0
 80033b6: 9141         	str	r1, [sp, #0x104]
 80033b8: a93e         	add	r1, sp, #0xf8
 80033ba: 980e         	ldr	r0, [sp, #0x38]
 80033bc: f000 f836    	bl	0x800342c <<pq_slipstream::primitives::curve::Field>::carry> @ imm = #0x6c
 80033c0: b053         	add	sp, #0x14c
 80033c2: bdf0         	pop	{r4, r5, r6, r7, pc}

080033c4 <<pq_slipstream::primitives::curve::Field>::sub>:
 80033c4: b5f0         	push	{r4, r5, r6, r7, lr}
 80033c6: af03         	add	r7, sp, #0xc
 80033c8: b09d         	sub	sp, #0x74
 80033ca: 4613         	mov	r3, r2
 80033cc: 9001         	str	r0, [sp, #0x4]
 80033ce: 2500         	movs	r5, #0x0
 80033d0: 4c15         	ldr	r4, [pc, #0x54]         @ 0x8003428 <<pq_slipstream::primitives::curve::Field>::sub+0x64>
 80033d2: 9502         	str	r5, [sp, #0x8]
 80033d4: 9304         	str	r3, [sp, #0x10]
 80033d6: 6826         	ldr	r6, [r4]
 80033d8: 6860         	ldr	r0, [r4, #0x4]
 80033da: 9007         	str	r0, [sp, #0x1c]
 80033dc: 680a         	ldr	r2, [r1]
 80033de: 6848         	ldr	r0, [r1, #0x4]
 80033e0: 1992         	adds	r2, r2, r6
 80033e2: 9206         	str	r2, [sp, #0x18]
 80033e4: 9a07         	ldr	r2, [sp, #0x1c]
 80033e6: 4150         	adcs	r0, r2
 80033e8: aa08         	add	r2, sp, #0x20
 80033ea: 9205         	str	r2, [sp, #0x14]
 80033ec: 1952         	adds	r2, r2, r5
 80033ee: 681e         	ldr	r6, [r3]
 80033f0: 9603         	str	r6, [sp, #0xc]
 80033f2: 685e         	ldr	r6, [r3, #0x4]
 80033f4: 9607         	str	r6, [sp, #0x1c]
 80033f6: 9e06         	ldr	r6, [sp, #0x18]
 80033f8: 9b03         	ldr	r3, [sp, #0xc]
 80033fa: 1af6         	subs	r6, r6, r3
 80033fc: 9b05         	ldr	r3, [sp, #0x14]
 80033fe: 515e         	str	r6, [r3, r5]
 8003400: 9b04         	ldr	r3, [sp, #0x10]
 8003402: 9e02         	ldr	r6, [sp, #0x8]
 8003404: 60d6         	str	r6, [r2, #0xc]
 8003406: 6096         	str	r6, [r2, #0x8]
 8003408: 9e07         	ldr	r6, [sp, #0x1c]
 800340a: 41b0         	sbcs	r0, r6
 800340c: 6050         	str	r0, [r2, #0x4]
 800340e: 3408         	adds	r4, #0x8
 8003410: 3108         	adds	r1, #0x8
 8003412: 3308         	adds	r3, #0x8
 8003414: 3510         	adds	r5, #0x10
 8003416: 2d50         	cmp	r5, #0x50
 8003418: d1dc         	bne	0x80033d4 <<pq_slipstream::primitives::curve::Field>::sub+0x10> @ imm = #-0x48
 800341a: a908         	add	r1, sp, #0x20
 800341c: 9801         	ldr	r0, [sp, #0x4]
 800341e: f000 f805    	bl	0x800342c <<pq_slipstream::primitives::curve::Field>::carry> @ imm = #0xa
 8003422: b01d         	add	sp, #0x74
 8003424: bdf0         	pop	{r4, r5, r6, r7, pc}
 8003426: 46c0         	mov	r8, r8
 8003428: 48 83 00 08  	.word	0x08008348

0800342c <<pq_slipstream::primitives::curve::Field>::carry>:
 800342c: b5f0         	push	{r4, r5, r6, r7, lr}
 800342e: af03         	add	r7, sp, #0xc
 8003430: b097         	sub	sp, #0x5c
 8003432: 910a         	str	r1, [sp, #0x28]
 8003434: 9001         	str	r0, [sp, #0x4]
 8003436: 2000         	movs	r0, #0x0
 8003438: 43c1         	mvns	r1, r0
 800343a: 9109         	str	r1, [sp, #0x24]
 800343c: 4601         	mov	r1, r0
 800343e: 900b         	str	r0, [sp, #0x2c]
 8003440: 9107         	str	r1, [sp, #0x1c]
 8003442: 9b0a         	ldr	r3, [sp, #0x28]
 8003444: 681e         	ldr	r6, [r3]
 8003446: 1d1b         	adds	r3, r3, #0x4
 8003448: cb0e         	ldm	r3, {r1, r2, r3}
 800344a: 9c0a         	ldr	r4, [sp, #0x28]
 800344c: 9d09         	ldr	r5, [sp, #0x24]
 800344e: 402e         	ands	r6, r5
 8003450: 5026         	str	r6, [r4, r0]
 8003452: 1825         	adds	r5, r4, r0
 8003454: 9c0b         	ldr	r4, [sp, #0x2c]
 8003456: 60ec         	str	r4, [r5, #0xc]
 8003458: 60ac         	str	r4, [r5, #0x8]
 800345a: 0cce         	lsrs	r6, r1, #0x13
 800345c: 4c3a         	ldr	r4, [pc, #0xe8]         @ 0x8003548 <<pq_slipstream::primitives::curve::Field>::carry+0x11c>
 800345e: 4021         	ands	r1, r4
 8003460: 6069         	str	r1, [r5, #0x4]
 8003462: 0cd1         	lsrs	r1, r2, #0x13
 8003464: 035c         	lsls	r4, r3, #0xd
 8003466: 1864         	adds	r4, r4, r1
 8003468: 0351         	lsls	r1, r2, #0xd
 800346a: 1871         	adds	r1, r6, r1
 800346c: 692a         	ldr	r2, [r5, #0x10]
 800346e: 0cdb         	lsrs	r3, r3, #0x13
 8003470: 1856         	adds	r6, r2, r1
 8003472: 612e         	str	r6, [r5, #0x10]
 8003474: 6969         	ldr	r1, [r5, #0x14]
 8003476: 4161         	adcs	r1, r4
 8003478: 6169         	str	r1, [r5, #0x14]
 800347a: 69aa         	ldr	r2, [r5, #0x18]
 800347c: 415a         	adcs	r2, r3
 800347e: 61aa         	str	r2, [r5, #0x18]
 8003480: 69eb         	ldr	r3, [r5, #0x1c]
 8003482: 9c0b         	ldr	r4, [sp, #0x2c]
 8003484: 4163         	adcs	r3, r4
 8003486: 61eb         	str	r3, [r5, #0x1c]
 8003488: 3010         	adds	r0, #0x10
 800348a: 2840         	cmp	r0, #0x40
 800348c: d1dd         	bne	0x800344a <<pq_slipstream::primitives::curve::Field>::carry+0x1e> @ imm = #-0x46
 800348e: 9c0a         	ldr	r4, [sp, #0x28]
 8003490: 6ca5         	ldr	r5, [r4, #0x48]
 8003492: 2600         	movs	r6, #0x0
 8003494: 64a6         	str	r6, [r4, #0x48]
 8003496: 6ce2         	ldr	r2, [r4, #0x4c]
 8003498: 9204         	str	r2, [sp, #0x10]
 800349a: 64e6         	str	r6, [r4, #0x4c]
 800349c: 6c20         	ldr	r0, [r4, #0x40]
 800349e: 9909         	ldr	r1, [sp, #0x24]
 80034a0: 4008         	ands	r0, r1
 80034a2: 6420         	str	r0, [r4, #0x40]
 80034a4: 6c60         	ldr	r0, [r4, #0x44]
 80034a6: 9003         	str	r0, [sp, #0xc]
 80034a8: 4927         	ldr	r1, [pc, #0x9c]         @ 0x8003548 <<pq_slipstream::primitives::curve::Field>::carry+0x11c>
 80034aa: 4008         	ands	r0, r1
 80034ac: 6460         	str	r0, [r4, #0x44]
 80034ae: 0cd0         	lsrs	r0, r2, #0x13
 80034b0: 2213         	movs	r2, #0x13
 80034b2: 9208         	str	r2, [sp, #0x20]
 80034b4: 4631         	mov	r1, r6
 80034b6: 4633         	mov	r3, r6
 80034b8: f7fc ff46    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x3174
 80034bc: 9005         	str	r0, [sp, #0x14]
 80034be: 9106         	str	r1, [sp, #0x18]
 80034c0: 0368         	lsls	r0, r5, #0xd
 80034c2: 9903         	ldr	r1, [sp, #0xc]
 80034c4: 0cc9         	lsrs	r1, r1, #0x13
 80034c6: 1808         	adds	r0, r1, r0
 80034c8: 4631         	mov	r1, r6
 80034ca: 9a08         	ldr	r2, [sp, #0x20]
 80034cc: 4633         	mov	r3, r6
 80034ce: f7fc ff3b    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x318a
 80034d2: 9003         	str	r0, [sp, #0xc]
 80034d4: 9102         	str	r1, [sp, #0x8]
 80034d6: 0ce8         	lsrs	r0, r5, #0x13
 80034d8: 9904         	ldr	r1, [sp, #0x10]
 80034da: 0349         	lsls	r1, r1, #0xd
 80034dc: 1808         	adds	r0, r1, r0
 80034de: 4631         	mov	r1, r6
 80034e0: 9a08         	ldr	r2, [sp, #0x20]
 80034e2: 4633         	mov	r3, r6
 80034e4: f7fc ff30    	bl	0x8000348 <__aeabi_lmul> @ imm = #-0x31a0
 80034e8: 9a02         	ldr	r2, [sp, #0x8]
 80034ea: 1880         	adds	r0, r0, r2
 80034ec: 4171         	adcs	r1, r6
 80034ee: 9a05         	ldr	r2, [sp, #0x14]
 80034f0: 1889         	adds	r1, r1, r2
 80034f2: 9b06         	ldr	r3, [sp, #0x18]
 80034f4: 4173         	adcs	r3, r6
 80034f6: 6822         	ldr	r2, [r4]
 80034f8: 9d03         	ldr	r5, [sp, #0xc]
 80034fa: 18aa         	adds	r2, r5, r2
 80034fc: 6022         	str	r2, [r4]
 80034fe: 6862         	ldr	r2, [r4, #0x4]
 8003500: 4142         	adcs	r2, r0
 8003502: 6062         	str	r2, [r4, #0x4]
 8003504: 68a0         	ldr	r0, [r4, #0x8]
 8003506: 4148         	adcs	r0, r1
 8003508: 60a0         	str	r0, [r4, #0x8]
 800350a: 68e0         	ldr	r0, [r4, #0xc]
 800350c: 4158         	adcs	r0, r3
 800350e: 60e0         	str	r0, [r4, #0xc]
 8003510: 9907         	ldr	r1, [sp, #0x1c]
 8003512: 1c49         	adds	r1, r1, #0x1
 8003514: 2903         	cmp	r1, #0x3
 8003516: 980b         	ldr	r0, [sp, #0x2c]
 8003518: d192         	bne	0x8003440 <<pq_slipstream::primitives::curve::Field>::carry+0x14> @ imm = #-0xdc
 800351a: 9a0a         	ldr	r2, [sp, #0x28]
 800351c: 6810         	ldr	r0, [r2]
 800351e: a90c         	add	r1, sp, #0x30
 8003520: 5188         	str	r0, [r1, r6]
 8003522: 1988         	adds	r0, r1, r6
 8003524: 6851         	ldr	r1, [r2, #0x4]
 8003526: 6041         	str	r1, [r0, #0x4]
 8003528: 3210         	adds	r2, #0x10
 800352a: 920a         	str	r2, [sp, #0x28]
 800352c: 3608         	adds	r6, #0x8
 800352e: 2e28         	cmp	r6, #0x28
 8003530: d1f3         	bne	0x800351a <<pq_slipstream::primitives::curve::Field>::carry+0xee> @ imm = #-0x1a
 8003532: a80c         	add	r0, sp, #0x30
 8003534: 9d01         	ldr	r5, [sp, #0x4]
 8003536: c80e         	ldm	r0!, {r1, r2, r3}
 8003538: c50e         	stm	r5!, {r1, r2, r3}
 800353a: c80e         	ldm	r0!, {r1, r2, r3}
 800353c: c50e         	stm	r5!, {r1, r2, r3}
 800353e: c81e         	ldm	r0!, {r1, r2, r3, r4}
 8003540: c51e         	stm	r5!, {r1, r2, r3, r4}
 8003542: b017         	add	sp, #0x5c
 8003544: bdf0         	pop	{r4, r5, r6, r7, pc}
 8003546: 46c0         	mov	r8, r8
 8003548: ff ff 07 00  	.word	0x0007ffff

0800354c <<pq_slipstream::primitives::curve::Field>::cswap>:
 800354c: b5f0         	push	{r4, r5, r6, r7, lr}
 800354e: af03         	add	r7, sp, #0xc
 8003550: b087         	sub	sp, #0x1c
 8003552: 9103         	str	r1, [sp, #0xc]
 8003554: 9001         	str	r0, [sp, #0x4]
 8003556: b2d3         	uxtb	r3, r2
 8003558: 2200         	movs	r2, #0x0
 800355a: 425b         	rsbs	r3, r3, #0
 800355c: 9304         	str	r3, [sp, #0x10]
 800355e: 4613         	mov	r3, r2
 8003560: 4193         	sbcs	r3, r2
 8003562: 9305         	str	r3, [sp, #0x14]
 8003564: ab04         	add	r3, sp, #0x10
 8003566: 9905         	ldr	r1, [sp, #0x14]
 8003568: 9102         	str	r1, [sp, #0x8]
 800356a: 9804         	ldr	r0, [sp, #0x10]
 800356c: 9000         	str	r0, [sp]
 800356e: 9801         	ldr	r0, [sp, #0x4]
 8003570: 5885         	ldr	r5, [r0, r2]
 8003572: 9903         	ldr	r1, [sp, #0xc]
 8003574: 588b         	ldr	r3, [r1, r2]
 8003576: 461e         	mov	r6, r3
 8003578: 406e         	eors	r6, r5
 800357a: 9c00         	ldr	r4, [sp]
 800357c: 4026         	ands	r6, r4
 800357e: 4075         	eors	r5, r6
 8003580: 5085         	str	r5, [r0, r2]
 8003582: 405e         	eors	r6, r3
 8003584: 508e         	str	r6, [r1, r2]
 8003586: 1883         	adds	r3, r0, r2
 8003588: 685d         	ldr	r5, [r3, #0x4]
 800358a: 1888         	adds	r0, r1, r2
 800358c: 6841         	ldr	r1, [r0, #0x4]
 800358e: 460c         	mov	r4, r1
 8003590: 406c         	eors	r4, r5
 8003592: 9e02         	ldr	r6, [sp, #0x8]
 8003594: 4034         	ands	r4, r6
 8003596: 4065         	eors	r5, r4
 8003598: 605d         	str	r5, [r3, #0x4]
 800359a: 404c         	eors	r4, r1
 800359c: 6044         	str	r4, [r0, #0x4]
 800359e: 3208         	adds	r2, #0x8
 80035a0: 2a28         	cmp	r2, #0x28
 80035a2: d1e4         	bne	0x800356e <<pq_slipstream::primitives::curve::Field>::cswap+0x22> @ imm = #-0x38
 80035a4: b007         	add	sp, #0x1c
 80035a6: bdf0         	pop	{r4, r5, r6, r7, pc}

080035a8 <<pq_slipstream::mlkem::keccak::Sponge>::byte>:
 80035a8: b5b0         	push	{r4, r5, r7, lr}
 80035aa: af02         	add	r7, sp, #0x8
 80035ac: 4604         	mov	r4, r0
 80035ae: 20c8         	movs	r0, #0xc8
 80035b0: 5820         	ldr	r0, [r4, r0]
 80035b2: 4625         	mov	r5, r4
 80035b4: 35c8         	adds	r5, #0xc8
 80035b6: 686a         	ldr	r2, [r5, #0x4]
 80035b8: 4282         	cmp	r2, r0
 80035ba: d107         	bne	0x80035cc <<pq_slipstream::mlkem::keccak::Sponge>::byte+0x24> @ imm = #0xe
 80035bc: 4620         	mov	r0, r4
 80035be: f003 ffb3    	bl	0x8007528 <pq_slipstream::mlkem::keccak::permute> @ imm = #0x3f66
 80035c2: 2001         	movs	r0, #0x1
 80035c4: 6068         	str	r0, [r5, #0x4]
 80035c6: 2000         	movs	r0, #0x0
 80035c8: 4602         	mov	r2, r0
 80035ca: e004         	b	0x80035d6 <<pq_slipstream::mlkem::keccak::Sponge>::byte+0x2e> @ imm = #0x8
 80035cc: 1c50         	adds	r0, r2, #0x1
 80035ce: 6068         	str	r0, [r5, #0x4]
 80035d0: 08d0         	lsrs	r0, r2, #0x3
 80035d2: 2ac7         	cmp	r2, #0xc7
 80035d4: d808         	bhi	0x80035e8 <<pq_slipstream::mlkem::keccak::Sponge>::byte+0x40> @ imm = #0x10
 80035d6: 00c1         	lsls	r1, r0, #0x3
 80035d8: 5860         	ldr	r0, [r4, r1]
 80035da: 1861         	adds	r1, r4, r1
 80035dc: 6849         	ldr	r1, [r1, #0x4]
 80035de: 0752         	lsls	r2, r2, #0x1d
 80035e0: 0e92         	lsrs	r2, r2, #0x1a
 80035e2: f7fd fa3a    	bl	0x8000a5a <__aeabi_llsr> @ imm = #-0x2b8c
 80035e6: bdb0         	pop	{r4, r5, r7, pc}
 80035e8: 2119         	movs	r1, #0x19
 80035ea: 4a01         	ldr	r2, [pc, #0x4]          @ 0x80035f0 <<pq_slipstream::mlkem::keccak::Sponge>::byte+0x48>
 80035ec: f004 f8d6    	bl	0x800779c <core::panicking::panic_bounds_check> @ imm = #0x41ac
 80035f0: e0 83 00 08  	.word	0x080083e0

080035f4 <<pq_slipstream::mlkem::keccak::Sponge>::absorb>:
 80035f4: b5f0         	push	{r4, r5, r6, r7, lr}
 80035f6: af03         	add	r7, sp, #0xc
 80035f8: b087         	sub	sp, #0x1c
 80035fa: 9101         	str	r1, [sp, #0x4]
 80035fc: 4606         	mov	r6, r0
 80035fe: 00d8         	lsls	r0, r3, #0x3
 8003600: 1810         	adds	r0, r2, r0
 8003602: 9002         	str	r0, [sp, #0x8]
 8003604: 9605         	str	r6, [sp, #0x14]
 8003606: 36c8         	adds	r6, #0xc8
 8003608: 9203         	str	r2, [sp, #0xc]
 800360a: 6852         	ldr	r2, [r2, #0x4]
 800360c: 2a00         	cmp	r2, #0x0
 800360e: d027         	beq	0x8003660 <<pq_slipstream::mlkem::keccak::Sponge>::absorb+0x6c> @ imm = #0x4e
 8003610: 9803         	ldr	r0, [sp, #0xc]
 8003612: 6805         	ldr	r5, [r0]
 8003614: 6871         	ldr	r1, [r6, #0x4]
 8003616: 4634         	mov	r4, r6
 8003618: 08ce         	lsrs	r6, r1, #0x3
 800361a: 29c7         	cmp	r1, #0xc7
 800361c: d849         	bhi	0x80036b2 <<pq_slipstream::mlkem::keccak::Sponge>::absorb+0xbe> @ imm = #0x92
 800361e: 9206         	str	r2, [sp, #0x18]
 8003620: 7828         	ldrb	r0, [r5]
 8003622: 0749         	lsls	r1, r1, #0x1d
 8003624: 0e8a         	lsrs	r2, r1, #0x1a
 8003626: 2100         	movs	r1, #0x0
 8003628: 9104         	str	r1, [sp, #0x10]
 800362a: f7fd fa07    	bl	0x8000a3c <__aeabi_llsl> @ imm = #-0x2bf2
 800362e: 00f2         	lsls	r2, r6, #0x3
 8003630: 9e05         	ldr	r6, [sp, #0x14]
 8003632: 58b3         	ldr	r3, [r6, r2]
 8003634: 4043         	eors	r3, r0
 8003636: 50b3         	str	r3, [r6, r2]
 8003638: 18b0         	adds	r0, r6, r2
 800363a: 6842         	ldr	r2, [r0, #0x4]
 800363c: 404a         	eors	r2, r1
 800363e: 6042         	str	r2, [r0, #0x4]
 8003640: 4626         	mov	r6, r4
 8003642: 6860         	ldr	r0, [r4, #0x4]
 8003644: 1c41         	adds	r1, r0, #0x1
 8003646: 6061         	str	r1, [r4, #0x4]
 8003648: 6820         	ldr	r0, [r4]
 800364a: 4281         	cmp	r1, r0
 800364c: d104         	bne	0x8003658 <<pq_slipstream::mlkem::keccak::Sponge>::absorb+0x64> @ imm = #0x8
 800364e: 9805         	ldr	r0, [sp, #0x14]
 8003650: f003 ff6a    	bl	0x8007528 <pq_slipstream::mlkem::keccak::permute> @ imm = #0x3ed4
 8003654: 9904         	ldr	r1, [sp, #0x10]
 8003656: 6071         	str	r1, [r6, #0x4]
 8003658: 1c6d         	adds	r5, r5, #0x1
 800365a: 9a06         	ldr	r2, [sp, #0x18]
 800365c: 1e52         	subs	r2, r2, #0x1
 800365e: d1da         	bne	0x8003616 <<pq_slipstream::mlkem::keccak::Sponge>::absorb+0x22> @ imm = #-0x4c
 8003660: 9a03         	ldr	r2, [sp, #0xc]
 8003662: 3208         	adds	r2, #0x8
 8003664: 9802         	ldr	r0, [sp, #0x8]
 8003666: 4282         	cmp	r2, r0
 8003668: d1ce         	bne	0x8003608 <<pq_slipstream::mlkem::keccak::Sponge>::absorb+0x14> @ imm = #-0x64
 800366a: 6871         	ldr	r1, [r6, #0x4]
 800366c: 08cd         	lsrs	r5, r1, #0x3
 800366e: 29c7         	cmp	r1, #0xc7
 8003670: d824         	bhi	0x80036bc <<pq_slipstream::mlkem::keccak::Sponge>::absorb+0xc8> @ imm = #0x48
 8003672: 9801         	ldr	r0, [sp, #0x4]
 8003674: b2c0         	uxtb	r0, r0
 8003676: 0749         	lsls	r1, r1, #0x1d
 8003678: 0e8a         	lsrs	r2, r1, #0x1a
 800367a: 2100         	movs	r1, #0x0
 800367c: f7fd f9de    	bl	0x8000a3c <__aeabi_llsl> @ imm = #-0x2c44
 8003680: 00ea         	lsls	r2, r5, #0x3
 8003682: 9c05         	ldr	r4, [sp, #0x14]
 8003684: 58a3         	ldr	r3, [r4, r2]
 8003686: 4043         	eors	r3, r0
 8003688: 50a3         	str	r3, [r4, r2]
 800368a: 18a0         	adds	r0, r4, r2
 800368c: 6842         	ldr	r2, [r0, #0x4]
 800368e: 404a         	eors	r2, r1
 8003690: 6042         	str	r2, [r0, #0x4]
 8003692: 6830         	ldr	r0, [r6]
 8003694: 1e41         	subs	r1, r0, #0x1
 8003696: 08c8         	lsrs	r0, r1, #0x3
 8003698: 29c8         	cmp	r1, #0xc8
 800369a: d214         	bhs	0x80036c6 <<pq_slipstream::mlkem::keccak::Sponge>::absorb+0xd2> @ imm = #0x28
 800369c: 00c0         	lsls	r0, r0, #0x3
 800369e: 1820         	adds	r0, r4, r0
 80036a0: 6841         	ldr	r1, [r0, #0x4]
 80036a2: 2201         	movs	r2, #0x1
 80036a4: 07d2         	lsls	r2, r2, #0x1f
 80036a6: 404a         	eors	r2, r1
 80036a8: 6042         	str	r2, [r0, #0x4]
 80036aa: 6830         	ldr	r0, [r6]
 80036ac: 6070         	str	r0, [r6, #0x4]
 80036ae: b007         	add	sp, #0x1c
 80036b0: bdf0         	pop	{r4, r5, r6, r7, pc}
 80036b2: 2119         	movs	r1, #0x19
 80036b4: 4a06         	ldr	r2, [pc, #0x18]         @ 0x80036d0 <<pq_slipstream::mlkem::keccak::Sponge>::absorb+0xdc>
 80036b6: 4630         	mov	r0, r6
 80036b8: f004 f870    	bl	0x800779c <core::panicking::panic_bounds_check> @ imm = #0x40e0
 80036bc: 2119         	movs	r1, #0x19
 80036be: 4a05         	ldr	r2, [pc, #0x14]         @ 0x80036d4 <<pq_slipstream::mlkem::keccak::Sponge>::absorb+0xe0>
 80036c0: 4628         	mov	r0, r5
 80036c2: f004 f86b    	bl	0x800779c <core::panicking::panic_bounds_check> @ imm = #0x40d6
 80036c6: 2119         	movs	r1, #0x19
 80036c8: 4a03         	ldr	r2, [pc, #0xc]          @ 0x80036d8 <<pq_slipstream::mlkem::keccak::Sponge>::absorb+0xe4>
 80036ca: f004 f867    	bl	0x800779c <core::panicking::panic_bounds_check> @ imm = #0x40ce
 80036ce: 46c0         	mov	r8, r8
 80036d0: 10 84 00 08  	.word	0x08008410
 80036d4: f0 83 00 08  	.word	0x080083f0
 80036d8: 00 84 00 08  	.word	0x08008400

080036dc <<pq_slipstream::wire::Admission>::coefficients>:
 80036dc: b5f0         	push	{r4, r5, r6, r7, lr}
 80036de: af03         	add	r7, sp, #0xc
 80036e0: b093         	sub	sp, #0x4c
 80036e2: 461d         	mov	r5, r3
 80036e4: 261f         	movs	r6, #0x1f
 80036e6: 68bb         	ldr	r3, [r7, #0x8]
 80036e8: 2400         	movs	r4, #0x0
 80036ea: b2ed         	uxtb	r5, r5
 80036ec: 42ab         	cmp	r3, r5
 80036ee: d906         	bls	0x80036fe <<pq_slipstream::wire::Admission>::coefficients+0x22> @ imm = #0xc
 80036f0: 7004         	strb	r4, [r0]
 80036f2: 4035         	ands	r5, r6
 80036f4: 4601         	mov	r1, r0
 80036f6: 2001         	movs	r0, #0x1
 80036f8: 40a8         	lsls	r0, r5
 80036fa: 6048         	str	r0, [r1, #0x4]
 80036fc: e03b         	b	0x8003776 <<pq_slipstream::wire::Admission>::coefficients+0x9a> @ imm = #0x76
 80036fe: 9003         	str	r0, [sp, #0xc]
 8003700: 9302         	str	r3, [sp, #0x8]
 8003702: 4618         	mov	r0, r3
 8003704: 9601         	str	r6, [sp, #0x4]
 8003706: 4030         	ands	r0, r6
 8003708: 43e3         	mvns	r3, r4
 800370a: 4083         	lsls	r3, r0
 800370c: 43de         	mvns	r6, r3
 800370e: 2dff         	cmp	r5, #0xff
 8003710: d103         	bne	0x800371a <<pq_slipstream::wire::Admission>::coefficients+0x3e> @ imm = #0x6
 8003712: 9803         	ldr	r0, [sp, #0xc]
 8003714: 7004         	strb	r4, [r0]
 8003716: 6046         	str	r6, [r0, #0x4]
 8003718: e02d         	b	0x8003776 <<pq_slipstream::wire::Admission>::coefficients+0x9a> @ imm = #0x5a
 800371a: 9400         	str	r4, [sp]
 800371c: 4628         	mov	r0, r5
 800371e: 3820         	subs	r0, #0x20
 8003720: 2840         	cmp	r0, #0x40
 8003722: d225         	bhs	0x8003770 <<pq_slipstream::wire::Admission>::coefficients+0x94> @ imm = #0x4a
 8003724: a812         	add	r0, sp, #0x48
 8003726: 7085         	strb	r5, [r0, #0x2]
 8003728: 9c00         	ldr	r4, [sp]
 800372a: 7044         	strb	r4, [r0, #0x1]
 800372c: 7002         	strb	r2, [r0]
 800372e: 2203         	movs	r2, #0x3
 8003730: 9211         	str	r2, [sp, #0x44]
 8003732: 9010         	str	r0, [sp, #0x40]
 8003734: 2020         	movs	r0, #0x20
 8003736: 900f         	str	r0, [sp, #0x3c]
 8003738: 3120         	adds	r1, #0x20
 800373a: 910e         	str	r1, [sp, #0x38]
 800373c: 200b         	movs	r0, #0xb
 800373e: 900d         	str	r0, [sp, #0x34]
 8003740: 480f         	ldr	r0, [pc, #0x3c]         @ 0x8003780 <<pq_slipstream::wire::Admission>::coefficients+0xa4>
 8003742: 900c         	str	r0, [sp, #0x30]
 8003744: a804         	add	r0, sp, #0x10
 8003746: a90c         	add	r1, sp, #0x30
 8003748: f003 fa42    	bl	0x8006bd0 <pq_slipstream::primitives::hash::sha256_parts> @ imm = #0x3484
 800374c: 9804         	ldr	r0, [sp, #0x10]
 800374e: ba00         	rev	r0, r0
 8003750: 4030         	ands	r0, r6
 8003752: d10a         	bne	0x800376a <<pq_slipstream::wire::Admission>::coefficients+0x8e> @ imm = #0x14
 8003754: 9902         	ldr	r1, [sp, #0x8]
 8003756: 2900         	cmp	r1, #0x0
 8003758: d00f         	beq	0x800377a <<pq_slipstream::wire::Admission>::coefficients+0x9e> @ imm = #0x1e
 800375a: 4628         	mov	r0, r5
 800375c: f7fd f98c    	bl	0x8000a78 <__aeabi_uidivmod> @ imm = #-0x2ce8
 8003760: 9801         	ldr	r0, [sp, #0x4]
 8003762: 4001         	ands	r1, r0
 8003764: 2001         	movs	r0, #0x1
 8003766: 4088         	lsls	r0, r1
 8003768: 9c00         	ldr	r4, [sp]
 800376a: 9903         	ldr	r1, [sp, #0xc]
 800376c: 700c         	strb	r4, [r1]
 800376e: e7c4         	b	0x80036fa <<pq_slipstream::wire::Admission>::coefficients+0x1e> @ imm = #-0x78
 8003770: 2001         	movs	r0, #0x1
 8003772: 9903         	ldr	r1, [sp, #0xc]
 8003774: 8008         	strh	r0, [r1]
 8003776: b013         	add	sp, #0x4c
 8003778: bdf0         	pop	{r4, r5, r6, r7, pc}
 800377a: 4802         	ldr	r0, [pc, #0x8]          @ 0x8003784 <<pq_slipstream::wire::Admission>::coefficients+0xa8>
 800377c: f004 f804    	bl	0x8007788 <core::panicking::panic_const::panic_const_rem_by_zero> @ imm = #0x4008
 8003780: 20 84 00 08  	.word	0x08008420
 8003784: 2c 84 00 08  	.word	0x0800842c

08003788 <<pq_slipstream::wire::Admission>::validate_retry>:
 8003788: b5f0         	push	{r4, r5, r6, r7, lr}
 800378a: af03         	add	r7, sp, #0xc
 800378c: b089         	sub	sp, #0x24
 800378e: 2500         	movs	r5, #0x0
 8003790: 2a29         	cmp	r2, #0x29
 8003792: d136         	bne	0x8003802 <<pq_slipstream::wire::Admission>::validate_retry+0x7a> @ imm = #0x6c
 8003794: 460e         	mov	r6, r1
 8003796: 4604         	mov	r4, r0
 8003798: 7808         	ldrb	r0, [r1]
 800379a: 2802         	cmp	r0, #0x2
 800379c: d131         	bne	0x8003802 <<pq_slipstream::wire::Admission>::validate_retry+0x7a> @ imm = #0x62
 800379e: 7870         	ldrb	r0, [r6, #0x1]
 80037a0: 2801         	cmp	r0, #0x1
 80037a2: d12e         	bne	0x8003802 <<pq_slipstream::wire::Admission>::validate_retry+0x7a> @ imm = #0x5c
 80037a4: 78b0         	ldrb	r0, [r6, #0x2]
 80037a6: 2801         	cmp	r0, #0x1
 80037a8: d12b         	bne	0x8003802 <<pq_slipstream::wire::Admission>::validate_retry+0x7a> @ imm = #0x56
 80037aa: 78f0         	ldrb	r0, [r6, #0x3]
 80037ac: 2803         	cmp	r0, #0x3
 80037ae: d228         	bhs	0x8003802 <<pq_slipstream::wire::Admission>::validate_retry+0x7a> @ imm = #0x50
 80037b0: 9300         	str	r3, [sp]
 80037b2: 7931         	ldrb	r1, [r6, #0x4]
 80037b4: 9103         	str	r1, [sp, #0xc]
 80037b6: a904         	add	r1, sp, #0x10
 80037b8: 9101         	str	r1, [sp, #0x4]
 80037ba: 9002         	str	r0, [sp, #0x8]
 80037bc: 1c48         	adds	r0, r1, #0x1
 80037be: 1d71         	adds	r1, r6, #0x5
 80037c0: 220f         	movs	r2, #0xf
 80037c2: f7fc fcd4    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x3658
 80037c6: 9803         	ldr	r0, [sp, #0xc]
 80037c8: 9901         	ldr	r1, [sp, #0x4]
 80037ca: 7008         	strb	r0, [r1]
 80037cc: 7c20         	ldrb	r0, [r4, #0x10]
 80037ce: 9902         	ldr	r1, [sp, #0x8]
 80037d0: 4281         	cmp	r1, r0
 80037d2: d116         	bne	0x8003802 <<pq_slipstream::wire::Admission>::validate_retry+0x7a> @ imm = #0x2c
 80037d4: a804         	add	r0, sp, #0x10
 80037d6: 2210         	movs	r2, #0x10
 80037d8: 4621         	mov	r1, r4
 80037da: f7fc fcb1    	bl	0x8000140 <memcmp>      @ imm = #-0x369e
 80037de: 2800         	cmp	r0, #0x0
 80037e0: d10f         	bne	0x8003802 <<pq_slipstream::wire::Admission>::validate_retry+0x7a> @ imm = #0x1e
 80037e2: 7e30         	ldrb	r0, [r6, #0x18]
 80037e4: 4241         	rsbs	r1, r0, #0
 80037e6: 4141         	adcs	r1, r0
 80037e8: 9a00         	ldr	r2, [sp]
 80037ea: 430a         	orrs	r2, r1
 80037ec: 0881         	lsrs	r1, r0, #0x2
 80037ee: 0180         	lsls	r0, r0, #0x6
 80037f0: 1840         	adds	r0, r0, r1
 80037f2: b2c0         	uxtb	r0, r0
 80037f4: 2804         	cmp	r0, #0x4
 80037f6: d301         	blo	0x80037fc <<pq_slipstream::wire::Admission>::validate_retry+0x74> @ imm = #0x2
 80037f8: 2000         	movs	r0, #0x0
 80037fa: e000         	b	0x80037fe <<pq_slipstream::wire::Admission>::validate_retry+0x76> @ imm = #0x0
 80037fc: 2001         	movs	r0, #0x1
 80037fe: 4010         	ands	r0, r2
 8003800: 4245         	rsbs	r5, r0, #0
 8003802: 4628         	mov	r0, r5
 8003804: b009         	add	sp, #0x24
 8003806: bdf0         	pop	{r4, r5, r6, r7, pc}

08003808 <<pq_slipstream::wire::Admission>::check>:
 8003808: b5f0         	push	{r4, r5, r6, r7, lr}
 800380a: af03         	add	r7, sp, #0xc
 800380c: b091         	sub	sp, #0x44
 800380e: 4604         	mov	r4, r0
 8003810: 68bd         	ldr	r5, [r7, #0x8]
 8003812: 2d24         	cmp	r5, #0x24
 8003814: d32e         	blo	0x8003874 <<pq_slipstream::wire::Admission>::check+0x6c> @ imm = #0x5c
 8003816: 2050         	movs	r0, #0x50
 8003818: 5c0e         	ldrb	r6, [r1, r0]
 800381a: 201f         	movs	r0, #0x1f
 800381c: 4030         	ands	r0, r6
 800381e: 9105         	str	r1, [sp, #0x14]
 8003820: 2140         	movs	r1, #0x40
 8003822: 4081         	lsls	r1, r0
 8003824: 428d         	cmp	r5, r1
 8003826: d825         	bhi	0x8003874 <<pq_slipstream::wire::Admission>::check+0x6c> @ imm = #0x4a
 8003828: b2d0         	uxtb	r0, r2
 800382a: 7819         	ldrb	r1, [r3]
 800382c: 4281         	cmp	r1, r0
 800382e: d121         	bne	0x8003874 <<pq_slipstream::wire::Admission>::check+0x6c> @ imm = #0x42
 8003830: 7858         	ldrb	r0, [r3, #0x1]
 8003832: 2801         	cmp	r0, #0x1
 8003834: d11e         	bne	0x8003874 <<pq_slipstream::wire::Admission>::check+0x6c> @ imm = #0x3c
 8003836: 7898         	ldrb	r0, [r3, #0x2]
 8003838: 2801         	cmp	r0, #0x1
 800383a: d11b         	bne	0x8003874 <<pq_slipstream::wire::Admission>::check+0x6c> @ imm = #0x36
 800383c: 78d8         	ldrb	r0, [r3, #0x3]
 800383e: 2803         	cmp	r0, #0x3
 8003840: d218         	bhs	0x8003874 <<pq_slipstream::wire::Admission>::check+0x6c> @ imm = #0x30
 8003842: 7919         	ldrb	r1, [r3, #0x4]
 8003844: 9104         	str	r1, [sp, #0x10]
 8003846: a906         	add	r1, sp, #0x18
 8003848: 9102         	str	r1, [sp, #0x8]
 800384a: 9003         	str	r0, [sp, #0xc]
 800384c: 1c48         	adds	r0, r1, #0x1
 800384e: 9301         	str	r3, [sp, #0x4]
 8003850: 1d59         	adds	r1, r3, #0x5
 8003852: 220f         	movs	r2, #0xf
 8003854: f7fc fc8b    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x36ea
 8003858: 9804         	ldr	r0, [sp, #0x10]
 800385a: 9902         	ldr	r1, [sp, #0x8]
 800385c: 7008         	strb	r0, [r1]
 800385e: 9803         	ldr	r0, [sp, #0xc]
 8003860: 42b0         	cmp	r0, r6
 8003862: d107         	bne	0x8003874 <<pq_slipstream::wire::Admission>::check+0x6c> @ imm = #0xe
 8003864: 9905         	ldr	r1, [sp, #0x14]
 8003866: 3140         	adds	r1, #0x40
 8003868: a806         	add	r0, sp, #0x18
 800386a: 2210         	movs	r2, #0x10
 800386c: f7fc fc68    	bl	0x8000140 <memcmp>      @ imm = #-0x3730
 8003870: 2800         	cmp	r0, #0x0
 8003872: d004         	beq	0x800387e <<pq_slipstream::wire::Admission>::check+0x76> @ imm = #0x8
 8003874: 2000         	movs	r0, #0x0
 8003876: 6020         	str	r0, [r4]
 8003878: 7120         	strb	r0, [r4, #0x4]
 800387a: b011         	add	sp, #0x44
 800387c: bdf0         	pop	{r4, r5, r6, r7, pc}
 800387e: 462e         	mov	r6, r5
 8003880: 3e10         	subs	r6, #0x10
 8003882: 960f         	str	r6, [sp, #0x3c]
 8003884: 9801         	ldr	r0, [sp, #0x4]
 8003886: 900e         	str	r0, [sp, #0x38]
 8003888: 2001         	movs	r0, #0x1
 800388a: 9004         	str	r0, [sp, #0x10]
 800388c: 9000         	str	r0, [sp]
 800388e: a806         	add	r0, sp, #0x18
 8003890: 2220         	movs	r2, #0x20
 8003892: ab0e         	add	r3, sp, #0x38
 8003894: 9905         	ldr	r1, [sp, #0x14]
 8003896: f003 f8bb    	bl	0x8006a10 <pq_slipstream::primitives::hash::hmac_parts> @ imm = #0x3176
 800389a: 9801         	ldr	r0, [sp, #0x4]
 800389c: 1980         	adds	r0, r0, r6
 800389e: 2200         	movs	r2, #0x0
 80038a0: 4611         	mov	r1, r2
 80038a2: ab06         	add	r3, sp, #0x18
 80038a4: 5c9b         	ldrb	r3, [r3, r2]
 80038a6: 5c86         	ldrb	r6, [r0, r2]
 80038a8: 405e         	eors	r6, r3
 80038aa: 4331         	orrs	r1, r6
 80038ac: 1c52         	adds	r2, r2, #0x1
 80038ae: 2a10         	cmp	r2, #0x10
 80038b0: d1f7         	bne	0x80038a2 <<pq_slipstream::wire::Admission>::check+0x9a> @ imm = #-0x12
 80038b2: a810         	add	r0, sp, #0x40
 80038b4: 7001         	strb	r1, [r0]
 80038b6: 7800         	ldrb	r0, [r0]
 80038b8: 2800         	cmp	r0, #0x0
 80038ba: d003         	beq	0x80038c4 <<pq_slipstream::wire::Admission>::check+0xbc> @ imm = #0x6
 80038bc: 2000         	movs	r0, #0x0
 80038be: 6020         	str	r0, [r4]
 80038c0: 9804         	ldr	r0, [sp, #0x10]
 80038c2: e7d9         	b	0x8003878 <<pq_slipstream::wire::Admission>::check+0x70> @ imm = #-0x4e
 80038c4: 3d24         	subs	r5, #0x24
 80038c6: 9801         	ldr	r0, [sp, #0x4]
 80038c8: 3014         	adds	r0, #0x14
 80038ca: c421         	stm	r4!, {r0, r5}
 80038cc: e7d5         	b	0x800387a <<pq_slipstream::wire::Admission>::check+0x72> @ imm = #-0x56
 80038ce: d4d4         	bmi	0x800387a <<pq_slipstream::wire::Admission>::check+0x72> @ imm = #-0x58

080038d0 <<pq_slipstream::wire::Admission>::derive>:
 80038d0: b5f0         	push	{r4, r5, r6, r7, lr}
 80038d2: af03         	add	r7, sp, #0xc
 80038d4: b091         	sub	sp, #0x44
 80038d6: 9203         	str	r2, [sp, #0xc]
 80038d8: 9104         	str	r1, [sp, #0x10]
 80038da: 4604         	mov	r4, r0
 80038dc: 203d         	movs	r0, #0x3d
 80038de: 9010         	str	r0, [sp, #0x40]
 80038e0: 930f         	str	r3, [sp, #0x3c]
 80038e2: 2009         	movs	r0, #0x9
 80038e4: 900e         	str	r0, [sp, #0x38]
 80038e6: 4813         	ldr	r0, [pc, #0x4c]         @ 0x8003934 <<pq_slipstream::wire::Admission>::derive+0x64>
 80038e8: 900d         	str	r0, [sp, #0x34]
 80038ea: ad05         	add	r5, sp, #0x14
 80038ec: a90d         	add	r1, sp, #0x34
 80038ee: 2602         	movs	r6, #0x2
 80038f0: 4628         	mov	r0, r5
 80038f2: 9502         	str	r5, [sp, #0x8]
 80038f4: 4632         	mov	r2, r6
 80038f6: f003 f96b    	bl	0x8006bd0 <pq_slipstream::primitives::hash::sha256_parts> @ imm = #0x32d6
 80038fa: 2220         	movs	r2, #0x20
 80038fc: 9210         	str	r2, [sp, #0x40]
 80038fe: 950f         	str	r5, [sp, #0x3c]
 8003900: 200e         	movs	r0, #0xe
 8003902: 900e         	str	r0, [sp, #0x38]
 8003904: 480c         	ldr	r0, [pc, #0x30]         @ 0x8003938 <<pq_slipstream::wire::Admission>::derive+0x68>
 8003906: 900d         	str	r0, [sp, #0x34]
 8003908: 9600         	str	r6, [sp]
 800390a: ab0d         	add	r3, sp, #0x34
 800390c: 4620         	mov	r0, r4
 800390e: 9903         	ldr	r1, [sp, #0xc]
 8003910: 4615         	mov	r5, r2
 8003912: f003 f87d    	bl	0x8006a10 <pq_slipstream::primitives::hash::hmac_parts> @ imm = #0x30fa
 8003916: 4620         	mov	r0, r4
 8003918: 3040         	adds	r0, #0x40
 800391a: 2211         	movs	r2, #0x11
 800391c: 9904         	ldr	r1, [sp, #0x10]
 800391e: f7fc fc26    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x37b4
 8003922: 3420         	adds	r4, #0x20
 8003924: 4620         	mov	r0, r4
 8003926: 9902         	ldr	r1, [sp, #0x8]
 8003928: 462a         	mov	r2, r5
 800392a: f7fc fc20    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x37c0
 800392e: b011         	add	sp, #0x44
 8003930: bdf0         	pop	{r4, r5, r6, r7, pc}
 8003932: 46c0         	mov	r8, r8
 8003934: 3c 84 00 08  	.word	0x0800843c
 8003938: 45 84 00 08  	.word	0x08008445

0800393c <<pq_slipstream::wire::Admission>::control>:
 800393c: b5f0         	push	{r4, r5, r6, r7, lr}
 800393e: af03         	add	r7, sp, #0xc
 8003940: b091         	sub	sp, #0x44
 8003942: 9306         	str	r3, [sp, #0x18]
 8003944: 9205         	str	r2, [sp, #0x14]
 8003946: 4604         	mov	r4, r0
 8003948: 68be         	ldr	r6, [r7, #0x8]
 800394a: 4635         	mov	r5, r6
 800394c: 3524         	adds	r5, #0x24
 800394e: 6938         	ldr	r0, [r7, #0x10]
 8003950: 42a8         	cmp	r0, r5
 8003952: d334         	blo	0x80039be <<pq_slipstream::wire::Admission>::control+0x82> @ imm = #0x68
 8003954: 2050         	movs	r0, #0x50
 8003956: 5c08         	ldrb	r0, [r1, r0]
 8003958: 460a         	mov	r2, r1
 800395a: 211f         	movs	r1, #0x1f
 800395c: 4001         	ands	r1, r0
 800395e: 2340         	movs	r3, #0x40
 8003960: 408b         	lsls	r3, r1
 8003962: 429d         	cmp	r5, r3
 8003964: d82b         	bhi	0x80039be <<pq_slipstream::wire::Admission>::control+0x82> @ imm = #0x56
 8003966: 9404         	str	r4, [sp, #0x10]
 8003968: 68fc         	ldr	r4, [r7, #0xc]
 800396a: 70e0         	strb	r0, [r4, #0x3]
 800396c: 2001         	movs	r0, #0x1
 800396e: 9002         	str	r0, [sp, #0x8]
 8003970: 70a0         	strb	r0, [r4, #0x2]
 8003972: 7060         	strb	r0, [r4, #0x1]
 8003974: 9805         	ldr	r0, [sp, #0x14]
 8003976: 7020         	strb	r0, [r4]
 8003978: 1d20         	adds	r0, r4, #0x4
 800397a: 9203         	str	r2, [sp, #0xc]
 800397c: 4611         	mov	r1, r2
 800397e: 3140         	adds	r1, #0x40
 8003980: 2210         	movs	r2, #0x10
 8003982: 9205         	str	r2, [sp, #0x14]
 8003984: f7fc fbf3    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x381a
 8003988: 4620         	mov	r0, r4
 800398a: 3014         	adds	r0, #0x14
 800398c: 9906         	ldr	r1, [sp, #0x18]
 800398e: 4632         	mov	r2, r6
 8003990: f7fc fbed    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x3826
 8003994: 940f         	str	r4, [sp, #0x3c]
 8003996: 3614         	adds	r6, #0x14
 8003998: 9610         	str	r6, [sp, #0x40]
 800399a: 9802         	ldr	r0, [sp, #0x8]
 800399c: 9000         	str	r0, [sp]
 800399e: a807         	add	r0, sp, #0x1c
 80039a0: 9006         	str	r0, [sp, #0x18]
 80039a2: 2220         	movs	r2, #0x20
 80039a4: ab0f         	add	r3, sp, #0x3c
 80039a6: 9903         	ldr	r1, [sp, #0xc]
 80039a8: f003 f832    	bl	0x8006a10 <pq_slipstream::primitives::hash::hmac_parts> @ imm = #0x3064
 80039ac: 19a0         	adds	r0, r4, r6
 80039ae: 9c04         	ldr	r4, [sp, #0x10]
 80039b0: 9906         	ldr	r1, [sp, #0x18]
 80039b2: 9a05         	ldr	r2, [sp, #0x14]
 80039b4: f7fc fbdb    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x384a
 80039b8: 6065         	str	r5, [r4, #0x4]
 80039ba: 2000         	movs	r0, #0x0
 80039bc: e002         	b	0x80039c4 <<pq_slipstream::wire::Admission>::control+0x88> @ imm = #0x4
 80039be: 2007         	movs	r0, #0x7
 80039c0: 7060         	strb	r0, [r4, #0x1]
 80039c2: 2001         	movs	r0, #0x1
 80039c4: 7020         	strb	r0, [r4]
 80039c6: b011         	add	sp, #0x44
 80039c8: bdf0         	pop	{r4, r5, r6, r7, pc}
 80039ca: d4d4         	bmi	0x8003976 <<pq_slipstream::wire::Admission>::control+0x3a> @ imm = #-0x58

080039cc <<pq_slipstream::wire::Admission>::fragment>:
 80039cc: b5f0         	push	{r4, r5, r6, r7, lr}
 80039ce: af03         	add	r7, sp, #0xc
 80039d0: b097         	sub	sp, #0x5c
 80039d2: 930a         	str	r3, [sp, #0x28]
 80039d4: 2350         	movs	r3, #0x50
 80039d6: 5ccd         	ldrb	r5, [r1, r3]
 80039d8: b2d3         	uxtb	r3, r2
 80039da: 68bc         	ldr	r4, [r7, #0x8]
 80039dc: 2b06         	cmp	r3, #0x6
 80039de: d005         	beq	0x80039ec <<pq_slipstream::wire::Admission>::fragment+0x20> @ imm = #0xa
 80039e0: 2b05         	cmp	r3, #0x5
 80039e2: d130         	bne	0x8003a46 <<pq_slipstream::wire::Admission>::fragment+0x7a> @ imm = #0x60
 80039e4: 2333         	movs	r3, #0x33
 80039e6: 011b         	lsls	r3, r3, #0x4
 80039e8: 3310         	adds	r3, #0x10
 80039ea: e001         	b	0x80039f0 <<pq_slipstream::wire::Admission>::fragment+0x24> @ imm = #0x2
 80039ec: 2333         	movs	r3, #0x33
 80039ee: 011b         	lsls	r3, r3, #0x4
 80039f0: 429c         	cmp	r4, r3
 80039f2: d128         	bne	0x8003a46 <<pq_slipstream::wire::Admission>::fragment+0x7a> @ imm = #0x50
 80039f4: 9209         	str	r2, [sp, #0x24]
 80039f6: 9108         	str	r1, [sp, #0x20]
 80039f8: 9006         	str	r0, [sp, #0x18]
 80039fa: 201f         	movs	r0, #0x1f
 80039fc: 9504         	str	r5, [sp, #0x10]
 80039fe: 4028         	ands	r0, r5
 8003a00: 2640         	movs	r6, #0x40
 8003a02: 4086         	lsls	r6, r0
 8003a04: 3e25         	subs	r6, #0x25
 8003a06: 68f8         	ldr	r0, [r7, #0xc]
 8003a08: 9007         	str	r0, [sp, #0x1c]
 8003a0a: 4620         	mov	r0, r4
 8003a0c: 4631         	mov	r1, r6
 8003a0e: f7fd f833    	bl	0x8000a78 <__aeabi_uidivmod> @ imm = #-0x2f9a
 8003a12: 4631         	mov	r1, r6
 8003a14: 4341         	muls	r1, r0, r1
 8003a16: 1a61         	subs	r1, r4, r1
 8003a18: 940b         	str	r4, [sp, #0x2c]
 8003a1a: d000         	beq	0x8003a1e <<pq_slipstream::wire::Admission>::fragment+0x52> @ imm = #0x0
 8003a1c: 1c40         	adds	r0, r0, #0x1
 8003a1e: 9005         	str	r0, [sp, #0x14]
 8003a20: 9000         	str	r0, [sp]
 8003a22: ac0d         	add	r4, sp, #0x34
 8003a24: 4620         	mov	r0, r4
 8003a26: 9908         	ldr	r1, [sp, #0x20]
 8003a28: 9a09         	ldr	r2, [sp, #0x24]
 8003a2a: 9d07         	ldr	r5, [sp, #0x1c]
 8003a2c: 462b         	mov	r3, r5
 8003a2e: f7ff fe55    	bl	0x80036dc <<pq_slipstream::wire::Admission>::coefficients> @ imm = #-0x356
 8003a32: 7820         	ldrb	r0, [r4]
 8003a34: 2801         	cmp	r0, #0x1
 8003a36: d10a         	bne	0x8003a4e <<pq_slipstream::wire::Admission>::fragment+0x82> @ imm = #0x14
 8003a38: a80d         	add	r0, sp, #0x34
 8003a3a: 7840         	ldrb	r0, [r0, #0x1]
 8003a3c: 2101         	movs	r1, #0x1
 8003a3e: 9a06         	ldr	r2, [sp, #0x18]
 8003a40: 7011         	strb	r1, [r2]
 8003a42: 7050         	strb	r0, [r2, #0x1]
 8003a44: e001         	b	0x8003a4a <<pq_slipstream::wire::Admission>::fragment+0x7e> @ imm = #0x2
 8003a46: 2101         	movs	r1, #0x1
 8003a48: 8001         	strh	r1, [r0]
 8003a4a: b017         	add	sp, #0x5c
 8003a4c: bdf0         	pop	{r4, r5, r6, r7, pc}
 8003a4e: b2e8         	uxtb	r0, r5
 8003a50: 4601         	mov	r1, r0
 8003a52: 4371         	muls	r1, r6, r1
 8003a54: 9c0b         	ldr	r4, [sp, #0x2c]
 8003a56: 1a61         	subs	r1, r4, r1
 8003a58: 910c         	str	r1, [sp, #0x30]
 8003a5a: 42b1         	cmp	r1, r6
 8003a5c: d300         	blo	0x8003a60 <<pq_slipstream::wire::Admission>::fragment+0x94> @ imm = #0x0
 8003a5e: 960c         	str	r6, [sp, #0x30]
 8003a60: 697a         	ldr	r2, [r7, #0x14]
 8003a62: 9905         	ldr	r1, [sp, #0x14]
 8003a64: 4281         	cmp	r1, r0
 8003a66: d800         	bhi	0x8003a6a <<pq_slipstream::wire::Admission>::fragment+0x9e> @ imm = #0x0
 8003a68: 960c         	str	r6, [sp, #0x30]
 8003a6a: 980c         	ldr	r0, [sp, #0x30]
 8003a6c: 3025         	adds	r0, #0x25
 8003a6e: 4282         	cmp	r2, r0
 8003a70: d203         	bhs	0x8003a7a <<pq_slipstream::wire::Admission>::fragment+0xae> @ imm = #0x6
 8003a72: 4854         	ldr	r0, [pc, #0x150]        @ 0x8003bc4 <<pq_slipstream::wire::Admission>::fragment+0x1f8>
 8003a74: 9906         	ldr	r1, [sp, #0x18]
 8003a76: 8008         	strh	r0, [r1]
 8003a78: e7e7         	b	0x8003a4a <<pq_slipstream::wire::Admission>::fragment+0x7e> @ imm = #-0x32
 8003a7a: 9003         	str	r0, [sp, #0xc]
 8003a7c: 2a13         	cmp	r2, #0x13
 8003a7e: d971         	bls	0x8003b64 <<pq_slipstream::wire::Admission>::fragment+0x198> @ imm = #0xe2
 8003a80: 9908         	ldr	r1, [sp, #0x20]
 8003a82: 3140         	adds	r1, #0x40
 8003a84: 693b         	ldr	r3, [r7, #0x10]
 8003a86: 9d0e         	ldr	r5, [sp, #0x38]
 8003a88: 9804         	ldr	r0, [sp, #0x10]
 8003a8a: 70d8         	strb	r0, [r3, #0x3]
 8003a8c: 2001         	movs	r0, #0x1
 8003a8e: 7098         	strb	r0, [r3, #0x2]
 8003a90: 9002         	str	r0, [sp, #0x8]
 8003a92: 7058         	strb	r0, [r3, #0x1]
 8003a94: 9809         	ldr	r0, [sp, #0x24]
 8003a96: 7018         	strb	r0, [r3]
 8003a98: 9304         	str	r3, [sp, #0x10]
 8003a9a: 1d18         	adds	r0, r3, #0x4
 8003a9c: 9205         	str	r2, [sp, #0x14]
 8003a9e: 2210         	movs	r2, #0x10
 8003aa0: f7fc fb65    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x3936
 8003aa4: 9805         	ldr	r0, [sp, #0x14]
 8003aa6: 2814         	cmp	r0, #0x14
 8003aa8: d06b         	beq	0x8003b82 <<pq_slipstream::wire::Admission>::fragment+0x1b6> @ imm = #0xd6
 8003aaa: 9807         	ldr	r0, [sp, #0x1c]
 8003aac: 9a04         	ldr	r2, [sp, #0x10]
 8003aae: 7510         	strb	r0, [r2, #0x14]
 8003ab0: 9b0c         	ldr	r3, [sp, #0x30]
 8003ab2: 4619         	mov	r1, r3
 8003ab4: 3115         	adds	r1, #0x15
 8003ab6: 2015         	movs	r0, #0x15
 8003ab8: 43c0         	mvns	r0, r0
 8003aba: 4283         	cmp	r3, r0
 8003abc: 4610         	mov	r0, r2
 8003abe: 9a05         	ldr	r2, [sp, #0x14]
 8003ac0: d855         	bhi	0x8003b6e <<pq_slipstream::wire::Admission>::fragment+0x1a2> @ imm = #0xaa
 8003ac2: 4291         	cmp	r1, r2
 8003ac4: d853         	bhi	0x8003b6e <<pq_slipstream::wire::Admission>::fragment+0x1a2> @ imm = #0xa6
 8003ac6: 9107         	str	r1, [sp, #0x1c]
 8003ac8: 3015         	adds	r0, #0x15
 8003aca: 9009         	str	r0, [sp, #0x24]
 8003acc: 990c         	ldr	r1, [sp, #0x30]
 8003ace: f7fc fbd5    	bl	0x800027c <__aeabi_memclr> @ imm = #-0x3856
 8003ad2: 2d00         	cmp	r5, #0x0
 8003ad4: d029         	beq	0x8003b2a <<pq_slipstream::wire::Admission>::fragment+0x15e> @ imm = #0x52
 8003ad6: 2d00         	cmp	r5, #0x0
 8003ad8: d007         	beq	0x8003aea <<pq_slipstream::wire::Admission>::fragment+0x11e> @ imm = #0xe
 8003ada: 4268         	rsbs	r0, r5, #0
 8003adc: 4028         	ands	r0, r5
 8003ade: 492b         	ldr	r1, [pc, #0xac]         @ 0x8003b8c <<pq_slipstream::wire::Admission>::fragment+0x1c0>
 8003ae0: 4348         	muls	r0, r1, r0
 8003ae2: 0ec0         	lsrs	r0, r0, #0x1b
 8003ae4: a12a         	adr	r1, #168 <<pq_slipstream::wire::Admission>::fragment+0x146>
 8003ae6: 5c08         	ldrb	r0, [r1, r0]
 8003ae8: e000         	b	0x8003aec <<pq_slipstream::wire::Admission>::fragment+0x120> @ imm = #0x0
 8003aea: 2020         	movs	r0, #0x20
 8003aec: 4370         	muls	r0, r6, r0
 8003aee: 1982         	adds	r2, r0, r6
 8003af0: 4294         	cmp	r4, r2
 8003af2: 4621         	mov	r1, r4
 8003af4: d300         	blo	0x8003af8 <<pq_slipstream::wire::Admission>::fragment+0x12c> @ imm = #0x0
 8003af6: 4611         	mov	r1, r2
 8003af8: 4281         	cmp	r1, r0
 8003afa: d32f         	blo	0x8003b5c <<pq_slipstream::wire::Admission>::fragment+0x190> @ imm = #0x5e
 8003afc: 1a09         	subs	r1, r1, r0
 8003afe: 9a0c         	ldr	r2, [sp, #0x30]
 8003b00: 4291         	cmp	r1, r2
 8003b02: d300         	blo	0x8003b06 <<pq_slipstream::wire::Admission>::fragment+0x13a> @ imm = #0x0
 8003b04: 990c         	ldr	r1, [sp, #0x30]
 8003b06: 2900         	cmp	r1, #0x0
 8003b08: d00b         	beq	0x8003b22 <<pq_slipstream::wire::Admission>::fragment+0x156> @ imm = #0x16
 8003b0a: 9a0a         	ldr	r2, [sp, #0x28]
 8003b0c: 1810         	adds	r0, r2, r0
 8003b0e: 4249         	rsbs	r1, r1, #0
 8003b10: 9a09         	ldr	r2, [sp, #0x24]
 8003b12: 7803         	ldrb	r3, [r0]
 8003b14: 7814         	ldrb	r4, [r2]
 8003b16: 405c         	eors	r4, r3
 8003b18: 7014         	strb	r4, [r2]
 8003b1a: 1c40         	adds	r0, r0, #0x1
 8003b1c: 1c52         	adds	r2, r2, #0x1
 8003b1e: 1c49         	adds	r1, r1, #0x1
 8003b20: d3f7         	blo	0x8003b12 <<pq_slipstream::wire::Admission>::fragment+0x146> @ imm = #-0x12
 8003b22: 1e68         	subs	r0, r5, #0x1
 8003b24: 4005         	ands	r5, r0
 8003b26: 9c0b         	ldr	r4, [sp, #0x2c]
 8003b28: d1d5         	bne	0x8003ad6 <<pq_slipstream::wire::Admission>::fragment+0x10a> @ imm = #-0x56
 8003b2a: 9d04         	ldr	r5, [sp, #0x10]
 8003b2c: 9515         	str	r5, [sp, #0x54]
 8003b2e: 9e07         	ldr	r6, [sp, #0x1c]
 8003b30: 9616         	str	r6, [sp, #0x58]
 8003b32: 9802         	ldr	r0, [sp, #0x8]
 8003b34: 9000         	str	r0, [sp]
 8003b36: a80d         	add	r0, sp, #0x34
 8003b38: 2220         	movs	r2, #0x20
 8003b3a: ab15         	add	r3, sp, #0x54
 8003b3c: 9908         	ldr	r1, [sp, #0x20]
 8003b3e: f002 ff67    	bl	0x8006a10 <pq_slipstream::primitives::hash::hmac_parts> @ imm = #0x2ece
 8003b42: 9c03         	ldr	r4, [sp, #0xc]
 8003b44: 42b4         	cmp	r4, r6
 8003b46: d316         	blo	0x8003b76 <<pq_slipstream::wire::Admission>::fragment+0x1aa> @ imm = #0x2c
 8003b48: 19a8         	adds	r0, r5, r6
 8003b4a: a90d         	add	r1, sp, #0x34
 8003b4c: 2210         	movs	r2, #0x10
 8003b4e: f7fc fb0e    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x39e4
 8003b52: 9906         	ldr	r1, [sp, #0x18]
 8003b54: 604c         	str	r4, [r1, #0x4]
 8003b56: 2000         	movs	r0, #0x0
 8003b58: 7008         	strb	r0, [r1]
 8003b5a: e776         	b	0x8003a4a <<pq_slipstream::wire::Admission>::fragment+0x7e> @ imm = #-0x114
 8003b5c: 4b14         	ldr	r3, [pc, #0x50]         @ 0x8003bb0 <<pq_slipstream::wire::Admission>::fragment+0x1e4>
 8003b5e: 4622         	mov	r2, r4
 8003b60: f004 f9a2    	bl	0x8007ea8 <core::slice::index::slice_index_fail> @ imm = #0x4344
 8003b64: 2000         	movs	r0, #0x0
 8003b66: 2114         	movs	r1, #0x14
 8003b68: 4b15         	ldr	r3, [pc, #0x54]         @ 0x8003bc0 <<pq_slipstream::wire::Admission>::fragment+0x1f4>
 8003b6a: f004 f99d    	bl	0x8007ea8 <core::slice::index::slice_index_fail> @ imm = #0x433a
 8003b6e: 2015         	movs	r0, #0x15
 8003b70: 4b11         	ldr	r3, [pc, #0x44]         @ 0x8003bb8 <<pq_slipstream::wire::Admission>::fragment+0x1ec>
 8003b72: f004 f999    	bl	0x8007ea8 <core::slice::index::slice_index_fail> @ imm = #0x4332
 8003b76: 4b0f         	ldr	r3, [pc, #0x3c]         @ 0x8003bb4 <<pq_slipstream::wire::Admission>::fragment+0x1e8>
 8003b78: 4630         	mov	r0, r6
 8003b7a: 4621         	mov	r1, r4
 8003b7c: 9a05         	ldr	r2, [sp, #0x14]
 8003b7e: f004 f993    	bl	0x8007ea8 <core::slice::index::slice_index_fail> @ imm = #0x4326
 8003b82: 2014         	movs	r0, #0x14
 8003b84: 4a0d         	ldr	r2, [pc, #0x34]         @ 0x8003bbc <<pq_slipstream::wire::Admission>::fragment+0x1f0>
 8003b86: 4601         	mov	r1, r0
 8003b88: f003 fe08    	bl	0x800779c <core::panicking::panic_bounds_check> @ imm = #0x3c10
 8003b8c: 31 b5 7c 07  	.word	0x077cb531
 8003b90: 00 01 1c 02  	.word	0x021c0100
 8003b94: 1d 0e 18 03  	.word	0x03180e1d
 8003b98: 1e 16 14 0f  	.word	0x0f14161e
 8003b9c: 19 11 04 08  	.word	0x08041119
 8003ba0: 1f 1b 0d 17  	.word	0x170d1b1f
 8003ba4: 15 13 10 07  	.word	0x07101315
 8003ba8: 1a 0c 12 06  	.word	0x06120c1a
 8003bac: 0b 05 0a 09  	.word	0x090a050b
 8003bb0: 94 84 00 08  	.word	0x08008494
 8003bb4: 84 84 00 08  	.word	0x08008484
 8003bb8: 74 84 00 08  	.word	0x08008474
 8003bbc: 64 84 00 08  	.word	0x08008464
 8003bc0: 54 84 00 08  	.word	0x08008454
 8003bc4: 01 07 00 00  	.word	0x00000701

08003bc8 <<pq_slipstream::wire::Admission>::make_open>:
 8003bc8: b5f0         	push	{r4, r5, r6, r7, lr}
 8003bca: af03         	add	r7, sp, #0xc
 8003bcc: b0c3         	sub	sp, #0x10c
 8003bce: 9205         	str	r2, [sp, #0x14]
 8003bd0: 4604         	mov	r4, r0
 8003bd2: 68bd         	ldr	r5, [r7, #0x8]
 8003bd4: 2601         	movs	r6, #0x1
 8003bd6: 9103         	str	r1, [sp, #0xc]
 8003bd8: 4608         	mov	r0, r1
 8003bda: 9304         	str	r3, [sp, #0x10]
 8003bdc: 4619         	mov	r1, r3
 8003bde: 462a         	mov	r2, r5
 8003be0: 4633         	mov	r3, r6
 8003be2: f7ff fdd1    	bl	0x8003788 <<pq_slipstream::wire::Admission>::validate_retry> @ imm = #-0x45e
 8003be6: 43c0         	mvns	r0, r0
 8003be8: 0600         	lsls	r0, r0, #0x18
 8003bea: d003         	beq	0x8003bf4 <<pq_slipstream::wire::Admission>::make_open+0x2c> @ imm = #0x6
 8003bec: 7026         	strb	r6, [r4]
 8003bee: 2000         	movs	r0, #0x0
 8003bf0: 7060         	strb	r0, [r4, #0x1]
 8003bf2: e070         	b	0x8003cd6 <<pq_slipstream::wire::Admission>::make_open+0x10e> @ imm = #0xe0
 8003bf4: 4633         	mov	r3, r6
 8003bf6: 9e05         	ldr	r6, [sp, #0x14]
 8003bf8: 9402         	str	r4, [sp, #0x8]
 8003bfa: 2d19         	cmp	r5, #0x19
 8003bfc: d372         	blo	0x8003ce4 <<pq_slipstream::wire::Admission>::make_open+0x11c> @ imm = #0xe4
 8003bfe: 68f8         	ldr	r0, [r7, #0xc]
 8003c00: 9904         	ldr	r1, [sp, #0x10]
 8003c02: 7e0a         	ldrb	r2, [r1, #0x18]
 8003c04: 2800         	cmp	r0, #0x0
 8003c06: 461c         	mov	r4, r3
 8003c08: d005         	beq	0x8003c16 <<pq_slipstream::wire::Admission>::make_open+0x4e> @ imm = #0xa
 8003c0a: 2a00         	cmp	r2, #0x0
 8003c0c: d103         	bne	0x8003c16 <<pq_slipstream::wire::Admission>::make_open+0x4e> @ imm = #0x6
 8003c0e: 9902         	ldr	r1, [sp, #0x8]
 8003c10: 700c         	strb	r4, [r1]
 8003c12: 2000         	movs	r0, #0x0
 8003c14: e05e         	b	0x8003cd4 <<pq_slipstream::wire::Admission>::make_open+0x10c> @ imm = #0xbc
 8003c16: ba00         	rev	r0, r0
 8003c18: 9001         	str	r0, [sp, #0x4]
 8003c1a: 9006         	str	r0, [sp, #0x18]
 8003c1c: 2004         	movs	r0, #0x4
 8003c1e: 9000         	str	r0, [sp]
 8003c20: 4608         	mov	r0, r1
 8003c22: 3019         	adds	r0, #0x19
 8003c24: 4629         	mov	r1, r5
 8003c26: 3919         	subs	r1, #0x19
 8003c28: ab06         	add	r3, sp, #0x18
 8003c2a: f001 fb15    	bl	0x8005258 <pq_slipstream::wire::puzzle> @ imm = #0x162a
 8003c2e: 2800         	cmp	r0, #0x0
 8003c30: d04d         	beq	0x8003cce <<pq_slipstream::wire::Admission>::make_open+0x106> @ imm = #0x9a
 8003c32: a807         	add	r0, sp, #0x1c
 8003c34: 302d         	adds	r0, #0x2d
 8003c36: 2110         	movs	r1, #0x10
 8003c38: f7fc fb20    	bl	0x800027c <__aeabi_memclr> @ imm = #-0x39c0
 8003c3c: 2d29         	cmp	r5, #0x29
 8003c3e: d14c         	bne	0x8003cda <<pq_slipstream::wire::Admission>::make_open+0x112> @ imm = #0x98
 8003c40: ad07         	add	r5, sp, #0x1c
 8003c42: 2429         	movs	r4, #0x29
 8003c44: 4628         	mov	r0, r5
 8003c46: 9904         	ldr	r1, [sp, #0x10]
 8003c48: 4622         	mov	r2, r4
 8003c4a: f7fc fa90    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x3ae0
 8003c4e: 9a01         	ldr	r2, [sp, #0x4]
 8003c50: 552a         	strb	r2, [r5, r4]
 8003c52: 4628         	mov	r0, r5
 8003c54: 3029         	adds	r0, #0x29
 8003c56: 0e11         	lsrs	r1, r2, #0x18
 8003c58: 70c1         	strb	r1, [r0, #0x3]
 8003c5a: 0c11         	lsrs	r1, r2, #0x10
 8003c5c: 7081         	strb	r1, [r0, #0x2]
 8003c5e: 0a11         	lsrs	r1, r2, #0x8
 8003c60: 7041         	strb	r1, [r0, #0x1]
 8003c62: 2003         	movs	r0, #0x3
 8003c64: 7028         	strb	r0, [r5]
 8003c66: 202d         	movs	r0, #0x2d
 8003c68: 9022         	str	r0, [sp, #0x88]
 8003c6a: 9521         	str	r5, [sp, #0x84]
 8003c6c: 200a         	movs	r0, #0xa
 8003c6e: 9020         	str	r0, [sp, #0x80]
 8003c70: 4821         	ldr	r0, [pc, #0x84]         @ 0x8003cf8 <<pq_slipstream::wire::Admission>::make_open+0x130>
 8003c72: 901f         	str	r0, [sp, #0x7c]
 8003c74: 2002         	movs	r0, #0x2
 8003c76: 9000         	str	r0, [sp]
 8003c78: ac17         	add	r4, sp, #0x5c
 8003c7a: 2220         	movs	r2, #0x20
 8003c7c: ab1f         	add	r3, sp, #0x7c
 8003c7e: 4620         	mov	r0, r4
 8003c80: 4631         	mov	r1, r6
 8003c82: f002 fec5    	bl	0x8006a10 <pq_slipstream::primitives::hash::hmac_parts> @ imm = #0x2d8a
 8003c86: 4628         	mov	r0, r5
 8003c88: 302d         	adds	r0, #0x2d
 8003c8a: 2210         	movs	r2, #0x10
 8003c8c: 4621         	mov	r1, r4
 8003c8e: f7fc fa6e    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x3b24
 8003c92: a81f         	add	r0, sp, #0x7c
 8003c94: 9004         	str	r0, [sp, #0x10]
 8003c96: 4629         	mov	r1, r5
 8003c98: c94c         	ldm	r1!, {r2, r3, r6}
 8003c9a: c04c         	stm	r0!, {r2, r3, r6}
 8003c9c: c95c         	ldm	r1!, {r2, r3, r4, r6}
 8003c9e: c05c         	stm	r0!, {r2, r3, r4, r6}
 8003ca0: c95c         	ldm	r1!, {r2, r3, r4, r6}
 8003ca2: c05c         	stm	r0!, {r2, r3, r4, r6}
 8003ca4: c95c         	ldm	r1!, {r2, r3, r4, r6}
 8003ca6: c05c         	stm	r0!, {r2, r3, r4, r6}
 8003ca8: 7809         	ldrb	r1, [r1]
 8003caa: 7001         	strb	r1, [r0]
 8003cac: 9e04         	ldr	r6, [sp, #0x10]
 8003cae: 4630         	mov	r0, r6
 8003cb0: 303d         	adds	r0, #0x3d
 8003cb2: 9903         	ldr	r1, [sp, #0xc]
 8003cb4: 9a05         	ldr	r2, [sp, #0x14]
 8003cb6: 462b         	mov	r3, r5
 8003cb8: f7ff fe0a    	bl	0x80038d0 <<pq_slipstream::wire::Admission>::derive> @ imm = #-0x3ec
 8003cbc: 9c02         	ldr	r4, [sp, #0x8]
 8003cbe: 1c60         	adds	r0, r4, #0x1
 8003cc0: 228e         	movs	r2, #0x8e
 8003cc2: 4631         	mov	r1, r6
 8003cc4: f7fc fa53    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x3b5a
 8003cc8: 2000         	movs	r0, #0x0
 8003cca: 7020         	strb	r0, [r4]
 8003ccc: e003         	b	0x8003cd6 <<pq_slipstream::wire::Admission>::make_open+0x10e> @ imm = #0x6
 8003cce: 9902         	ldr	r1, [sp, #0x8]
 8003cd0: 700c         	strb	r4, [r1]
 8003cd2: 2002         	movs	r0, #0x2
 8003cd4: 7048         	strb	r0, [r1, #0x1]
 8003cd6: b043         	add	sp, #0x10c
 8003cd8: bdf0         	pop	{r4, r5, r6, r7, pc}
 8003cda: 2029         	movs	r0, #0x29
 8003cdc: 4a05         	ldr	r2, [pc, #0x14]         @ 0x8003cf4 <<pq_slipstream::wire::Admission>::make_open+0x12c>
 8003cde: 4629         	mov	r1, r5
 8003ce0: f004 f9ba    	bl	0x8008058 <core::slice::copy_from_slice_impl::len_mismatch_fail> @ imm = #0x4374
 8003ce4: 2018         	movs	r0, #0x18
 8003ce6: 4a02         	ldr	r2, [pc, #0x8]          @ 0x8003cf0 <<pq_slipstream::wire::Admission>::make_open+0x128>
 8003ce8: 4629         	mov	r1, r5
 8003cea: f003 fd57    	bl	0x800779c <core::panicking::panic_bounds_check> @ imm = #0x3aae
 8003cee: 46c0         	mov	r8, r8
 8003cf0: a4 84 00 08  	.word	0x080084a4
 8003cf4: b4 84 00 08  	.word	0x080084b4
 8003cf8: c4 84 00 08  	.word	0x080084c4

08003cfc <<pq_slipstream::handshake::Server as core::default::Default>::default>:
 8003cfc: b5d0         	push	{r4, r6, r7, lr}
 8003cfe: af02         	add	r7, sp, #0x8
 8003d00: 4604         	mov	r4, r0
 8003d02: 203f         	movs	r0, #0x3f
 8003d04: 0140         	lsls	r0, r0, #0x5
 8003d06: 1820         	adds	r0, r4, r0
 8003d08: 2125         	movs	r1, #0x25
 8003d0a: f7fc fafb    	bl	0x8000304 <__aeabi_memclr8> @ imm = #-0x3a0a
 8003d0e: 200d         	movs	r0, #0xd
 8003d10: 01c1         	lsls	r1, r0, #0x7
 8003d12: 4620         	mov	r0, r4
 8003d14: f7fc faf6    	bl	0x8000304 <__aeabi_memclr8> @ imm = #-0x3a14
 8003d18: 480a         	ldr	r0, [pc, #0x28]         @ 0x8003d44 <<pq_slipstream::handshake::Server as core::default::Default>::default+0x48>
 8003d1a: 2100         	movs	r1, #0x0
 8003d1c: 5421         	strb	r1, [r4, r0]
 8003d1e: 480a         	ldr	r0, [pc, #0x28]         @ 0x8003d48 <<pq_slipstream::handshake::Server as core::default::Default>::default+0x4c>
 8003d20: 2101         	movs	r1, #0x1
 8003d22: 5421         	strb	r1, [r4, r0]
 8003d24: 20dd         	movs	r0, #0xdd
 8003d26: 00c0         	lsls	r0, r0, #0x3
 8003d28: 1820         	adds	r0, r4, r0
 8003d2a: 21d2         	movs	r1, #0xd2
 8003d2c: f7fc faea    	bl	0x8000304 <__aeabi_memclr8> @ imm = #-0x3a2c
 8003d30: 4806         	ldr	r0, [pc, #0x18]         @ 0x8003d4c <<pq_slipstream::handshake::Server as core::default::Default>::default+0x50>
 8003d32: 1820         	adds	r0, r4, r0
 8003d34: 2124         	movs	r1, #0x24
 8003d36: f7fc fac3    	bl	0x80002c0 <__aeabi_memclr4> @ imm = #-0x3a7a
 8003d3a: 4805         	ldr	r0, [pc, #0x14]         @ 0x8003d50 <<pq_slipstream::handshake::Server as core::default::Default>::default+0x54>
 8003d3c: 2102         	movs	r1, #0x2
 8003d3e: 5421         	strb	r1, [r4, r0]
 8003d40: bdd0         	pop	{r4, r6, r7, pc}
 8003d42: 46c0         	mov	r8, r8
 8003d44: 05 08 00 00  	.word	0x00000805
 8003d48: 57 08 00 00  	.word	0x00000857
 8003d4c: bc 07 00 00  	.word	0x000007bc
 8003d50: e4 06 00 00  	.word	0x000006e4

08003d54 <<pq_slipstream::handshake::Server>::offer_rank>:
 8003d54: b5f0         	push	{r4, r5, r6, r7, lr}
 8003d56: af03         	add	r7, sp, #0xc
 8003d58: b08d         	sub	sp, #0x34
 8003d5a: 4604         	mov	r4, r0
 8003d5c: 4828         	ldr	r0, [pc, #0xa0]         @ 0x8003e00 <<pq_slipstream::handshake::Server>::offer_rank+0xac>
 8003d5e: 5c0e         	ldrb	r6, [r1, r0]
 8003d60: 2e0a         	cmp	r6, #0xa
 8003d62: d03c         	beq	0x8003dde <<pq_slipstream::handshake::Server>::offer_rank+0x8a> @ imm = #0x78
 8003d64: 460d         	mov	r5, r1
 8003d66: 1809         	adds	r1, r1, r0
 8003d68: 7848         	ldrb	r0, [r1, #0x1]
 8003d6a: 2800         	cmp	r0, #0x0
 8003d6c: d037         	beq	0x8003dde <<pq_slipstream::handshake::Server>::offer_rank+0x8a> @ imm = #0x6e
 8003d6e: 9604         	str	r6, [sp, #0x10]
 8003d70: 9103         	str	r1, [sp, #0xc]
 8003d72: 4822         	ldr	r0, [pc, #0x88]         @ 0x8003dfc <<pq_slipstream::handshake::Server>::offer_rank+0xa8>
 8003d74: 1828         	adds	r0, r5, r0
 8003d76: 9008         	str	r0, [sp, #0x20]
 8003d78: 4822         	ldr	r0, [pc, #0x88]         @ 0x8003e04 <<pq_slipstream::handshake::Server>::offer_rank+0xb0>
 8003d7a: 1828         	adds	r0, r5, r0
 8003d7c: 7800         	ldrb	r0, [r0]
 8003d7e: 211f         	movs	r1, #0x1f
 8003d80: 9109         	str	r1, [sp, #0x24]
 8003d82: 4008         	ands	r0, r1
 8003d84: 9207         	str	r2, [sp, #0x1c]
 8003d86: 2640         	movs	r6, #0x40
 8003d88: 4086         	lsls	r6, r0
 8003d8a: 3e25         	subs	r6, #0x25
 8003d8c: 200d         	movs	r0, #0xd
 8003d8e: 900a         	str	r0, [sp, #0x28]
 8003d90: 0180         	lsls	r0, r0, #0x6
 8003d92: 9006         	str	r0, [sp, #0x18]
 8003d94: 4631         	mov	r1, r6
 8003d96: 9305         	str	r3, [sp, #0x14]
 8003d98: f7fc fe6e    	bl	0x8000a78 <__aeabi_uidivmod> @ imm = #-0x3324
 8003d9c: 9908         	ldr	r1, [sp, #0x20]
 8003d9e: 6809         	ldr	r1, [r1]
 8003da0: 9a07         	ldr	r2, [sp, #0x1c]
 8003da2: 9201         	str	r2, [sp, #0x4]
 8003da4: 9a05         	ldr	r2, [sp, #0x14]
 8003da6: 9202         	str	r2, [sp, #0x8]
 8003da8: 4346         	muls	r6, r0, r6
 8003daa: 9a06         	ldr	r2, [sp, #0x18]
 8003dac: 4296         	cmp	r6, r2
 8003dae: d000         	beq	0x8003db2 <<pq_slipstream::handshake::Server>::offer_rank+0x5e> @ imm = #0x0
 8003db0: 1c40         	adds	r0, r0, #0x1
 8003db2: 9a09         	ldr	r2, [sp, #0x24]
 8003db4: 4010         	ands	r0, r2
 8003db6: 2600         	movs	r6, #0x0
 8003db8: 43f2         	mvns	r2, r6
 8003dba: 4082         	lsls	r2, r0
 8003dbc: 4051         	eors	r1, r2
 8003dbe: 43c8         	mvns	r0, r1
 8003dc0: 9000         	str	r0, [sp]
 8003dc2: 4811         	ldr	r0, [pc, #0x44]         @ 0x8003e08 <<pq_slipstream::handshake::Server>::offer_rank+0xb4>
 8003dc4: 1829         	adds	r1, r5, r0
 8003dc6: ad0b         	add	r5, sp, #0x2c
 8003dc8: 2311         	movs	r3, #0x11
 8003dca: 4628         	mov	r0, r5
 8003dcc: 9a0a         	ldr	r2, [sp, #0x28]
 8003dce: f002 fa00    	bl	0x80061d2 <pq_slipstream::handshake::rank> @ imm = #0x2400
 8003dd2: 7828         	ldrb	r0, [r5]
 8003dd4: 2801         	cmp	r0, #0x1
 8003dd6: d108         	bne	0x8003dea <<pq_slipstream::handshake::Server>::offer_rank+0x96> @ imm = #0x10
 8003dd8: a80b         	add	r0, sp, #0x2c
 8003dda: 7840         	ldrb	r0, [r0, #0x1]
 8003ddc: e000         	b	0x8003de0 <<pq_slipstream::handshake::Server>::offer_rank+0x8c> @ imm = #0x0
 8003dde: 2004         	movs	r0, #0x4
 8003de0: 7060         	strb	r0, [r4, #0x1]
 8003de2: 2601         	movs	r6, #0x1
 8003de4: 7026         	strb	r6, [r4]
 8003de6: b00d         	add	sp, #0x34
 8003de8: bdf0         	pop	{r4, r5, r6, r7, pc}
 8003dea: 980c         	ldr	r0, [sp, #0x30]
 8003dec: 9904         	ldr	r1, [sp, #0x10]
 8003dee: 2906         	cmp	r1, #0x6
 8003df0: d102         	bne	0x8003df8 <<pq_slipstream::handshake::Server>::offer_rank+0xa4> @ imm = #0x4
 8003df2: 2107         	movs	r1, #0x7
 8003df4: 9a03         	ldr	r2, [sp, #0xc]
 8003df6: 7011         	strb	r1, [r2]
 8003df8: 6060         	str	r0, [r4, #0x4]
 8003dfa: e7f3         	b	0x8003de4 <<pq_slipstream::handshake::Server>::offer_rank+0x90> @ imm = #-0x1a
 8003dfc: 64 07 00 00  	.word	0x00000764
 8003e00: 04 08 00 00  	.word	0x00000804
 8003e04: 56 08 00 00  	.word	0x00000856
 8003e08: 06 08 00 00  	.word	0x00000806

08003e0c <<pq_slipstream::handshake::Server>::reply_rank>:
 8003e0c: b5d0         	push	{r4, r6, r7, lr}
 8003e0e: af02         	add	r7, sp, #0x8
 8003e10: b084         	sub	sp, #0x10
 8003e12: 4c09         	ldr	r4, [pc, #0x24]         @ 0x8003e38 <<pq_slipstream::handshake::Server>::reply_rank+0x2c>
 8003e14: 5d0c         	ldrb	r4, [r1, r4]
 8003e16: 2c00         	cmp	r4, #0x0
 8003e18: d00a         	beq	0x8003e30 <<pq_slipstream::handshake::Server>::reply_rank+0x24> @ imm = #0x14
 8003e1a: 2433         	movs	r4, #0x33
 8003e1c: 0124         	lsls	r4, r4, #0x4
 8003e1e: ae00         	add	r6, sp, #0x0
 8003e20: c61c         	stm	r6!, {r2, r3, r4}
 8003e22: 4a07         	ldr	r2, [pc, #0x1c]         @ 0x8003e40 <<pq_slipstream::handshake::Server>::reply_rank+0x34>
 8003e24: 1889         	adds	r1, r1, r2
 8003e26: 220e         	movs	r2, #0xe
 8003e28: 2312         	movs	r3, #0x12
 8003e2a: f002 f957    	bl	0x80060dc <pq_slipstream::handshake::check_rank> @ imm = #0x22ae
 8003e2e: e001         	b	0x8003e34 <<pq_slipstream::handshake::Server>::reply_rank+0x28> @ imm = #0x2
 8003e30: 4902         	ldr	r1, [pc, #0x8]          @ 0x8003e3c <<pq_slipstream::handshake::Server>::reply_rank+0x30>
 8003e32: 8001         	strh	r1, [r0]
 8003e34: b004         	add	sp, #0x10
 8003e36: bdd0         	pop	{r4, r6, r7, pc}
 8003e38: 05 08 00 00  	.word	0x00000805
 8003e3c: 01 04 00 00  	.word	0x00000401
 8003e40: 06 08 00 00  	.word	0x00000806

08003e44 <<pq_slipstream::handshake::Server>::accept_turn>:
 8003e44: b5f0         	push	{r4, r5, r6, r7, lr}
 8003e46: af03         	add	r7, sp, #0xc
 8003e48: b089         	sub	sp, #0x24
 8003e4a: 4604         	mov	r4, r0
 8003e4c: 4824         	ldr	r0, [pc, #0x90]         @ 0x8003ee0 <<pq_slipstream::handshake::Server>::accept_turn+0x9c>
 8003e4e: 5c08         	ldrb	r0, [r1, r0]
 8003e50: 2800         	cmp	r0, #0x0
 8003e52: d01b         	beq	0x8003e8c <<pq_slipstream::handshake::Server>::accept_turn+0x48> @ imm = #0x36
 8003e54: 4616         	mov	r6, r2
 8003e56: 4821         	ldr	r0, [pc, #0x84]         @ 0x8003edc <<pq_slipstream::handshake::Server>::accept_turn+0x98>
 8003e58: 180d         	adds	r5, r1, r0
 8003e5a: 782a         	ldrb	r2, [r5]
 8003e5c: 1fd0         	subs	r0, r2, #0x7
 8003e5e: 2802         	cmp	r0, #0x2
 8003e60: d814         	bhi	0x8003e8c <<pq_slipstream::handshake::Server>::accept_turn+0x48> @ imm = #0x28
 8003e62: 7868         	ldrb	r0, [r5, #0x1]
 8003e64: 2800         	cmp	r0, #0x0
 8003e66: d011         	beq	0x8003e8c <<pq_slipstream::handshake::Server>::accept_turn+0x48> @ imm = #0x22
 8003e68: 9205         	str	r2, [sp, #0x14]
 8003e6a: 481e         	ldr	r0, [pc, #0x78]         @ 0x8003ee4 <<pq_slipstream::handshake::Server>::accept_turn+0xa0>
 8003e6c: 1809         	adds	r1, r1, r0
 8003e6e: 9300         	str	r3, [sp]
 8003e70: a807         	add	r0, sp, #0x1c
 8003e72: 220f         	movs	r2, #0xf
 8003e74: 9106         	str	r1, [sp, #0x18]
 8003e76: 4633         	mov	r3, r6
 8003e78: f7ff fcc6    	bl	0x8003808 <<pq_slipstream::wire::Admission>::check> @ imm = #-0x674
 8003e7c: 9807         	ldr	r0, [sp, #0x1c]
 8003e7e: 2800         	cmp	r0, #0x0
 8003e80: d00a         	beq	0x8003e98 <<pq_slipstream::handshake::Server>::accept_turn+0x54> @ imm = #0x14
 8003e82: 9808         	ldr	r0, [sp, #0x20]
 8003e84: 2800         	cmp	r0, #0x0
 8003e86: d009         	beq	0x8003e9c <<pq_slipstream::handshake::Server>::accept_turn+0x58> @ imm = #0x12
 8003e88: 2000         	movs	r0, #0x0
 8003e8a: e000         	b	0x8003e8e <<pq_slipstream::handshake::Server>::accept_turn+0x4a> @ imm = #0x0
 8003e8c: 2004         	movs	r0, #0x4
 8003e8e: 7060         	strb	r0, [r4, #0x1]
 8003e90: 2601         	movs	r6, #0x1
 8003e92: 7026         	strb	r6, [r4]
 8003e94: b009         	add	sp, #0x24
 8003e96: bdf0         	pop	{r4, r5, r6, r7, pc}
 8003e98: 9808         	ldr	r0, [sp, #0x20]
 8003e9a: e7f8         	b	0x8003e8e <<pq_slipstream::handshake::Server>::accept_turn+0x4a> @ imm = #-0x10
 8003e9c: 68f8         	ldr	r0, [r7, #0xc]
 8003e9e: 68b9         	ldr	r1, [r7, #0x8]
 8003ea0: 2600         	movs	r6, #0x0
 8003ea2: 9600         	str	r6, [sp]
 8003ea4: 9101         	str	r1, [sp, #0x4]
 8003ea6: 9002         	str	r0, [sp, #0x8]
 8003ea8: a807         	add	r0, sp, #0x1c
 8003eaa: 9004         	str	r0, [sp, #0x10]
 8003eac: 2210         	movs	r2, #0x10
 8003eae: 2301         	movs	r3, #0x1
 8003eb0: 9906         	ldr	r1, [sp, #0x18]
 8003eb2: 9306         	str	r3, [sp, #0x18]
 8003eb4: f7ff fd42    	bl	0x800393c <<pq_slipstream::wire::Admission>::control> @ imm = #-0x57c
 8003eb8: 9804         	ldr	r0, [sp, #0x10]
 8003eba: 7800         	ldrb	r0, [r0]
 8003ebc: 2801         	cmp	r0, #0x1
 8003ebe: d104         	bne	0x8003eca <<pq_slipstream::handshake::Server>::accept_turn+0x86> @ imm = #0x8
 8003ec0: a807         	add	r0, sp, #0x1c
 8003ec2: 7840         	ldrb	r0, [r0, #0x1]
 8003ec4: 7060         	strb	r0, [r4, #0x1]
 8003ec6: 9e06         	ldr	r6, [sp, #0x18]
 8003ec8: e7e3         	b	0x8003e92 <<pq_slipstream::handshake::Server>::accept_turn+0x4e> @ imm = #-0x3a
 8003eca: 9808         	ldr	r0, [sp, #0x20]
 8003ecc: 9905         	ldr	r1, [sp, #0x14]
 8003ece: 2907         	cmp	r1, #0x7
 8003ed0: d101         	bne	0x8003ed6 <<pq_slipstream::handshake::Server>::accept_turn+0x92> @ imm = #0x2
 8003ed2: 2108         	movs	r1, #0x8
 8003ed4: 7029         	strb	r1, [r5]
 8003ed6: 6060         	str	r0, [r4, #0x4]
 8003ed8: e7db         	b	0x8003e92 <<pq_slipstream::handshake::Server>::accept_turn+0x4e> @ imm = #-0x4a
 8003eda: 46c0         	mov	r8, r8
 8003edc: 04 08 00 00  	.word	0x00000804
 8003ee0: 57 08 00 00  	.word	0x00000857
 8003ee4: 06 08 00 00  	.word	0x00000806

08003ee8 <<pq_slipstream::handshake::Server>::accept_offer>:
 8003ee8: b5f0         	push	{r4, r5, r6, r7, lr}
 8003eea: af03         	add	r7, sp, #0xc
 8003eec: b0cd         	sub	sp, #0x134
 8003eee: 930d         	str	r3, [sp, #0x34]
 8003ef0: 460b         	mov	r3, r1
 8003ef2: 499c         	ldr	r1, [pc, #0x270]        @ 0x8004164 <<pq_slipstream::handshake::Server>::accept_offer+0x27c>
 8003ef4: 4604         	mov	r4, r0
 8003ef6: 1846         	adds	r6, r0, r1
 8003ef8: 7870         	ldrb	r0, [r6, #0x1]
 8003efa: 2504         	movs	r5, #0x4
 8003efc: 2101         	movs	r1, #0x1
 8003efe: 2801         	cmp	r0, #0x1
 8003f00: d102         	bne	0x8003f08 <<pq_slipstream::handshake::Server>::accept_offer+0x20> @ imm = #0x4
 8003f02: 7830         	ldrb	r0, [r6]
 8003f04: 280a         	cmp	r0, #0xa
 8003f06: d104         	bne	0x8003f12 <<pq_slipstream::handshake::Server>::accept_offer+0x2a> @ imm = #0x8
 8003f08: 460e         	mov	r6, r1
 8003f0a: 4630         	mov	r0, r6
 8003f0c: 4629         	mov	r1, r5
 8003f0e: b04d         	add	sp, #0x134
 8003f10: bdf0         	pop	{r4, r5, r6, r7, pc}
 8003f12: 910c         	str	r1, [sp, #0x30]
 8003f14: 4890         	ldr	r0, [pc, #0x240]        @ 0x8004158 <<pq_slipstream::handshake::Server>::accept_offer+0x270>
 8003f16: 1821         	adds	r1, r4, r0
 8003f18: 2019         	movs	r0, #0x19
 8003f1a: 0140         	lsls	r0, r0, #0x5
 8003f1c: 900a         	str	r0, [sp, #0x28]
 8003f1e: 3020         	adds	r0, #0x20
 8003f20: 9200         	str	r2, [sp]
 8003f22: 9401         	str	r4, [sp, #0x4]
 8003f24: 9002         	str	r0, [sp, #0x8]
 8003f26: 20dd         	movs	r0, #0xdd
 8003f28: 00c0         	lsls	r0, r0, #0x3
 8003f2a: 1820         	adds	r0, r4, r0
 8003f2c: 2205         	movs	r2, #0x5
 8003f2e: 910b         	str	r1, [sp, #0x2c]
 8003f30: f000 fac0    	bl	0x80044b4 <<pq_slipstream::wire::Assembly>::accept> @ imm = #0x580
 8003f34: 460d         	mov	r5, r1
 8003f36: 07c0         	lsls	r0, r0, #0x1f
 8003f38: d001         	beq	0x8003f3e <<pq_slipstream::handshake::Server>::accept_offer+0x56> @ imm = #0x2
 8003f3a: 9e0c         	ldr	r6, [sp, #0x30]
 8003f3c: e7e5         	b	0x8003f0a <<pq_slipstream::handshake::Server>::accept_offer+0x22> @ imm = #-0x36
 8003f3e: 9609         	str	r6, [sp, #0x24]
 8003f40: 07e8         	lsls	r0, r5, #0x1f
 8003f42: 2600         	movs	r6, #0x0
 8003f44: 2800         	cmp	r0, #0x0
 8003f46: d014         	beq	0x8003f72 <<pq_slipstream::handshake::Server>::accept_offer+0x8a> @ imm = #0x28
 8003f48: 9d09         	ldr	r5, [sp, #0x24]
 8003f4a: 7828         	ldrb	r0, [r5]
 8003f4c: 2802         	cmp	r0, #0x2
 8003f4e: d000         	beq	0x8003f52 <<pq_slipstream::handshake::Server>::accept_offer+0x6a> @ imm = #0x0
 8003f50: e100         	b	0x8004154 <<pq_slipstream::handshake::Server>::accept_offer+0x26c> @ imm = #0x200
 8003f52: 200a         	movs	r0, #0xa
 8003f54: 7028         	strb	r0, [r5]
 8003f56: ae28         	add	r6, sp, #0xa0
 8003f58: 4630         	mov	r0, r6
 8003f5a: 990d         	ldr	r1, [sp, #0x34]
 8003f5c: 4622         	mov	r2, r4
 8003f5e: f002 feb1    	bl	0x8006cc4 <pq_slipstream::primitives::curve::x25519_shared> @ imm = #0x2d62
 8003f62: 7830         	ldrb	r0, [r6]
 8003f64: 2801         	cmp	r0, #0x1
 8003f66: d106         	bne	0x8003f76 <<pq_slipstream::handshake::Server>::accept_offer+0x8e> @ imm = #0xc
 8003f68: 462b         	mov	r3, r5
 8003f6a: a80e         	add	r0, sp, #0x38
 8003f6c: 2108         	movs	r1, #0x8
 8003f6e: 7041         	strb	r1, [r0, #0x1]
 8003f70: e05e         	b	0x8004030 <<pq_slipstream::handshake::Server>::accept_offer+0x148> @ imm = #0xbc
 8003f72: 4635         	mov	r5, r6
 8003f74: e7c9         	b	0x8003f0a <<pq_slipstream::handshake::Server>::accept_offer+0x22> @ imm = #-0x6e
 8003f76: 68b8         	ldr	r0, [r7, #0x8]
 8003f78: 9007         	str	r0, [sp, #0x1c]
 8003f7a: ad1f         	add	r5, sp, #0x7c
 8003f7c: 1c68         	adds	r0, r5, #0x1
 8003f7e: a928         	add	r1, sp, #0xa0
 8003f80: 1c49         	adds	r1, r1, #0x1
 8003f82: 2220         	movs	r2, #0x20
 8003f84: 9208         	str	r2, [sp, #0x20]
 8003f86: 9005         	str	r0, [sp, #0x14]
 8003f88: f7fc f8f1    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x3e1e
 8003f8c: 2000         	movs	r0, #0x0
 8003f8e: 7028         	strb	r0, [r5]
 8003f90: ae28         	add	r6, sp, #0xa0
 8003f92: 1c70         	adds	r0, r6, #0x1
 8003f94: 211f         	movs	r1, #0x1f
 8003f96: 9106         	str	r1, [sp, #0x18]
 8003f98: f7fc f970    	bl	0x800027c <__aeabi_memclr> @ imm = #-0x3d20
 8003f9c: 2009         	movs	r0, #0x9
 8003f9e: 7030         	strb	r0, [r6]
 8003fa0: ad0e         	add	r5, sp, #0x38
 8003fa2: 4628         	mov	r0, r5
 8003fa4: 990d         	ldr	r1, [sp, #0x34]
 8003fa6: 4632         	mov	r2, r6
 8003fa8: f002 feae    	bl	0x8006d08 <pq_slipstream::primitives::curve::x25519> @ imm = #0x2d5c
 8003fac: 2035         	movs	r0, #0x35
 8003fae: 9004         	str	r0, [sp, #0x10]
 8003fb0: 0100         	lsls	r0, r0, #0x4
 8003fb2: 1820         	adds	r0, r4, r0
 8003fb4: 900d         	str	r0, [sp, #0x34]
 8003fb6: cd4e         	ldm	r5!, {r1, r2, r3, r6}
 8003fb8: c04e         	stm	r0!, {r1, r2, r3, r6}
 8003fba: cd4e         	ldm	r5!, {r1, r2, r3, r6}
 8003fbc: c04e         	stm	r0!, {r1, r2, r3, r6}
 8003fbe: ad28         	add	r5, sp, #0xa0
 8003fc0: 4628         	mov	r0, r5
 8003fc2: 9908         	ldr	r1, [sp, #0x20]
 8003fc4: 460e         	mov	r6, r1
 8003fc6: f7fc f97b    	bl	0x80002c0 <__aeabi_memclr4> @ imm = #-0x3d0a
 8003fca: 2037         	movs	r0, #0x37
 8003fcc: 0100         	lsls	r0, r0, #0x4
 8003fce: 1822         	adds	r2, r4, r0
 8003fd0: 4620         	mov	r0, r4
 8003fd2: 3020         	adds	r0, #0x20
 8003fd4: 9907         	ldr	r1, [sp, #0x1c]
 8003fd6: 462b         	mov	r3, r5
 8003fd8: f001 fcce    	bl	0x8005978 <pq_slipstream::mlkem::encaps> @ imm = #0x199c
 8003fdc: b2c0         	uxtb	r0, r0
 8003fde: 2802         	cmp	r0, #0x2
 8003fe0: d10d         	bne	0x8003ffe <<pq_slipstream::handshake::Server>::accept_offer+0x116> @ imm = #0x1a
 8003fe2: a828         	add	r0, sp, #0xa0
 8003fe4: 990a         	ldr	r1, [sp, #0x28]
 8003fe6: 9100         	str	r1, [sp]
 8003fe8: 9905         	ldr	r1, [sp, #0x14]
 8003fea: 9101         	str	r1, [sp, #0x4]
 8003fec: 9002         	str	r0, [sp, #0x8]
 8003fee: a80e         	add	r0, sp, #0x38
 8003ff0: 990b         	ldr	r1, [sp, #0x2c]
 8003ff2: 4622         	mov	r2, r4
 8003ff4: 9b0d         	ldr	r3, [sp, #0x34]
 8003ff6: f002 f93f    	bl	0x8006278 <pq_slipstream::handshake::secrets> @ imm = #0x227e
 8003ffa: 980e         	ldr	r0, [sp, #0x38]
 8003ffc: e003         	b	0x8004006 <<pq_slipstream::handshake::Server>::accept_offer+0x11e> @ imm = #0x6
 8003ffe: a80e         	add	r0, sp, #0x38
 8004000: 2108         	movs	r1, #0x8
 8004002: 7041         	strb	r1, [r0, #0x1]
 8004004: 980c         	ldr	r0, [sp, #0x30]
 8004006: 900d         	str	r0, [sp, #0x34]
 8004008: ad43         	add	r5, sp, #0x10c
 800400a: 4628         	mov	r0, r5
 800400c: 4631         	mov	r1, r6
 800400e: f7fc f957    	bl	0x80002c0 <__aeabi_memclr4> @ imm = #-0x3d52
 8004012: 964c         	str	r6, [sp, #0x130]
 8004014: 954b         	str	r5, [sp, #0x12c]
 8004016: a84b         	add	r0, sp, #0x12c
 8004018: ad28         	add	r5, sp, #0xa0
 800401a: 4628         	mov	r0, r5
 800401c: 4631         	mov	r1, r6
 800401e: f7fc f94f    	bl	0x80002c0 <__aeabi_memclr4> @ imm = #-0x3d62
 8004022: 964c         	str	r6, [sp, #0x130]
 8004024: 954b         	str	r5, [sp, #0x12c]
 8004026: a84b         	add	r0, sp, #0x12c
 8004028: 980d         	ldr	r0, [sp, #0x34]
 800402a: 07c0         	lsls	r0, r0, #0x1f
 800402c: 9b09         	ldr	r3, [sp, #0x24]
 800402e: d00f         	beq	0x8004050 <<pq_slipstream::handshake::Server>::accept_offer+0x168> @ imm = #0x1e
 8004030: a80e         	add	r0, sp, #0x38
 8004032: 7845         	ldrb	r5, [r0, #0x1]
 8004034: 7858         	ldrb	r0, [r3, #0x1]
 8004036: 2800         	cmp	r0, #0x0
 8004038: d100         	bne	0x800403c <<pq_slipstream::handshake::Server>::accept_offer+0x154> @ imm = #0x0
 800403a: e77e         	b	0x8003f3a <<pq_slipstream::handshake::Server>::accept_offer+0x52> @ imm = #-0x104
 800403c: 2420         	movs	r4, #0x20
 800403e: 9e0b         	ldr	r6, [sp, #0x2c]
 8004040: 4630         	mov	r0, r6
 8004042: 4621         	mov	r1, r4
 8004044: f7fc f91a    	bl	0x800027c <__aeabi_memclr> @ imm = #-0x3dcc
 8004048: 9429         	str	r4, [sp, #0xa4]
 800404a: 9628         	str	r6, [sp, #0xa0]
 800404c: a828         	add	r0, sp, #0xa0
 800404e: e774         	b	0x8003f3a <<pq_slipstream::handshake::Server>::accept_offer+0x52> @ imm = #-0x118
 8004050: 4632         	mov	r2, r6
 8004052: 4842         	ldr	r0, [pc, #0x108]        @ 0x800415c <<pq_slipstream::handshake::Server>::accept_offer+0x274>
 8004054: 4942         	ldr	r1, [pc, #0x108]        @ 0x8004160 <<pq_slipstream::handshake::Server>::accept_offer+0x278>
 8004056: 1820         	adds	r0, r4, r0
 8004058: 900a         	str	r0, [sp, #0x28]
 800405a: 1860         	adds	r0, r4, r1
 800405c: 900d         	str	r0, [sp, #0x34]
 800405e: ae0e         	add	r6, sp, #0x38
 8004060: 1c71         	adds	r1, r6, #0x1
 8004062: a843         	add	r0, sp, #0x10c
 8004064: 9007         	str	r0, [sp, #0x1c]
 8004066: 4615         	mov	r5, r2
 8004068: f7fc f881    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x3efe
 800406c: 2067         	movs	r0, #0x67
 800406e: 0100         	lsls	r0, r0, #0x4
 8004070: 1820         	adds	r0, r4, r0
 8004072: 3621         	adds	r6, #0x21
 8004074: 2210         	movs	r2, #0x10
 8004076: 4631         	mov	r1, r6
 8004078: f7fc f879    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x3f0e
 800407c: ae1f         	add	r6, sp, #0x7c
 800407e: 4630         	mov	r0, r6
 8004080: 4629         	mov	r1, r5
 8004082: f7fc f91d    	bl	0x80002c0 <__aeabi_memclr4> @ imm = #-0x3dc6
 8004086: 9529         	str	r5, [sp, #0xa4]
 8004088: 9628         	str	r6, [sp, #0xa0]
 800408a: a828         	add	r0, sp, #0xa0
 800408c: ae28         	add	r6, sp, #0xa0
 800408e: 2307         	movs	r3, #0x7
 8004090: 4630         	mov	r0, r6
 8004092: 940c         	str	r4, [sp, #0x30]
 8004094: 9c0b         	ldr	r4, [sp, #0x2c]
 8004096: 4621         	mov	r1, r4
 8004098: 9d07         	ldr	r5, [sp, #0x1c]
 800409a: 462a         	mov	r2, r5
 800409c: f002 f8b4    	bl	0x8006208 <pq_slipstream::handshake::confirm> @ imm = #0x2168
 80040a0: 4831         	ldr	r0, [pc, #0xc4]         @ 0x8004168 <<pq_slipstream::handshake::Server>::accept_offer+0x280>
 80040a2: 990c         	ldr	r1, [sp, #0x30]
 80040a4: 1808         	adds	r0, r1, r0
 80040a6: ce0e         	ldm	r6!, {r1, r2, r3}
 80040a8: c00e         	stm	r0!, {r1, r2, r3}
 80040aa: ce0e         	ldm	r6!, {r1, r2, r3}
 80040ac: c00e         	stm	r0!, {r1, r2, r3}
 80040ae: ce0e         	ldm	r6!, {r1, r2, r3}
 80040b0: c00e         	stm	r0!, {r1, r2, r3}
 80040b2: ae28         	add	r6, sp, #0xa0
 80040b4: 2308         	movs	r3, #0x8
 80040b6: 4630         	mov	r0, r6
 80040b8: 4621         	mov	r1, r4
 80040ba: 9c0c         	ldr	r4, [sp, #0x30]
 80040bc: 462a         	mov	r2, r5
 80040be: 930b         	str	r3, [sp, #0x2c]
 80040c0: f002 f8a2    	bl	0x8006208 <pq_slipstream::handshake::confirm> @ imm = #0x2144
 80040c4: 203f         	movs	r0, #0x3f
 80040c6: 0140         	lsls	r0, r0, #0x5
 80040c8: 1820         	adds	r0, r4, r0
 80040ca: ce0e         	ldm	r6!, {r1, r2, r3}
 80040cc: c00e         	stm	r0!, {r1, r2, r3}
 80040ce: ce0e         	ldm	r6!, {r1, r2, r3}
 80040d0: c00e         	stm	r0!, {r1, r2, r3}
 80040d2: ce0e         	ldm	r6!, {r1, r2, r3}
 80040d4: c00e         	stm	r0!, {r1, r2, r3}
 80040d6: 980d         	ldr	r0, [sp, #0x34]
 80040d8: 7800         	ldrb	r0, [r0]
 80040da: 9906         	ldr	r1, [sp, #0x18]
 80040dc: 4008         	ands	r0, r1
 80040de: 2340         	movs	r3, #0x40
 80040e0: 4083         	lsls	r3, r0
 80040e2: a828         	add	r0, sp, #0xa0
 80040e4: 2600         	movs	r6, #0x0
 80040e6: 4629         	mov	r1, r5
 80040e8: 4632         	mov	r2, r6
 80040ea: f000 fd6f    	bl	0x8004bcc <<pq_slipstream::traffic::Channel>::new> @ imm = #0xade
 80040ee: 200d         	movs	r0, #0xd
 80040f0: 01c0         	lsls	r0, r0, #0x7
 80040f2: 1823         	adds	r3, r4, r0
 80040f4: 980a         	ldr	r0, [sp, #0x28]
 80040f6: 7800         	ldrb	r0, [r0]
 80040f8: 2802         	cmp	r0, #0x2
 80040fa: d014         	beq	0x8004126 <<pq_slipstream::handshake::Server>::accept_offer+0x23e> @ imm = #0x28
 80040fc: 4618         	mov	r0, r3
 80040fe: 9d08         	ldr	r5, [sp, #0x20]
 8004100: 4629         	mov	r1, r5
 8004102: 930a         	str	r3, [sp, #0x28]
 8004104: f7fc f8fe    	bl	0x8000304 <__aeabi_memclr8> @ imm = #-0x3e04
 8004108: 954c         	str	r5, [sp, #0x130]
 800410a: 980a         	ldr	r0, [sp, #0x28]
 800410c: 904b         	str	r0, [sp, #0x12c]
 800410e: a84b         	add	r0, sp, #0x12c
 8004110: 9804         	ldr	r0, [sp, #0x10]
 8004112: 0140         	lsls	r0, r0, #0x5
 8004114: 1824         	adds	r4, r4, r0
 8004116: 4620         	mov	r0, r4
 8004118: 4629         	mov	r1, r5
 800411a: f7fc f8f3    	bl	0x8000304 <__aeabi_memclr8> @ imm = #-0x3e1a
 800411e: 9b0a         	ldr	r3, [sp, #0x28]
 8004120: 954c         	str	r5, [sp, #0x130]
 8004122: 944b         	str	r4, [sp, #0x12c]
 8004124: a84b         	add	r0, sp, #0x12c
 8004126: a928         	add	r1, sp, #0xa0
 8004128: 2268         	movs	r2, #0x68
 800412a: 4618         	mov	r0, r3
 800412c: f7fc f879    	bl	0x8000222 <__aeabi_memcpy8> @ imm = #-0x3f0e
 8004130: ac43         	add	r4, sp, #0x10c
 8004132: 4620         	mov	r0, r4
 8004134: 9d08         	ldr	r5, [sp, #0x20]
 8004136: 4629         	mov	r1, r5
 8004138: f7fc f8c2    	bl	0x80002c0 <__aeabi_memclr4> @ imm = #-0x3e7c
 800413c: 9529         	str	r5, [sp, #0xa4]
 800413e: 9428         	str	r4, [sp, #0xa0]
 8004140: a828         	add	r0, sp, #0xa0
 8004142: 980d         	ldr	r0, [sp, #0x34]
 8004144: 7840         	ldrb	r0, [r0, #0x1]
 8004146: 2800         	cmp	r0, #0x0
 8004148: d101         	bne	0x800414e <<pq_slipstream::handshake::Server>::accept_offer+0x266> @ imm = #0x2
 800414a: 990b         	ldr	r1, [sp, #0x2c]
 800414c: e000         	b	0x8004150 <<pq_slipstream::handshake::Server>::accept_offer+0x268> @ imm = #0x0
 800414e: 2106         	movs	r1, #0x6
 8004150: 9809         	ldr	r0, [sp, #0x24]
 8004152: 7001         	strb	r1, [r0]
 8004154: 2501         	movs	r5, #0x1
 8004156: e6d8         	b	0x8003f0a <<pq_slipstream::handshake::Server>::accept_offer+0x22> @ imm = #-0x250
 8004158: 06 08 00 00  	.word	0x00000806
 800415c: e4 06 00 00  	.word	0x000006e4
 8004160: 56 08 00 00  	.word	0x00000856
 8004164: 04 08 00 00  	.word	0x00000804
 8004168: bc 07 00 00  	.word	0x000007bc

0800416c <<pq_slipstream::handshake::Server>::accept_finish>:
 800416c: b5f0         	push	{r4, r5, r6, r7, lr}
 800416e: af03         	add	r7, sp, #0xc
 8004170: b085         	sub	sp, #0x14
 8004172: 4604         	mov	r4, r0
 8004174: 481a         	ldr	r0, [pc, #0x68]         @ 0x80041e0 <<pq_slipstream::handshake::Server>::accept_finish+0x74>
 8004176: 5c0d         	ldrb	r5, [r1, r0]
 8004178: 260e         	movs	r6, #0xe
 800417a: 402e         	ands	r6, r5
 800417c: 2e08         	cmp	r6, #0x8
 800417e: d11d         	bne	0x80041bc <<pq_slipstream::handshake::Server>::accept_finish+0x50> @ imm = #0x3a
 8004180: 2b24         	cmp	r3, #0x24
 8004182: d118         	bne	0x80041b6 <<pq_slipstream::handshake::Server>::accept_finish+0x4a> @ imm = #0x30
 8004184: 9403         	str	r4, [sp, #0xc]
 8004186: 1808         	adds	r0, r1, r0
 8004188: 9001         	str	r0, [sp, #0x4]
 800418a: 4b16         	ldr	r3, [pc, #0x58]         @ 0x80041e4 <<pq_slipstream::handshake::Server>::accept_finish+0x78>
 800418c: 9102         	str	r1, [sp, #0x8]
 800418e: 18c9         	adds	r1, r1, r3
 8004190: 2523         	movs	r5, #0x23
 8004192: 43ee         	mvns	r6, r5
 8004194: 2500         	movs	r5, #0x0
 8004196: 1988         	adds	r0, r1, r6
 8004198: 2424         	movs	r4, #0x24
 800419a: 5d00         	ldrb	r0, [r0, r4]
 800419c: 1993         	adds	r3, r2, r6
 800419e: 5d1b         	ldrb	r3, [r3, r4]
 80041a0: 4043         	eors	r3, r0
 80041a2: 431d         	orrs	r5, r3
 80041a4: 1c76         	adds	r6, r6, #0x1
 80041a6: d3f6         	blo	0x8004196 <<pq_slipstream::handshake::Server>::accept_finish+0x2a> @ imm = #-0x14
 80041a8: a804         	add	r0, sp, #0x10
 80041aa: 7005         	strb	r5, [r0]
 80041ac: 7800         	ldrb	r0, [r0]
 80041ae: 2800         	cmp	r0, #0x0
 80041b0: 9c03         	ldr	r4, [sp, #0xc]
 80041b2: 9902         	ldr	r1, [sp, #0x8]
 80041b4: d008         	beq	0x80041c8 <<pq_slipstream::handshake::Server>::accept_finish+0x5c> @ imm = #0x10
 80041b6: 2001         	movs	r0, #0x1
 80041b8: 7060         	strb	r0, [r4, #0x1]
 80041ba: e002         	b	0x80041c2 <<pq_slipstream::handshake::Server>::accept_finish+0x56> @ imm = #0x4
 80041bc: 2004         	movs	r0, #0x4
 80041be: 7060         	strb	r0, [r4, #0x1]
 80041c0: 2001         	movs	r0, #0x1
 80041c2: 7020         	strb	r0, [r4]
 80041c4: b005         	add	sp, #0x14
 80041c6: bdf0         	pop	{r4, r5, r6, r7, pc}
 80041c8: 2009         	movs	r0, #0x9
 80041ca: 9a01         	ldr	r2, [sp, #0x4]
 80041cc: 7010         	strb	r0, [r2]
 80041ce: 203f         	movs	r0, #0x3f
 80041d0: 0140         	lsls	r0, r0, #0x5
 80041d2: 1809         	adds	r1, r1, r0
 80041d4: 1c60         	adds	r0, r4, #0x1
 80041d6: 2224         	movs	r2, #0x24
 80041d8: f7fb ffc9    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x406e
 80041dc: 2000         	movs	r0, #0x0
 80041de: e7f0         	b	0x80041c2 <<pq_slipstream::handshake::Server>::accept_finish+0x56> @ imm = #-0x20
 80041e0: 04 08 00 00  	.word	0x00000804
 80041e4: bc 07 00 00  	.word	0x000007bc

080041e8 <<pq_slipstream::handshake::Server>::peer>:
 80041e8: b580         	push	{r7, lr}
 80041ea: af00         	add	r7, sp, #0x0
 80041ec: 4a07         	ldr	r2, [pc, #0x1c]         @ 0x800420c <<pq_slipstream::handshake::Server>::peer+0x24>
 80041ee: 5c8a         	ldrb	r2, [r1, r2]
 80041f0: 2a01         	cmp	r2, #0x1
 80041f2: d105         	bne	0x8004200 <<pq_slipstream::handshake::Server>::peer+0x18> @ imm = #0xa
 80041f4: 220d         	movs	r2, #0xd
 80041f6: 0192         	lsls	r2, r2, #0x6
 80041f8: 1889         	adds	r1, r1, r2
 80041fa: 6041         	str	r1, [r0, #0x4]
 80041fc: 2100         	movs	r1, #0x0
 80041fe: e002         	b	0x8004206 <<pq_slipstream::handshake::Server>::peer+0x1e> @ imm = #0x4
 8004200: 2104         	movs	r1, #0x4
 8004202: 7041         	strb	r1, [r0, #0x1]
 8004204: 2101         	movs	r1, #0x1
 8004206: 7001         	strb	r1, [r0]
 8004208: bd80         	pop	{r7, pc}
 800420a: 46c0         	mov	r8, r8
 800420c: 05 08 00 00  	.word	0x00000805

08004210 <<pq_slipstream::handshake::Server>::admit>:
 8004210: b5f0         	push	{r4, r5, r6, r7, lr}
 8004212: af03         	add	r7, sp, #0xc
 8004214: b0b1         	sub	sp, #0xc4
 8004216: 461c         	mov	r4, r3
 8004218: 9105         	str	r1, [sp, #0x14]
 800421a: 4605         	mov	r5, r0
 800421c: 6978         	ldr	r0, [r7, #0x14]
 800421e: 9002         	str	r0, [sp, #0x8]
 8004220: 6938         	ldr	r0, [r7, #0x10]
 8004222: 9001         	str	r0, [sp, #0x4]
 8004224: 68f8         	ldr	r0, [r7, #0xc]
 8004226: 9000         	str	r0, [sp]
 8004228: ae07         	add	r6, sp, #0x1c
 800422a: 68bb         	ldr	r3, [r7, #0x8]
 800422c: 4630         	mov	r0, r6
 800422e: 4611         	mov	r1, r2
 8004230: 9406         	str	r4, [sp, #0x18]
 8004232: 4622         	mov	r2, r4
 8004234: f000 fb44    	bl	0x80048c0 <<pq_slipstream::wire::Guard>::verify> @ imm = #0x688
 8004238: 7874         	ldrb	r4, [r6, #0x1]
 800423a: 7830         	ldrb	r0, [r6]
 800423c: 2801         	cmp	r0, #0x1
 800423e: d103         	bne	0x8004248 <<pq_slipstream::handshake::Server>::admit+0x38> @ imm = #0x6
 8004240: 2001         	movs	r0, #0x1
 8004242: 7028         	strb	r0, [r5]
 8004244: 706c         	strb	r4, [r5, #0x1]
 8004246: e015         	b	0x8004274 <<pq_slipstream::handshake::Server>::admit+0x64> @ imm = #0x2a
 8004248: 69f8         	ldr	r0, [r7, #0x1c]
 800424a: 9004         	str	r0, [sp, #0x10]
 800424c: 69b8         	ldr	r0, [r7, #0x18]
 800424e: 9003         	str	r0, [sp, #0xc]
 8004250: ae1c         	add	r6, sp, #0x70
 8004252: 1c70         	adds	r0, r6, #0x1
 8004254: a907         	add	r1, sp, #0x1c
 8004256: 1c89         	adds	r1, r1, #0x2
 8004258: 2250         	movs	r2, #0x50
 800425a: f7fb ff88    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x40f0
 800425e: 7034         	strb	r4, [r6]
 8004260: 9803         	ldr	r0, [sp, #0xc]
 8004262: 9000         	str	r0, [sp]
 8004264: 9804         	ldr	r0, [sp, #0x10]
 8004266: 9001         	str	r0, [sp, #0x4]
 8004268: 4628         	mov	r0, r5
 800426a: 9905         	ldr	r1, [sp, #0x14]
 800426c: 9a06         	ldr	r2, [sp, #0x18]
 800426e: 4633         	mov	r3, r6
 8004270: f000 f848    	bl	0x8004304 <<pq_slipstream::handshake::Server>::install> @ imm = #0x90
 8004274: b031         	add	sp, #0xc4
 8004276: bdf0         	pop	{r4, r5, r6, r7, pc}

08004278 <<pq_slipstream::handshake::Server>::reply>:
 8004278: b5f0         	push	{r4, r5, r6, r7, lr}
 800427a: af03         	add	r7, sp, #0xc
 800427c: b085         	sub	sp, #0x14
 800427e: 4c10         	ldr	r4, [pc, #0x40]         @ 0x80042c0 <<pq_slipstream::handshake::Server>::reply+0x48>
 8004280: 5d0d         	ldrb	r5, [r1, r4]
 8004282: 260e         	movs	r6, #0xe
 8004284: 402e         	ands	r6, r5
 8004286: 2e08         	cmp	r6, #0x8
 8004288: d113         	bne	0x80042b2 <<pq_slipstream::handshake::Server>::reply+0x3a> @ imm = #0x26
 800428a: 190c         	adds	r4, r1, r4
 800428c: 7864         	ldrb	r4, [r4, #0x1]
 800428e: 2c00         	cmp	r4, #0x0
 8004290: d013         	beq	0x80042ba <<pq_slipstream::handshake::Server>::reply+0x42> @ imm = #0x26
 8004292: 68bc         	ldr	r4, [r7, #0x8]
 8004294: 2533         	movs	r5, #0x33
 8004296: 012d         	lsls	r5, r5, #0x4
 8004298: 9500         	str	r5, [sp]
 800429a: ad01         	add	r5, sp, #0x4
 800429c: c51c         	stm	r5!, {r2, r3, r4}
 800429e: 4a0b         	ldr	r2, [pc, #0x2c]         @ 0x80042cc <<pq_slipstream::handshake::Server>::reply+0x54>
 80042a0: 188c         	adds	r4, r1, r2
 80042a2: 2235         	movs	r2, #0x35
 80042a4: 0112         	lsls	r2, r2, #0x4
 80042a6: 188b         	adds	r3, r1, r2
 80042a8: 2206         	movs	r2, #0x6
 80042aa: 4621         	mov	r1, r4
 80042ac: f7ff fb8e    	bl	0x80039cc <<pq_slipstream::wire::Admission>::fragment> @ imm = #-0x8e4
 80042b0: e001         	b	0x80042b6 <<pq_slipstream::handshake::Server>::reply+0x3e> @ imm = #0x2
 80042b2: 4904         	ldr	r1, [pc, #0x10]         @ 0x80042c4 <<pq_slipstream::handshake::Server>::reply+0x4c>
 80042b4: 8001         	strh	r1, [r0]
 80042b6: b005         	add	sp, #0x14
 80042b8: bdf0         	pop	{r4, r5, r6, r7, pc}
 80042ba: 4803         	ldr	r0, [pc, #0xc]          @ 0x80042c8 <<pq_slipstream::handshake::Server>::reply+0x50>
 80042bc: f003 fa96    	bl	0x80077ec <core::option::unwrap_failed> @ imm = #0x352c
 80042c0: 04 08 00 00  	.word	0x00000804
 80042c4: 01 04 00 00  	.word	0x00000401
 80042c8: d0 84 00 08  	.word	0x080084d0
 80042cc: 06 08 00 00  	.word	0x00000806

080042d0 <<pq_slipstream::handshake::Server>::channel>:
 80042d0: b580         	push	{r7, lr}
 80042d2: af00         	add	r7, sp, #0x0
 80042d4: 4a0a         	ldr	r2, [pc, #0x28]         @ 0x8004300 <<pq_slipstream::handshake::Server>::channel+0x30>
 80042d6: 5c8a         	ldrb	r2, [r1, r2]
 80042d8: 2a09         	cmp	r2, #0x9
 80042da: d104         	bne	0x80042e6 <<pq_slipstream::handshake::Server>::channel+0x16> @ imm = #0x8
 80042dc: 4a07         	ldr	r2, [pc, #0x1c]         @ 0x80042fc <<pq_slipstream::handshake::Server>::channel+0x2c>
 80042de: 188a         	adds	r2, r1, r2
 80042e0: 7812         	ldrb	r2, [r2]
 80042e2: 2a02         	cmp	r2, #0x2
 80042e4: d103         	bne	0x80042ee <<pq_slipstream::handshake::Server>::channel+0x1e> @ imm = #0x6
 80042e6: 2104         	movs	r1, #0x4
 80042e8: 7041         	strb	r1, [r0, #0x1]
 80042ea: 2101         	movs	r1, #0x1
 80042ec: e004         	b	0x80042f8 <<pq_slipstream::handshake::Server>::channel+0x28> @ imm = #0x8
 80042ee: 220d         	movs	r2, #0xd
 80042f0: 01d2         	lsls	r2, r2, #0x7
 80042f2: 1889         	adds	r1, r1, r2
 80042f4: 6041         	str	r1, [r0, #0x4]
 80042f6: 2100         	movs	r1, #0x0
 80042f8: 7001         	strb	r1, [r0]
 80042fa: bd80         	pop	{r7, pc}
 80042fc: e4 06 00 00  	.word	0x000006e4
 8004300: 04 08 00 00  	.word	0x00000804

08004304 <<pq_slipstream::handshake::Server>::install>:
 8004304: b5f0         	push	{r4, r5, r6, r7, lr}
 8004306: af03         	add	r7, sp, #0xc
 8004308: b0a3         	sub	sp, #0x8c
 800430a: 461d         	mov	r5, r3
 800430c: 460e         	mov	r6, r1
 800430e: 493f         	ldr	r1, [pc, #0xfc]         @ 0x800440c <<pq_slipstream::handshake::Server>::install+0x108>
 8004310: 5c73         	ldrb	r3, [r6, r1]
 8004312: 2b0a         	cmp	r3, #0xa
 8004314: d101         	bne	0x800431a <<pq_slipstream::handshake::Server>::install+0x16> @ imm = #0x2
 8004316: 2404         	movs	r4, #0x4
 8004318: e033         	b	0x8004382 <<pq_slipstream::handshake::Server>::install+0x7e> @ imm = #0x66
 800431a: 9308         	str	r3, [sp, #0x20]
 800431c: 920a         	str	r2, [sp, #0x28]
 800431e: 1872         	adds	r2, r6, r1
 8004320: 210d         	movs	r1, #0xd
 8004322: 0189         	lsls	r1, r1, #0x6
 8004324: 1871         	adds	r1, r6, r1
 8004326: 9109         	str	r1, [sp, #0x24]
 8004328: 9207         	str	r2, [sp, #0x1c]
 800432a: 7851         	ldrb	r1, [r2, #0x1]
 800432c: 9106         	str	r1, [sp, #0x18]
 800432e: 2901         	cmp	r1, #0x1
 8004330: 900b         	str	r0, [sp, #0x2c]
 8004332: d111         	bne	0x8004358 <<pq_slipstream::handshake::Server>::install+0x54> @ imm = #0x22
 8004334: 4837         	ldr	r0, [pc, #0xdc]         @ 0x8004414 <<pq_slipstream::handshake::Server>::install+0x110>
 8004336: 1830         	adds	r0, r6, r0
 8004338: 4629         	mov	r1, r5
 800433a: 3120         	adds	r1, #0x20
 800433c: 2220         	movs	r2, #0x20
 800433e: f7fb feff    	bl	0x8000140 <memcmp>      @ imm = #-0x4202
 8004342: 2403         	movs	r4, #0x3
 8004344: 2800         	cmp	r0, #0x0
 8004346: d11b         	bne	0x8004380 <<pq_slipstream::handshake::Server>::install+0x7c> @ imm = #0x36
 8004348: 2210         	movs	r2, #0x10
 800434a: 9809         	ldr	r0, [sp, #0x24]
 800434c: 990a         	ldr	r1, [sp, #0x28]
 800434e: f7fb fef7    	bl	0x8000140 <memcmp>      @ imm = #-0x4212
 8004352: 2800         	cmp	r0, #0x0
 8004354: 980b         	ldr	r0, [sp, #0x2c]
 8004356: d114         	bne	0x8004382 <<pq_slipstream::handshake::Server>::install+0x7e> @ imm = #0x28
 8004358: 68f8         	ldr	r0, [r7, #0xc]
 800435a: 68b9         	ldr	r1, [r7, #0x8]
 800435c: 2200         	movs	r2, #0x0
 800435e: 9205         	str	r2, [sp, #0x14]
 8004360: 9200         	str	r2, [sp]
 8004362: 9101         	str	r1, [sp, #0x4]
 8004364: 9002         	str	r0, [sp, #0x8]
 8004366: ac0c         	add	r4, sp, #0x30
 8004368: 2204         	movs	r2, #0x4
 800436a: 2301         	movs	r3, #0x1
 800436c: 4620         	mov	r0, r4
 800436e: 4629         	mov	r1, r5
 8004370: 9304         	str	r3, [sp, #0x10]
 8004372: f7ff fae3    	bl	0x800393c <<pq_slipstream::wire::Admission>::control> @ imm = #-0xa3a
 8004376: 7820         	ldrb	r0, [r4]
 8004378: 2801         	cmp	r0, #0x1
 800437a: d10f         	bne	0x800439c <<pq_slipstream::handshake::Server>::install+0x98> @ imm = #0x1e
 800437c: a80c         	add	r0, sp, #0x30
 800437e: 7844         	ldrb	r4, [r0, #0x1]
 8004380: 980b         	ldr	r0, [sp, #0x2c]
 8004382: 2101         	movs	r1, #0x1
 8004384: 7001         	strb	r1, [r0]
 8004386: 7044         	strb	r4, [r0, #0x1]
 8004388: 2420         	movs	r4, #0x20
 800438a: 4628         	mov	r0, r5
 800438c: 4621         	mov	r1, r4
 800438e: f7fb ff75    	bl	0x800027c <__aeabi_memclr> @ imm = #-0x4116
 8004392: 940d         	str	r4, [sp, #0x34]
 8004394: 950c         	str	r5, [sp, #0x30]
 8004396: a80c         	add	r0, sp, #0x30
 8004398: b023         	add	sp, #0x8c
 800439a: bdf0         	pop	{r4, r5, r6, r7, pc}
 800439c: 9c0d         	ldr	r4, [sp, #0x34]
 800439e: 9808         	ldr	r0, [sp, #0x20]
 80043a0: 2800         	cmp	r0, #0x0
 80043a2: 980b         	ldr	r0, [sp, #0x2c]
 80043a4: d00b         	beq	0x80043be <<pq_slipstream::handshake::Server>::install+0xba> @ imm = #0x16
 80043a6: 9905         	ldr	r1, [sp, #0x14]
 80043a8: 7001         	strb	r1, [r0]
 80043aa: 6044         	str	r4, [r0, #0x4]
 80043ac: 2420         	movs	r4, #0x20
 80043ae: 4628         	mov	r0, r5
 80043b0: 4621         	mov	r1, r4
 80043b2: f7fb ff63    	bl	0x800027c <__aeabi_memclr> @ imm = #-0x413a
 80043b6: 940d         	str	r4, [sp, #0x34]
 80043b8: 950c         	str	r5, [sp, #0x30]
 80043ba: a80c         	add	r0, sp, #0x30
 80043bc: e7ec         	b	0x8004398 <<pq_slipstream::handshake::Server>::install+0x94> @ imm = #-0x28
 80043be: 4814         	ldr	r0, [pc, #0x50]         @ 0x8004410 <<pq_slipstream::handshake::Server>::install+0x10c>
 80043c0: 1836         	adds	r6, r6, r0
 80043c2: 2210         	movs	r2, #0x10
 80043c4: 9809         	ldr	r0, [sp, #0x24]
 80043c6: 990a         	ldr	r1, [sp, #0x28]
 80043c8: f7fb fed1    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x425e
 80043cc: a80c         	add	r0, sp, #0x30
 80043ce: 2251         	movs	r2, #0x51
 80043d0: 4629         	mov	r1, r5
 80043d2: f7fb fecc    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x4268
 80043d6: 9806         	ldr	r0, [sp, #0x18]
 80043d8: 2800         	cmp	r0, #0x0
 80043da: d007         	beq	0x80043ec <<pq_slipstream::handshake::Server>::install+0xe8> @ imm = #0xe
 80043dc: 2520         	movs	r5, #0x20
 80043de: 4630         	mov	r0, r6
 80043e0: 4629         	mov	r1, r5
 80043e2: f7fb ff4b    	bl	0x800027c <__aeabi_memclr> @ imm = #-0x416a
 80043e6: 9522         	str	r5, [sp, #0x88]
 80043e8: 9621         	str	r6, [sp, #0x84]
 80043ea: a821         	add	r0, sp, #0x84
 80043ec: 9d07         	ldr	r5, [sp, #0x1c]
 80043ee: 9804         	ldr	r0, [sp, #0x10]
 80043f0: 7068         	strb	r0, [r5, #0x1]
 80043f2: a90c         	add	r1, sp, #0x30
 80043f4: 2251         	movs	r2, #0x51
 80043f6: 4630         	mov	r0, r6
 80043f8: f7fb feb9    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x428e
 80043fc: 990b         	ldr	r1, [sp, #0x2c]
 80043fe: 604c         	str	r4, [r1, #0x4]
 8004400: 2002         	movs	r0, #0x2
 8004402: 7028         	strb	r0, [r5]
 8004404: 9805         	ldr	r0, [sp, #0x14]
 8004406: 7008         	strb	r0, [r1]
 8004408: e7c6         	b	0x8004398 <<pq_slipstream::handshake::Server>::install+0x94> @ imm = #-0x74
 800440a: 46c0         	mov	r8, r8
 800440c: 04 08 00 00  	.word	0x00000804
 8004410: 06 08 00 00  	.word	0x00000806
 8004414: 26 08 00 00  	.word	0x00000826

08004418 <<pq_slipstream::handshake::Server>::occupied>:
 8004418: b580         	push	{r7, lr}
 800441a: af00         	add	r7, sp, #0x0
 800441c: 4902         	ldr	r1, [pc, #0x8]          @ 0x8004428 <<pq_slipstream::handshake::Server>::occupied+0x10>
 800441e: 5c40         	ldrb	r0, [r0, r1]
 8004420: 1e41         	subs	r1, r0, #0x1
 8004422: 4188         	sbcs	r0, r1
 8004424: bd80         	pop	{r7, pc}
 8004426: 46c0         	mov	r8, r8
 8004428: 04 08 00 00  	.word	0x00000804

0800442c <<pq_slipstream::handshake::Server>::offer_ack>:
 800442c: b5b0         	push	{r4, r5, r7, lr}
 800442e: af02         	add	r7, sp, #0x8
 8004430: b084         	sub	sp, #0x10
 8004432: 4c0e         	ldr	r4, [pc, #0x38]         @ 0x800446c <<pq_slipstream::handshake::Server>::offer_ack+0x40>
 8004434: 5d0d         	ldrb	r5, [r1, r4]
 8004436: 2d0a         	cmp	r5, #0xa
 8004438: d014         	beq	0x8004464 <<pq_slipstream::handshake::Server>::offer_ack+0x38> @ imm = #0x28
 800443a: 190c         	adds	r4, r1, r4
 800443c: 7864         	ldrb	r4, [r4, #0x1]
 800443e: 2c00         	cmp	r4, #0x0
 8004440: d010         	beq	0x8004464 <<pq_slipstream::handshake::Server>::offer_ack+0x38> @ imm = #0x20
 8004442: 24ed         	movs	r4, #0xed
 8004444: 00e4         	lsls	r4, r4, #0x3
 8004446: 190c         	adds	r4, r1, r4
 8004448: 6824         	ldr	r4, [r4]
 800444a: ba24         	rev	r4, r4
 800444c: 9403         	str	r4, [sp, #0xc]
 800444e: 2404         	movs	r4, #0x4
 8004450: 9400         	str	r4, [sp]
 8004452: 9201         	str	r2, [sp, #0x4]
 8004454: 9302         	str	r3, [sp, #0x8]
 8004456: 4a07         	ldr	r2, [pc, #0x1c]         @ 0x8004474 <<pq_slipstream::handshake::Server>::offer_ack+0x48>
 8004458: 1889         	adds	r1, r1, r2
 800445a: 2209         	movs	r2, #0x9
 800445c: ab03         	add	r3, sp, #0xc
 800445e: f7ff fa6d    	bl	0x800393c <<pq_slipstream::wire::Admission>::control> @ imm = #-0xb26
 8004462: e001         	b	0x8004468 <<pq_slipstream::handshake::Server>::offer_ack+0x3c> @ imm = #0x2
 8004464: 4902         	ldr	r1, [pc, #0x8]          @ 0x8004470 <<pq_slipstream::handshake::Server>::offer_ack+0x44>
 8004466: 8001         	strh	r1, [r0]
 8004468: b004         	add	sp, #0x10
 800446a: bdb0         	pop	{r4, r5, r7, pc}
 800446c: 04 08 00 00  	.word	0x00000804
 8004470: 01 04 00 00  	.word	0x00000401
 8004474: 06 08 00 00  	.word	0x00000806

08004478 <<pq_slipstream::handshake::Server>::reply_ack>:
 8004478: b5d0         	push	{r4, r6, r7, lr}
 800447a: af02         	add	r7, sp, #0x8
 800447c: b082         	sub	sp, #0x8
 800447e: 4614         	mov	r4, r2
 8004480: 4a09         	ldr	r2, [pc, #0x24]         @ 0x80044a8 <<pq_slipstream::handshake::Server>::reply_ack+0x30>
 8004482: 5c8a         	ldrb	r2, [r1, r2]
 8004484: 2a00         	cmp	r2, #0x0
 8004486: d00a         	beq	0x800449e <<pq_slipstream::handshake::Server>::reply_ack+0x26> @ imm = #0x14
 8004488: 2233         	movs	r2, #0x33
 800448a: 0112         	lsls	r2, r2, #0x4
 800448c: 9300         	str	r3, [sp]
 800448e: 9201         	str	r2, [sp, #0x4]
 8004490: 4a07         	ldr	r2, [pc, #0x1c]         @ 0x80044b0 <<pq_slipstream::handshake::Server>::reply_ack+0x38>
 8004492: 1889         	adds	r1, r1, r2
 8004494: 220a         	movs	r2, #0xa
 8004496: 4623         	mov	r3, r4
 8004498: f001 fe5e    	bl	0x8006158 <pq_slipstream::handshake::check_bitmap> @ imm = #0x1cbc
 800449c: e001         	b	0x80044a2 <<pq_slipstream::handshake::Server>::reply_ack+0x2a> @ imm = #0x2
 800449e: 4903         	ldr	r1, [pc, #0xc]          @ 0x80044ac <<pq_slipstream::handshake::Server>::reply_ack+0x34>
 80044a0: 8001         	strh	r1, [r0]
 80044a2: b002         	add	sp, #0x8
 80044a4: bdd0         	pop	{r4, r6, r7, pc}
 80044a6: 46c0         	mov	r8, r8
 80044a8: 05 08 00 00  	.word	0x00000805
 80044ac: 01 04 00 00  	.word	0x00000401
 80044b0: 06 08 00 00  	.word	0x00000806

080044b4 <<pq_slipstream::wire::Assembly>::accept>:
 80044b4: b5f0         	push	{r4, r5, r6, r7, lr}
 80044b6: af03         	add	r7, sp, #0xc
 80044b8: b0cb         	sub	sp, #0x12c
 80044ba: 4614         	mov	r4, r2
 80044bc: 460e         	mov	r6, r1
 80044be: 900e         	str	r0, [sp, #0x38]
 80044c0: 68b8         	ldr	r0, [r7, #0x8]
 80044c2: 9000         	str	r0, [sp]
 80044c4: a814         	add	r0, sp, #0x50
 80044c6: f7ff f99f    	bl	0x8003808 <<pq_slipstream::wire::Admission>::check> @ imm = #-0xcc2
 80044ca: 9914         	ldr	r1, [sp, #0x50]
 80044cc: 2900         	cmp	r1, #0x0
 80044ce: d02f         	beq	0x8004530 <<pq_slipstream::wire::Assembly>::accept+0x7c> @ imm = #0x5e
 80044d0: 9a15         	ldr	r2, [sp, #0x54]
 80044d2: 2500         	movs	r5, #0x0
 80044d4: 2001         	movs	r0, #0x1
 80044d6: 2a00         	cmp	r2, #0x0
 80044d8: d100         	bne	0x80044dc <<pq_slipstream::wire::Assembly>::accept+0x28> @ imm = #0x0
 80044da: e0cf         	b	0x800467c <<pq_slipstream::wire::Assembly>::accept+0x1c8> @ imm = #0x19e
 80044dc: 9411         	str	r4, [sp, #0x44]
 80044de: 920f         	str	r2, [sp, #0x3c]
 80044e0: 9509         	str	r5, [sp, #0x24]
 80044e2: 9112         	str	r1, [sp, #0x48]
 80044e4: 9013         	str	r0, [sp, #0x4c]
 80044e6: 693d         	ldr	r5, [r7, #0x10]
 80044e8: 2050         	movs	r0, #0x50
 80044ea: 5c30         	ldrb	r0, [r6, r0]
 80044ec: 211f         	movs	r1, #0x1f
 80044ee: 9106         	str	r1, [sp, #0x18]
 80044f0: 4008         	ands	r0, r1
 80044f2: 2440         	movs	r4, #0x40
 80044f4: 4084         	lsls	r4, r0
 80044f6: 9405         	str	r4, [sp, #0x14]
 80044f8: 3c25         	subs	r4, #0x25
 80044fa: 4628         	mov	r0, r5
 80044fc: 4621         	mov	r1, r4
 80044fe: f7fc fabb    	bl	0x8000a78 <__aeabi_uidivmod> @ imm = #-0x3a8a
 8004502: 9410         	str	r4, [sp, #0x40]
 8004504: 4344         	muls	r4, r0, r4
 8004506: 950d         	str	r5, [sp, #0x34]
 8004508: 1b29         	subs	r1, r5, r4
 800450a: d000         	beq	0x800450e <<pq_slipstream::wire::Assembly>::accept+0x5a> @ imm = #0x0
 800450c: 1c40         	adds	r0, r0, #0x1
 800450e: 9912         	ldr	r1, [sp, #0x48]
 8004510: 780c         	ldrb	r4, [r1]
 8004512: 9008         	str	r0, [sp, #0x20]
 8004514: 9000         	str	r0, [sp]
 8004516: ad14         	add	r5, sp, #0x50
 8004518: 4628         	mov	r0, r5
 800451a: 4631         	mov	r1, r6
 800451c: 9a11         	ldr	r2, [sp, #0x44]
 800451e: 4623         	mov	r3, r4
 8004520: f7ff f8dc    	bl	0x80036dc <<pq_slipstream::wire::Admission>::coefficients> @ imm = #-0xe48
 8004524: 7828         	ldrb	r0, [r5]
 8004526: 2801         	cmp	r0, #0x1
 8004528: d106         	bne	0x8004538 <<pq_slipstream::wire::Assembly>::accept+0x84> @ imm = #0xc
 800452a: a814         	add	r0, sp, #0x50
 800452c: 7845         	ldrb	r5, [r0, #0x1]
 800452e: e0a4         	b	0x800467a <<pq_slipstream::wire::Assembly>::accept+0x1c6> @ imm = #0x148
 8004530: a814         	add	r0, sp, #0x50
 8004532: 7905         	ldrb	r5, [r0, #0x4]
 8004534: 2001         	movs	r0, #0x1
 8004536: e0a1         	b	0x800467c <<pq_slipstream::wire::Assembly>::accept+0x1c8> @ imm = #0x142
 8004538: 4620         	mov	r0, r4
 800453a: 9a10         	ldr	r2, [sp, #0x40]
 800453c: 4350         	muls	r0, r2, r0
 800453e: 990d         	ldr	r1, [sp, #0x34]
 8004540: 1a08         	subs	r0, r1, r0
 8004542: 4290         	cmp	r0, r2
 8004544: d300         	blo	0x8004548 <<pq_slipstream::wire::Assembly>::accept+0x94> @ imm = #0x0
 8004546: 9810         	ldr	r0, [sp, #0x40]
 8004548: 9908         	ldr	r1, [sp, #0x20]
 800454a: 9404         	str	r4, [sp, #0x10]
 800454c: 42a1         	cmp	r1, r4
 800454e: 9a0f         	ldr	r2, [sp, #0x3c]
 8004550: d800         	bhi	0x8004554 <<pq_slipstream::wire::Assembly>::accept+0xa0> @ imm = #0x0
 8004552: 9810         	ldr	r0, [sp, #0x40]
 8004554: 1e55         	subs	r5, r2, #0x1
 8004556: 4285         	cmp	r5, r0
 8004558: d000         	beq	0x800455c <<pq_slipstream::wire::Assembly>::accept+0xa8> @ imm = #0x0
 800455a: e08d         	b	0x8004678 <<pq_slipstream::wire::Assembly>::accept+0x1c4> @ imm = #0x11a
 800455c: 9806         	ldr	r0, [sp, #0x18]
 800455e: 4001         	ands	r1, r0
 8004560: 2000         	movs	r0, #0x0
 8004562: 43c2         	mvns	r2, r0
 8004564: 408a         	lsls	r2, r1
 8004566: 990e         	ldr	r1, [sp, #0x38]
 8004568: 6fc9         	ldr	r1, [r1, #0x7c]
 800456a: 9103         	str	r1, [sp, #0xc]
 800456c: 9202         	str	r2, [sp, #0x8]
 800456e: 4051         	eors	r1, r2
 8004570: 2201         	movs	r2, #0x1
 8004572: 9209         	str	r2, [sp, #0x24]
 8004574: 1c49         	adds	r1, r1, #0x1
 8004576: d100         	bne	0x800457a <<pq_slipstream::wire::Assembly>::accept+0xc6> @ imm = #0x0
 8004578: e083         	b	0x8004682 <<pq_slipstream::wire::Assembly>::accept+0x1ce> @ imm = #0x106
 800457a: 9e15         	ldr	r6, [sp, #0x54]
 800457c: a814         	add	r0, sp, #0x50
 800457e: 21db         	movs	r1, #0xdb
 8004580: f7fb fe9e    	bl	0x80002c0 <__aeabi_memclr4> @ imm = #-0x42c4
 8004584: 2ddc         	cmp	r5, #0xdc
 8004586: d300         	blo	0x800458a <<pq_slipstream::wire::Assembly>::accept+0xd6> @ imm = #0x0
 8004588: e141         	b	0x800480e <<pq_slipstream::wire::Assembly>::accept+0x35a> @ imm = #0x282
 800458a: 980e         	ldr	r0, [sp, #0x38]
 800458c: 3080         	adds	r0, #0x80
 800458e: 9001         	str	r0, [sp, #0x4]
 8004590: 68f8         	ldr	r0, [r7, #0xc]
 8004592: 900f         	str	r0, [sp, #0x3c]
 8004594: 9812         	ldr	r0, [sp, #0x48]
 8004596: 1c41         	adds	r1, r0, #0x1
 8004598: a814         	add	r0, sp, #0x50
 800459a: 462a         	mov	r2, r5
 800459c: f7fb fde7    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x4432
 80045a0: 2e00         	cmp	r6, #0x0
 80045a2: d059         	beq	0x8004658 <<pq_slipstream::wire::Assembly>::accept+0x1a4> @ imm = #0xb2
 80045a4: 9801         	ldr	r0, [sp, #0x4]
 80045a6: 1d00         	adds	r0, r0, #0x4
 80045a8: 9007         	str	r0, [sp, #0x1c]
 80045aa: 2e00         	cmp	r6, #0x0
 80045ac: d007         	beq	0x80045be <<pq_slipstream::wire::Assembly>::accept+0x10a> @ imm = #0xe
 80045ae: 4270         	rsbs	r0, r6, #0
 80045b0: 4030         	ands	r0, r6
 80045b2: 49ad         	ldr	r1, [pc, #0x2b4]        @ 0x8004868 <<pq_slipstream::wire::Assembly>::accept+0x3b4>
 80045b4: 4348         	muls	r0, r1, r0
 80045b6: 0ec0         	lsrs	r0, r0, #0x1b
 80045b8: a1ac         	adr	r1, #688 <<pq_slipstream::wire::Assembly>::accept+0x1b4>
 80045ba: 5c0d         	ldrb	r5, [r1, r0]
 80045bc: e000         	b	0x80045c0 <<pq_slipstream::wire::Assembly>::accept+0x10c> @ imm = #0x0
 80045be: 2520         	movs	r5, #0x20
 80045c0: 9910         	ldr	r1, [sp, #0x40]
 80045c2: 4608         	mov	r0, r1
 80045c4: 4368         	muls	r0, r5, r0
 80045c6: 1842         	adds	r2, r0, r1
 80045c8: 990d         	ldr	r1, [sp, #0x34]
 80045ca: 4291         	cmp	r1, r2
 80045cc: d300         	blo	0x80045d0 <<pq_slipstream::wire::Assembly>::accept+0x11c> @ imm = #0x0
 80045ce: 4611         	mov	r1, r2
 80045d0: 2d1f         	cmp	r5, #0x1f
 80045d2: d100         	bne	0x80045d6 <<pq_slipstream::wire::Assembly>::accept+0x122> @ imm = #0x0
 80045d4: e13e         	b	0x8004854 <<pq_slipstream::wire::Assembly>::accept+0x3a0> @ imm = #0x27c
 80045d6: 1a0a         	subs	r2, r1, r0
 80045d8: 00ab         	lsls	r3, r5, #0x2
 80045da: 9c0e         	ldr	r4, [sp, #0x38]
 80045dc: 58e4         	ldr	r4, [r4, r3]
 80045de: 2c00         	cmp	r4, #0x0
 80045e0: 960c         	str	r6, [sp, #0x30]
 80045e2: d052         	beq	0x800468a <<pq_slipstream::wire::Assembly>::accept+0x1d6> @ imm = #0xa4
 80045e4: 9b10         	ldr	r3, [sp, #0x40]
 80045e6: 2bdc         	cmp	r3, #0xdc
 80045e8: d300         	blo	0x80045ec <<pq_slipstream::wire::Assembly>::accept+0x138> @ imm = #0x0
 80045ea: e100         	b	0x80047ee <<pq_slipstream::wire::Assembly>::accept+0x33a> @ imm = #0x200
 80045ec: 4281         	cmp	r1, r0
 80045ee: d200         	bhs	0x80045f2 <<pq_slipstream::wire::Assembly>::accept+0x13e> @ imm = #0x0
 80045f0: e103         	b	0x80047fa <<pq_slipstream::wire::Assembly>::accept+0x346> @ imm = #0x206
 80045f2: 9b10         	ldr	r3, [sp, #0x40]
 80045f4: 1a9d         	subs	r5, r3, r2
 80045f6: 2d4f         	cmp	r5, #0x4f
 80045f8: d300         	blo	0x80045fc <<pq_slipstream::wire::Assembly>::accept+0x148> @ imm = #0x0
 80045fa: e102         	b	0x8004802 <<pq_slipstream::wire::Assembly>::accept+0x34e> @ imm = #0x204
 80045fc: 940b         	str	r4, [sp, #0x2c]
 80045fe: 4074         	eors	r4, r6
 8004600: 940a         	str	r4, [sp, #0x28]
 8004602: 9a0f         	ldr	r2, [sp, #0x3c]
 8004604: 1851         	adds	r1, r2, r1
 8004606: 9112         	str	r1, [sp, #0x48]
 8004608: 1816         	adds	r6, r2, r0
 800460a: 9807         	ldr	r0, [sp, #0x1c]
 800460c: 1941         	adds	r1, r0, r5
 800460e: 9111         	str	r1, [sp, #0x44]
 8004610: aa14         	add	r2, sp, #0x50
 8004612: 461d         	mov	r5, r3
 8004614: 4603         	mov	r3, r0
 8004616: 9812         	ldr	r0, [sp, #0x48]
 8004618: 1a30         	subs	r0, r6, r0
 800461a: 4244         	rsbs	r4, r0, #0
 800461c: 4144         	adcs	r4, r0
 800461e: 2e00         	cmp	r6, #0x0
 8004620: 9813         	ldr	r0, [sp, #0x4c]
 8004622: d000         	beq	0x8004626 <<pq_slipstream::wire::Assembly>::accept+0x172> @ imm = #0x0
 8004624: 4620         	mov	r0, r4
 8004626: 2801         	cmp	r0, #0x1
 8004628: d107         	bne	0x800463a <<pq_slipstream::wire::Assembly>::accept+0x186> @ imm = #0xe
 800462a: 9811         	ldr	r0, [sp, #0x44]
 800462c: 4283         	cmp	r3, r0
 800462e: d00e         	beq	0x800464e <<pq_slipstream::wire::Assembly>::accept+0x19a> @ imm = #0x1c
 8004630: 1c58         	adds	r0, r3, #0x1
 8004632: 2400         	movs	r4, #0x0
 8004634: 461e         	mov	r6, r3
 8004636: 4603         	mov	r3, r0
 8004638: e000         	b	0x800463c <<pq_slipstream::wire::Assembly>::accept+0x188> @ imm = #0x0
 800463a: 1c74         	adds	r4, r6, #0x1
 800463c: 1c50         	adds	r0, r2, #0x1
 800463e: 7836         	ldrb	r6, [r6]
 8004640: 7811         	ldrb	r1, [r2]
 8004642: 4071         	eors	r1, r6
 8004644: 7011         	strb	r1, [r2]
 8004646: 1e6d         	subs	r5, r5, #0x1
 8004648: 4626         	mov	r6, r4
 800464a: 4602         	mov	r2, r0
 800464c: d1e3         	bne	0x8004616 <<pq_slipstream::wire::Assembly>::accept+0x162> @ imm = #-0x3a
 800464e: 980c         	ldr	r0, [sp, #0x30]
 8004650: 990b         	ldr	r1, [sp, #0x2c]
 8004652: 4281         	cmp	r1, r0
 8004654: 9e0a         	ldr	r6, [sp, #0x28]
 8004656: d1a8         	bne	0x80045aa <<pq_slipstream::wire::Assembly>::accept+0xf6> @ imm = #-0xb0
 8004658: 9810         	ldr	r0, [sp, #0x40]
 800465a: 28dc         	cmp	r0, #0xdc
 800465c: d300         	blo	0x8004660 <<pq_slipstream::wire::Assembly>::accept+0x1ac> @ imm = #0x0
 800465e: e0df         	b	0x8004820 <<pq_slipstream::wire::Assembly>::accept+0x36c> @ imm = #0x1be
 8004660: a914         	add	r1, sp, #0x50
 8004662: 9d09         	ldr	r5, [sp, #0x24]
 8004664: 9c04         	ldr	r4, [sp, #0x10]
 8004666: 2800         	cmp	r0, #0x0
 8004668: d00d         	beq	0x8004686 <<pq_slipstream::wire::Assembly>::accept+0x1d2> @ imm = #0x1a
 800466a: 1e40         	subs	r0, r0, #0x1
 800466c: 1c4a         	adds	r2, r1, #0x1
 800466e: 7809         	ldrb	r1, [r1]
 8004670: 2900         	cmp	r1, #0x0
 8004672: 4611         	mov	r1, r2
 8004674: d128         	bne	0x80046c8 <<pq_slipstream::wire::Assembly>::accept+0x214> @ imm = #0x50
 8004676: e7f6         	b	0x8004666 <<pq_slipstream::wire::Assembly>::accept+0x1b2> @ imm = #-0x14
 8004678: 9d09         	ldr	r5, [sp, #0x24]
 800467a: 9813         	ldr	r0, [sp, #0x4c]
 800467c: 4629         	mov	r1, r5
 800467e: b04b         	add	sp, #0x12c
 8004680: bdf0         	pop	{r4, r5, r6, r7, pc}
 8004682: 9d09         	ldr	r5, [sp, #0x24]
 8004684: e7fa         	b	0x800467c <<pq_slipstream::wire::Assembly>::accept+0x1c8> @ imm = #-0xc
 8004686: 9803         	ldr	r0, [sp, #0xc]
 8004688: e03f         	b	0x800470a <<pq_slipstream::wire::Assembly>::accept+0x256> @ imm = #0x7e
 800468a: 9e10         	ldr	r6, [sp, #0x40]
 800468c: 2edb         	cmp	r6, #0xdb
 800468e: d900         	bls	0x8004692 <<pq_slipstream::wire::Assembly>::accept+0x1de> @ imm = #0x0
 8004690: e0cc         	b	0x800482c <<pq_slipstream::wire::Assembly>::accept+0x378> @ imm = #0x198
 8004692: 4296         	cmp	r6, r2
 8004694: d200         	bhs	0x8004698 <<pq_slipstream::wire::Assembly>::accept+0x1e4> @ imm = #0x0
 8004696: e0c9         	b	0x800482c <<pq_slipstream::wire::Assembly>::accept+0x378> @ imm = #0x192
 8004698: 9c05         	ldr	r4, [sp, #0x14]
 800469a: 1824         	adds	r4, r4, r0
 800469c: 3c25         	subs	r4, #0x25
 800469e: 9e0d         	ldr	r6, [sp, #0x34]
 80046a0: 42a6         	cmp	r6, r4
 80046a2: d300         	blo	0x80046a6 <<pq_slipstream::wire::Assembly>::accept+0x1f2> @ imm = #0x0
 80046a4: 4626         	mov	r6, r4
 80046a6: 9c0e         	ldr	r4, [sp, #0x38]
 80046a8: 18e3         	adds	r3, r4, r3
 80046aa: 9312         	str	r3, [sp, #0x48]
 80046ac: 1a33         	subs	r3, r6, r0
 80046ae: ae14         	add	r6, sp, #0x50
 80046b0: 18b4         	adds	r4, r6, r2
 80046b2: 9411         	str	r4, [sp, #0x44]
 80046b4: 9e10         	ldr	r6, [sp, #0x40]
 80046b6: 1ab4         	subs	r4, r6, r2
 80046b8: 9e10         	ldr	r6, [sp, #0x40]
 80046ba: 429e         	cmp	r6, r3
 80046bc: d006         	beq	0x80046cc <<pq_slipstream::wire::Assembly>::accept+0x218> @ imm = #0xc
 80046be: ae14         	add	r6, sp, #0x50
 80046c0: 5cf6         	ldrb	r6, [r6, r3]
 80046c2: 1c5b         	adds	r3, r3, #0x1
 80046c4: 2e00         	cmp	r6, #0x0
 80046c6: d0f7         	beq	0x80046b8 <<pq_slipstream::wire::Assembly>::accept+0x204> @ imm = #-0x12
 80046c8: 9813         	ldr	r0, [sp, #0x4c]
 80046ca: e032         	b	0x8004732 <<pq_slipstream::wire::Assembly>::accept+0x27e> @ imm = #0x64
 80046cc: 4281         	cmp	r1, r0
 80046ce: d200         	bhs	0x80046d2 <<pq_slipstream::wire::Assembly>::accept+0x21e> @ imm = #0x0
 80046d0: e0b1         	b	0x8004836 <<pq_slipstream::wire::Assembly>::accept+0x382> @ imm = #0x162
 80046d2: 2adc         	cmp	r2, #0xdc
 80046d4: 9e0c         	ldr	r6, [sp, #0x30]
 80046d6: d300         	blo	0x80046da <<pq_slipstream::wire::Assembly>::accept+0x226> @ imm = #0x0
 80046d8: e0af         	b	0x800483a <<pq_slipstream::wire::Assembly>::accept+0x386> @ imm = #0x15e
 80046da: 990f         	ldr	r1, [sp, #0x3c]
 80046dc: 1808         	adds	r0, r1, r0
 80046de: a914         	add	r1, sp, #0x50
 80046e0: f7fb fd45    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x4576
 80046e4: 2c4f         	cmp	r4, #0x4f
 80046e6: d300         	blo	0x80046ea <<pq_slipstream::wire::Assembly>::accept+0x236> @ imm = #0x0
 80046e8: e0ae         	b	0x8004848 <<pq_slipstream::wire::Assembly>::accept+0x394> @ imm = #0x15c
 80046ea: 9807         	ldr	r0, [sp, #0x1c]
 80046ec: 9911         	ldr	r1, [sp, #0x44]
 80046ee: 4622         	mov	r2, r4
 80046f0: f7fb fd3d    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x4586
 80046f4: 9812         	ldr	r0, [sp, #0x48]
 80046f6: 6006         	str	r6, [r0]
 80046f8: 2001         	movs	r0, #0x1
 80046fa: 40a8         	lsls	r0, r5
 80046fc: 990e         	ldr	r1, [sp, #0x38]
 80046fe: 6fca         	ldr	r2, [r1, #0x7c]
 8004700: 4302         	orrs	r2, r0
 8004702: 4610         	mov	r0, r2
 8004704: 67ca         	str	r2, [r1, #0x7c]
 8004706: 9d09         	ldr	r5, [sp, #0x24]
 8004708: 9c04         	ldr	r4, [sp, #0x10]
 800470a: 9908         	ldr	r1, [sp, #0x20]
 800470c: 42a1         	cmp	r1, r4
 800470e: d90a         	bls	0x8004726 <<pq_slipstream::wire::Assembly>::accept+0x272> @ imm = #0x14
 8004710: 4603         	mov	r3, r0
 8004712: 9806         	ldr	r0, [sp, #0x18]
 8004714: 4004         	ands	r4, r0
 8004716: 2001         	movs	r0, #0x1
 8004718: 40a0         	lsls	r0, r4
 800471a: 9a01         	ldr	r2, [sp, #0x4]
 800471c: 6811         	ldr	r1, [r2]
 800471e: 4301         	orrs	r1, r0
 8004720: 4618         	mov	r0, r3
 8004722: 6011         	str	r1, [r2]
 8004724: 9908         	ldr	r1, [sp, #0x20]
 8004726: 9b02         	ldr	r3, [sp, #0x8]
 8004728: 4043         	eors	r3, r0
 800472a: 4602         	mov	r2, r0
 800472c: 1c58         	adds	r0, r3, #0x1
 800472e: d002         	beq	0x8004736 <<pq_slipstream::wire::Assembly>::accept+0x282> @ imm = #0x4
 8004730: 2000         	movs	r0, #0x0
 8004732: 2500         	movs	r5, #0x0
 8004734: e7a2         	b	0x800467c <<pq_slipstream::wire::Assembly>::accept+0x1c8> @ imm = #-0xbc
 8004736: 9203         	str	r2, [sp, #0xc]
 8004738: 2900         	cmp	r1, #0x0
 800473a: 9810         	ldr	r0, [sp, #0x40]
 800473c: d04d         	beq	0x80047da <<pq_slipstream::wire::Assembly>::accept+0x326> @ imm = #0x9a
 800473e: 9b08         	ldr	r3, [sp, #0x20]
 8004740: 4358         	muls	r0, r3, r0
 8004742: 990d         	ldr	r1, [sp, #0x34]
 8004744: 4281         	cmp	r1, r0
 8004746: d300         	blo	0x800474a <<pq_slipstream::wire::Assembly>::accept+0x296> @ imm = #0x0
 8004748: 4601         	mov	r1, r0
 800474a: 9112         	str	r1, [sp, #0x48]
 800474c: 1e5b         	subs	r3, r3, #0x1
 800474e: 9808         	ldr	r0, [sp, #0x20]
 8004750: 2820         	cmp	r0, #0x20
 8004752: d300         	blo	0x8004756 <<pq_slipstream::wire::Assembly>::accept+0x2a2> @ imm = #0x0
 8004754: e083         	b	0x800485e <<pq_slipstream::wire::Assembly>::accept+0x3aa> @ imm = #0x106
 8004756: 2001         	movs	r0, #0x1
 8004758: 4098         	lsls	r0, r3
 800475a: 930c         	str	r3, [sp, #0x30]
 800475c: 0099         	lsls	r1, r3, #0x2
 800475e: 9a0e         	ldr	r2, [sp, #0x38]
 8004760: 5856         	ldr	r6, [r2, r1]
 8004762: 4386         	bics	r6, r0
 8004764: 9a12         	ldr	r2, [sp, #0x48]
 8004766: d033         	beq	0x80047d0 <<pq_slipstream::wire::Assembly>::accept+0x31c> @ imm = #0x66
 8004768: 9c10         	ldr	r4, [sp, #0x40]
 800476a: 980c         	ldr	r0, [sp, #0x30]
 800476c: 4344         	muls	r4, r0, r4
 800476e: 1b10         	subs	r0, r2, r4
 8004770: 9013         	str	r0, [sp, #0x4c]
 8004772: d350         	blo	0x8004816 <<pq_slipstream::wire::Assembly>::accept+0x362> @ imm = #0xa0
 8004774: 980d         	ldr	r0, [sp, #0x34]
 8004776: 1a80         	subs	r0, r0, r2
 8004778: 9011         	str	r0, [sp, #0x44]
 800477a: 980f         	ldr	r0, [sp, #0x3c]
 800477c: 1905         	adds	r5, r0, r4
 800477e: 2e00         	cmp	r6, #0x0
 8004780: d007         	beq	0x8004792 <<pq_slipstream::wire::Assembly>::accept+0x2de> @ imm = #0xe
 8004782: 4270         	rsbs	r0, r6, #0
 8004784: 4030         	ands	r0, r6
 8004786: 4938         	ldr	r1, [pc, #0xe0]         @ 0x8004868 <<pq_slipstream::wire::Assembly>::accept+0x3b4>
 8004788: 4348         	muls	r0, r1, r0
 800478a: 0ec0         	lsrs	r0, r0, #0x1b
 800478c: a137         	adr	r1, #220 <<pq_slipstream::wire::Assembly>::accept+0x313>
 800478e: 5c0b         	ldrb	r3, [r1, r0]
 8004790: e000         	b	0x8004794 <<pq_slipstream::wire::Assembly>::accept+0x2e0> @ imm = #0x0
 8004792: 2320         	movs	r3, #0x20
 8004794: 9810         	ldr	r0, [sp, #0x40]
 8004796: 4343         	muls	r3, r0, r3
 8004798: 1a9c         	subs	r4, r3, r2
 800479a: 9911         	ldr	r1, [sp, #0x44]
 800479c: 42a1         	cmp	r1, r4
 800479e: d321         	blo	0x80047e4 <<pq_slipstream::wire::Assembly>::accept+0x330> @ imm = #0x42
 80047a0: 1b0c         	subs	r4, r1, r4
 80047a2: 4284         	cmp	r4, r0
 80047a4: d300         	blo	0x80047a8 <<pq_slipstream::wire::Assembly>::accept+0x2f4> @ imm = #0x0
 80047a6: 4604         	mov	r4, r0
 80047a8: 9813         	ldr	r0, [sp, #0x4c]
 80047aa: 4284         	cmp	r4, r0
 80047ac: d300         	blo	0x80047b0 <<pq_slipstream::wire::Assembly>::accept+0x2fc> @ imm = #0x0
 80047ae: 9c13         	ldr	r4, [sp, #0x4c]
 80047b0: 2c00         	cmp	r4, #0x0
 80047b2: d009         	beq	0x80047c8 <<pq_slipstream::wire::Assembly>::accept+0x314> @ imm = #0x12
 80047b4: 980f         	ldr	r0, [sp, #0x3c]
 80047b6: 18c3         	adds	r3, r0, r3
 80047b8: 2000         	movs	r0, #0x0
 80047ba: 5c19         	ldrb	r1, [r3, r0]
 80047bc: 5c2a         	ldrb	r2, [r5, r0]
 80047be: 404a         	eors	r2, r1
 80047c0: 542a         	strb	r2, [r5, r0]
 80047c2: 1c40         	adds	r0, r0, #0x1
 80047c4: 42a0         	cmp	r0, r4
 80047c6: d3f8         	blo	0x80047ba <<pq_slipstream::wire::Assembly>::accept+0x306> @ imm = #-0x10
 80047c8: 1e70         	subs	r0, r6, #0x1
 80047ca: 4006         	ands	r6, r0
 80047cc: 9a12         	ldr	r2, [sp, #0x48]
 80047ce: d1d6         	bne	0x800477e <<pq_slipstream::wire::Assembly>::accept+0x2ca> @ imm = #-0x54
 80047d0: 9b0c         	ldr	r3, [sp, #0x30]
 80047d2: 2b00         	cmp	r3, #0x0
 80047d4: 9d09         	ldr	r5, [sp, #0x24]
 80047d6: 9810         	ldr	r0, [sp, #0x40]
 80047d8: d1b2         	bne	0x8004740 <<pq_slipstream::wire::Assembly>::accept+0x28c> @ imm = #-0x9c
 80047da: 9801         	ldr	r0, [sp, #0x4]
 80047dc: 9903         	ldr	r1, [sp, #0xc]
 80047de: 6001         	str	r1, [r0]
 80047e0: 2000         	movs	r0, #0x0
 80047e2: e74b         	b	0x800467c <<pq_slipstream::wire::Assembly>::accept+0x1c8> @ imm = #-0x16a
 80047e4: 4b32         	ldr	r3, [pc, #0xc8]         @ 0x80048b0 <<pq_slipstream::wire::Assembly>::accept+0x3fc>
 80047e6: 4620         	mov	r0, r4
 80047e8: 460a         	mov	r2, r1
 80047ea: f003 fb5d    	bl	0x8007ea8 <core::slice::index::slice_index_fail> @ imm = #0x36ba
 80047ee: 2000         	movs	r0, #0x0
 80047f0: 22db         	movs	r2, #0xdb
 80047f2: 4b28         	ldr	r3, [pc, #0xa0]         @ 0x8004894 <<pq_slipstream::wire::Assembly>::accept+0x3e0>
 80047f4: 9910         	ldr	r1, [sp, #0x40]
 80047f6: f003 fb57    	bl	0x8007ea8 <core::slice::index::slice_index_fail> @ imm = #0x36ae
 80047fa: 4b25         	ldr	r3, [pc, #0x94]         @ 0x8004890 <<pq_slipstream::wire::Assembly>::accept+0x3dc>
 80047fc: 9a0d         	ldr	r2, [sp, #0x34]
 80047fe: f003 fb53    	bl	0x8007ea8 <core::slice::index::slice_index_fail> @ imm = #0x36a6
 8004802: 2000         	movs	r0, #0x0
 8004804: 224e         	movs	r2, #0x4e
 8004806: 4b21         	ldr	r3, [pc, #0x84]         @ 0x800488c <<pq_slipstream::wire::Assembly>::accept+0x3d8>
 8004808: 4629         	mov	r1, r5
 800480a: f003 fb4d    	bl	0x8007ea8 <core::slice::index::slice_index_fail> @ imm = #0x369a
 800480e: 2000         	movs	r0, #0x0
 8004810: 22db         	movs	r2, #0xdb
 8004812: 4b2a         	ldr	r3, [pc, #0xa8]         @ 0x80048bc <<pq_slipstream::wire::Assembly>::accept+0x408>
 8004814: e7f8         	b	0x8004808 <<pq_slipstream::wire::Assembly>::accept+0x354> @ imm = #-0x10
 8004816: 4b27         	ldr	r3, [pc, #0x9c]         @ 0x80048b4 <<pq_slipstream::wire::Assembly>::accept+0x400>
 8004818: 4620         	mov	r0, r4
 800481a: 4611         	mov	r1, r2
 800481c: f003 fb44    	bl	0x8007ea8 <core::slice::index::slice_index_fail> @ imm = #0x3688
 8004820: 4601         	mov	r1, r0
 8004822: 2000         	movs	r0, #0x0
 8004824: 22db         	movs	r2, #0xdb
 8004826: 4b24         	ldr	r3, [pc, #0x90]         @ 0x80048b8 <<pq_slipstream::wire::Assembly>::accept+0x404>
 8004828: f003 fb3e    	bl	0x8007ea8 <core::slice::index::slice_index_fail> @ imm = #0x367c
 800482c: 24db         	movs	r4, #0xdb
 800482e: 4b1d         	ldr	r3, [pc, #0x74]         @ 0x80048a4 <<pq_slipstream::wire::Assembly>::accept+0x3f0>
 8004830: 4610         	mov	r0, r2
 8004832: 4631         	mov	r1, r6
 8004834: e005         	b	0x8004842 <<pq_slipstream::wire::Assembly>::accept+0x38e> @ imm = #0xa
 8004836: 4b1a         	ldr	r3, [pc, #0x68]         @ 0x80048a0 <<pq_slipstream::wire::Assembly>::accept+0x3ec>
 8004838: e7e0         	b	0x80047fc <<pq_slipstream::wire::Assembly>::accept+0x348> @ imm = #-0x40
 800483a: 2000         	movs	r0, #0x0
 800483c: 24db         	movs	r4, #0xdb
 800483e: 4b17         	ldr	r3, [pc, #0x5c]         @ 0x800489c <<pq_slipstream::wire::Assembly>::accept+0x3e8>
 8004840: 4611         	mov	r1, r2
 8004842: 4622         	mov	r2, r4
 8004844: f003 fb30    	bl	0x8007ea8 <core::slice::index::slice_index_fail> @ imm = #0x3660
 8004848: 2000         	movs	r0, #0x0
 800484a: 224e         	movs	r2, #0x4e
 800484c: 4b12         	ldr	r3, [pc, #0x48]         @ 0x8004898 <<pq_slipstream::wire::Assembly>::accept+0x3e4>
 800484e: 4621         	mov	r1, r4
 8004850: f003 fb2a    	bl	0x8007ea8 <core::slice::index::slice_index_fail> @ imm = #0x3654
 8004854: 201f         	movs	r0, #0x1f
 8004856: 4a14         	ldr	r2, [pc, #0x50]         @ 0x80048a8 <<pq_slipstream::wire::Assembly>::accept+0x3f4>
 8004858: 4601         	mov	r1, r0
 800485a: f002 ff9f    	bl	0x800779c <core::panicking::panic_bounds_check> @ imm = #0x2f3e
 800485e: 211f         	movs	r1, #0x1f
 8004860: 4a12         	ldr	r2, [pc, #0x48]         @ 0x80048ac <<pq_slipstream::wire::Assembly>::accept+0x3f8>
 8004862: 4618         	mov	r0, r3
 8004864: f002 ff9a    	bl	0x800779c <core::panicking::panic_bounds_check> @ imm = #0x2f34
 8004868: 31 b5 7c 07  	.word	0x077cb531
 800486c: 00 01 1c 02  	.word	0x021c0100
 8004870: 1d 0e 18 03  	.word	0x03180e1d
 8004874: 1e 16 14 0f  	.word	0x0f14161e
 8004878: 19 11 04 08  	.word	0x08041119
 800487c: 1f 1b 0d 17  	.word	0x170d1b1f
 8004880: 15 13 10 07  	.word	0x07101315
 8004884: 1a 0c 12 06  	.word	0x06120c1a
 8004888: 0b 05 0a 09  	.word	0x090a050b
 800488c: c0 85 00 08  	.word	0x080085c0
 8004890: b0 85 00 08  	.word	0x080085b0
 8004894: a0 85 00 08  	.word	0x080085a0
 8004898: 50 85 00 08  	.word	0x08008550
 800489c: 40 85 00 08  	.word	0x08008540
 80048a0: 30 85 00 08  	.word	0x08008530
 80048a4: 20 85 00 08  	.word	0x08008520
 80048a8: 10 85 00 08  	.word	0x08008510
 80048ac: 70 85 00 08  	.word	0x08008570
 80048b0: 90 85 00 08  	.word	0x08008590
 80048b4: 80 85 00 08  	.word	0x08008580
 80048b8: 60 85 00 08  	.word	0x08008560
 80048bc: 00 85 00 08  	.word	0x08008500

080048c0 <<pq_slipstream::wire::Guard>::verify>:
 80048c0: b5f0         	push	{r4, r5, r6, r7, lr}
 80048c2: af03         	add	r7, sp, #0xc
 80048c4: b0a7         	sub	sp, #0x9c
 80048c6: 4604         	mov	r4, r0
 80048c8: 6938         	ldr	r0, [r7, #0x10]
 80048ca: 283d         	cmp	r0, #0x3d
 80048cc: d10d         	bne	0x80048ea <<pq_slipstream::wire::Guard>::verify+0x2a> @ imm = #0x1a
 80048ce: 461e         	mov	r6, r3
 80048d0: 68fb         	ldr	r3, [r7, #0xc]
 80048d2: 7818         	ldrb	r0, [r3]
 80048d4: 2803         	cmp	r0, #0x3
 80048d6: d108         	bne	0x80048ea <<pq_slipstream::wire::Guard>::verify+0x2a> @ imm = #0x10
 80048d8: 7858         	ldrb	r0, [r3, #0x1]
 80048da: 2801         	cmp	r0, #0x1
 80048dc: d105         	bne	0x80048ea <<pq_slipstream::wire::Guard>::verify+0x2a> @ imm = #0xa
 80048de: 7898         	ldrb	r0, [r3, #0x2]
 80048e0: 2801         	cmp	r0, #0x1
 80048e2: d102         	bne	0x80048ea <<pq_slipstream::wire::Guard>::verify+0x2a> @ imm = #0x4
 80048e4: 78d8         	ldrb	r0, [r3, #0x3]
 80048e6: 2802         	cmp	r0, #0x2
 80048e8: d905         	bls	0x80048f6 <<pq_slipstream::wire::Guard>::verify+0x36> @ imm = #0xa
 80048ea: 2001         	movs	r0, #0x1
 80048ec: 7020         	strb	r0, [r4]
 80048ee: 2000         	movs	r0, #0x0
 80048f0: 7060         	strb	r0, [r4, #0x1]
 80048f2: b027         	add	sp, #0x9c
 80048f4: bdf0         	pop	{r4, r5, r6, r7, pc}
 80048f6: 4615         	mov	r5, r2
 80048f8: 791a         	ldrb	r2, [r3, #0x4]
 80048fa: 9204         	str	r2, [sp, #0x10]
 80048fc: aa07         	add	r2, sp, #0x1c
 80048fe: 9202         	str	r2, [sp, #0x8]
 8004900: 9003         	str	r0, [sp, #0xc]
 8004902: 1c50         	adds	r0, r2, #0x1
 8004904: 9105         	str	r1, [sp, #0x14]
 8004906: 1d59         	adds	r1, r3, #0x5
 8004908: 220f         	movs	r2, #0xf
 800490a: 9306         	str	r3, [sp, #0x18]
 800490c: f7fb fc2f    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x47a2
 8004910: 9906         	ldr	r1, [sp, #0x18]
 8004912: 9a02         	ldr	r2, [sp, #0x8]
 8004914: 9803         	ldr	r0, [sp, #0xc]
 8004916: 7410         	strb	r0, [r2, #0x10]
 8004918: 9804         	ldr	r0, [sp, #0x10]
 800491a: 7010         	strb	r0, [r2]
 800491c: 9805         	ldr	r0, [sp, #0x14]
 800491e: 6a00         	ldr	r0, [r0, #0x20]
 8004920: 4286         	cmp	r6, r0
 8004922: d348         	blo	0x80049b6 <<pq_slipstream::wire::Guard>::verify+0xf6> @ imm = #0x90
 8004924: 7d08         	ldrb	r0, [r1, #0x14]
 8004926: 7d4a         	ldrb	r2, [r1, #0x15]
 8004928: 0212         	lsls	r2, r2, #0x8
 800492a: 1810         	adds	r0, r2, r0
 800492c: 7d8a         	ldrb	r2, [r1, #0x16]
 800492e: 0413         	lsls	r3, r2, #0x10
 8004930: 7dca         	ldrb	r2, [r1, #0x17]
 8004932: 0612         	lsls	r2, r2, #0x18
 8004934: 18d2         	adds	r2, r2, r3
 8004936: 1810         	adds	r0, r2, r0
 8004938: ba00         	rev	r0, r0
 800493a: 42b0         	cmp	r0, r6
 800493c: d13b         	bne	0x80049b6 <<pq_slipstream::wire::Guard>::verify+0xf6> @ imm = #0x76
 800493e: 7e0b         	ldrb	r3, [r1, #0x18]
 8004940: 0898         	lsrs	r0, r3, #0x2
 8004942: 019a         	lsls	r2, r3, #0x6
 8004944: 1810         	adds	r0, r2, r0
 8004946: b2c0         	uxtb	r0, r0
 8004948: 2803         	cmp	r0, #0x3
 800494a: d834         	bhi	0x80049b6 <<pq_slipstream::wire::Guard>::verify+0xf6> @ imm = #0x68
 800494c: 9302         	str	r3, [sp, #0x8]
 800494e: 68b8         	ldr	r0, [r7, #0x8]
 8004950: 9001         	str	r0, [sp, #0x4]
 8004952: a80c         	add	r0, sp, #0x30
 8004954: 9004         	str	r0, [sp, #0x10]
 8004956: 2619         	movs	r6, #0x19
 8004958: 4632         	mov	r2, r6
 800495a: f7fb fc08    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x47f0
 800495e: 2002         	movs	r0, #0x2
 8004960: 9003         	str	r0, [sp, #0xc]
 8004962: 9904         	ldr	r1, [sp, #0x10]
 8004964: 7008         	strb	r0, [r1]
 8004966: 9620         	str	r6, [sp, #0x80]
 8004968: 911f         	str	r1, [sp, #0x7c]
 800496a: 2010         	movs	r0, #0x10
 800496c: 901e         	str	r0, [sp, #0x78]
 800496e: 951d         	str	r5, [sp, #0x74]
 8004970: 2012         	movs	r0, #0x12
 8004972: 901c         	str	r0, [sp, #0x70]
 8004974: 4836         	ldr	r0, [pc, #0xd8]         @ 0x8004a50 <<pq_slipstream::wire::Guard>::verify+0x190>
 8004976: 901b         	str	r0, [sp, #0x6c]
 8004978: 2003         	movs	r0, #0x3
 800497a: 9000         	str	r0, [sp]
 800497c: a813         	add	r0, sp, #0x4c
 800497e: 2220         	movs	r2, #0x20
 8004980: ab1b         	add	r3, sp, #0x6c
 8004982: 9905         	ldr	r1, [sp, #0x14]
 8004984: f002 f844    	bl	0x8006a10 <pq_slipstream::primitives::hash::hmac_parts> @ imm = #0x2088
 8004988: 9b06         	ldr	r3, [sp, #0x18]
 800498a: 4618         	mov	r0, r3
 800498c: 3019         	adds	r0, #0x19
 800498e: 2100         	movs	r1, #0x0
 8004990: 5d9a         	ldrb	r2, [r3, r6]
 8004992: ab13         	add	r3, sp, #0x4c
 8004994: 199b         	adds	r3, r3, r6
 8004996: 3b19         	subs	r3, #0x19
 8004998: 781b         	ldrb	r3, [r3]
 800499a: 4053         	eors	r3, r2
 800499c: 4319         	orrs	r1, r3
 800499e: 9b06         	ldr	r3, [sp, #0x18]
 80049a0: 1c76         	adds	r6, r6, #0x1
 80049a2: 2e29         	cmp	r6, #0x29
 80049a4: d1f4         	bne	0x8004990 <<pq_slipstream::wire::Guard>::verify+0xd0> @ imm = #-0x18
 80049a6: aa1b         	add	r2, sp, #0x6c
 80049a8: 7011         	strb	r1, [r2]
 80049aa: 7811         	ldrb	r1, [r2]
 80049ac: 2900         	cmp	r1, #0x0
 80049ae: d006         	beq	0x80049be <<pq_slipstream::wire::Guard>::verify+0xfe> @ imm = #0xc
 80049b0: 2001         	movs	r0, #0x1
 80049b2: 7020         	strb	r0, [r4]
 80049b4: e79c         	b	0x80048f0 <<pq_slipstream::wire::Guard>::verify+0x30> @ imm = #-0xc8
 80049b6: 2001         	movs	r0, #0x1
 80049b8: 7020         	strb	r0, [r4]
 80049ba: 2006         	movs	r0, #0x6
 80049bc: e798         	b	0x80048f0 <<pq_slipstream::wire::Guard>::verify+0x30> @ imm = #-0xd0
 80049be: 9a02         	ldr	r2, [sp, #0x8]
 80049c0: 2a00         	cmp	r2, #0x0
 80049c2: d032         	beq	0x8004a2a <<pq_slipstream::wire::Guard>::verify+0x16a> @ imm = #0x64
 80049c4: 2104         	movs	r1, #0x4
 80049c6: 9100         	str	r1, [sp]
 80049c8: 9b06         	ldr	r3, [sp, #0x18]
 80049ca: 3329         	adds	r3, #0x29
 80049cc: 2110         	movs	r1, #0x10
 80049ce: f000 fc43    	bl	0x8005258 <pq_slipstream::wire::puzzle> @ imm = #0x886
 80049d2: 9906         	ldr	r1, [sp, #0x18]
 80049d4: 2800         	cmp	r0, #0x0
 80049d6: d036         	beq	0x8004a46 <<pq_slipstream::wire::Guard>::verify+0x186> @ imm = #0x6c
 80049d8: 252d         	movs	r5, #0x2d
 80049da: 9526         	str	r5, [sp, #0x98]
 80049dc: 9125         	str	r1, [sp, #0x94]
 80049de: 200a         	movs	r0, #0xa
 80049e0: 9024         	str	r0, [sp, #0x90]
 80049e2: 481c         	ldr	r0, [pc, #0x70]         @ 0x8004a54 <<pq_slipstream::wire::Guard>::verify+0x194>
 80049e4: 9023         	str	r0, [sp, #0x8c]
 80049e6: 9803         	ldr	r0, [sp, #0xc]
 80049e8: 9000         	str	r0, [sp]
 80049ea: a81b         	add	r0, sp, #0x6c
 80049ec: 2220         	movs	r2, #0x20
 80049ee: ab23         	add	r3, sp, #0x8c
 80049f0: 9e01         	ldr	r6, [sp, #0x4]
 80049f2: 4631         	mov	r1, r6
 80049f4: f002 f80c    	bl	0x8006a10 <pq_slipstream::primitives::hash::hmac_parts> @ imm = #0x2018
 80049f8: 9b06         	ldr	r3, [sp, #0x18]
 80049fa: 2000         	movs	r0, #0x0
 80049fc: 5d59         	ldrb	r1, [r3, r5]
 80049fe: aa1b         	add	r2, sp, #0x6c
 8004a00: 1952         	adds	r2, r2, r5
 8004a02: 3a2d         	subs	r2, #0x2d
 8004a04: 7812         	ldrb	r2, [r2]
 8004a06: 404a         	eors	r2, r1
 8004a08: 4310         	orrs	r0, r2
 8004a0a: 1c6d         	adds	r5, r5, #0x1
 8004a0c: 2d3d         	cmp	r5, #0x3d
 8004a0e: d1f5         	bne	0x80049fc <<pq_slipstream::wire::Guard>::verify+0x13c> @ imm = #-0x16
 8004a10: a923         	add	r1, sp, #0x8c
 8004a12: 7008         	strb	r0, [r1]
 8004a14: 7808         	ldrb	r0, [r1]
 8004a16: 2800         	cmp	r0, #0x0
 8004a18: d1ca         	bne	0x80049b0 <<pq_slipstream::wire::Guard>::verify+0xf0> @ imm = #-0x6c
 8004a1a: 1c60         	adds	r0, r4, #0x1
 8004a1c: a907         	add	r1, sp, #0x1c
 8004a1e: 4632         	mov	r2, r6
 8004a20: f7fe ff56    	bl	0x80038d0 <<pq_slipstream::wire::Admission>::derive> @ imm = #-0x1154
 8004a24: 2000         	movs	r0, #0x0
 8004a26: 7020         	strb	r0, [r4]
 8004a28: e763         	b	0x80048f2 <<pq_slipstream::wire::Guard>::verify+0x32> @ imm = #-0x13a
 8004a2a: 2129         	movs	r1, #0x29
 8004a2c: 5c59         	ldrb	r1, [r3, r1]
 8004a2e: 461d         	mov	r5, r3
 8004a30: 3529         	adds	r5, #0x29
 8004a32: 786b         	ldrb	r3, [r5, #0x1]
 8004a34: 021b         	lsls	r3, r3, #0x8
 8004a36: 1859         	adds	r1, r3, r1
 8004a38: 78ab         	ldrb	r3, [r5, #0x2]
 8004a3a: 041b         	lsls	r3, r3, #0x10
 8004a3c: 78ed         	ldrb	r5, [r5, #0x3]
 8004a3e: 062d         	lsls	r5, r5, #0x18
 8004a40: 18eb         	adds	r3, r5, r3
 8004a42: 1859         	adds	r1, r3, r1
 8004a44: d0be         	beq	0x80049c4 <<pq_slipstream::wire::Guard>::verify+0x104> @ imm = #-0x84
 8004a46: 2001         	movs	r0, #0x1
 8004a48: 7020         	strb	r0, [r4]
 8004a4a: 9803         	ldr	r0, [sp, #0xc]
 8004a4c: e750         	b	0x80048f0 <<pq_slipstream::wire::Guard>::verify+0x30> @ imm = #-0x160
 8004a4e: 46c0         	mov	r8, r8
 8004a50: 20 87 00 08  	.word	0x08008720
 8004a54: c4 84 00 08  	.word	0x080084c4

08004a58 <<pq_slipstream::wire::Guard>::challenge>:
 8004a58: b5f0         	push	{r4, r5, r6, r7, lr}
 8004a5a: af03         	add	r7, sp, #0xc
 8004a5c: b0a3         	sub	sp, #0x8c
 8004a5e: 4604         	mov	r4, r0
 8004a60: 68f8         	ldr	r0, [r7, #0xc]
 8004a62: 2840         	cmp	r0, #0x40
 8004a64: d10a         	bne	0x8004a7c <<pq_slipstream::wire::Guard>::challenge+0x24> @ imm = #0x14
 8004a66: 461d         	mov	r5, r3
 8004a68: 4616         	mov	r6, r2
 8004a6a: 460b         	mov	r3, r1
 8004a6c: 68b8         	ldr	r0, [r7, #0x8]
 8004a6e: 2114         	movs	r1, #0x14
 8004a70: 2940         	cmp	r1, #0x40
 8004a72: d008         	beq	0x8004a86 <<pq_slipstream::wire::Guard>::challenge+0x2e> @ imm = #0x10
 8004a74: 5c42         	ldrb	r2, [r0, r1]
 8004a76: 1c49         	adds	r1, r1, #0x1
 8004a78: 2a00         	cmp	r2, #0x0
 8004a7a: d0f9         	beq	0x8004a70 <<pq_slipstream::wire::Guard>::challenge+0x18> @ imm = #-0xe
 8004a7c: 2001         	movs	r0, #0x1
 8004a7e: 7020         	strb	r0, [r4]
 8004a80: 2000         	movs	r0, #0x0
 8004a82: 7060         	strb	r0, [r4, #0x1]
 8004a84: e015         	b	0x8004ab2 <<pq_slipstream::wire::Guard>::challenge+0x5a> @ imm = #0x2a
 8004a86: 7802         	ldrb	r2, [r0]
 8004a88: 2100         	movs	r1, #0x0
 8004a8a: 2a01         	cmp	r2, #0x1
 8004a8c: d10e         	bne	0x8004aac <<pq_slipstream::wire::Guard>::challenge+0x54> @ imm = #0x1c
 8004a8e: 7842         	ldrb	r2, [r0, #0x1]
 8004a90: 2a01         	cmp	r2, #0x1
 8004a92: d10b         	bne	0x8004aac <<pq_slipstream::wire::Guard>::challenge+0x54> @ imm = #0x16
 8004a94: 7882         	ldrb	r2, [r0, #0x2]
 8004a96: 2a01         	cmp	r2, #0x1
 8004a98: d108         	bne	0x8004aac <<pq_slipstream::wire::Guard>::challenge+0x54> @ imm = #0x10
 8004a9a: 78c2         	ldrb	r2, [r0, #0x3]
 8004a9c: 2a02         	cmp	r2, #0x2
 8004a9e: d805         	bhi	0x8004aac <<pq_slipstream::wire::Guard>::challenge+0x54> @ imm = #0xa
 8004aa0: 1d41         	adds	r1, r0, #0x5
 8004aa2: 9107         	str	r1, [sp, #0x1c]
 8004aa4: 6a19         	ldr	r1, [r3, #0x20]
 8004aa6: 428d         	cmp	r5, r1
 8004aa8: d205         	bhs	0x8004ab6 <<pq_slipstream::wire::Guard>::challenge+0x5e> @ imm = #0xa
 8004aaa: 2106         	movs	r1, #0x6
 8004aac: 2001         	movs	r0, #0x1
 8004aae: 7020         	strb	r0, [r4]
 8004ab0: 7061         	strb	r1, [r4, #0x1]
 8004ab2: b023         	add	sp, #0x8c
 8004ab4: bdf0         	pop	{r4, r5, r6, r7, pc}
 8004ab6: 7900         	ldrb	r0, [r0, #0x4]
 8004ab8: 9004         	str	r0, [sp, #0x10]
 8004aba: d104         	bne	0x8004ac6 <<pq_slipstream::wire::Guard>::challenge+0x6e> @ imm = #0x8
 8004abc: 8c98         	ldrh	r0, [r3, #0x24]
 8004abe: 2820         	cmp	r0, #0x20
 8004ac0: d205         	bhs	0x8004ace <<pq_slipstream::wire::Guard>::challenge+0x76> @ imm = #0xa
 8004ac2: 2100         	movs	r1, #0x0
 8004ac4: e00c         	b	0x8004ae0 <<pq_slipstream::wire::Guard>::challenge+0x88> @ imm = #0x18
 8004ac6: 621d         	str	r5, [r3, #0x20]
 8004ac8: 2000         	movs	r0, #0x0
 8004aca: 9003         	str	r0, [sp, #0xc]
 8004acc: e009         	b	0x8004ae2 <<pq_slipstream::wire::Guard>::challenge+0x8a> @ imm = #0x12
 8004ace: 2880         	cmp	r0, #0x80
 8004ad0: d201         	bhs	0x8004ad6 <<pq_slipstream::wire::Guard>::challenge+0x7e> @ imm = #0x2
 8004ad2: 2104         	movs	r1, #0x4
 8004ad4: e004         	b	0x8004ae0 <<pq_slipstream::wire::Guard>::challenge+0x88> @ imm = #0x8
 8004ad6: 0a41         	lsrs	r1, r0, #0x9
 8004ad8: d001         	beq	0x8004ade <<pq_slipstream::wire::Guard>::challenge+0x86> @ imm = #0x2
 8004ada: 210c         	movs	r1, #0xc
 8004adc: e000         	b	0x8004ae0 <<pq_slipstream::wire::Guard>::challenge+0x88> @ imm = #0x0
 8004ade: 2108         	movs	r1, #0x8
 8004ae0: 9103         	str	r1, [sp, #0xc]
 8004ae2: 9205         	str	r2, [sp, #0x14]
 8004ae4: 1c40         	adds	r0, r0, #0x1
 8004ae6: 4924         	ldr	r1, [pc, #0x90]         @ 0x8004b78 <<pq_slipstream::wire::Guard>::challenge+0x120>
 8004ae8: 4288         	cmp	r0, r1
 8004aea: d300         	blo	0x8004aee <<pq_slipstream::wire::Guard>::challenge+0x96> @ imm = #0x0
 8004aec: 4608         	mov	r0, r1
 8004aee: 8498         	strh	r0, [r3, #0x24]
 8004af0: a80a         	add	r0, sp, #0x28
 8004af2: 9009         	str	r0, [sp, #0x24]
 8004af4: 3019         	adds	r0, #0x19
 8004af6: 2110         	movs	r1, #0x10
 8004af8: 9002         	str	r0, [sp, #0x8]
 8004afa: 9106         	str	r1, [sp, #0x18]
 8004afc: 9308         	str	r3, [sp, #0x20]
 8004afe: f7fb fbbd    	bl	0x800027c <__aeabi_memclr> @ imm = #-0x4886
 8004b02: 9809         	ldr	r0, [sp, #0x24]
 8004b04: 1d40         	adds	r0, r0, #0x5
 8004b06: 220f         	movs	r2, #0xf
 8004b08: 9907         	ldr	r1, [sp, #0x1c]
 8004b0a: f7fb fb30    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x49a0
 8004b0e: 9804         	ldr	r0, [sp, #0x10]
 8004b10: 9a09         	ldr	r2, [sp, #0x24]
 8004b12: 4611         	mov	r1, r2
 8004b14: 7110         	strb	r0, [r2, #0x4]
 8004b16: 2026         	movs	r0, #0x26
 8004b18: 9a08         	ldr	r2, [sp, #0x20]
 8004b1a: 5c10         	ldrb	r0, [r2, r0]
 8004b1c: 2800         	cmp	r0, #0x0
 8004b1e: 9a03         	ldr	r2, [sp, #0xc]
 8004b20: d100         	bne	0x8004b24 <<pq_slipstream::wire::Guard>::challenge+0xcc> @ imm = #0x0
 8004b22: 4602         	mov	r2, r0
 8004b24: 460b         	mov	r3, r1
 8004b26: 760a         	strb	r2, [r1, #0x18]
 8004b28: ba28         	rev	r0, r5
 8004b2a: 900f         	str	r0, [sp, #0x3c]
 8004b2c: 9805         	ldr	r0, [sp, #0x14]
 8004b2e: 0600         	lsls	r0, r0, #0x18
 8004b30: 4912         	ldr	r1, [pc, #0x48]         @ 0x8004b7c <<pq_slipstream::wire::Guard>::challenge+0x124>
 8004b32: 1840         	adds	r0, r0, r1
 8004b34: 900a         	str	r0, [sp, #0x28]
 8004b36: 2019         	movs	r0, #0x19
 8004b38: 9022         	str	r0, [sp, #0x88]
 8004b3a: 9321         	str	r3, [sp, #0x84]
 8004b3c: 9806         	ldr	r0, [sp, #0x18]
 8004b3e: 9020         	str	r0, [sp, #0x80]
 8004b40: 961f         	str	r6, [sp, #0x7c]
 8004b42: 2012         	movs	r0, #0x12
 8004b44: 901e         	str	r0, [sp, #0x78]
 8004b46: 480e         	ldr	r0, [pc, #0x38]         @ 0x8004b80 <<pq_slipstream::wire::Guard>::challenge+0x128>
 8004b48: 901d         	str	r0, [sp, #0x74]
 8004b4a: 2003         	movs	r0, #0x3
 8004b4c: 9000         	str	r0, [sp]
 8004b4e: ad15         	add	r5, sp, #0x54
 8004b50: 2220         	movs	r2, #0x20
 8004b52: ab1d         	add	r3, sp, #0x74
 8004b54: 4628         	mov	r0, r5
 8004b56: 9908         	ldr	r1, [sp, #0x20]
 8004b58: f001 ff5a    	bl	0x8006a10 <pq_slipstream::primitives::hash::hmac_parts> @ imm = #0x1eb4
 8004b5c: 9802         	ldr	r0, [sp, #0x8]
 8004b5e: 4629         	mov	r1, r5
 8004b60: 9a06         	ldr	r2, [sp, #0x18]
 8004b62: f7fb fb04    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x49f8
 8004b66: 1c60         	adds	r0, r4, #0x1
 8004b68: 2229         	movs	r2, #0x29
 8004b6a: 9909         	ldr	r1, [sp, #0x24]
 8004b6c: f7fb faff    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x4a02
 8004b70: 2000         	movs	r0, #0x0
 8004b72: 7020         	strb	r0, [r4]
 8004b74: e79d         	b	0x8004ab2 <<pq_slipstream::wire::Guard>::challenge+0x5a> @ imm = #-0xc6
 8004b76: 46c0         	mov	r8, r8
 8004b78: ff ff 00 00  	.word	0x0000ffff
 8004b7c: 02 01 01 00  	.word	0x00010102
 8004b80: 20 87 00 08  	.word	0x08008720

08004b84 <<pq_slipstream::traffic::Channel>::acknowledge>:
 8004b84: b5f0         	push	{r4, r5, r6, r7, lr}
 8004b86: af03         	add	r7, sp, #0xc
 8004b88: b087         	sub	sp, #0x1c
 8004b8a: 4616         	mov	r6, r2
 8004b8c: 460d         	mov	r5, r1
 8004b8e: 4604         	mov	r4, r0
 8004b90: 6d82         	ldr	r2, [r0, #0x58]
 8004b92: 4668         	mov	r0, sp
 8004b94: 4621         	mov	r1, r4
 8004b96: f001 fa6b    	bl	0x8006070 <pq_slipstream::traffic::receipt> @ imm = #0x14d6
 8004b9a: 2e15         	cmp	r6, #0x15
 8004b9c: d10e         	bne	0x8004bbc <<pq_slipstream::traffic::Channel>::acknowledge+0x38> @ imm = #0x1c
 8004b9e: 2100         	movs	r1, #0x0
 8004ba0: 4608         	mov	r0, r1
 8004ba2: 466a         	mov	r2, sp
 8004ba4: 5c52         	ldrb	r2, [r2, r1]
 8004ba6: 5c6b         	ldrb	r3, [r5, r1]
 8004ba8: 4053         	eors	r3, r2
 8004baa: 4318         	orrs	r0, r3
 8004bac: 1c49         	adds	r1, r1, #0x1
 8004bae: 2915         	cmp	r1, #0x15
 8004bb0: d1f7         	bne	0x8004ba2 <<pq_slipstream::traffic::Channel>::acknowledge+0x1e> @ imm = #-0x12
 8004bb2: a906         	add	r1, sp, #0x18
 8004bb4: 7008         	strb	r0, [r1]
 8004bb6: 7808         	ldrb	r0, [r1]
 8004bb8: 2800         	cmp	r0, #0x0
 8004bba: d002         	beq	0x8004bc2 <<pq_slipstream::traffic::Channel>::acknowledge+0x3e> @ imm = #0x4
 8004bbc: 2001         	movs	r0, #0x1
 8004bbe: b007         	add	sp, #0x1c
 8004bc0: bdf0         	pop	{r4, r5, r6, r7, pc}
 8004bc2: 2064         	movs	r0, #0x64
 8004bc4: 2100         	movs	r1, #0x0
 8004bc6: 5421         	strb	r1, [r4, r0]
 8004bc8: 20ff         	movs	r0, #0xff
 8004bca: e7f8         	b	0x8004bbe <<pq_slipstream::traffic::Channel>::acknowledge+0x3a> @ imm = #-0x10

08004bcc <<pq_slipstream::traffic::Channel>::new>:
 8004bcc: b5f0         	push	{r4, r5, r6, r7, lr}
 8004bce: af03         	add	r7, sp, #0xc
 8004bd0: b09d         	sub	sp, #0x74
 8004bd2: 9304         	str	r3, [sp, #0x10]
 8004bd4: 9202         	str	r2, [sp, #0x8]
 8004bd6: 460c         	mov	r4, r1
 8004bd8: 9003         	str	r0, [sp, #0xc]
 8004bda: 2501         	movs	r5, #0x1
 8004bdc: 9500         	str	r5, [sp]
 8004bde: a805         	add	r0, sp, #0x14
 8004be0: 2620         	movs	r6, #0x20
 8004be2: 4b1a         	ldr	r3, [pc, #0x68]         @ 0x8004c4c <<pq_slipstream::traffic::Channel>::new+0x80>
 8004be4: 4632         	mov	r2, r6
 8004be6: f001 ff13    	bl	0x8006a10 <pq_slipstream::primitives::hash::hmac_parts> @ imm = #0x1e26
 8004bea: 9500         	str	r5, [sp]
 8004bec: a80d         	add	r0, sp, #0x34
 8004bee: 4b18         	ldr	r3, [pc, #0x60]         @ 0x8004c50 <<pq_slipstream::traffic::Channel>::new+0x84>
 8004bf0: 4621         	mov	r1, r4
 8004bf2: 4632         	mov	r2, r6
 8004bf4: f001 ff0c    	bl	0x8006a10 <pq_slipstream::primitives::hash::hmac_parts> @ imm = #0x1e18
 8004bf8: a815         	add	r0, sp, #0x54
 8004bfa: 9902         	ldr	r1, [sp, #0x8]
 8004bfc: 2900         	cmp	r1, #0x0
 8004bfe: d106         	bne	0x8004c0e <<pq_slipstream::traffic::Channel>::new+0x42> @ imm = #0xc
 8004c00: a80d         	add	r0, sp, #0x34
 8004c02: a915         	add	r1, sp, #0x54
 8004c04: 4602         	mov	r2, r0
 8004c06: ca78         	ldm	r2!, {r3, r4, r5, r6}
 8004c08: c178         	stm	r1!, {r3, r4, r5, r6}
 8004c0a: ca78         	ldm	r2!, {r3, r4, r5, r6}
 8004c0c: c178         	stm	r1!, {r3, r4, r5, r6}
 8004c0e: a905         	add	r1, sp, #0x14
 8004c10: c93c         	ldm	r1!, {r2, r3, r4, r5}
 8004c12: c03c         	stm	r0!, {r2, r3, r4, r5}
 8004c14: c93c         	ldm	r1!, {r2, r3, r4, r5}
 8004c16: c03c         	stm	r0!, {r2, r3, r4, r5}
 8004c18: a815         	add	r0, sp, #0x54
 8004c1a: 9e03         	ldr	r6, [sp, #0xc]
 8004c1c: 4631         	mov	r1, r6
 8004c1e: c83c         	ldm	r0!, {r2, r3, r4, r5}
 8004c20: c13c         	stm	r1!, {r2, r3, r4, r5}
 8004c22: c83c         	ldm	r0!, {r2, r3, r4, r5}
 8004c24: c13c         	stm	r1!, {r2, r3, r4, r5}
 8004c26: 4630         	mov	r0, r6
 8004c28: 3020         	adds	r0, #0x20
 8004c2a: a90d         	add	r1, sp, #0x34
 8004c2c: c93c         	ldm	r1!, {r2, r3, r4, r5}
 8004c2e: c03c         	stm	r0!, {r2, r3, r4, r5}
 8004c30: c93c         	ldm	r1!, {r2, r3, r4, r5}
 8004c32: c03c         	stm	r0!, {r2, r3, r4, r5}
 8004c34: 2064         	movs	r0, #0x64
 8004c36: 2100         	movs	r1, #0x0
 8004c38: 5431         	strb	r1, [r6, r0]
 8004c3a: 4630         	mov	r0, r6
 8004c3c: 3040         	adds	r0, #0x40
 8004c3e: 2120         	movs	r1, #0x20
 8004c40: f7fb fb60    	bl	0x8000304 <__aeabi_memclr8> @ imm = #-0x4940
 8004c44: 9804         	ldr	r0, [sp, #0x10]
 8004c46: 6630         	str	r0, [r6, #0x60]
 8004c48: b01d         	add	sp, #0x74
 8004c4a: bdf0         	pop	{r4, r5, r6, r7, pc}
 8004c4c: e0 85 00 08  	.word	0x080085e0
 8004c50: e8 85 00 08  	.word	0x080085e8

08004c54 <<pq_slipstream::traffic::Channel>::open>:
 8004c54: b5f0         	push	{r4, r5, r6, r7, lr}
 8004c56: af03         	add	r7, sp, #0xc
 8004c58: b09b         	sub	sp, #0x6c
 8004c5a: 9012         	str	r0, [sp, #0x48]
 8004c5c: 2b1d         	cmp	r3, #0x1d
 8004c5e: d339         	blo	0x8004cd4 <<pq_slipstream::traffic::Channel>::open+0x80> @ imm = #0x72
 8004c60: 460d         	mov	r5, r1
 8004c62: 6e08         	ldr	r0, [r1, #0x60]
 8004c64: 4283         	cmp	r3, r0
 8004c66: d835         	bhi	0x8004cd4 <<pq_slipstream::traffic::Channel>::open+0x80> @ imm = #0x6a
 8004c68: 7810         	ldrb	r0, [r2]
 8004c6a: 280b         	cmp	r0, #0xb
 8004c6c: d132         	bne	0x8004cd4 <<pq_slipstream::traffic::Channel>::open+0x80> @ imm = #0x64
 8004c6e: 9208         	str	r2, [sp, #0x20]
 8004c70: 1c54         	adds	r4, r2, #0x1
 8004c72: 7920         	ldrb	r0, [r4, #0x4]
 8004c74: 900d         	str	r0, [sp, #0x34]
 8004c76: 7960         	ldrb	r0, [r4, #0x5]
 8004c78: 900a         	str	r0, [sp, #0x28]
 8004c7a: 79a0         	ldrb	r0, [r4, #0x6]
 8004c7c: 900c         	str	r0, [sp, #0x30]
 8004c7e: 79e0         	ldrb	r0, [r4, #0x7]
 8004c80: 900b         	str	r0, [sp, #0x2c]
 8004c82: 7a20         	ldrb	r0, [r4, #0x8]
 8004c84: 9011         	str	r0, [sp, #0x44]
 8004c86: 7a60         	ldrb	r0, [r4, #0x9]
 8004c88: 900e         	str	r0, [sp, #0x38]
 8004c8a: 7aa0         	ldrb	r0, [r4, #0xa]
 8004c8c: 9010         	str	r0, [sp, #0x40]
 8004c8e: 7ae0         	ldrb	r0, [r4, #0xb]
 8004c90: 900f         	str	r0, [sp, #0x3c]
 8004c92: 7820         	ldrb	r0, [r4]
 8004c94: 7861         	ldrb	r1, [r4, #0x1]
 8004c96: 0209         	lsls	r1, r1, #0x8
 8004c98: 1808         	adds	r0, r1, r0
 8004c9a: 78a1         	ldrb	r1, [r4, #0x2]
 8004c9c: 0409         	lsls	r1, r1, #0x10
 8004c9e: 78e2         	ldrb	r2, [r4, #0x3]
 8004ca0: 0612         	lsls	r2, r2, #0x18
 8004ca2: 1851         	adds	r1, r2, r1
 8004ca4: 1808         	adds	r0, r1, r0
 8004ca6: ba01         	rev	r1, r0
 8004ca8: 6de8         	ldr	r0, [r5, #0x5c]
 8004caa: 4281         	cmp	r1, r0
 8004cac: d118         	bne	0x8004ce0 <<pq_slipstream::traffic::Channel>::open+0x8c> @ imm = #0x30
 8004cae: 9103         	str	r1, [sp, #0xc]
 8004cb0: 9304         	str	r3, [sp, #0x10]
 8004cb2: 4628         	mov	r0, r5
 8004cb4: 3020         	adds	r0, #0x20
 8004cb6: a913         	add	r1, sp, #0x4c
 8004cb8: 9505         	str	r5, [sp, #0x14]
 8004cba: c86c         	ldm	r0!, {r2, r3, r5, r6}
 8004cbc: c16c         	stm	r1!, {r2, r3, r5, r6}
 8004cbe: c86c         	ldm	r0!, {r2, r3, r5, r6}
 8004cc0: c16c         	stm	r1!, {r2, r3, r5, r6}
 8004cc2: 9d05         	ldr	r5, [sp, #0x14]
 8004cc4: 6ca8         	ldr	r0, [r5, #0x48]
 8004cc6: 9009         	str	r0, [sp, #0x24]
 8004cc8: 6cee         	ldr	r6, [r5, #0x4c]
 8004cca: 6d28         	ldr	r0, [r5, #0x50]
 8004ccc: 9007         	str	r0, [sp, #0x1c]
 8004cce: 6d68         	ldr	r0, [r5, #0x54]
 8004cd0: 9006         	str	r0, [sp, #0x18]
 8004cd2: e018         	b	0x8004d06 <<pq_slipstream::traffic::Channel>::open+0xb2> @ imm = #0x30
 8004cd4: 2000         	movs	r0, #0x0
 8004cd6: 9912         	ldr	r1, [sp, #0x48]
 8004cd8: 6008         	str	r0, [r1]
 8004cda: 7108         	strb	r0, [r1, #0x4]
 8004cdc: b01b         	add	sp, #0x6c
 8004cde: bdf0         	pop	{r4, r5, r6, r7, pc}
 8004ce0: 1c40         	adds	r0, r0, #0x1
 8004ce2: d071         	beq	0x8004dc8 <<pq_slipstream::traffic::Channel>::open+0x174> @ imm = #0xe2
 8004ce4: 4288         	cmp	r0, r1
 8004ce6: d16f         	bne	0x8004dc8 <<pq_slipstream::traffic::Channel>::open+0x174> @ imm = #0xde
 8004ce8: 9103         	str	r1, [sp, #0xc]
 8004cea: 9304         	str	r3, [sp, #0x10]
 8004cec: 2001         	movs	r0, #0x1
 8004cee: 9000         	str	r0, [sp]
 8004cf0: 4629         	mov	r1, r5
 8004cf2: 3120         	adds	r1, #0x20
 8004cf4: a813         	add	r0, sp, #0x4c
 8004cf6: 2220         	movs	r2, #0x20
 8004cf8: 4b50         	ldr	r3, [pc, #0x140]        @ 0x8004e3c <<pq_slipstream::traffic::Channel>::open+0x1e8>
 8004cfa: f001 fe89    	bl	0x8006a10 <pq_slipstream::primitives::hash::hmac_parts> @ imm = #0x1d12
 8004cfe: 2600         	movs	r6, #0x0
 8004d00: 9606         	str	r6, [sp, #0x18]
 8004d02: 9609         	str	r6, [sp, #0x24]
 8004d04: 9607         	str	r6, [sp, #0x1c]
 8004d06: 980a         	ldr	r0, [sp, #0x28]
 8004d08: 0200         	lsls	r0, r0, #0x8
 8004d0a: 990d         	ldr	r1, [sp, #0x34]
 8004d0c: 1840         	adds	r0, r0, r1
 8004d0e: 990c         	ldr	r1, [sp, #0x30]
 8004d10: 0409         	lsls	r1, r1, #0x10
 8004d12: 9a0b         	ldr	r2, [sp, #0x2c]
 8004d14: 0612         	lsls	r2, r2, #0x18
 8004d16: 1851         	adds	r1, r2, r1
 8004d18: 1808         	adds	r0, r1, r0
 8004d1a: ba03         	rev	r3, r0
 8004d1c: 980e         	ldr	r0, [sp, #0x38]
 8004d1e: 0200         	lsls	r0, r0, #0x8
 8004d20: 9911         	ldr	r1, [sp, #0x44]
 8004d22: 1840         	adds	r0, r0, r1
 8004d24: 9910         	ldr	r1, [sp, #0x40]
 8004d26: 0409         	lsls	r1, r1, #0x10
 8004d28: 9a0f         	ldr	r2, [sp, #0x3c]
 8004d2a: 0612         	lsls	r2, r2, #0x18
 8004d2c: 1851         	adds	r1, r2, r1
 8004d2e: 1808         	adds	r0, r1, r0
 8004d30: ba01         	rev	r1, r0
 8004d32: 9a09         	ldr	r2, [sp, #0x24]
 8004d34: 1a50         	subs	r0, r2, r1
 8004d36: 4630         	mov	r0, r6
 8004d38: 4198         	sbcs	r0, r3
 8004d3a: 4630         	mov	r0, r6
 8004d3c: d238         	bhs	0x8004db0 <<pq_slipstream::traffic::Channel>::open+0x15c> @ imm = #0x70
 8004d3e: 1a8a         	subs	r2, r1, r2
 8004d40: 461e         	mov	r6, r3
 8004d42: 4186         	sbcs	r6, r0
 8004d44: 2040         	movs	r0, #0x40
 8004d46: 2a40         	cmp	r2, #0x40
 8004d48: 9211         	str	r2, [sp, #0x44]
 8004d4a: d300         	blo	0x8004d4e <<pq_slipstream::traffic::Channel>::open+0xfa> @ imm = #0x0
 8004d4c: 4602         	mov	r2, r0
 8004d4e: 910e         	str	r1, [sp, #0x38]
 8004d50: 930f         	str	r3, [sp, #0x3c]
 8004d52: 2e00         	cmp	r6, #0x0
 8004d54: d000         	beq	0x8004d58 <<pq_slipstream::traffic::Channel>::open+0x104> @ imm = #0x0
 8004d56: 4602         	mov	r2, r0
 8004d58: 9807         	ldr	r0, [sp, #0x1c]
 8004d5a: 9906         	ldr	r1, [sp, #0x18]
 8004d5c: f7fb fe6e    	bl	0x8000a3c <__aeabi_llsl> @ imm = #-0x4324
 8004d60: 9110         	str	r1, [sp, #0x40]
 8004d62: 2301         	movs	r3, #0x1
 8004d64: 2200         	movs	r2, #0x0
 8004d66: 9911         	ldr	r1, [sp, #0x44]
 8004d68: 3940         	subs	r1, #0x40
 8004d6a: 4196         	sbcs	r6, r2
 8004d6c: 4619         	mov	r1, r3
 8004d6e: d300         	blo	0x8004d72 <<pq_slipstream::traffic::Channel>::open+0x11e> @ imm = #0x0
 8004d70: 4611         	mov	r1, r2
 8004d72: 4318         	orrs	r0, r3
 8004d74: 2900         	cmp	r1, #0x0
 8004d76: 9a04         	ldr	r2, [sp, #0x10]
 8004d78: d100         	bne	0x8004d7c <<pq_slipstream::traffic::Channel>::open+0x128> @ imm = #0x0
 8004d7a: 9110         	str	r1, [sp, #0x40]
 8004d7c: d100         	bne	0x8004d80 <<pq_slipstream::traffic::Channel>::open+0x12c> @ imm = #0x0
 8004d7e: 4618         	mov	r0, r3
 8004d80: 900d         	str	r0, [sp, #0x34]
 8004d82: 3a1d         	subs	r2, #0x1d
 8004d84: 9b08         	ldr	r3, [sp, #0x20]
 8004d86: 4619         	mov	r1, r3
 8004d88: 310d         	adds	r1, #0xd
 8004d8a: 1888         	adds	r0, r1, r2
 8004d8c: 910c         	str	r1, [sp, #0x30]
 8004d8e: 9100         	str	r1, [sp]
 8004d90: 9201         	str	r2, [sp, #0x4]
 8004d92: 9002         	str	r0, [sp, #0x8]
 8004d94: a813         	add	r0, sp, #0x4c
 8004d96: 4616         	mov	r6, r2
 8004d98: 210d         	movs	r1, #0xd
 8004d9a: 9111         	str	r1, [sp, #0x44]
 8004d9c: 4621         	mov	r1, r4
 8004d9e: 461a         	mov	r2, r3
 8004da0: 9b11         	ldr	r3, [sp, #0x44]
 8004da2: f001 fe07    	bl	0x80069b4 <pq_slipstream::primitives::aead::aead_open> @ imm = #0x1c0e
 8004da6: 43c0         	mvns	r0, r0
 8004da8: 0600         	lsls	r0, r0, #0x18
 8004daa: d025         	beq	0x8004df8 <<pq_slipstream::traffic::Channel>::open+0x1a4> @ imm = #0x4a
 8004dac: 2101         	movs	r1, #0x1
 8004dae: e01e         	b	0x8004dee <<pq_slipstream::traffic::Channel>::open+0x19a> @ imm = #0x3c
 8004db0: 1a52         	subs	r2, r2, r1
 8004db2: 900f         	str	r0, [sp, #0x3c]
 8004db4: 4198         	sbcs	r0, r3
 8004db6: 2105         	movs	r1, #0x5
 8004db8: 9111         	str	r1, [sp, #0x44]
 8004dba: 2100         	movs	r1, #0x0
 8004dbc: 233f         	movs	r3, #0x3f
 8004dbe: 1a9b         	subs	r3, r3, r2
 8004dc0: 4181         	sbcs	r1, r0
 8004dc2: d206         	bhs	0x8004dd2 <<pq_slipstream::traffic::Channel>::open+0x17e> @ imm = #0xc
 8004dc4: 9911         	ldr	r1, [sp, #0x44]
 8004dc6: e012         	b	0x8004dee <<pq_slipstream::traffic::Channel>::open+0x19a> @ imm = #0x24
 8004dc8: 2000         	movs	r0, #0x0
 8004dca: 9912         	ldr	r1, [sp, #0x48]
 8004dcc: 6008         	str	r0, [r1]
 8004dce: 2006         	movs	r0, #0x6
 8004dd0: e783         	b	0x8004cda <<pq_slipstream::traffic::Channel>::open+0x86> @ imm = #-0xfa
 8004dd2: 2001         	movs	r0, #0x1
 8004dd4: 2100         	movs	r1, #0x0
 8004dd6: f7fb fe31    	bl	0x8000a3c <__aeabi_llsl> @ imm = #-0x439e
 8004dda: 460b         	mov	r3, r1
 8004ddc: 460a         	mov	r2, r1
 8004dde: 9906         	ldr	r1, [sp, #0x18]
 8004de0: 400a         	ands	r2, r1
 8004de2: 4601         	mov	r1, r0
 8004de4: 9e07         	ldr	r6, [sp, #0x1c]
 8004de6: 4031         	ands	r1, r6
 8004de8: 4311         	orrs	r1, r2
 8004dea: 9911         	ldr	r1, [sp, #0x44]
 8004dec: d01b         	beq	0x8004e26 <<pq_slipstream::traffic::Channel>::open+0x1d2> @ imm = #0x36
 8004dee: 2000         	movs	r0, #0x0
 8004df0: 9a12         	ldr	r2, [sp, #0x48]
 8004df2: 6010         	str	r0, [r2]
 8004df4: 7111         	strb	r1, [r2, #0x4]
 8004df6: e771         	b	0x8004cdc <<pq_slipstream::traffic::Channel>::open+0x88> @ imm = #-0x11e
 8004df8: 4628         	mov	r0, r5
 8004dfa: 3020         	adds	r0, #0x20
 8004dfc: a913         	add	r1, sp, #0x4c
 8004dfe: 9505         	str	r5, [sp, #0x14]
 8004e00: c93c         	ldm	r1!, {r2, r3, r4, r5}
 8004e02: c03c         	stm	r0!, {r2, r3, r4, r5}
 8004e04: c93c         	ldm	r1!, {r2, r3, r4, r5}
 8004e06: c03c         	stm	r0!, {r2, r3, r4, r5}
 8004e08: 980e         	ldr	r0, [sp, #0x38]
 8004e0a: 9905         	ldr	r1, [sp, #0x14]
 8004e0c: 6488         	str	r0, [r1, #0x48]
 8004e0e: 980f         	ldr	r0, [sp, #0x3c]
 8004e10: 64c8         	str	r0, [r1, #0x4c]
 8004e12: 980d         	ldr	r0, [sp, #0x34]
 8004e14: 6508         	str	r0, [r1, #0x50]
 8004e16: 9810         	ldr	r0, [sp, #0x40]
 8004e18: 6548         	str	r0, [r1, #0x54]
 8004e1a: 9803         	ldr	r0, [sp, #0xc]
 8004e1c: 65c8         	str	r0, [r1, #0x5c]
 8004e1e: 980c         	ldr	r0, [sp, #0x30]
 8004e20: 9912         	ldr	r1, [sp, #0x48]
 8004e22: c141         	stm	r1!, {r0, r6}
 8004e24: e75a         	b	0x8004cdc <<pq_slipstream::traffic::Channel>::open+0x88> @ imm = #-0x14c
 8004e26: 9907         	ldr	r1, [sp, #0x1c]
 8004e28: 4308         	orrs	r0, r1
 8004e2a: 900d         	str	r0, [sp, #0x34]
 8004e2c: 9806         	ldr	r0, [sp, #0x18]
 8004e2e: 4303         	orrs	r3, r0
 8004e30: 9310         	str	r3, [sp, #0x40]
 8004e32: 9809         	ldr	r0, [sp, #0x24]
 8004e34: 900e         	str	r0, [sp, #0x38]
 8004e36: 9a04         	ldr	r2, [sp, #0x10]
 8004e38: e7a3         	b	0x8004d82 <<pq_slipstream::traffic::Channel>::open+0x12e> @ imm = #-0xba
 8004e3a: 46c0         	mov	r8, r8
 8004e3c: cc 89 00 08  	.word	0x080089cc

08004e40 <<pq_slipstream::traffic::Channel>::seal>:
 8004e40: b5f0         	push	{r4, r5, r6, r7, lr}
 8004e42: af03         	add	r7, sp, #0xc
 8004e44: b099         	sub	sp, #0x64
 8004e46: 900c         	str	r0, [sp, #0x30]
 8004e48: 461e         	mov	r6, r3
 8004e4a: 361d         	adds	r6, #0x1d
 8004e4c: 68f8         	ldr	r0, [r7, #0xc]
 8004e4e: 42b0         	cmp	r0, r6
 8004e50: d35c         	blo	0x8004f0c <<pq_slipstream::traffic::Channel>::seal+0xcc> @ imm = #0xb8
 8004e52: 460c         	mov	r4, r1
 8004e54: 6e08         	ldr	r0, [r1, #0x60]
 8004e56: 4286         	cmp	r6, r0
 8004e58: d858         	bhi	0x8004f0c <<pq_slipstream::traffic::Channel>::seal+0xcc> @ imm = #0xb0
 8004e5a: 461d         	mov	r5, r3
 8004e5c: 9207         	str	r2, [sp, #0x1c]
 8004e5e: 6c21         	ldr	r1, [r4, #0x40]
 8004e60: 6c60         	ldr	r0, [r4, #0x44]
 8004e62: 2200         	movs	r2, #0x0
 8004e64: 1c4b         	adds	r3, r1, #0x1
 8004e66: 9308         	str	r3, [sp, #0x20]
 8004e68: 4603         	mov	r3, r0
 8004e6a: 4153         	adcs	r3, r2
 8004e6c: 9209         	str	r2, [sp, #0x24]
 8004e6e: 4152         	adcs	r2, r2
 8004e70: d151         	bne	0x8004f16 <<pq_slipstream::traffic::Channel>::seal+0xd6> @ imm = #0xa2
 8004e72: 900a         	str	r0, [sp, #0x28]
 8004e74: 68b8         	ldr	r0, [r7, #0x8]
 8004e76: 220b         	movs	r2, #0xb
 8004e78: 7002         	strb	r2, [r0]
 8004e7a: 4602         	mov	r2, r0
 8004e7c: 900b         	str	r0, [sp, #0x2c]
 8004e7e: ba09         	rev	r1, r1
 8004e80: 910f         	str	r1, [sp, #0x3c]
 8004e82: 980a         	ldr	r0, [sp, #0x28]
 8004e84: ba00         	rev	r0, r0
 8004e86: 900e         	str	r0, [sp, #0x38]
 8004e88: 6da0         	ldr	r0, [r4, #0x58]
 8004e8a: ba00         	rev	r0, r0
 8004e8c: 900d         	str	r0, [sp, #0x34]
 8004e8e: 1c50         	adds	r0, r2, #0x1
 8004e90: a90d         	add	r1, sp, #0x34
 8004e92: 910a         	str	r1, [sp, #0x28]
 8004e94: 220c         	movs	r2, #0xc
 8004e96: 9306         	str	r3, [sp, #0x18]
 8004e98: f7fb f969    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x4d2e
 8004e9c: 9605         	str	r6, [sp, #0x14]
 8004e9e: 4626         	mov	r6, r4
 8004ea0: 9c0b         	ldr	r4, [sp, #0x2c]
 8004ea2: 340d         	adds	r4, #0xd
 8004ea4: 4620         	mov	r0, r4
 8004ea6: 9907         	ldr	r1, [sp, #0x1c]
 8004ea8: 462a         	mov	r2, r5
 8004eaa: f7fb f960    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x4d40
 8004eae: 9604         	str	r6, [sp, #0x10]
 8004eb0: 4630         	mov	r0, r6
 8004eb2: 990a         	ldr	r1, [sp, #0x28]
 8004eb4: 4622         	mov	r2, r4
 8004eb6: 462b         	mov	r3, r5
 8004eb8: f001 fa7c    	bl	0x80063b4 <pq_slipstream::primitives::aead::xor_stream> @ imm = #0x14f8
 8004ebc: 200d         	movs	r0, #0xd
 8004ebe: a900         	add	r1, sp, #0x0
 8004ec0: c131         	stm	r1!, {r0, r4, r5}
 8004ec2: 9507         	str	r5, [sp, #0x1c]
 8004ec4: ad14         	add	r5, sp, #0x50
 8004ec6: 1c68         	adds	r0, r5, #0x1
 8004ec8: 4631         	mov	r1, r6
 8004eca: 9a0a         	ldr	r2, [sp, #0x28]
 8004ecc: 9b0b         	ldr	r3, [sp, #0x2c]
 8004ece: f001 fbf9    	bl	0x80066c4 <pq_slipstream::primitives::aead::tag> @ imm = #0x17f2
 8004ed2: 7868         	ldrb	r0, [r5, #0x1]
 8004ed4: 900b         	str	r0, [sp, #0x2c]
 8004ed6: 1ca9         	adds	r1, r5, #0x2
 8004ed8: ad10         	add	r5, sp, #0x40
 8004eda: 260f         	movs	r6, #0xf
 8004edc: 4628         	mov	r0, r5
 8004ede: 4632         	mov	r2, r6
 8004ee0: f7fb f945    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x4d76
 8004ee4: 9807         	ldr	r0, [sp, #0x1c]
 8004ee6: 990b         	ldr	r1, [sp, #0x2c]
 8004ee8: 5421         	strb	r1, [r4, r0]
 8004eea: 1820         	adds	r0, r4, r0
 8004eec: 1c40         	adds	r0, r0, #0x1
 8004eee: 4629         	mov	r1, r5
 8004ef0: 4632         	mov	r2, r6
 8004ef2: f7fb f93c    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x4d88
 8004ef6: 9808         	ldr	r0, [sp, #0x20]
 8004ef8: 9904         	ldr	r1, [sp, #0x10]
 8004efa: 6408         	str	r0, [r1, #0x40]
 8004efc: 9806         	ldr	r0, [sp, #0x18]
 8004efe: 6448         	str	r0, [r1, #0x44]
 8004f00: 990c         	ldr	r1, [sp, #0x30]
 8004f02: 9805         	ldr	r0, [sp, #0x14]
 8004f04: 6048         	str	r0, [r1, #0x4]
 8004f06: 9809         	ldr	r0, [sp, #0x24]
 8004f08: 7008         	strb	r0, [r1]
 8004f0a: e002         	b	0x8004f12 <<pq_slipstream::traffic::Channel>::seal+0xd2> @ imm = #0x4
 8004f0c: 4804         	ldr	r0, [pc, #0x10]         @ 0x8004f20 <<pq_slipstream::traffic::Channel>::seal+0xe0>
 8004f0e: 990c         	ldr	r1, [sp, #0x30]
 8004f10: 8008         	strh	r0, [r1]
 8004f12: b019         	add	sp, #0x64
 8004f14: bdf0         	pop	{r4, r5, r6, r7, pc}
 8004f16: 4801         	ldr	r0, [pc, #0x4]          @ 0x8004f1c <<pq_slipstream::traffic::Channel>::seal+0xdc>
 8004f18: e7f9         	b	0x8004f0e <<pq_slipstream::traffic::Channel>::seal+0xce> @ imm = #-0xe
 8004f1a: 46c0         	mov	r8, r8
 8004f1c: 01 06 00 00  	.word	0x00000601
 8004f20: 01 07 00 00  	.word	0x00000701

08004f24 <<pq_slipstream::traffic::Channel>::ratchet>:
 8004f24: b5f0         	push	{r4, r5, r6, r7, lr}
 8004f26: af03         	add	r7, sp, #0xc
 8004f28: b08d         	sub	sp, #0x34
 8004f2a: 4604         	mov	r4, r0
 8004f2c: 2064         	movs	r0, #0x64
 8004f2e: 5c21         	ldrb	r1, [r4, r0]
 8004f30: 2006         	movs	r0, #0x6
 8004f32: 2900         	cmp	r1, #0x0
 8004f34: d11e         	bne	0x8004f74 <<pq_slipstream::traffic::Channel>::ratchet+0x50> @ imm = #0x3c
 8004f36: 6da1         	ldr	r1, [r4, #0x58]
 8004f38: 1c49         	adds	r1, r1, #0x1
 8004f3a: d21b         	bhs	0x8004f74 <<pq_slipstream::traffic::Channel>::ratchet+0x50> @ imm = #0x36
 8004f3c: 4620         	mov	r0, r4
 8004f3e: 3064         	adds	r0, #0x64
 8004f40: 9004         	str	r0, [sp, #0x10]
 8004f42: 2001         	movs	r0, #0x1
 8004f44: 9003         	str	r0, [sp, #0xc]
 8004f46: 9000         	str	r0, [sp]
 8004f48: ad05         	add	r5, sp, #0x14
 8004f4a: 2220         	movs	r2, #0x20
 8004f4c: 4b0a         	ldr	r3, [pc, #0x28]         @ 0x8004f78 <<pq_slipstream::traffic::Channel>::ratchet+0x54>
 8004f4e: 4628         	mov	r0, r5
 8004f50: 9102         	str	r1, [sp, #0x8]
 8004f52: 4621         	mov	r1, r4
 8004f54: f001 fd5c    	bl	0x8006a10 <pq_slipstream::primitives::hash::hmac_parts> @ imm = #0x1ab8
 8004f58: 4620         	mov	r0, r4
 8004f5a: cd4e         	ldm	r5!, {r1, r2, r3, r6}
 8004f5c: c04e         	stm	r0!, {r1, r2, r3, r6}
 8004f5e: cd4e         	ldm	r5!, {r1, r2, r3, r6}
 8004f60: c04e         	stm	r0!, {r1, r2, r3, r6}
 8004f62: 2000         	movs	r0, #0x0
 8004f64: 6420         	str	r0, [r4, #0x40]
 8004f66: 6460         	str	r0, [r4, #0x44]
 8004f68: 9802         	ldr	r0, [sp, #0x8]
 8004f6a: 65a0         	str	r0, [r4, #0x58]
 8004f6c: 9804         	ldr	r0, [sp, #0x10]
 8004f6e: 9903         	ldr	r1, [sp, #0xc]
 8004f70: 7001         	strb	r1, [r0]
 8004f72: 20ff         	movs	r0, #0xff
 8004f74: b00d         	add	sp, #0x34
 8004f76: bdf0         	pop	{r4, r5, r6, r7, pc}
 8004f78: cc 89 00 08  	.word	0x080089cc

08004f7c <<pq_slipstream::traffic::Channel>::receipt>:
 8004f7c: b580         	push	{r7, lr}
 8004f7e: af00         	add	r7, sp, #0x0
 8004f80: 6dca         	ldr	r2, [r1, #0x5c]
 8004f82: 3120         	adds	r1, #0x20
 8004f84: f001 f874    	bl	0x8006070 <pq_slipstream::traffic::receipt> @ imm = #0x10e8
 8004f88: bd80         	pop	{r7, pc}
 8004f8a: d4d4         	bmi	0x8004f36 <<pq_slipstream::traffic::Channel>::ratchet+0x12> @ imm = #-0x58

08004f8c <<pq_slipstream::primitives::hash::Sha256>::update>:
 8004f8c: b5f0         	push	{r4, r5, r6, r7, lr}
 8004f8e: af03         	add	r7, sp, #0xc
 8004f90: b083         	sub	sp, #0xc
 8004f92: 460d         	mov	r5, r1
 8004f94: 4606         	mov	r6, r0
 8004f96: 6e00         	ldr	r0, [r0, #0x60]
 8004f98: 2300         	movs	r3, #0x0
 8004f9a: 1880         	adds	r0, r0, r2
 8004f9c: 6630         	str	r0, [r6, #0x60]
 8004f9e: 6e70         	ldr	r0, [r6, #0x64]
 8004fa0: 4158         	adcs	r0, r3
 8004fa2: 6670         	str	r0, [r6, #0x64]
 8004fa4: 6eb0         	ldr	r0, [r6, #0x68]
 8004fa6: 2800         	cmp	r0, #0x0
 8004fa8: d021         	beq	0x8004fee <<pq_slipstream::primitives::hash::Sha256>::update+0x62> @ imm = #0x42
 8004faa: 2140         	movs	r1, #0x40
 8004fac: 1a09         	subs	r1, r1, r0
 8004fae: 428a         	cmp	r2, r1
 8004fb0: 4614         	mov	r4, r2
 8004fb2: d300         	blo	0x8004fb6 <<pq_slipstream::primitives::hash::Sha256>::update+0x2a> @ imm = #0x0
 8004fb4: 460c         	mov	r4, r1
 8004fb6: 1821         	adds	r1, r4, r0
 8004fb8: d236         	bhs	0x8005028 <<pq_slipstream::primitives::hash::Sha256>::update+0x9c> @ imm = #0x6c
 8004fba: 2941         	cmp	r1, #0x41
 8004fbc: d234         	bhs	0x8005028 <<pq_slipstream::primitives::hash::Sha256>::update+0x9c> @ imm = #0x68
 8004fbe: 9300         	str	r3, [sp]
 8004fc0: 9201         	str	r2, [sp, #0x4]
 8004fc2: 1830         	adds	r0, r6, r0
 8004fc4: 4629         	mov	r1, r5
 8004fc6: 4622         	mov	r2, r4
 8004fc8: f7fb f8d1    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x4e5e
 8004fcc: 6eb0         	ldr	r0, [r6, #0x68]
 8004fce: 1900         	adds	r0, r0, r4
 8004fd0: 66b0         	str	r0, [r6, #0x68]
 8004fd2: 2840         	cmp	r0, #0x40
 8004fd4: d326         	blo	0x8005024 <<pq_slipstream::primitives::hash::Sha256>::update+0x98> @ imm = #0x4c
 8004fd6: 4630         	mov	r0, r6
 8004fd8: 3040         	adds	r0, #0x40
 8004fda: 4631         	mov	r1, r6
 8004fdc: f000 f82c    	bl	0x8005038 <<pq_slipstream::primitives::hash::Sha256>::compress> @ imm = #0x58
 8004fe0: 9602         	str	r6, [sp, #0x8]
 8004fe2: 9800         	ldr	r0, [sp]
 8004fe4: 66b0         	str	r0, [r6, #0x68]
 8004fe6: 9a01         	ldr	r2, [sp, #0x4]
 8004fe8: 1b12         	subs	r2, r2, r4
 8004fea: 192d         	adds	r5, r5, r4
 8004fec: e000         	b	0x8004ff0 <<pq_slipstream::primitives::hash::Sha256>::update+0x64> @ imm = #0x0
 8004fee: 9602         	str	r6, [sp, #0x8]
 8004ff0: 203f         	movs	r0, #0x3f
 8004ff2: 4010         	ands	r0, r2
 8004ff4: 9001         	str	r0, [sp, #0x4]
 8004ff6: 4e0f         	ldr	r6, [pc, #0x3c]         @ 0x8005034 <<pq_slipstream::primitives::hash::Sha256>::update+0xa8>
 8004ff8: 4016         	ands	r6, r2
 8004ffa: 19a8         	adds	r0, r5, r6
 8004ffc: 9000         	str	r0, [sp]
 8004ffe: 2e00         	cmp	r6, #0x0
 8005000: d008         	beq	0x8005014 <<pq_slipstream::primitives::hash::Sha256>::update+0x88> @ imm = #0x10
 8005002: 9c02         	ldr	r4, [sp, #0x8]
 8005004: 3440         	adds	r4, #0x40
 8005006: 4620         	mov	r0, r4
 8005008: 4629         	mov	r1, r5
 800500a: f000 f815    	bl	0x8005038 <<pq_slipstream::primitives::hash::Sha256>::compress> @ imm = #0x2a
 800500e: 3540         	adds	r5, #0x40
 8005010: 3e40         	subs	r6, #0x40
 8005012: d1f8         	bne	0x8005006 <<pq_slipstream::primitives::hash::Sha256>::update+0x7a> @ imm = #-0x10
 8005014: 9c02         	ldr	r4, [sp, #0x8]
 8005016: 4620         	mov	r0, r4
 8005018: 9900         	ldr	r1, [sp]
 800501a: 9d01         	ldr	r5, [sp, #0x4]
 800501c: 462a         	mov	r2, r5
 800501e: f7fb f8a6    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x4eb4
 8005022: 66a5         	str	r5, [r4, #0x68]
 8005024: b003         	add	sp, #0xc
 8005026: bdf0         	pop	{r4, r5, r6, r7, pc}
 8005028: 2240         	movs	r2, #0x40
 800502a: 4b01         	ldr	r3, [pc, #0x4]          @ 0x8005030 <<pq_slipstream::primitives::hash::Sha256>::update+0xa4>
 800502c: f002 ff3c    	bl	0x8007ea8 <core::slice::index::slice_index_fail> @ imm = #0x2e78
 8005030: f0 85 00 08  	.word	0x080085f0
 8005034: c0 ff ff 7f  	.word	0x7fffffc0

08005038 <<pq_slipstream::primitives::hash::Sha256>::compress>:
 8005038: b5f0         	push	{r4, r5, r6, r7, lr}
 800503a: af03         	add	r7, sp, #0xc
 800503c: b0db         	sub	sp, #0x16c
 800503e: 460d         	mov	r5, r1
 8005040: 9001         	str	r0, [sp, #0x4]
 8005042: 2001         	movs	r0, #0x1
 8005044: 0201         	lsls	r1, r0, #0x8
 8005046: a80d         	add	r0, sp, #0x34
 8005048: f7fb f93a    	bl	0x80002c0 <__aeabi_memclr4> @ imm = #-0x4d8c
 800504c: 2000         	movs	r0, #0x0
 800504e: 5c29         	ldrb	r1, [r5, r0]
 8005050: 182a         	adds	r2, r5, r0
 8005052: 7853         	ldrb	r3, [r2, #0x1]
 8005054: 021b         	lsls	r3, r3, #0x8
 8005056: 1859         	adds	r1, r3, r1
 8005058: 7893         	ldrb	r3, [r2, #0x2]
 800505a: 041b         	lsls	r3, r3, #0x10
 800505c: 78d2         	ldrb	r2, [r2, #0x3]
 800505e: 0612         	lsls	r2, r2, #0x18
 8005060: 18d2         	adds	r2, r2, r3
 8005062: 1851         	adds	r1, r2, r1
 8005064: ba09         	rev	r1, r1
 8005066: aa0d         	add	r2, sp, #0x34
 8005068: 5011         	str	r1, [r2, r0]
 800506a: 1d00         	adds	r0, r0, #0x4
 800506c: 2840         	cmp	r0, #0x40
 800506e: d1ee         	bne	0x800504e <<pq_slipstream::primitives::hash::Sha256>::compress+0x16> @ imm = #-0x24
 8005070: 2000         	movs	r0, #0x0
 8005072: a90d         	add	r1, sp, #0x34
 8005074: 580a         	ldr	r2, [r1, r0]
 8005076: 1809         	adds	r1, r1, r0
 8005078: 6a4b         	ldr	r3, [r1, #0x24]
 800507a: 189a         	adds	r2, r3, r2
 800507c: 6b8b         	ldr	r3, [r1, #0x38]
 800507e: 2413         	movs	r4, #0x13
 8005080: 461d         	mov	r5, r3
 8005082: 41e5         	rors	r5, r4
 8005084: 2411         	movs	r4, #0x11
 8005086: 0a9e         	lsrs	r6, r3, #0xa
 8005088: 41e3         	rors	r3, r4
 800508a: 406b         	eors	r3, r5
 800508c: 4073         	eors	r3, r6
 800508e: 18d2         	adds	r2, r2, r3
 8005090: 684b         	ldr	r3, [r1, #0x4]
 8005092: 2412         	movs	r4, #0x12
 8005094: 461d         	mov	r5, r3
 8005096: 41e5         	rors	r5, r4
 8005098: 2407         	movs	r4, #0x7
 800509a: 08de         	lsrs	r6, r3, #0x3
 800509c: 41e3         	rors	r3, r4
 800509e: 406b         	eors	r3, r5
 80050a0: 4073         	eors	r3, r6
 80050a2: 18d2         	adds	r2, r2, r3
 80050a4: 640a         	str	r2, [r1, #0x40]
 80050a6: 1d00         	adds	r0, r0, #0x4
 80050a8: 28c0         	cmp	r0, #0xc0
 80050aa: d1e2         	bne	0x8005072 <<pq_slipstream::primitives::hash::Sha256>::compress+0x3a> @ imm = #-0x3c
 80050ac: 9901         	ldr	r1, [sp, #0x4]
 80050ae: 6808         	ldr	r0, [r1]
 80050b0: 900a         	str	r0, [sp, #0x28]
 80050b2: 684e         	ldr	r6, [r1, #0x4]
 80050b4: 6888         	ldr	r0, [r1, #0x8]
 80050b6: 900b         	str	r0, [sp, #0x2c]
 80050b8: 68c8         	ldr	r0, [r1, #0xc]
 80050ba: 900c         	str	r0, [sp, #0x30]
 80050bc: 6908         	ldr	r0, [r1, #0x10]
 80050be: 9009         	str	r0, [sp, #0x24]
 80050c0: 694b         	ldr	r3, [r1, #0x14]
 80050c2: 698a         	ldr	r2, [r1, #0x18]
 80050c4: 69c8         	ldr	r0, [r1, #0x1c]
 80050c6: 9007         	str	r0, [sp, #0x1c]
 80050c8: 2140         	movs	r1, #0x40
 80050ca: 4d32         	ldr	r5, [pc, #0xc8]         @ 0x8005194 <<pq_slipstream::primitives::hash::Sha256>::compress+0x15c>
 80050cc: 9508         	str	r5, [sp, #0x20]
 80050ce: ad0d         	add	r5, sp, #0x34
 80050d0: 9505         	str	r5, [sp, #0x14]
 80050d2: 9106         	str	r1, [sp, #0x18]
 80050d4: 980c         	ldr	r0, [sp, #0x30]
 80050d6: 9004         	str	r0, [sp, #0x10]
 80050d8: 990b         	ldr	r1, [sp, #0x2c]
 80050da: 910c         	str	r1, [sp, #0x30]
 80050dc: 4630         	mov	r0, r6
 80050de: 960b         	str	r6, [sp, #0x2c]
 80050e0: 461c         	mov	r4, r3
 80050e2: 9302         	str	r3, [sp, #0x8]
 80050e4: 9203         	str	r2, [sp, #0xc]
 80050e6: 9b09         	ldr	r3, [sp, #0x24]
 80050e8: 9e0a         	ldr	r6, [sp, #0x28]
 80050ea: 4602         	mov	r2, r0
 80050ec: 400a         	ands	r2, r1
 80050ee: 4048         	eors	r0, r1
 80050f0: 4030         	ands	r0, r6
 80050f2: 4050         	eors	r0, r2
 80050f4: 220d         	movs	r2, #0xd
 80050f6: 4631         	mov	r1, r6
 80050f8: 41d1         	rors	r1, r2
 80050fa: 2202         	movs	r2, #0x2
 80050fc: 4635         	mov	r5, r6
 80050fe: 41d5         	rors	r5, r2
 8005100: 404d         	eors	r5, r1
 8005102: 2116         	movs	r1, #0x16
 8005104: 4632         	mov	r2, r6
 8005106: 41ca         	rors	r2, r1
 8005108: 406a         	eors	r2, r5
 800510a: 1810         	adds	r0, r2, r0
 800510c: 900a         	str	r0, [sp, #0x28]
 800510e: 210b         	movs	r1, #0xb
 8005110: 461a         	mov	r2, r3
 8005112: 41ca         	rors	r2, r1
 8005114: 2106         	movs	r1, #0x6
 8005116: 461d         	mov	r5, r3
 8005118: 41cd         	rors	r5, r1
 800511a: 4055         	eors	r5, r2
 800511c: 2119         	movs	r1, #0x19
 800511e: 461a         	mov	r2, r3
 8005120: 41ca         	rors	r2, r1
 8005122: 406a         	eors	r2, r5
 8005124: 4619         	mov	r1, r3
 8005126: 4021         	ands	r1, r4
 8005128: 9c03         	ldr	r4, [sp, #0xc]
 800512a: 4625         	mov	r5, r4
 800512c: 439d         	bics	r5, r3
 800512e: 9807         	ldr	r0, [sp, #0x1c]
 8005130: 182d         	adds	r5, r5, r0
 8005132: 1869         	adds	r1, r5, r1
 8005134: 9d05         	ldr	r5, [sp, #0x14]
 8005136: 1889         	adds	r1, r1, r2
 8005138: 9808         	ldr	r0, [sp, #0x20]
 800513a: c804         	ldm	r0!, {r2}
 800513c: 9008         	str	r0, [sp, #0x20]
 800513e: 1889         	adds	r1, r1, r2
 8005140: cd04         	ldm	r5!, {r2}
 8005142: 1889         	adds	r1, r1, r2
 8005144: 980a         	ldr	r0, [sp, #0x28]
 8005146: 1840         	adds	r0, r0, r1
 8005148: 900a         	str	r0, [sp, #0x28]
 800514a: 9804         	ldr	r0, [sp, #0x10]
 800514c: 1808         	adds	r0, r1, r0
 800514e: 9009         	str	r0, [sp, #0x24]
 8005150: 9906         	ldr	r1, [sp, #0x18]
 8005152: 1e49         	subs	r1, r1, #0x1
 8005154: 9407         	str	r4, [sp, #0x1c]
 8005156: 9a02         	ldr	r2, [sp, #0x8]
 8005158: d1ba         	bne	0x80050d0 <<pq_slipstream::primitives::hash::Sha256>::compress+0x98> @ imm = #-0x8c
 800515a: 4610         	mov	r0, r2
 800515c: 2200         	movs	r2, #0x0
 800515e: 925a         	str	r2, [sp, #0x168]
 8005160: 9259         	str	r2, [sp, #0x164]
 8005162: 9458         	str	r4, [sp, #0x160]
 8005164: 9057         	str	r0, [sp, #0x15c]
 8005166: 9356         	str	r3, [sp, #0x158]
 8005168: 9809         	ldr	r0, [sp, #0x24]
 800516a: 9055         	str	r0, [sp, #0x154]
 800516c: 980c         	ldr	r0, [sp, #0x30]
 800516e: 9054         	str	r0, [sp, #0x150]
 8005170: 980b         	ldr	r0, [sp, #0x2c]
 8005172: 9053         	str	r0, [sp, #0x14c]
 8005174: 9652         	str	r6, [sp, #0x148]
 8005176: 980a         	ldr	r0, [sp, #0x28]
 8005178: 9051         	str	r0, [sp, #0x144]
 800517a: a84d         	add	r0, sp, #0x134
 800517c: 3010         	adds	r0, #0x10
 800517e: 9c01         	ldr	r4, [sp, #0x4]
 8005180: 5881         	ldr	r1, [r0, r2]
 8005182: 58a3         	ldr	r3, [r4, r2]
 8005184: 1859         	adds	r1, r3, r1
 8005186: 50a1         	str	r1, [r4, r2]
 8005188: 1d12         	adds	r2, r2, #0x4
 800518a: 2a20         	cmp	r2, #0x20
 800518c: d1f8         	bne	0x8005180 <<pq_slipstream::primitives::hash::Sha256>::compress+0x148> @ imm = #-0x10
 800518e: b05b         	add	sp, #0x16c
 8005190: bdf0         	pop	{r4, r5, r6, r7, pc}
 8005192: 46c0         	mov	r8, r8
 8005194: 00 86 00 08  	.word	0x08008600

08005198 <<pq_slipstream::primitives::hash::Sha256>::finalize>:
 8005198: b5f0         	push	{r4, r5, r6, r7, lr}
 800519a: af03         	add	r7, sp, #0xc
 800519c: b097         	sub	sp, #0x5c
 800519e: 4602         	mov	r2, r0
 80051a0: 6e88         	ldr	r0, [r1, #0x68]
 80051a2: 283f         	cmp	r0, #0x3f
 80051a4: d850         	bhi	0x8005248 <<pq_slipstream::primitives::hash::Sha256>::finalize+0xb0> @ imm = #0xa0
 80051a6: 460d         	mov	r5, r1
 80051a8: 2180         	movs	r1, #0x80
 80051aa: 5429         	strb	r1, [r5, r0]
 80051ac: 6ea9         	ldr	r1, [r5, #0x68]
 80051ae: 1c48         	adds	r0, r1, #0x1
 80051b0: 2841         	cmp	r0, #0x41
 80051b2: d244         	bhs	0x800523e <<pq_slipstream::primitives::hash::Sha256>::finalize+0xa6> @ imm = #0x88
 80051b4: 9200         	str	r2, [sp]
 80051b6: 1828         	adds	r0, r5, r0
 80051b8: 223f         	movs	r2, #0x3f
 80051ba: 1a51         	subs	r1, r2, r1
 80051bc: f7fb f85e    	bl	0x800027c <__aeabi_memclr> @ imm = #-0x4f44
 80051c0: 6ea8         	ldr	r0, [r5, #0x68]
 80051c2: 2837         	cmp	r0, #0x37
 80051c4: d908         	bls	0x80051d8 <<pq_slipstream::primitives::hash::Sha256>::finalize+0x40> @ imm = #0x10
 80051c6: 4628         	mov	r0, r5
 80051c8: 3040         	adds	r0, #0x40
 80051ca: 4629         	mov	r1, r5
 80051cc: f7ff ff34    	bl	0x8005038 <<pq_slipstream::primitives::hash::Sha256>::compress> @ imm = #-0x198
 80051d0: 2138         	movs	r1, #0x38
 80051d2: 4628         	mov	r0, r5
 80051d4: f7fb f896    	bl	0x8000304 <__aeabi_memclr8> @ imm = #-0x4ed4
 80051d8: 6e28         	ldr	r0, [r5, #0x60]
 80051da: 6e69         	ldr	r1, [r5, #0x64]
 80051dc: 00c2         	lsls	r2, r0, #0x3
 80051de: ba12         	rev	r2, r2
 80051e0: 0f40         	lsrs	r0, r0, #0x1d
 80051e2: 00c9         	lsls	r1, r1, #0x3
 80051e4: 1808         	adds	r0, r1, r0
 80051e6: ba00         	rev	r0, r0
 80051e8: 63a8         	str	r0, [r5, #0x38]
 80051ea: 63ea         	str	r2, [r5, #0x3c]
 80051ec: 462e         	mov	r6, r5
 80051ee: 3640         	adds	r6, #0x40
 80051f0: 4630         	mov	r0, r6
 80051f2: 4629         	mov	r1, r5
 80051f4: f7ff ff20    	bl	0x8005038 <<pq_slipstream::primitives::hash::Sha256>::compress> @ imm = #-0x1c0
 80051f8: a801         	add	r0, sp, #0x4
 80051fa: 2120         	movs	r1, #0x20
 80051fc: f7fb f860    	bl	0x80002c0 <__aeabi_memclr4> @ imm = #-0x4f40
 8005200: a809         	add	r0, sp, #0x24
 8005202: 3010         	adds	r0, #0x10
 8005204: 4601         	mov	r1, r0
 8005206: ce3c         	ldm	r6!, {r2, r3, r4, r5}
 8005208: c13c         	stm	r1!, {r2, r3, r4, r5}
 800520a: ce3c         	ldm	r6!, {r2, r3, r4, r5}
 800520c: c13c         	stm	r1!, {r2, r3, r4, r5}
 800520e: 2100         	movs	r1, #0x0
 8005210: 9116         	str	r1, [sp, #0x58]
 8005212: 9115         	str	r1, [sp, #0x54]
 8005214: 5842         	ldr	r2, [r0, r1]
 8005216: ba12         	rev	r2, r2
 8005218: ab01         	add	r3, sp, #0x4
 800521a: 545a         	strb	r2, [r3, r1]
 800521c: 185b         	adds	r3, r3, r1
 800521e: 0e14         	lsrs	r4, r2, #0x18
 8005220: 70dc         	strb	r4, [r3, #0x3]
 8005222: 0c14         	lsrs	r4, r2, #0x10
 8005224: 709c         	strb	r4, [r3, #0x2]
 8005226: 0a12         	lsrs	r2, r2, #0x8
 8005228: 705a         	strb	r2, [r3, #0x1]
 800522a: 1d09         	adds	r1, r1, #0x4
 800522c: 2920         	cmp	r1, #0x20
 800522e: d1f1         	bne	0x8005214 <<pq_slipstream::primitives::hash::Sha256>::finalize+0x7c> @ imm = #-0x1e
 8005230: a901         	add	r1, sp, #0x4
 8005232: 2220         	movs	r2, #0x20
 8005234: 9800         	ldr	r0, [sp]
 8005236: f7fa ff9a    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x50cc
 800523a: b017         	add	sp, #0x5c
 800523c: bdf0         	pop	{r4, r5, r6, r7, pc}
 800523e: 2140         	movs	r1, #0x40
 8005240: 4b04         	ldr	r3, [pc, #0x10]         @ 0x8005254 <<pq_slipstream::primitives::hash::Sha256>::finalize+0xbc>
 8005242: 460a         	mov	r2, r1
 8005244: f002 fe30    	bl	0x8007ea8 <core::slice::index::slice_index_fail> @ imm = #0x2c60
 8005248: 2140         	movs	r1, #0x40
 800524a: 4a01         	ldr	r2, [pc, #0x4]          @ 0x8005250 <<pq_slipstream::primitives::hash::Sha256>::finalize+0xb8>
 800524c: f002 faa6    	bl	0x800779c <core::panicking::panic_bounds_check> @ imm = #0x254c
 8005250: 00 87 00 08  	.word	0x08008700
 8005254: 10 87 00 08  	.word	0x08008710

08005258 <pq_slipstream::wire::puzzle>:
 8005258: b5b0         	push	{r4, r5, r7, lr}
 800525a: af02         	add	r7, sp, #0x8
 800525c: b08e         	sub	sp, #0x38
 800525e: 4614         	mov	r4, r2
 8005260: 0612         	lsls	r2, r2, #0x18
 8005262: d037         	beq	0x80052d4 <pq_slipstream::wire::puzzle+0x7c> @ imm = #0x6e
 8005264: 68ba         	ldr	r2, [r7, #0x8]
 8005266: 920d         	str	r2, [sp, #0x34]
 8005268: aa0a         	add	r2, sp, #0x28
 800526a: c20b         	stm	r2!, {r0, r1, r3}
 800526c: 2009         	movs	r0, #0x9
 800526e: 9009         	str	r0, [sp, #0x24]
 8005270: 481a         	ldr	r0, [pc, #0x68]         @ 0x80052dc <pq_slipstream::wire::puzzle+0x84>
 8005272: 9008         	str	r0, [sp, #0x20]
 8005274: 466d         	mov	r5, sp
 8005276: a908         	add	r1, sp, #0x20
 8005278: 2203         	movs	r2, #0x3
 800527a: 4628         	mov	r0, r5
 800527c: f001 fca8    	bl	0x8006bd0 <pq_slipstream::primitives::hash::sha256_parts> @ imm = #0x1950
 8005280: 7828         	ldrb	r0, [r5]
 8005282: 7869         	ldrb	r1, [r5, #0x1]
 8005284: 0209         	lsls	r1, r1, #0x8
 8005286: 1808         	adds	r0, r1, r0
 8005288: ba00         	rev	r0, r0
 800528a: 0c00         	lsrs	r0, r0, #0x10
 800528c: d01c         	beq	0x80052c8 <pq_slipstream::wire::puzzle+0x70> @ imm = #0x38
 800528e: 0841         	lsrs	r1, r0, #0x1
 8005290: 4301         	orrs	r1, r0
 8005292: 0888         	lsrs	r0, r1, #0x2
 8005294: 4308         	orrs	r0, r1
 8005296: 0901         	lsrs	r1, r0, #0x4
 8005298: 4301         	orrs	r1, r0
 800529a: b288         	uxth	r0, r1
 800529c: 0a00         	lsrs	r0, r0, #0x8
 800529e: 4308         	orrs	r0, r1
 80052a0: 43c0         	mvns	r0, r0
 80052a2: 0841         	lsrs	r1, r0, #0x1
 80052a4: 4a0e         	ldr	r2, [pc, #0x38]         @ 0x80052e0 <pq_slipstream::wire::puzzle+0x88>
 80052a6: 400a         	ands	r2, r1
 80052a8: 1a80         	subs	r0, r0, r2
 80052aa: 490e         	ldr	r1, [pc, #0x38]         @ 0x80052e4 <pq_slipstream::wire::puzzle+0x8c>
 80052ac: 0882         	lsrs	r2, r0, #0x2
 80052ae: 4008         	ands	r0, r1
 80052b0: 400a         	ands	r2, r1
 80052b2: 1880         	adds	r0, r0, r2
 80052b4: 0901         	lsrs	r1, r0, #0x4
 80052b6: 1840         	adds	r0, r0, r1
 80052b8: 210f         	movs	r1, #0xf
 80052ba: 4602         	mov	r2, r0
 80052bc: 400a         	ands	r2, r1
 80052be: 0209         	lsls	r1, r1, #0x8
 80052c0: 4001         	ands	r1, r0
 80052c2: 0a08         	lsrs	r0, r1, #0x8
 80052c4: 1810         	adds	r0, r2, r0
 80052c6: e000         	b	0x80052ca <pq_slipstream::wire::puzzle+0x72> @ imm = #0x0
 80052c8: 2010         	movs	r0, #0x10
 80052ca: b2e1         	uxtb	r1, r4
 80052cc: 4288         	cmp	r0, r1
 80052ce: d201         	bhs	0x80052d4 <pq_slipstream::wire::puzzle+0x7c> @ imm = #0x2
 80052d0: 2000         	movs	r0, #0x0
 80052d2: e000         	b	0x80052d6 <pq_slipstream::wire::puzzle+0x7e> @ imm = #0x0
 80052d4: 2001         	movs	r0, #0x1
 80052d6: b00e         	add	sp, #0x38
 80052d8: bdb0         	pop	{r4, r5, r7, pc}
 80052da: 46c0         	mov	r8, r8
 80052dc: 32 87 00 08  	.word	0x08008732
 80052e0: 55 55 00 00  	.word	0x00005555
 80052e4: 33 33 00 00  	.word	0x00003333

080052e8 <pq_slipstream::mlkem::accum_pair>:
 80052e8: b5f0         	push	{r4, r5, r6, r7, lr}
 80052ea: af03         	add	r7, sp, #0xc
 80052ec: b087         	sub	sp, #0x1c
 80052ee: 0054         	lsls	r4, r2, #0x1
 80052f0: 2cff         	cmp	r4, #0xff
 80052f2: d87b         	bhi	0x80053ec <pq_slipstream::mlkem::accum_pair+0x104> @ imm = #0xf6
 80052f4: 9304         	str	r3, [sp, #0x10]
 80052f6: 9005         	str	r0, [sp, #0x14]
 80052f8: 2a80         	cmp	r2, #0x80
 80052fa: d27d         	bhs	0x80053f8 <pq_slipstream::mlkem::accum_pair+0x110> @ imm = #0xfa
 80052fc: 68b8         	ldr	r0, [r7, #0x8]
 80052fe: 9402         	str	r4, [sp, #0x8]
 8005300: 0062         	lsls	r2, r4, #0x1
 8005302: 9206         	str	r2, [sp, #0x18]
 8005304: 5a8a         	ldrh	r2, [r1, r2]
 8005306: b283         	uxth	r3, r0
 8005308: 9301         	str	r3, [sp, #0x4]
 800530a: 9203         	str	r2, [sp, #0xc]
 800530c: 4353         	muls	r3, r2, r3
 800530e: 0a1a         	lsrs	r2, r3, #0x8
 8005310: 4e3e         	ldr	r6, [pc, #0xf8]         @ 0x800540c <pq_slipstream::mlkem::accum_pair+0x124>
 8005312: 4372         	muls	r2, r6, r2
 8005314: 0c94         	lsrs	r4, r2, #0x12
 8005316: 4a3e         	ldr	r2, [pc, #0xf8]         @ 0x8005410 <pq_slipstream::mlkem::accum_pair+0x128>
 8005318: 4354         	muls	r4, r2, r4
 800531a: 18e5         	adds	r5, r4, r3
 800531c: 483d         	ldr	r0, [pc, #0xf4]         @ 0x8005414 <pq_slipstream::mlkem::accum_pair+0x12c>
 800531e: 182b         	adds	r3, r5, r0
 8005320: b21c         	sxth	r4, r3
 8005322: 2c00         	cmp	r4, #0x0
 8005324: d400         	bmi	0x8005328 <pq_slipstream::mlkem::accum_pair+0x40> @ imm = #0x0
 8005326: 461d         	mov	r5, r3
 8005328: 2402         	movs	r4, #0x2
 800532a: 9806         	ldr	r0, [sp, #0x18]
 800532c: 4304         	orrs	r4, r0
 800532e: 5b08         	ldrh	r0, [r1, r4]
 8005330: 9904         	ldr	r1, [sp, #0x10]
 8005332: b289         	uxth	r1, r1
 8005334: 9104         	str	r1, [sp, #0x10]
 8005336: 9000         	str	r0, [sp]
 8005338: 4341         	muls	r1, r0, r1
 800533a: 0a0b         	lsrs	r3, r1, #0x8
 800533c: 4373         	muls	r3, r6, r3
 800533e: 0c9b         	lsrs	r3, r3, #0x12
 8005340: 4353         	muls	r3, r2, r3
 8005342: 185b         	adds	r3, r3, r1
 8005344: 4833         	ldr	r0, [pc, #0xcc]         @ 0x8005414 <pq_slipstream::mlkem::accum_pair+0x12c>
 8005346: 1819         	adds	r1, r3, r0
 8005348: b208         	sxth	r0, r1
 800534a: 2800         	cmp	r0, #0x0
 800534c: d400         	bmi	0x8005350 <pq_slipstream::mlkem::accum_pair+0x68> @ imm = #0x0
 800534e: 460b         	mov	r3, r1
 8005350: 18ed         	adds	r5, r5, r3
 8005352: 4830         	ldr	r0, [pc, #0xc0]         @ 0x8005414 <pq_slipstream::mlkem::accum_pair+0x12c>
 8005354: 1829         	adds	r1, r5, r0
 8005356: b208         	sxth	r0, r1
 8005358: 2800         	cmp	r0, #0x0
 800535a: d400         	bmi	0x800535e <pq_slipstream::mlkem::accum_pair+0x76> @ imm = #0x0
 800535c: 460d         	mov	r5, r1
 800535e: 9805         	ldr	r0, [sp, #0x14]
 8005360: 5b00         	ldrh	r0, [r0, r4]
 8005362: 182b         	adds	r3, r5, r0
 8005364: 4d2b         	ldr	r5, [pc, #0xac]         @ 0x8005414 <pq_slipstream::mlkem::accum_pair+0x12c>
 8005366: 1959         	adds	r1, r3, r5
 8005368: b208         	sxth	r0, r1
 800536a: 2800         	cmp	r0, #0x0
 800536c: d400         	bmi	0x8005370 <pq_slipstream::mlkem::accum_pair+0x88> @ imm = #0x0
 800536e: 460b         	mov	r3, r1
 8005370: 9805         	ldr	r0, [sp, #0x14]
 8005372: 5303         	strh	r3, [r0, r4]
 8005374: 4604         	mov	r4, r0
 8005376: 9901         	ldr	r1, [sp, #0x4]
 8005378: 9800         	ldr	r0, [sp]
 800537a: 4341         	muls	r1, r0, r1
 800537c: 0a08         	lsrs	r0, r1, #0x8
 800537e: 4370         	muls	r0, r6, r0
 8005380: 0c80         	lsrs	r0, r0, #0x12
 8005382: 4350         	muls	r0, r2, r0
 8005384: 1840         	adds	r0, r0, r1
 8005386: 1941         	adds	r1, r0, r5
 8005388: b20b         	sxth	r3, r1
 800538a: 2b00         	cmp	r3, #0x0
 800538c: d400         	bmi	0x8005390 <pq_slipstream::mlkem::accum_pair+0xa8> @ imm = #0x0
 800538e: 4608         	mov	r0, r1
 8005390: b280         	uxth	r0, r0
 8005392: 4921         	ldr	r1, [pc, #0x84]         @ 0x8005418 <pq_slipstream::mlkem::accum_pair+0x130>
 8005394: 9b02         	ldr	r3, [sp, #0x8]
 8005396: 5ac9         	ldrh	r1, [r1, r3]
 8005398: 4341         	muls	r1, r0, r1
 800539a: 0a08         	lsrs	r0, r1, #0x8
 800539c: 4370         	muls	r0, r6, r0
 800539e: 0c80         	lsrs	r0, r0, #0x12
 80053a0: 4350         	muls	r0, r2, r0
 80053a2: 1840         	adds	r0, r0, r1
 80053a4: 1941         	adds	r1, r0, r5
 80053a6: b20b         	sxth	r3, r1
 80053a8: 2b00         	cmp	r3, #0x0
 80053aa: d400         	bmi	0x80053ae <pq_slipstream::mlkem::accum_pair+0xc6> @ imm = #0x0
 80053ac: 4608         	mov	r0, r1
 80053ae: 9903         	ldr	r1, [sp, #0xc]
 80053b0: 9b04         	ldr	r3, [sp, #0x10]
 80053b2: 434b         	muls	r3, r1, r3
 80053b4: 0a19         	lsrs	r1, r3, #0x8
 80053b6: 434e         	muls	r6, r1, r6
 80053b8: 0cb1         	lsrs	r1, r6, #0x12
 80053ba: 434a         	muls	r2, r1, r2
 80053bc: 18d1         	adds	r1, r2, r3
 80053be: 194a         	adds	r2, r1, r5
 80053c0: b213         	sxth	r3, r2
 80053c2: 2b00         	cmp	r3, #0x0
 80053c4: d400         	bmi	0x80053c8 <pq_slipstream::mlkem::accum_pair+0xe0> @ imm = #0x0
 80053c6: 4611         	mov	r1, r2
 80053c8: 1840         	adds	r0, r0, r1
 80053ca: 1941         	adds	r1, r0, r5
 80053cc: b20a         	sxth	r2, r1
 80053ce: 2a00         	cmp	r2, #0x0
 80053d0: d400         	bmi	0x80053d4 <pq_slipstream::mlkem::accum_pair+0xec> @ imm = #0x0
 80053d2: 4608         	mov	r0, r1
 80053d4: 9906         	ldr	r1, [sp, #0x18]
 80053d6: 5a61         	ldrh	r1, [r4, r1]
 80053d8: 1840         	adds	r0, r0, r1
 80053da: 1941         	adds	r1, r0, r5
 80053dc: b20a         	sxth	r2, r1
 80053de: 2a00         	cmp	r2, #0x0
 80053e0: d400         	bmi	0x80053e4 <pq_slipstream::mlkem::accum_pair+0xfc> @ imm = #0x0
 80053e2: 4608         	mov	r0, r1
 80053e4: 9906         	ldr	r1, [sp, #0x18]
 80053e6: 5260         	strh	r0, [r4, r1]
 80053e8: b007         	add	sp, #0x1c
 80053ea: bdf0         	pop	{r4, r5, r6, r7, pc}
 80053ec: 2001         	movs	r0, #0x1
 80053ee: 0201         	lsls	r1, r0, #0x8
 80053f0: 4a04         	ldr	r2, [pc, #0x10]         @ 0x8005404 <pq_slipstream::mlkem::accum_pair+0x11c>
 80053f2: 4620         	mov	r0, r4
 80053f4: f002 f9d2    	bl	0x800779c <core::panicking::panic_bounds_check> @ imm = #0x23a4
 80053f8: 2180         	movs	r1, #0x80
 80053fa: 4b03         	ldr	r3, [pc, #0xc]          @ 0x8005408 <pq_slipstream::mlkem::accum_pair+0x120>
 80053fc: 4610         	mov	r0, r2
 80053fe: 461a         	mov	r2, r3
 8005400: f002 f9cc    	bl	0x800779c <core::panicking::panic_bounds_check> @ imm = #0x2398
 8005404: 3c 87 00 08  	.word	0x0800873c
 8005408: 4c 88 00 08  	.word	0x0800884c
 800540c: be 4e 00 00  	.word	0x00004ebe
 8005410: ff f2 00 00  	.word	0x0000f2ff
 8005414: ff f2 ff ff  	.word	0xfffff2ff
 8005418: 4c 87 00 08  	.word	0x0800874c

0800541c <pq_slipstream::mlkem::inverse_ntt>:
 800541c: b5f0         	push	{r4, r5, r6, r7, lr}
 800541e: af03         	add	r7, sp, #0xc
 8005420: b089         	sub	sp, #0x24
 8005422: 2102         	movs	r1, #0x2
 8005424: 9107         	str	r1, [sp, #0x1c]
 8005426: 237f         	movs	r3, #0x7f
 8005428: 9001         	str	r0, [sp, #0x4]
 800542a: 9c07         	ldr	r4, [sp, #0x1c]
 800542c: 2101         	movs	r1, #0x1
 800542e: 9100         	str	r1, [sp]
 8005430: 0209         	lsls	r1, r1, #0x8
 8005432: 0062         	lsls	r2, r4, #0x1
 8005434: 4255         	rsbs	r5, r2, #0
 8005436: 400d         	ands	r5, r1
 8005438: 9207         	str	r2, [sp, #0x1c]
 800543a: 4295         	cmp	r5, r2
 800543c: d342         	blo	0x80054c4 <pq_slipstream::mlkem::inverse_ntt+0xa8> @ imm = #0x84
 800543e: 00a1         	lsls	r1, r4, #0x2
 8005440: 9102         	str	r1, [sp, #0x8]
 8005442: 9008         	str	r0, [sp, #0x20]
 8005444: 9403         	str	r4, [sp, #0xc]
 8005446: 2b7f         	cmp	r3, #0x7f
 8005448: d855         	bhi	0x80054f6 <pq_slipstream::mlkem::inverse_ntt+0xda> @ imm = #0xaa
 800544a: 9807         	ldr	r0, [sp, #0x1c]
 800544c: 1a2d         	subs	r5, r5, r0
 800544e: 9504         	str	r5, [sp, #0x10]
 8005450: 9908         	ldr	r1, [sp, #0x20]
 8005452: 180d         	adds	r5, r1, r0
 8005454: 9305         	str	r3, [sp, #0x14]
 8005456: 0059         	lsls	r1, r3, #0x1
 8005458: 482c         	ldr	r0, [pc, #0xb0]         @ 0x800550c <pq_slipstream::mlkem::inverse_ntt+0xf0>
 800545a: 5a40         	ldrh	r0, [r0, r1]
 800545c: 9006         	str	r0, [sp, #0x18]
 800545e: 2600         	movs	r6, #0x0
 8005460: 9808         	ldr	r0, [sp, #0x20]
 8005462: 5b82         	ldrh	r2, [r0, r6]
 8005464: 5bac         	ldrh	r4, [r5, r6]
 8005466: 18a1         	adds	r1, r4, r2
 8005468: 4825         	ldr	r0, [pc, #0x94]         @ 0x8005500 <pq_slipstream::mlkem::inverse_ntt+0xe4>
 800546a: 180b         	adds	r3, r1, r0
 800546c: b218         	sxth	r0, r3
 800546e: 2800         	cmp	r0, #0x0
 8005470: d400         	bmi	0x8005474 <pq_slipstream::mlkem::inverse_ntt+0x58> @ imm = #0x0
 8005472: 4619         	mov	r1, r3
 8005474: 9808         	ldr	r0, [sp, #0x20]
 8005476: 5381         	strh	r1, [r0, r6]
 8005478: 1aa2         	subs	r2, r4, r2
 800547a: b210         	sxth	r0, r2
 800547c: 2800         	cmp	r0, #0x0
 800547e: d501         	bpl	0x8005484 <pq_slipstream::mlkem::inverse_ntt+0x68> @ imm = #0x2
 8005480: 4823         	ldr	r0, [pc, #0x8c]         @ 0x8005510 <pq_slipstream::mlkem::inverse_ntt+0xf4>
 8005482: 1812         	adds	r2, r2, r0
 8005484: b290         	uxth	r0, r2
 8005486: 9906         	ldr	r1, [sp, #0x18]
 8005488: 4348         	muls	r0, r1, r0
 800548a: 0a01         	lsrs	r1, r0, #0x8
 800548c: 4a1d         	ldr	r2, [pc, #0x74]         @ 0x8005504 <pq_slipstream::mlkem::inverse_ntt+0xe8>
 800548e: 4351         	muls	r1, r2, r1
 8005490: 0c89         	lsrs	r1, r1, #0x12
 8005492: 4a1b         	ldr	r2, [pc, #0x6c]         @ 0x8005500 <pq_slipstream::mlkem::inverse_ntt+0xe4>
 8005494: 4351         	muls	r1, r2, r1
 8005496: 1809         	adds	r1, r1, r0
 8005498: 188a         	adds	r2, r1, r2
 800549a: b210         	sxth	r0, r2
 800549c: 2800         	cmp	r0, #0x0
 800549e: d400         	bmi	0x80054a2 <pq_slipstream::mlkem::inverse_ntt+0x86> @ imm = #0x0
 80054a0: 4611         	mov	r1, r2
 80054a2: 53a9         	strh	r1, [r5, r6]
 80054a4: 1cb6         	adds	r6, r6, #0x2
 80054a6: 9807         	ldr	r0, [sp, #0x1c]
 80054a8: 42b0         	cmp	r0, r6
 80054aa: d1d9         	bne	0x8005460 <pq_slipstream::mlkem::inverse_ntt+0x44> @ imm = #-0x4e
 80054ac: 9802         	ldr	r0, [sp, #0x8]
 80054ae: 9908         	ldr	r1, [sp, #0x20]
 80054b0: 1809         	adds	r1, r1, r0
 80054b2: 9108         	str	r1, [sp, #0x20]
 80054b4: 9b05         	ldr	r3, [sp, #0x14]
 80054b6: 1e5b         	subs	r3, r3, #0x1
 80054b8: 9807         	ldr	r0, [sp, #0x1c]
 80054ba: 9d04         	ldr	r5, [sp, #0x10]
 80054bc: 42a8         	cmp	r0, r5
 80054be: 9801         	ldr	r0, [sp, #0x4]
 80054c0: 9c03         	ldr	r4, [sp, #0xc]
 80054c2: d9c0         	bls	0x8005446 <pq_slipstream::mlkem::inverse_ntt+0x2a> @ imm = #-0x80
 80054c4: 2c41         	cmp	r4, #0x41
 80054c6: d3b0         	blo	0x800542a <pq_slipstream::mlkem::inverse_ntt+0xe> @ imm = #-0xa0
 80054c8: 9900         	ldr	r1, [sp]
 80054ca: 024d         	lsls	r5, r1, #0x9
 80054cc: 4b11         	ldr	r3, [pc, #0x44]         @ 0x8005514 <pq_slipstream::mlkem::inverse_ntt+0xf8>
 80054ce: 8801         	ldrh	r1, [r0]
 80054d0: 4359         	muls	r1, r3, r1
 80054d2: 0a0a         	lsrs	r2, r1, #0x8
 80054d4: 4c0b         	ldr	r4, [pc, #0x2c]         @ 0x8005504 <pq_slipstream::mlkem::inverse_ntt+0xe8>
 80054d6: 4362         	muls	r2, r4, r2
 80054d8: 0c92         	lsrs	r2, r2, #0x12
 80054da: 4c09         	ldr	r4, [pc, #0x24]         @ 0x8005500 <pq_slipstream::mlkem::inverse_ntt+0xe4>
 80054dc: 4362         	muls	r2, r4, r2
 80054de: 1852         	adds	r2, r2, r1
 80054e0: 1911         	adds	r1, r2, r4
 80054e2: b20c         	sxth	r4, r1
 80054e4: 2c00         	cmp	r4, #0x0
 80054e6: d400         	bmi	0x80054ea <pq_slipstream::mlkem::inverse_ntt+0xce> @ imm = #0x0
 80054e8: 460a         	mov	r2, r1
 80054ea: 8002         	strh	r2, [r0]
 80054ec: 1c80         	adds	r0, r0, #0x2
 80054ee: 1ead         	subs	r5, r5, #0x2
 80054f0: d1ed         	bne	0x80054ce <pq_slipstream::mlkem::inverse_ntt+0xb2> @ imm = #-0x26
 80054f2: b009         	add	sp, #0x24
 80054f4: bdf0         	pop	{r4, r5, r6, r7, pc}
 80054f6: 2180         	movs	r1, #0x80
 80054f8: 4a03         	ldr	r2, [pc, #0xc]          @ 0x8005508 <pq_slipstream::mlkem::inverse_ntt+0xec>
 80054fa: 4618         	mov	r0, r3
 80054fc: f002 f94e    	bl	0x800779c <core::panicking::panic_bounds_check> @ imm = #0x229c
 8005500: ff f2 00 00  	.word	0x0000f2ff
 8005504: be 4e 00 00  	.word	0x00004ebe
 8005508: 5c 89 00 08  	.word	0x0800895c
 800550c: 5c 88 00 08  	.word	0x0800885c
 8005510: 01 0d 00 00  	.word	0x00000d01
 8005514: e7 0c 00 00  	.word	0x00000ce7

08005518 <pq_slipstream::mlkem::accum_matrix>:
 8005518: b5f0         	push	{r4, r5, r6, r7, lr}
 800551a: af03         	add	r7, sp, #0xc
 800551c: b0c3         	sub	sp, #0x10c
 800551e: 9309         	str	r3, [sp, #0x24]
 8005520: 4615         	mov	r5, r2
 8005522: 9106         	str	r1, [sp, #0x18]
 8005524: 9005         	str	r0, [sp, #0x14]
 8005526: ae0a         	add	r6, sp, #0x28
 8005528: 21c8         	movs	r1, #0xc8
 800552a: 4630         	mov	r0, r6
 800552c: f7fa feea    	bl	0x8000304 <__aeabi_memclr8> @ imm = #-0x522c
 8005530: 4630         	mov	r0, r6
 8005532: 30c8         	adds	r0, #0xc8
 8005534: 2400         	movs	r4, #0x0
 8005536: 6044         	str	r4, [r0, #0x4]
 8005538: 20a8         	movs	r0, #0xa8
 800553a: 903c         	str	r0, [sp, #0xf0]
 800553c: a842         	add	r0, sp, #0x108
 800553e: 68f9         	ldr	r1, [r7, #0xc]
 8005540: 7041         	strb	r1, [r0, #0x1]
 8005542: 68b9         	ldr	r1, [r7, #0x8]
 8005544: 7001         	strb	r1, [r0]
 8005546: 2302         	movs	r3, #0x2
 8005548: 9341         	str	r3, [sp, #0x104]
 800554a: 9040         	str	r0, [sp, #0x100]
 800554c: 9809         	ldr	r0, [sp, #0x24]
 800554e: 903f         	str	r0, [sp, #0xfc]
 8005550: 953e         	str	r5, [sp, #0xf8]
 8005552: 211f         	movs	r1, #0x1f
 8005554: aa3e         	add	r2, sp, #0xf8
 8005556: 4630         	mov	r0, r6
 8005558: f7fe f84c    	bl	0x80035f4 <<pq_slipstream::mlkem::keccak::Sponge>::absorb> @ imm = #-0x1f68
 800555c: ab3e         	add	r3, sp, #0xf8
 800555e: 3308         	adds	r3, #0x8
 8005560: 2501         	movs	r5, #0x1
 8005562: 0228         	lsls	r0, r5, #0x8
 8005564: 9009         	str	r0, [sp, #0x24]
 8005566: 9408         	str	r4, [sp, #0x20]
 8005568: 9402         	str	r4, [sp, #0x8]
 800556a: 9307         	str	r3, [sp, #0x1c]
 800556c: ae0a         	add	r6, sp, #0x28
 800556e: 9603         	str	r6, [sp, #0xc]
 8005570: 4630         	mov	r0, r6
 8005572: f7fe f819    	bl	0x80035a8 <<pq_slipstream::mlkem::keccak::Sponge>::byte> @ imm = #-0x1fce
 8005576: 9004         	str	r0, [sp, #0x10]
 8005578: 4630         	mov	r0, r6
 800557a: f7fe f815    	bl	0x80035a8 <<pq_slipstream::mlkem::keccak::Sponge>::byte> @ imm = #-0x1fd6
 800557e: 9904         	ldr	r1, [sp, #0x10]
 8005580: b2c9         	uxtb	r1, r1
 8005582: 0702         	lsls	r2, r0, #0x1c
 8005584: 0d12         	lsrs	r2, r2, #0x14
 8005586: 1851         	adds	r1, r2, r1
 8005588: 9104         	str	r1, [sp, #0x10]
 800558a: b2c6         	uxtb	r6, r0
 800558c: 9803         	ldr	r0, [sp, #0xc]
 800558e: f7fe f80b    	bl	0x80035a8 <<pq_slipstream::mlkem::keccak::Sponge>::byte> @ imm = #-0x1fea
 8005592: 9b07         	ldr	r3, [sp, #0x1c]
 8005594: 9a02         	ldr	r2, [sp, #0x8]
 8005596: 0931         	lsrs	r1, r6, #0x4
 8005598: 0409         	lsls	r1, r1, #0x10
 800559a: b2c0         	uxtb	r0, r0
 800559c: 0500         	lsls	r0, r0, #0x14
 800559e: 1840         	adds	r0, r0, r1
 80055a0: 9904         	ldr	r1, [sp, #0x10]
 80055a2: 1840         	adds	r0, r0, r1
 80055a4: 9040         	str	r0, [sp, #0x100]
 80055a6: 4616         	mov	r6, r2
 80055a8: 4610         	mov	r0, r2
 80055aa: 0040         	lsls	r0, r0, #0x1
 80055ac: 5a18         	ldrh	r0, [r3, r0]
 80055ae: 4917         	ldr	r1, [pc, #0x5c]         @ 0x800560c <pq_slipstream::mlkem::accum_matrix+0xf4>
 80055b0: 4288         	cmp	r0, r1
 80055b2: d20f         	bhs	0x80055d4 <pq_slipstream::mlkem::accum_matrix+0xbc> @ imm = #0x1e
 80055b4: 07e1         	lsls	r1, r4, #0x1f
 80055b6: d101         	bne	0x80055bc <pq_slipstream::mlkem::accum_matrix+0xa4> @ imm = #0x2
 80055b8: 9008         	str	r0, [sp, #0x20]
 80055ba: e007         	b	0x80055cc <pq_slipstream::mlkem::accum_matrix+0xb4> @ imm = #0xe
 80055bc: 9000         	str	r0, [sp]
 80055be: 0862         	lsrs	r2, r4, #0x1
 80055c0: 9805         	ldr	r0, [sp, #0x14]
 80055c2: 9906         	ldr	r1, [sp, #0x18]
 80055c4: 9b08         	ldr	r3, [sp, #0x20]
 80055c6: f7ff fe8f    	bl	0x80052e8 <pq_slipstream::mlkem::accum_pair> @ imm = #-0x2e2
 80055ca: 9b07         	ldr	r3, [sp, #0x1c]
 80055cc: 1c64         	adds	r4, r4, #0x1
 80055ce: 9809         	ldr	r0, [sp, #0x24]
 80055d0: 4284         	cmp	r4, r0
 80055d2: d010         	beq	0x80055f6 <pq_slipstream::mlkem::accum_matrix+0xde> @ imm = #0x20
 80055d4: 07f0         	lsls	r0, r6, #0x1f
 80055d6: 462e         	mov	r6, r5
 80055d8: 4628         	mov	r0, r5
 80055da: d0e6         	beq	0x80055aa <pq_slipstream::mlkem::accum_matrix+0x92> @ imm = #-0x34
 80055dc: 9809         	ldr	r0, [sp, #0x24]
 80055de: 4284         	cmp	r4, r0
 80055e0: d3c4         	blo	0x800556c <pq_slipstream::mlkem::accum_matrix+0x54> @ imm = #-0x78
 80055e2: ac0a         	add	r4, sp, #0x28
 80055e4: 21c8         	movs	r1, #0xc8
 80055e6: 4620         	mov	r0, r4
 80055e8: f7fa fe8c    	bl	0x8000304 <__aeabi_memclr8> @ imm = #-0x52e8
 80055ec: 2019         	movs	r0, #0x19
 80055ee: 903f         	str	r0, [sp, #0xfc]
 80055f0: 943e         	str	r4, [sp, #0xf8]
 80055f2: a83e         	add	r0, sp, #0xf8
 80055f4: e008         	b	0x8005608 <pq_slipstream::mlkem::accum_matrix+0xf0> @ imm = #0x10
 80055f6: ac0a         	add	r4, sp, #0x28
 80055f8: 21c8         	movs	r1, #0xc8
 80055fa: 4620         	mov	r0, r4
 80055fc: f7fa fe82    	bl	0x8000304 <__aeabi_memclr8> @ imm = #-0x52fc
 8005600: 2019         	movs	r0, #0x19
 8005602: 903f         	str	r0, [sp, #0xfc]
 8005604: 943e         	str	r4, [sp, #0xf8]
 8005606: a83e         	add	r0, sp, #0xf8
 8005608: b043         	add	sp, #0x10c
 800560a: bdf0         	pop	{r4, r5, r6, r7, pc}
 800560c: 01 0d 00 00  	.word	0x00000d01

08005610 <pq_slipstream::mlkem::accum_packed>:
 8005610: b5f0         	push	{r4, r5, r6, r7, lr}
 8005612: af03         	add	r7, sp, #0xc
 8005614: b085         	sub	sp, #0x14
 8005616: 461d         	mov	r5, r3
 8005618: 4614         	mov	r4, r2
 800561a: 9104         	str	r1, [sp, #0x10]
 800561c: 9003         	str	r0, [sp, #0xc]
 800561e: 2103         	movs	r1, #0x3
 8005620: 4618         	mov	r0, r3
 8005622: f7fb fa29    	bl	0x8000a78 <__aeabi_uidivmod> @ imm = #-0x4bae
 8005626: 1a68         	subs	r0, r5, r1
 8005628: d01f         	beq	0x800566a <pq_slipstream::mlkem::accum_packed+0x5a> @ imm = #0x3e
 800562a: 1820         	adds	r0, r4, r0
 800562c: 9002         	str	r0, [sp, #0x8]
 800562e: 2500         	movs	r5, #0x0
 8005630: 4e0f         	ldr	r6, [pc, #0x3c]         @ 0x8005670 <pq_slipstream::mlkem::accum_packed+0x60>
 8005632: 7860         	ldrb	r0, [r4, #0x1]
 8005634: 0901         	lsrs	r1, r0, #0x4
 8005636: 78a2         	ldrb	r2, [r4, #0x2]
 8005638: 0112         	lsls	r2, r2, #0x4
 800563a: 1851         	adds	r1, r2, r1
 800563c: 42b1         	cmp	r1, r6
 800563e: d301         	blo	0x8005644 <pq_slipstream::mlkem::accum_packed+0x34> @ imm = #0x2
 8005640: 4a0c         	ldr	r2, [pc, #0x30]         @ 0x8005674 <pq_slipstream::mlkem::accum_packed+0x64>
 8005642: 1889         	adds	r1, r1, r2
 8005644: 7822         	ldrb	r2, [r4]
 8005646: 9100         	str	r1, [sp]
 8005648: 0700         	lsls	r0, r0, #0x1c
 800564a: 0d00         	lsrs	r0, r0, #0x14
 800564c: 1883         	adds	r3, r0, r2
 800564e: 42b3         	cmp	r3, r6
 8005650: d301         	blo	0x8005656 <pq_slipstream::mlkem::accum_packed+0x46> @ imm = #0x2
 8005652: 4808         	ldr	r0, [pc, #0x20]         @ 0x8005674 <pq_slipstream::mlkem::accum_packed+0x64>
 8005654: 181b         	adds	r3, r3, r0
 8005656: 9803         	ldr	r0, [sp, #0xc]
 8005658: 9904         	ldr	r1, [sp, #0x10]
 800565a: 462a         	mov	r2, r5
 800565c: f7ff fe44    	bl	0x80052e8 <pq_slipstream::mlkem::accum_pair> @ imm = #-0x378
 8005660: 1c6d         	adds	r5, r5, #0x1
 8005662: 1ce4         	adds	r4, r4, #0x3
 8005664: 9802         	ldr	r0, [sp, #0x8]
 8005666: 4284         	cmp	r4, r0
 8005668: d1e3         	bne	0x8005632 <pq_slipstream::mlkem::accum_packed+0x22> @ imm = #-0x3a
 800566a: b005         	add	sp, #0x14
 800566c: bdf0         	pop	{r4, r5, r6, r7, pc}
 800566e: 46c0         	mov	r8, r8
 8005670: 01 0d 00 00  	.word	0x00000d01
 8005674: ff f2 00 00  	.word	0x0000f2ff

08005678 <pq_slipstream::mlkem::decode_compressed>:
 8005678: b5f0         	push	{r4, r5, r6, r7, lr}
 800567a: af03         	add	r7, sp, #0xc
 800567c: b089         	sub	sp, #0x24
 800567e: 9200         	str	r2, [sp]
 8005680: 9005         	str	r0, [sp, #0x14]
 8005682: 1e58         	subs	r0, r3, #0x1
 8005684: b2c0         	uxtb	r0, r0
 8005686: 2201         	movs	r2, #0x1
 8005688: 9204         	str	r2, [sp, #0x10]
 800568a: 4082         	lsls	r2, r0
 800568c: 9203         	str	r2, [sp, #0xc]
 800568e: 9306         	str	r3, [sp, #0x18]
 8005690: b2dd         	uxtb	r5, r3
 8005692: 2200         	movs	r2, #0x0
 8005694: 43d0         	mvns	r0, r2
 8005696: 40a8         	lsls	r0, r5
 8005698: 43c0         	mvns	r0, r0
 800569a: 9002         	str	r0, [sp, #0x8]
 800569c: 4610         	mov	r0, r2
 800569e: 4614         	mov	r4, r2
 80056a0: 4613         	mov	r3, r2
 80056a2: 9101         	str	r1, [sp, #0x4]
 80056a4: b2c6         	uxtb	r6, r0
 80056a6: 42ae         	cmp	r6, r5
 80056a8: 9308         	str	r3, [sp, #0x20]
 80056aa: d20f         	bhs	0x80056cc <pq_slipstream::mlkem::decode_compressed+0x54> @ imm = #0x1e
 80056ac: 9800         	ldr	r0, [sp]
 80056ae: 4284         	cmp	r4, r0
 80056b0: 4620         	mov	r0, r4
 80056b2: d800         	bhi	0x80056b6 <pq_slipstream::mlkem::decode_compressed+0x3e> @ imm = #0x0
 80056b4: 9800         	ldr	r0, [sp]
 80056b6: 42a0         	cmp	r0, r4
 80056b8: d024         	beq	0x8005704 <pq_slipstream::mlkem::decode_compressed+0x8c> @ imm = #0x48
 80056ba: 5d0b         	ldrb	r3, [r1, r4]
 80056bc: 40b3         	lsls	r3, r6
 80056be: 431a         	orrs	r2, r3
 80056c0: 1c64         	adds	r4, r4, #0x1
 80056c2: 3608         	adds	r6, #0x8
 80056c4: 42ae         	cmp	r6, r5
 80056c6: d3f6         	blo	0x80056b6 <pq_slipstream::mlkem::decode_compressed+0x3e> @ imm = #-0x14
 80056c8: 9b08         	ldr	r3, [sp, #0x20]
 80056ca: e000         	b	0x80056ce <pq_slipstream::mlkem::decode_compressed+0x56> @ imm = #0x0
 80056cc: 4606         	mov	r6, r0
 80056ce: 1c98         	adds	r0, r3, #0x2
 80056d0: 9007         	str	r0, [sp, #0x1c]
 80056d2: 4610         	mov	r0, r2
 80056d4: 9b02         	ldr	r3, [sp, #0x8]
 80056d6: 4018         	ands	r0, r3
 80056d8: b280         	uxth	r0, r0
 80056da: 4b0c         	ldr	r3, [pc, #0x30]         @ 0x800570c <pq_slipstream::mlkem::decode_compressed+0x94>
 80056dc: 4358         	muls	r0, r3, r0
 80056de: 9b03         	ldr	r3, [sp, #0xc]
 80056e0: 18c0         	adds	r0, r0, r3
 80056e2: 40e8         	lsrs	r0, r5
 80056e4: 9b05         	ldr	r3, [sp, #0x14]
 80056e6: 4629         	mov	r1, r5
 80056e8: 9d08         	ldr	r5, [sp, #0x20]
 80056ea: 5358         	strh	r0, [r3, r5]
 80056ec: 460d         	mov	r5, r1
 80056ee: 9806         	ldr	r0, [sp, #0x18]
 80056f0: 1a30         	subs	r0, r6, r0
 80056f2: 40ca         	lsrs	r2, r1
 80056f4: 9b04         	ldr	r3, [sp, #0x10]
 80056f6: 025e         	lsls	r6, r3, #0x9
 80056f8: 9b07         	ldr	r3, [sp, #0x1c]
 80056fa: 42b3         	cmp	r3, r6
 80056fc: 9901         	ldr	r1, [sp, #0x4]
 80056fe: d1d1         	bne	0x80056a4 <pq_slipstream::mlkem::decode_compressed+0x2c> @ imm = #-0x5e
 8005700: b009         	add	sp, #0x24
 8005702: bdf0         	pop	{r4, r5, r6, r7, pc}
 8005704: 4a02         	ldr	r2, [pc, #0x8]          @ 0x8005710 <pq_slipstream::mlkem::decode_compressed+0x98>
 8005706: 9900         	ldr	r1, [sp]
 8005708: f002 f848    	bl	0x800779c <core::panicking::panic_bounds_check> @ imm = #0x2090
 800570c: 01 0d 00 00  	.word	0x00000d01
 8005710: 6c 89 00 08  	.word	0x0800896c

08005714 <pq_slipstream::mlkem::sample_ntt_vector>:
 8005714: b5f0         	push	{r4, r5, r6, r7, lr}
 8005716: af03         	add	r7, sp, #0xc
 8005718: b085         	sub	sp, #0x14
 800571a: 9204         	str	r2, [sp, #0x10]
 800571c: 9103         	str	r1, [sp, #0xc]
 800571e: 4606         	mov	r6, r0
 8005720: 2001         	movs	r0, #0x1
 8005722: 9002         	str	r0, [sp, #0x8]
 8005724: 0285         	lsls	r5, r0, #0xa
 8005726: 2400         	movs	r4, #0x0
 8005728: 2003         	movs	r0, #0x3
 800572a: 9000         	str	r0, [sp]
 800572c: 4630         	mov	r0, r6
 800572e: 9903         	ldr	r1, [sp, #0xc]
 8005730: 9a04         	ldr	r2, [sp, #0x10]
 8005732: 4623         	mov	r3, r4
 8005734: f000 fc00    	bl	0x8005f38 <pq_slipstream::mlkem::add_noise> @ imm = #0x800
 8005738: 4630         	mov	r0, r6
 800573a: f000 f80d    	bl	0x8005758 <pq_slipstream::mlkem::ntt> @ imm = #0x1a
 800573e: 9802         	ldr	r0, [sp, #0x8]
 8005740: 0240         	lsls	r0, r0, #0x9
 8005742: 1836         	adds	r6, r6, r0
 8005744: 4803         	ldr	r0, [pc, #0xc]          @ 0x8005754 <pq_slipstream::mlkem::sample_ntt_vector+0x40>
 8005746: 182d         	adds	r5, r5, r0
 8005748: 1c64         	adds	r4, r4, #0x1
 800574a: 2d00         	cmp	r5, #0x0
 800574c: d1ec         	bne	0x8005728 <pq_slipstream::mlkem::sample_ntt_vector+0x14> @ imm = #-0x28
 800574e: b005         	add	sp, #0x14
 8005750: bdf0         	pop	{r4, r5, r6, r7, pc}
 8005752: 46c0         	mov	r8, r8
 8005754: 00 fe ff ff  	.word	0xfffffe00

08005758 <pq_slipstream::mlkem::ntt>:
 8005758: b5f0         	push	{r4, r5, r6, r7, lr}
 800575a: af03         	add	r7, sp, #0xc
 800575c: b08b         	sub	sp, #0x2c
 800575e: 9001         	str	r0, [sp, #0x4]
 8005760: 2180         	movs	r1, #0x80
 8005762: 2201         	movs	r2, #0x1
 8005764: 9202         	str	r2, [sp, #0x8]
 8005766: 9802         	ldr	r0, [sp, #0x8]
 8005768: 0200         	lsls	r0, r0, #0x8
 800576a: 004b         	lsls	r3, r1, #0x1
 800576c: 425c         	rsbs	r4, r3, #0
 800576e: 4004         	ands	r4, r0
 8005770: 930a         	str	r3, [sp, #0x28]
 8005772: 429c         	cmp	r4, r3
 8005774: d348         	blo	0x8005808 <pq_slipstream::mlkem::ntt+0xb0> @ imm = #0x90
 8005776: 2a80         	cmp	r2, #0x80
 8005778: 9205         	str	r2, [sp, #0x14]
 800577a: d801         	bhi	0x8005780 <pq_slipstream::mlkem::ntt+0x28> @ imm = #0x2
 800577c: 2080         	movs	r0, #0x80
 800577e: 9005         	str	r0, [sp, #0x14]
 8005780: 0088         	lsls	r0, r1, #0x2
 8005782: 9003         	str	r0, [sp, #0xc]
 8005784: 9801         	ldr	r0, [sp, #0x4]
 8005786: 9009         	str	r0, [sp, #0x24]
 8005788: 9104         	str	r1, [sp, #0x10]
 800578a: 9805         	ldr	r0, [sp, #0x14]
 800578c: 4282         	cmp	r2, r0
 800578e: d041         	beq	0x8005814 <pq_slipstream::mlkem::ntt+0xbc> @ imm = #0x82
 8005790: 980a         	ldr	r0, [sp, #0x28]
 8005792: 1a24         	subs	r4, r4, r0
 8005794: 9406         	str	r4, [sp, #0x18]
 8005796: 9c09         	ldr	r4, [sp, #0x24]
 8005798: 1825         	adds	r5, r4, r0
 800579a: 9207         	str	r2, [sp, #0x1c]
 800579c: 0051         	lsls	r1, r2, #0x1
 800579e: 4821         	ldr	r0, [pc, #0x84]         @ 0x8005824 <pq_slipstream::mlkem::ntt+0xcc>
 80057a0: 5a40         	ldrh	r0, [r0, r1]
 80057a2: 9008         	str	r0, [sp, #0x20]
 80057a4: 2600         	movs	r6, #0x0
 80057a6: 5ba9         	ldrh	r1, [r5, r6]
 80057a8: 9808         	ldr	r0, [sp, #0x20]
 80057aa: 4341         	muls	r1, r0, r1
 80057ac: 0a0a         	lsrs	r2, r1, #0x8
 80057ae: 481e         	ldr	r0, [pc, #0x78]         @ 0x8005828 <pq_slipstream::mlkem::ntt+0xd0>
 80057b0: 4342         	muls	r2, r0, r2
 80057b2: 0c92         	lsrs	r2, r2, #0x12
 80057b4: 481a         	ldr	r0, [pc, #0x68]         @ 0x8005820 <pq_slipstream::mlkem::ntt+0xc8>
 80057b6: 4342         	muls	r2, r0, r2
 80057b8: 1851         	adds	r1, r2, r1
 80057ba: 180b         	adds	r3, r1, r0
 80057bc: b21a         	sxth	r2, r3
 80057be: 2a00         	cmp	r2, #0x0
 80057c0: d400         	bmi	0x80057c4 <pq_slipstream::mlkem::ntt+0x6c> @ imm = #0x0
 80057c2: 4619         	mov	r1, r3
 80057c4: 5ba4         	ldrh	r4, [r4, r6]
 80057c6: 1a62         	subs	r2, r4, r1
 80057c8: 4818         	ldr	r0, [pc, #0x60]         @ 0x800582c <pq_slipstream::mlkem::ntt+0xd4>
 80057ca: 1813         	adds	r3, r2, r0
 80057cc: 4814         	ldr	r0, [pc, #0x50]         @ 0x8005820 <pq_slipstream::mlkem::ntt+0xc8>
 80057ce: 181a         	adds	r2, r3, r0
 80057d0: b210         	sxth	r0, r2
 80057d2: 2800         	cmp	r0, #0x0
 80057d4: d400         	bmi	0x80057d8 <pq_slipstream::mlkem::ntt+0x80> @ imm = #0x0
 80057d6: 4613         	mov	r3, r2
 80057d8: 53ab         	strh	r3, [r5, r6]
 80057da: 1909         	adds	r1, r1, r4
 80057dc: 4810         	ldr	r0, [pc, #0x40]         @ 0x8005820 <pq_slipstream::mlkem::ntt+0xc8>
 80057de: 180a         	adds	r2, r1, r0
 80057e0: b210         	sxth	r0, r2
 80057e2: 2800         	cmp	r0, #0x0
 80057e4: d400         	bmi	0x80057e8 <pq_slipstream::mlkem::ntt+0x90> @ imm = #0x0
 80057e6: 4611         	mov	r1, r2
 80057e8: 9c09         	ldr	r4, [sp, #0x24]
 80057ea: 53a1         	strh	r1, [r4, r6]
 80057ec: 1cb6         	adds	r6, r6, #0x2
 80057ee: 980a         	ldr	r0, [sp, #0x28]
 80057f0: 42b0         	cmp	r0, r6
 80057f2: d1d8         	bne	0x80057a6 <pq_slipstream::mlkem::ntt+0x4e> @ imm = #-0x50
 80057f4: 9803         	ldr	r0, [sp, #0xc]
 80057f6: 1824         	adds	r4, r4, r0
 80057f8: 9409         	str	r4, [sp, #0x24]
 80057fa: 9a07         	ldr	r2, [sp, #0x1c]
 80057fc: 1c52         	adds	r2, r2, #0x1
 80057fe: 980a         	ldr	r0, [sp, #0x28]
 8005800: 9c06         	ldr	r4, [sp, #0x18]
 8005802: 42a0         	cmp	r0, r4
 8005804: 9904         	ldr	r1, [sp, #0x10]
 8005806: d9c0         	bls	0x800578a <pq_slipstream::mlkem::ntt+0x32> @ imm = #-0x80
 8005808: 0848         	lsrs	r0, r1, #0x1
 800580a: 2903         	cmp	r1, #0x3
 800580c: 4601         	mov	r1, r0
 800580e: d8aa         	bhi	0x8005766 <pq_slipstream::mlkem::ntt+0xe> @ imm = #-0xac
 8005810: b00b         	add	sp, #0x2c
 8005812: bdf0         	pop	{r4, r5, r6, r7, pc}
 8005814: 2180         	movs	r1, #0x80
 8005816: 4a06         	ldr	r2, [pc, #0x18]         @ 0x8005830 <pq_slipstream::mlkem::ntt+0xd8>
 8005818: 9805         	ldr	r0, [sp, #0x14]
 800581a: f001 ffbf    	bl	0x800779c <core::panicking::panic_bounds_check> @ imm = #0x1f7e
 800581e: 46c0         	mov	r8, r8
 8005820: ff f2 00 00  	.word	0x0000f2ff
 8005824: 5c 88 00 08  	.word	0x0800885c
 8005828: be 4e 00 00  	.word	0x00004ebe
 800582c: 01 0d 00 00  	.word	0x00000d01
 8005830: 7c 89 00 08  	.word	0x0800897c

08005834 <pq_slipstream::mlkem::decaps>:
 8005834: b5f0         	push	{r4, r5, r6, r7, lr}
 8005836: af03         	add	r7, sp, #0xc
 8005838: b0dd         	sub	sp, #0x174
 800583a: 4614         	mov	r4, r2
 800583c: 9109         	str	r1, [sp, #0x24]
 800583e: 4606         	mov	r6, r0
 8005840: 2003         	movs	r0, #0x3
 8005842: 0205         	lsls	r5, r0, #0x8
 8005844: 1971         	adds	r1, r6, r5
 8005846: 9507         	str	r5, [sp, #0x1c]
 8005848: 3520         	adds	r5, #0x20
 800584a: a824         	add	r0, sp, #0x90
 800584c: 900a         	str	r0, [sp, #0x28]
 800584e: 9106         	str	r1, [sp, #0x18]
 8005850: 462a         	mov	r2, r5
 8005852: f001 fe32    	bl	0x80074ba <pq_slipstream::mlkem::keccak::h> @ imm = #0x1c64
 8005856: 2031         	movs	r0, #0x31
 8005858: 0140         	lsls	r0, r0, #0x5
 800585a: 9608         	str	r6, [sp, #0x20]
 800585c: 1831         	adds	r1, r6, r0
 800585e: 2620         	movs	r6, #0x20
 8005860: 980a         	ldr	r0, [sp, #0x28]
 8005862: 9105         	str	r1, [sp, #0x14]
 8005864: 4632         	mov	r2, r6
 8005866: f7fa fc6b    	bl	0x8000140 <memcmp>      @ imm = #-0x572a
 800586a: a924         	add	r1, sp, #0x90
 800586c: 2800         	cmp	r0, #0x0
 800586e: d001         	beq	0x8005874 <pq_slipstream::mlkem::decaps+0x40> @ imm = #0x2
 8005870: 2001         	movs	r0, #0x1
 8005872: e07e         	b	0x8005972 <pq_slipstream::mlkem::decaps+0x13e> @ imm = #0xfc
 8005874: 9504         	str	r5, [sp, #0x10]
 8005876: 31c8         	adds	r1, #0xc8
 8005878: 9103         	str	r1, [sp, #0xc]
 800587a: 960a         	str	r6, [sp, #0x28]
 800587c: ae0b         	add	r6, sp, #0x2c
 800587e: 4630         	mov	r0, r6
 8005880: 9908         	ldr	r1, [sp, #0x20]
 8005882: 9a07         	ldr	r2, [sp, #0x1c]
 8005884: 9d09         	ldr	r5, [sp, #0x24]
 8005886: 462b         	mov	r3, r5
 8005888: f000 f99e    	bl	0x8005bc8 <pq_slipstream::mlkem::decrypt> @ imm = #0x33c
 800588c: a813         	add	r0, sp, #0x4c
 800588e: 4631         	mov	r1, r6
 8005890: 9a05         	ldr	r2, [sp, #0x14]
 8005892: 9b0a         	ldr	r3, [sp, #0x28]
 8005894: f001 fdd6    	bl	0x8007444 <pq_slipstream::mlkem::keccak::g> @ imm = #0x1bac
 8005898: a824         	add	r0, sp, #0x90
 800589a: 9005         	str	r0, [sp, #0x14]
 800589c: 21c8         	movs	r1, #0xc8
 800589e: f7fa fd31    	bl	0x8000304 <__aeabi_memclr8> @ imm = #-0x559e
 80058a2: 2600         	movs	r6, #0x0
 80058a4: 2088         	movs	r0, #0x88
 80058a6: 9903         	ldr	r1, [sp, #0xc]
 80058a8: c141         	stm	r1!, {r0, r6}
 80058aa: 9807         	ldr	r0, [sp, #0x1c]
 80058ac: 905c         	str	r0, [sp, #0x170]
 80058ae: 955b         	str	r5, [sp, #0x16c]
 80058b0: 980a         	ldr	r0, [sp, #0x28]
 80058b2: 905a         	str	r0, [sp, #0x168]
 80058b4: 2019         	movs	r0, #0x19
 80058b6: 9007         	str	r0, [sp, #0x1c]
 80058b8: 0180         	lsls	r0, r0, #0x6
 80058ba: 9908         	ldr	r1, [sp, #0x20]
 80058bc: 1808         	adds	r0, r1, r0
 80058be: 9059         	str	r0, [sp, #0x164]
 80058c0: 211f         	movs	r1, #0x1f
 80058c2: aa59         	add	r2, sp, #0x164
 80058c4: 2302         	movs	r3, #0x2
 80058c6: 9805         	ldr	r0, [sp, #0x14]
 80058c8: 9308         	str	r3, [sp, #0x20]
 80058ca: f7fd fe93    	bl	0x80035f4 <<pq_slipstream::mlkem::keccak::Sponge>::absorb> @ imm = #-0x22da
 80058ce: a824         	add	r0, sp, #0x90
 80058d0: f7fd fe6a    	bl	0x80035a8 <<pq_slipstream::mlkem::keccak::Sponge>::byte> @ imm = #-0x232c
 80058d4: 55a0         	strb	r0, [r4, r6]
 80058d6: 1c76         	adds	r6, r6, #0x1
 80058d8: 2e20         	cmp	r6, #0x20
 80058da: d1f8         	bne	0x80058ce <pq_slipstream::mlkem::decaps+0x9a> @ imm = #-0x10
 80058dc: ad24         	add	r5, sp, #0x90
 80058de: 21c8         	movs	r1, #0xc8
 80058e0: 4628         	mov	r0, r5
 80058e2: f7fa fd0f    	bl	0x8000304 <__aeabi_memclr8> @ imm = #-0x55e2
 80058e6: 9807         	ldr	r0, [sp, #0x1c]
 80058e8: 905a         	str	r0, [sp, #0x168]
 80058ea: 9559         	str	r5, [sp, #0x164]
 80058ec: a859         	add	r0, sp, #0x164
 80058ee: a823         	add	r0, sp, #0x8c
 80058f0: 9007         	str	r0, [sp, #0x1c]
 80058f2: 2600         	movs	r6, #0x0
 80058f4: 7006         	strb	r6, [r0]
 80058f6: 9025         	str	r0, [sp, #0x94]
 80058f8: 9809         	ldr	r0, [sp, #0x24]
 80058fa: 9024         	str	r0, [sp, #0x90]
 80058fc: a824         	add	r0, sp, #0x90
 80058fe: 990a         	ldr	r1, [sp, #0x28]
 8005900: 9100         	str	r1, [sp]
 8005902: 9001         	str	r0, [sp, #0x4]
 8005904: ab13         	add	r3, sp, #0x4c
 8005906: 3320         	adds	r3, #0x20
 8005908: ad0b         	add	r5, sp, #0x2c
 800590a: 9806         	ldr	r0, [sp, #0x18]
 800590c: 9904         	ldr	r1, [sp, #0x10]
 800590e: 462a         	mov	r2, r5
 8005910: f000 fa06    	bl	0x8005d20 <pq_slipstream::mlkem::encrypt> @ imm = #0x40c
 8005914: 4628         	mov	r0, r5
 8005916: 990a         	ldr	r1, [sp, #0x28]
 8005918: f7fa fcd2    	bl	0x80002c0 <__aeabi_memclr4> @ imm = #-0x565c
 800591c: 980a         	ldr	r0, [sp, #0x28]
 800591e: 9025         	str	r0, [sp, #0x94]
 8005920: 9524         	str	r5, [sp, #0x90]
 8005922: a824         	add	r0, sp, #0x90
 8005924: 9807         	ldr	r0, [sp, #0x1c]
 8005926: 7800         	ldrb	r0, [r0]
 8005928: 1e40         	subs	r0, r0, #0x1
 800592a: 0a00         	lsrs	r0, r0, #0x8
 800592c: a924         	add	r1, sp, #0x90
 800592e: 7008         	strb	r0, [r1]
 8005930: 7808         	ldrb	r0, [r1]
 8005932: 5da1         	ldrb	r1, [r4, r6]
 8005934: 4381         	bics	r1, r0
 8005936: aa13         	add	r2, sp, #0x4c
 8005938: 5d92         	ldrb	r2, [r2, r6]
 800593a: 4002         	ands	r2, r0
 800593c: 1851         	adds	r1, r2, r1
 800593e: 55a1         	strb	r1, [r4, r6]
 8005940: 1c76         	adds	r6, r6, #0x1
 8005942: 2e20         	cmp	r6, #0x20
 8005944: d1f5         	bne	0x8005932 <pq_slipstream::mlkem::decaps+0xfe> @ imm = #-0x16
 8005946: ac13         	add	r4, sp, #0x4c
 8005948: 2540         	movs	r5, #0x40
 800594a: 4620         	mov	r0, r4
 800594c: 4629         	mov	r1, r5
 800594e: f7fa fcb7    	bl	0x80002c0 <__aeabi_memclr4> @ imm = #-0x5692
 8005952: 9525         	str	r5, [sp, #0x94]
 8005954: 9424         	str	r4, [sp, #0x90]
 8005956: a824         	add	r0, sp, #0x90
 8005958: a823         	add	r0, sp, #0x8c
 800595a: 2100         	movs	r1, #0x0
 800595c: 7001         	strb	r1, [r0]
 800595e: 2201         	movs	r2, #0x1
 8005960: 9225         	str	r2, [sp, #0x94]
 8005962: 9024         	str	r0, [sp, #0x90]
 8005964: a824         	add	r0, sp, #0x90
 8005966: a859         	add	r0, sp, #0x164
 8005968: 7001         	strb	r1, [r0]
 800596a: 9225         	str	r2, [sp, #0x94]
 800596c: 9024         	str	r0, [sp, #0x90]
 800596e: a824         	add	r0, sp, #0x90
 8005970: 9808         	ldr	r0, [sp, #0x20]
 8005972: b05d         	add	sp, #0x174
 8005974: bdf0         	pop	{r4, r5, r6, r7, pc}
 8005976: d4d4         	bmi	0x8005922 <pq_slipstream::mlkem::decaps+0xee> @ imm = #-0x58

08005978 <pq_slipstream::mlkem::encaps>:
 8005978: b5f0         	push	{r4, r5, r6, r7, lr}
 800597a: af03         	add	r7, sp, #0xc
 800597c: b09f         	sub	sp, #0x7c
 800597e: 9304         	str	r3, [sp, #0x10]
 8005980: 9203         	str	r2, [sp, #0xc]
 8005982: 9105         	str	r1, [sp, #0x14]
 8005984: 4606         	mov	r6, r0
 8005986: 2003         	movs	r0, #0x3
 8005988: 0200         	lsls	r0, r0, #0x8
 800598a: 9006         	str	r0, [sp, #0x18]
 800598c: 2100         	movs	r1, #0x0
 800598e: 4a21         	ldr	r2, [pc, #0x84]         @ 0x8005a14 <pq_slipstream::mlkem::encaps+0x9c>
 8005990: 9806         	ldr	r0, [sp, #0x18]
 8005992: 4288         	cmp	r0, r1
 8005994: d010         	beq	0x80059b8 <pq_slipstream::mlkem::encaps+0x40> @ imm = #0x20
 8005996: 1873         	adds	r3, r6, r1
 8005998: 785d         	ldrb	r5, [r3, #0x1]
 800599a: 5c70         	ldrb	r0, [r6, r1]
 800599c: 072c         	lsls	r4, r5, #0x1c
 800599e: 0d24         	lsrs	r4, r4, #0x14
 80059a0: 1824         	adds	r4, r4, r0
 80059a2: 2000         	movs	r0, #0x0
 80059a4: 4294         	cmp	r4, r2
 80059a6: d233         	bhs	0x8005a10 <pq_slipstream::mlkem::encaps+0x98> @ imm = #0x66
 80059a8: 092c         	lsrs	r4, r5, #0x4
 80059aa: 789b         	ldrb	r3, [r3, #0x2]
 80059ac: 011b         	lsls	r3, r3, #0x4
 80059ae: 191b         	adds	r3, r3, r4
 80059b0: 1cc9         	adds	r1, r1, #0x3
 80059b2: 4293         	cmp	r3, r2
 80059b4: d3ec         	blo	0x8005990 <pq_slipstream::mlkem::encaps+0x18> @ imm = #-0x28
 80059b6: e02b         	b	0x8005a10 <pq_slipstream::mlkem::encaps+0x98> @ imm = #0x56
 80059b8: 9a06         	ldr	r2, [sp, #0x18]
 80059ba: 3220         	adds	r2, #0x20
 80059bc: 9206         	str	r2, [sp, #0x18]
 80059be: a817         	add	r0, sp, #0x5c
 80059c0: 9002         	str	r0, [sp, #0x8]
 80059c2: 4631         	mov	r1, r6
 80059c4: f001 fd79    	bl	0x80074ba <pq_slipstream::mlkem::keccak::h> @ imm = #0x1af2
 80059c8: ad07         	add	r5, sp, #0x1c
 80059ca: 2420         	movs	r4, #0x20
 80059cc: 4628         	mov	r0, r5
 80059ce: 9905         	ldr	r1, [sp, #0x14]
 80059d0: 9a02         	ldr	r2, [sp, #0x8]
 80059d2: 4623         	mov	r3, r4
 80059d4: f001 fd36    	bl	0x8007444 <pq_slipstream::mlkem::keccak::g> @ imm = #0x1a6c
 80059d8: 2000         	movs	r0, #0x0
 80059da: 9017         	str	r0, [sp, #0x5c]
 80059dc: 9803         	ldr	r0, [sp, #0xc]
 80059de: 9018         	str	r0, [sp, #0x60]
 80059e0: a817         	add	r0, sp, #0x5c
 80059e2: 9400         	str	r4, [sp]
 80059e4: 9001         	str	r0, [sp, #0x4]
 80059e6: 462b         	mov	r3, r5
 80059e8: 3320         	adds	r3, #0x20
 80059ea: 4630         	mov	r0, r6
 80059ec: 9906         	ldr	r1, [sp, #0x18]
 80059ee: 9a05         	ldr	r2, [sp, #0x14]
 80059f0: f000 f996    	bl	0x8005d20 <pq_slipstream::mlkem::encrypt> @ imm = #0x32c
 80059f4: 9804         	ldr	r0, [sp, #0x10]
 80059f6: 4629         	mov	r1, r5
 80059f8: 4622         	mov	r2, r4
 80059fa: f7fa fbb8    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x5890
 80059fe: 2440         	movs	r4, #0x40
 8005a00: 4628         	mov	r0, r5
 8005a02: 4621         	mov	r1, r4
 8005a04: f7fa fc5c    	bl	0x80002c0 <__aeabi_memclr4> @ imm = #-0x5748
 8005a08: 9418         	str	r4, [sp, #0x60]
 8005a0a: 9517         	str	r5, [sp, #0x5c]
 8005a0c: a817         	add	r0, sp, #0x5c
 8005a0e: 2002         	movs	r0, #0x2
 8005a10: b01f         	add	sp, #0x7c
 8005a12: bdf0         	pop	{r4, r5, r6, r7, pc}
 8005a14: 01 0d 00 00  	.word	0x00000d01

08005a18 <pq_slipstream::mlkem::keygen>:
 8005a18: b5f0         	push	{r4, r5, r6, r7, lr}
 8005a1a: af03         	add	r7, sp, #0xc
 8005a1c: 4e69         	ldr	r6, [pc, #0x1a4]        @ 0x8005bc4 <pq_slipstream::mlkem::keygen+0x1ac>
 8005a1e: 44b5         	add	sp, r6
 8005a20: acff         	add	r4, sp, #0x3fc
 8005a22: 3490         	adds	r4, #0x90
 8005a24: 9408         	str	r4, [sp, #0x20]
 8005a26: ac04         	add	r4, sp, #0x10
 8005a28: c40e         	stm	r4!, {r1, r2, r3}
 8005a2a: 4601         	mov	r1, r0
 8005a2c: ad13         	add	r5, sp, #0x4c
 8005a2e: 4a63         	ldr	r2, [pc, #0x18c]        @ 0x8005bbc <pq_slipstream::mlkem::keygen+0x1a4>
 8005a30: 2401         	movs	r4, #0x1
 8005a32: 9409         	str	r4, [sp, #0x24]
 8005a34: 4628         	mov	r0, r5
 8005a36: 4623         	mov	r3, r4
 8005a38: f001 fd04    	bl	0x8007444 <pq_slipstream::mlkem::keccak::g> @ imm = #0x1a08
 8005a3c: 0264         	lsls	r4, r4, #0x9
 8005a3e: ae23         	add	r6, sp, #0x8c
 8005a40: 4630         	mov	r0, r6
 8005a42: 4621         	mov	r1, r4
 8005a44: f7fa fc3c    	bl	0x80002c0 <__aeabi_memclr4> @ imm = #-0x5788
 8005a48: 1930         	adds	r0, r6, r4
 8005a4a: 4621         	mov	r1, r4
 8005a4c: f7fa fc38    	bl	0x80002c0 <__aeabi_memclr4> @ imm = #-0x5790
 8005a50: 3520         	adds	r5, #0x20
 8005a52: 2220         	movs	r2, #0x20
 8005a54: 4630         	mov	r0, r6
 8005a56: 9507         	str	r5, [sp, #0x1c]
 8005a58: 4629         	mov	r1, r5
 8005a5a: f7ff fe5b    	bl	0x8005714 <pq_slipstream::mlkem::sample_ntt_vector> @ imm = #-0x34a
 8005a5e: 4631         	mov	r1, r6
 8005a60: 9809         	ldr	r0, [sp, #0x24]
 8005a62: 0283         	lsls	r3, r0, #0xa
 8005a64: 2500         	movs	r5, #0x0
 8005a66: 9805         	ldr	r0, [sp, #0x14]
 8005a68: 9010         	str	r0, [sp, #0x40]
 8005a6a: 9a06         	ldr	r2, [sp, #0x18]
 8005a6c: 4628         	mov	r0, r5
 8005a6e: 9412         	str	r4, [sp, #0x48]
 8005a70: 930f         	str	r3, [sp, #0x3c]
 8005a72: 1900         	adds	r0, r0, r4
 8005a74: 900c         	str	r0, [sp, #0x30]
 8005a76: 9511         	str	r5, [sp, #0x44]
 8005a78: 1c68         	adds	r0, r5, #0x1
 8005a7a: 900b         	str	r0, [sp, #0x2c]
 8005a7c: 2080         	movs	r0, #0x80
 8005a7e: 910e         	str	r1, [sp, #0x38]
 8005a80: 920d         	str	r2, [sp, #0x34]
 8005a82: 880b         	ldrh	r3, [r1]
 8005a84: 7013         	strb	r3, [r2]
 8005a86: 884c         	ldrh	r4, [r1, #0x2]
 8005a88: 0925         	lsrs	r5, r4, #0x4
 8005a8a: 7095         	strb	r5, [r2, #0x2]
 8005a8c: 0a1b         	lsrs	r3, r3, #0x8
 8005a8e: 0124         	lsls	r4, r4, #0x4
 8005a90: 431c         	orrs	r4, r3
 8005a92: 7054         	strb	r4, [r2, #0x1]
 8005a94: 1d09         	adds	r1, r1, #0x4
 8005a96: 1cd2         	adds	r2, r2, #0x3
 8005a98: 1e40         	subs	r0, r0, #0x1
 8005a9a: d1f2         	bne	0x8005a82 <pq_slipstream::mlkem::keygen+0x6a> @ imm = #-0x1c
 8005a9c: aeff         	add	r6, sp, #0x3fc
 8005a9e: 3690         	adds	r6, #0x90
 8005aa0: 4630         	mov	r0, r6
 8005aa2: 9912         	ldr	r1, [sp, #0x48]
 8005aa4: f7fa fc0c    	bl	0x80002c0 <__aeabi_memclr4> @ imm = #-0x57e8
 8005aa8: 2003         	movs	r0, #0x3
 8005aaa: 900a         	str	r0, [sp, #0x28]
 8005aac: 9000         	str	r0, [sp]
 8005aae: 9811         	ldr	r0, [sp, #0x44]
 8005ab0: 1c83         	adds	r3, r0, #0x2
 8005ab2: 2220         	movs	r2, #0x20
 8005ab4: 4630         	mov	r0, r6
 8005ab6: 9907         	ldr	r1, [sp, #0x1c]
 8005ab8: f000 fa3e    	bl	0x8005f38 <pq_slipstream::mlkem::add_noise> @ imm = #0x47c
 8005abc: 4630         	mov	r0, r6
 8005abe: f7ff fe4b    	bl	0x8005758 <pq_slipstream::mlkem::ntt> @ imm = #-0x36a
 8005ac2: 2500         	movs	r5, #0x0
 8005ac4: ae23         	add	r6, sp, #0x8c
 8005ac6: 9c0f         	ldr	r4, [sp, #0x3c]
 8005ac8: 9500         	str	r5, [sp]
 8005aca: 9811         	ldr	r0, [sp, #0x44]
 8005acc: 9001         	str	r0, [sp, #0x4]
 8005ace: a8ff         	add	r0, sp, #0x3fc
 8005ad0: 3090         	adds	r0, #0x90
 8005ad2: aa13         	add	r2, sp, #0x4c
 8005ad4: 2320         	movs	r3, #0x20
 8005ad6: 4631         	mov	r1, r6
 8005ad8: f7ff fd1e    	bl	0x8005518 <pq_slipstream::mlkem::accum_matrix> @ imm = #-0x5c4
 8005adc: 9812         	ldr	r0, [sp, #0x48]
 8005ade: 1836         	adds	r6, r6, r0
 8005ae0: 4837         	ldr	r0, [pc, #0xdc]         @ 0x8005bc0 <pq_slipstream::mlkem::keygen+0x1a8>
 8005ae2: 1824         	adds	r4, r4, r0
 8005ae4: 1c6d         	adds	r5, r5, #0x1
 8005ae6: 2c00         	cmp	r4, #0x0
 8005ae8: d1ee         	bne	0x8005ac8 <pq_slipstream::mlkem::keygen+0xb0> @ imm = #-0x24
 8005aea: a8ff         	add	r0, sp, #0x3fc
 8005aec: 3090         	adds	r0, #0x90
 8005aee: 2180         	movs	r1, #0x80
 8005af0: 9a10         	ldr	r2, [sp, #0x40]
 8005af2: 8803         	ldrh	r3, [r0]
 8005af4: 7013         	strb	r3, [r2]
 8005af6: 8844         	ldrh	r4, [r0, #0x2]
 8005af8: 0925         	lsrs	r5, r4, #0x4
 8005afa: 7095         	strb	r5, [r2, #0x2]
 8005afc: 0a1b         	lsrs	r3, r3, #0x8
 8005afe: 0124         	lsls	r4, r4, #0x4
 8005b00: 431c         	orrs	r4, r3
 8005b02: 7054         	strb	r4, [r2, #0x1]
 8005b04: 1d00         	adds	r0, r0, #0x4
 8005b06: 1cd2         	adds	r2, r2, #0x3
 8005b08: 1e49         	subs	r1, r1, #0x1
 8005b0a: d1f2         	bne	0x8005af2 <pq_slipstream::mlkem::keygen+0xda> @ imm = #-0x1c
 8005b0c: 9e0a         	ldr	r6, [sp, #0x28]
 8005b0e: 01f0         	lsls	r0, r6, #0x7
 8005b10: 9910         	ldr	r1, [sp, #0x40]
 8005b12: 1809         	adds	r1, r1, r0
 8005b14: 9110         	str	r1, [sp, #0x40]
 8005b16: 9c12         	ldr	r4, [sp, #0x48]
 8005b18: 990e         	ldr	r1, [sp, #0x38]
 8005b1a: 1909         	adds	r1, r1, r4
 8005b1c: 9a0d         	ldr	r2, [sp, #0x34]
 8005b1e: 1812         	adds	r2, r2, r0
 8005b20: 9b0f         	ldr	r3, [sp, #0x3c]
 8005b22: 980c         	ldr	r0, [sp, #0x30]
 8005b24: 4298         	cmp	r0, r3
 8005b26: 9d0b         	ldr	r5, [sp, #0x2c]
 8005b28: d1a3         	bne	0x8005a72 <pq_slipstream::mlkem::keygen+0x5a> @ imm = #-0xba
 8005b2a: 0235         	lsls	r5, r6, #0x8
 8005b2c: 9805         	ldr	r0, [sp, #0x14]
 8005b2e: 1940         	adds	r0, r0, r5
 8005b30: a913         	add	r1, sp, #0x4c
 8005b32: 2220         	movs	r2, #0x20
 8005b34: 9211         	str	r2, [sp, #0x44]
 8005b36: 461e         	mov	r6, r3
 8005b38: f7fa fb19    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x59ce
 8005b3c: 9806         	ldr	r0, [sp, #0x18]
 8005b3e: 1940         	adds	r0, r0, r5
 8005b40: 2119         	movs	r1, #0x19
 8005b42: 9110         	str	r1, [sp, #0x40]
 8005b44: 014a         	lsls	r2, r1, #0x5
 8005b46: 9c05         	ldr	r4, [sp, #0x14]
 8005b48: 4621         	mov	r1, r4
 8005b4a: f7fa fb10    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x59e0
 8005b4e: 4632         	mov	r2, r6
 8005b50: 3ae0         	subs	r2, #0xe0
 8005b52: adff         	add	r5, sp, #0x3fc
 8005b54: 3590         	adds	r5, #0x90
 8005b56: 4628         	mov	r0, r5
 8005b58: 4621         	mov	r1, r4
 8005b5a: f001 fcae    	bl	0x80074ba <pq_slipstream::mlkem::keccak::h> @ imm = #0x195c
 8005b5e: 2031         	movs	r0, #0x31
 8005b60: 0140         	lsls	r0, r0, #0x5
 8005b62: 9c06         	ldr	r4, [sp, #0x18]
 8005b64: 1820         	adds	r0, r4, r0
 8005b66: 4629         	mov	r1, r5
 8005b68: 9d11         	ldr	r5, [sp, #0x44]
 8005b6a: 462a         	mov	r2, r5
 8005b6c: f7fa faff    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x5a02
 8005b70: 9810         	ldr	r0, [sp, #0x40]
 8005b72: 0180         	lsls	r0, r0, #0x6
 8005b74: 1820         	adds	r0, r4, r0
 8005b76: 9904         	ldr	r1, [sp, #0x10]
 8005b78: 462a         	mov	r2, r5
 8005b7a: f7fa faf8    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x5a10
 8005b7e: ac23         	add	r4, sp, #0x8c
 8005b80: 9d12         	ldr	r5, [sp, #0x48]
 8005b82: 4620         	mov	r0, r4
 8005b84: 4629         	mov	r1, r5
 8005b86: f7fa fb79    	bl	0x800027c <__aeabi_memclr> @ imm = #-0x590e
 8005b8a: 9809         	ldr	r0, [sp, #0x24]
 8005b8c: 0200         	lsls	r0, r0, #0x8
 8005b8e: 9908         	ldr	r1, [sp, #0x20]
 8005b90: 600c         	str	r4, [r1]
 8005b92: 6048         	str	r0, [r1, #0x4]
 8005b94: a8ff         	add	r0, sp, #0x3fc
 8005b96: 3090         	adds	r0, #0x90
 8005b98: 1964         	adds	r4, r4, r5
 8005b9a: 4809         	ldr	r0, [pc, #0x24]         @ 0x8005bc0 <pq_slipstream::mlkem::keygen+0x1a8>
 8005b9c: 1836         	adds	r6, r6, r0
 8005b9e: d1f0         	bne	0x8005b82 <pq_slipstream::mlkem::keygen+0x16a> @ imm = #-0x20
 8005ba0: ac13         	add	r4, sp, #0x4c
 8005ba2: 2540         	movs	r5, #0x40
 8005ba4: 4620         	mov	r0, r4
 8005ba6: 4629         	mov	r1, r5
 8005ba8: f7fa fb8a    	bl	0x80002c0 <__aeabi_memclr4> @ imm = #-0x58ec
 8005bac: 9524         	str	r5, [sp, #0x90]
 8005bae: 9423         	str	r4, [sp, #0x8c]
 8005bb0: a823         	add	r0, sp, #0x8c
 8005bb2: 1ffe         	subs	r6, r7, #0x7
 8005bb4: 3e05         	subs	r6, #0x5
 8005bb6: 46b5         	mov	sp, r6
 8005bb8: bdf0         	pop	{r4, r5, r6, r7, pc}
 8005bba: 46c0         	mov	r8, r8
 8005bbc: ce 84 00 08  	.word	0x080084ce
 8005bc0: 00 fe ff ff  	.word	0xfffffe00
 8005bc4: 74 f9 ff ff  	.word	0xfffff974

08005bc8 <pq_slipstream::mlkem::decrypt>:
 8005bc8: b5f0         	push	{r4, r5, r6, r7, lr}
 8005bca: af03         	add	r7, sp, #0xc
 8005bcc: b0ff         	sub	sp, #0x1fc
 8005bce: b0ff         	sub	sp, #0x1fc
 8005bd0: b08d         	sub	sp, #0x34
 8005bd2: acff         	add	r4, sp, #0x3fc
 8005bd4: 3428         	adds	r4, #0x28
 8005bd6: 9402         	str	r4, [sp, #0x8]
 8005bd8: 9306         	str	r3, [sp, #0x18]
 8005bda: 4614         	mov	r4, r2
 8005bdc: 9103         	str	r1, [sp, #0xc]
 8005bde: 9005         	str	r0, [sp, #0x14]
 8005be0: 2601         	movs	r6, #0x1
 8005be2: 0275         	lsls	r5, r6, #0x9
 8005be4: a809         	add	r0, sp, #0x24
 8005be6: 4629         	mov	r1, r5
 8005be8: f7fa fb6a    	bl	0x80002c0 <__aeabi_memclr4> @ imm = #-0x592c
 8005bec: a889         	add	r0, sp, #0x224
 8005bee: 4629         	mov	r1, r5
 8005bf0: f7fa fb66    	bl	0x80002c0 <__aeabi_memclr4> @ imm = #-0x5934
 8005bf4: 2003         	movs	r0, #0x3
 8005bf6: 01c1         	lsls	r1, r0, #0x7
 8005bf8: 9401         	str	r4, [sp, #0x4]
 8005bfa: 4620         	mov	r0, r4
 8005bfc: f7fa ff3c    	bl	0x8000a78 <__aeabi_uidivmod> @ imm = #-0x5188
 8005c00: 9004         	str	r0, [sp, #0x10]
 8005c02: 0230         	lsls	r0, r6, #0x8
 8005c04: 9007         	str	r0, [sp, #0x1c]
 8005c06: 2500         	movs	r5, #0x0
 8005c08: 9608         	str	r6, [sp, #0x20]
 8005c0a: 9c07         	ldr	r4, [sp, #0x1c]
 8005c0c: 4622         	mov	r2, r4
 8005c0e: 3240         	adds	r2, #0x40
 8005c10: 4610         	mov	r0, r2
 8005c12: 4368         	muls	r0, r5, r0
 8005c14: 9906         	ldr	r1, [sp, #0x18]
 8005c16: 1809         	adds	r1, r1, r0
 8005c18: ae89         	add	r6, sp, #0x224
 8005c1a: 230a         	movs	r3, #0xa
 8005c1c: 4630         	mov	r0, r6
 8005c1e: f7ff fd2b    	bl	0x8005678 <pq_slipstream::mlkem::decode_compressed> @ imm = #-0x5aa
 8005c22: 4630         	mov	r0, r6
 8005c24: f7ff fd98    	bl	0x8005758 <pq_slipstream::mlkem::ntt> @ imm = #-0x4d0
 8005c28: 3480         	adds	r4, #0x80
 8005c2a: 4620         	mov	r0, r4
 8005c2c: 4368         	muls	r0, r5, r0
 8005c2e: 9904         	ldr	r1, [sp, #0x10]
 8005c30: 428d         	cmp	r5, r1
 8005c32: d065         	beq	0x8005d00 <pq_slipstream::mlkem::decrypt+0x138> @ imm = #0xca
 8005c34: 9903         	ldr	r1, [sp, #0xc]
 8005c36: 180a         	adds	r2, r1, r0
 8005c38: a809         	add	r0, sp, #0x24
 8005c3a: a989         	add	r1, sp, #0x224
 8005c3c: 4623         	mov	r3, r4
 8005c3e: f7ff fce7    	bl	0x8005610 <pq_slipstream::mlkem::accum_packed> @ imm = #-0x632
 8005c42: 2501         	movs	r5, #0x1
 8005c44: 2600         	movs	r6, #0x0
 8005c46: 9908         	ldr	r1, [sp, #0x20]
 8005c48: 07c9         	lsls	r1, r1, #0x1f
 8005c4a: d1dd         	bne	0x8005c08 <pq_slipstream::mlkem::decrypt+0x40> @ imm = #-0x46
 8005c4c: a809         	add	r0, sp, #0x24
 8005c4e: f7ff fbe5    	bl	0x800541c <pq_slipstream::mlkem::inverse_ntt> @ imm = #-0x836
 8005c52: 2005         	movs	r0, #0x5
 8005c54: 01c0         	lsls	r0, r0, #0x7
 8005c56: 9906         	ldr	r1, [sp, #0x18]
 8005c58: 1809         	adds	r1, r1, r0
 8005c5a: a889         	add	r0, sp, #0x224
 8005c5c: 2280         	movs	r2, #0x80
 8005c5e: 2304         	movs	r3, #0x4
 8005c60: f7ff fd0a    	bl	0x8005678 <pq_slipstream::mlkem::decode_compressed> @ imm = #-0x5ec
 8005c64: 2120         	movs	r1, #0x20
 8005c66: 9805         	ldr	r0, [sp, #0x14]
 8005c68: f7fa fb08    	bl	0x800027c <__aeabi_memclr> @ imm = #-0x59f0
 8005c6c: 200d         	movs	r0, #0xd
 8005c6e: 9008         	str	r0, [sp, #0x20]
 8005c70: 0201         	lsls	r1, r0, #0x8
 8005c72: 2200         	movs	r2, #0x0
 8005c74: 4613         	mov	r3, r2
 8005c76: 9106         	str	r1, [sp, #0x18]
 8005c78: ac09         	add	r4, sp, #0x24
 8005c7a: 5aa4         	ldrh	r4, [r4, r2]
 8005c7c: ad89         	add	r5, sp, #0x224
 8005c7e: 5aad         	ldrh	r5, [r5, r2]
 8005c80: 194d         	adds	r5, r1, r5
 8005c82: 1b2c         	subs	r4, r5, r4
 8005c84: 4822         	ldr	r0, [pc, #0x88]         @ 0x8005d10 <pq_slipstream::mlkem::decrypt+0x148>
 8005c86: 1825         	adds	r5, r4, r0
 8005c88: b22e         	sxth	r6, r5
 8005c8a: 2e00         	cmp	r6, #0x0
 8005c8c: d500         	bpl	0x8005c90 <pq_slipstream::mlkem::decrypt+0xc8> @ imm = #0x0
 8005c8e: 1c65         	adds	r5, r4, #0x1
 8005c90: b2ac         	uxth	r4, r5
 8005c92: 0064         	lsls	r4, r4, #0x1
 8005c94: 9808         	ldr	r0, [sp, #0x20]
 8005c96: 01c5         	lsls	r5, r0, #0x7
 8005c98: 1964         	adds	r4, r4, r5
 8005c9a: 0a25         	lsrs	r5, r4, #0x8
 8005c9c: 481d         	ldr	r0, [pc, #0x74]         @ 0x8005d14 <pq_slipstream::mlkem::decrypt+0x14c>
 8005c9e: 4345         	muls	r5, r0, r5
 8005ca0: 0cad         	lsrs	r5, r5, #0x12
 8005ca2: 4e1d         	ldr	r6, [pc, #0x74]         @ 0x8005d18 <pq_slipstream::mlkem::decrypt+0x150>
 8005ca4: 436e         	muls	r6, r5, r6
 8005ca6: 1934         	adds	r4, r6, r4
 8005ca8: 1b0c         	subs	r4, r1, r4
 8005caa: 0be4         	lsrs	r4, r4, #0xf
 8005cac: 1964         	adds	r4, r4, r5
 8005cae: 2501         	movs	r5, #0x1
 8005cb0: 402c         	ands	r4, r5
 8005cb2: 2607         	movs	r6, #0x7
 8005cb4: 401e         	ands	r6, r3
 8005cb6: 40b4         	lsls	r4, r6
 8005cb8: 08de         	lsrs	r6, r3, #0x3
 8005cba: 9905         	ldr	r1, [sp, #0x14]
 8005cbc: 5d88         	ldrb	r0, [r1, r6]
 8005cbe: 4320         	orrs	r0, r4
 8005cc0: 5588         	strb	r0, [r1, r6]
 8005cc2: 9906         	ldr	r1, [sp, #0x18]
 8005cc4: 1c5b         	adds	r3, r3, #0x1
 8005cc6: 1c92         	adds	r2, r2, #0x2
 8005cc8: 026d         	lsls	r5, r5, #0x9
 8005cca: 42aa         	cmp	r2, r5
 8005ccc: d1d4         	bne	0x8005c78 <pq_slipstream::mlkem::decrypt+0xb0> @ imm = #-0x58
 8005cce: ae09         	add	r6, sp, #0x24
 8005cd0: 4630         	mov	r0, r6
 8005cd2: 4629         	mov	r1, r5
 8005cd4: f7fa faf4    	bl	0x80002c0 <__aeabi_memclr4> @ imm = #-0x5a18
 8005cd8: 9c02         	ldr	r4, [sp, #0x8]
 8005cda: 6026         	str	r6, [r4]
 8005cdc: 9807         	ldr	r0, [sp, #0x1c]
 8005cde: 6060         	str	r0, [r4, #0x4]
 8005ce0: a8ff         	add	r0, sp, #0x3fc
 8005ce2: 3028         	adds	r0, #0x28
 8005ce4: ae89         	add	r6, sp, #0x224
 8005ce6: 4630         	mov	r0, r6
 8005ce8: 4629         	mov	r1, r5
 8005cea: f7fa fae9    	bl	0x80002c0 <__aeabi_memclr4> @ imm = #-0x5a2e
 8005cee: 6026         	str	r6, [r4]
 8005cf0: 9807         	ldr	r0, [sp, #0x1c]
 8005cf2: 6060         	str	r0, [r4, #0x4]
 8005cf4: a8ff         	add	r0, sp, #0x3fc
 8005cf6: 3028         	adds	r0, #0x28
 8005cf8: 1ffe         	subs	r6, r7, #0x7
 8005cfa: 3e05         	subs	r6, #0x5
 8005cfc: 46b5         	mov	sp, r6
 8005cfe: bdf0         	pop	{r4, r5, r6, r7, pc}
 8005d00: 9907         	ldr	r1, [sp, #0x1c]
 8005d02: 1809         	adds	r1, r1, r0
 8005d04: 3180         	adds	r1, #0x80
 8005d06: 4b05         	ldr	r3, [pc, #0x14]         @ 0x8005d1c <pq_slipstream::mlkem::decrypt+0x154>
 8005d08: 9a01         	ldr	r2, [sp, #0x4]
 8005d0a: f002 f8cd    	bl	0x8007ea8 <core::slice::index::slice_index_fail> @ imm = #0x219a
 8005d0e: 46c0         	mov	r8, r8
 8005d10: 00 f3 ff ff  	.word	0xfffff300
 8005d14: be 4e 00 00  	.word	0x00004ebe
 8005d18: ff f2 00 00  	.word	0x0000f2ff
 8005d1c: 8c 89 00 08  	.word	0x0800898c

08005d20 <pq_slipstream::mlkem::encrypt>:
 8005d20: b5f0         	push	{r4, r5, r6, r7, lr}
 8005d22: af03         	add	r7, sp, #0xc
 8005d24: 4e82         	ldr	r6, [pc, #0x208]        @ 0x8005f30 <pq_slipstream::mlkem::encrypt+0x210>
 8005d26: 44b5         	add	sp, r6
 8005d28: 4c82         	ldr	r4, [pc, #0x208]        @ 0x8005f34 <pq_slipstream::mlkem::encrypt+0x214>
 8005d2a: 446c         	add	r4, sp, r4
 8005d2c: 940e         	str	r4, [sp, #0x38]
 8005d2e: 461e         	mov	r6, r3
 8005d30: 9206         	str	r2, [sp, #0x18]
 8005d32: 9105         	str	r1, [sp, #0x14]
 8005d34: 9009         	str	r0, [sp, #0x24]
 8005d36: 2001         	movs	r0, #0x1
 8005d38: 900f         	str	r0, [sp, #0x3c]
 8005d3a: 0245         	lsls	r5, r0, #0x9
 8005d3c: ac16         	add	r4, sp, #0x58
 8005d3e: 4620         	mov	r0, r4
 8005d40: 4629         	mov	r1, r5
 8005d42: f7fa fabd    	bl	0x80002c0 <__aeabi_memclr4> @ imm = #-0x5a86
 8005d46: 1960         	adds	r0, r4, r5
 8005d48: 9514         	str	r5, [sp, #0x50]
 8005d4a: 4629         	mov	r1, r5
 8005d4c: f7fa fab8    	bl	0x80002c0 <__aeabi_memclr4> @ imm = #-0x5a90
 8005d50: 68ba         	ldr	r2, [r7, #0x8]
 8005d52: 4620         	mov	r0, r4
 8005d54: 960d         	str	r6, [sp, #0x34]
 8005d56: 4631         	mov	r1, r6
 8005d58: 920c         	str	r2, [sp, #0x30]
 8005d5a: f7ff fcdb    	bl	0x8005714 <pq_slipstream::mlkem::sample_ntt_vector> @ imm = #-0x64a
 8005d5e: 9a05         	ldr	r2, [sp, #0x14]
 8005d60: 2303         	movs	r3, #0x3
 8005d62: 0218         	lsls	r0, r3, #0x8
 8005d64: 0a11         	lsrs	r1, r2, #0x8
 8005d66: 2902         	cmp	r1, #0x2
 8005d68: d800         	bhi	0x8005d6c <pq_slipstream::mlkem::encrypt+0x4c> @ imm = #0x0
 8005d6a: e0d1         	b	0x8005f10 <pq_slipstream::mlkem::encrypt+0x1f0> @ imm = #0x1a2
 8005d6c: 9304         	str	r3, [sp, #0x10]
 8005d6e: 68f9         	ldr	r1, [r7, #0xc]
 8005d70: 910a         	str	r1, [sp, #0x28]
 8005d72: 2105         	movs	r1, #0x5
 8005d74: 0189         	lsls	r1, r1, #0x6
 8005d76: 2300         	movs	r3, #0x0
 8005d78: 9c0e         	ldr	r4, [sp, #0x38]
 8005d7a: 60a3         	str	r3, [r4, #0x8]
 8005d7c: 60e1         	str	r1, [r4, #0xc]
 8005d7e: 4966         	ldr	r1, [pc, #0x198]        @ 0x8005f18 <pq_slipstream::mlkem::encrypt+0x1f8>
 8005d80: 1851         	adds	r1, r2, r1
 8005d82: 9113         	str	r1, [sp, #0x4c]
 8005d84: 9909         	ldr	r1, [sp, #0x24]
 8005d86: 1808         	adds	r0, r1, r0
 8005d88: 9012         	str	r0, [sp, #0x48]
 8005d8a: 486a         	ldr	r0, [pc, #0x1a8]        @ 0x8005f34 <pq_slipstream::mlkem::encrypt+0x214>
 8005d8c: 4468         	add	r0, sp, r0
 8005d8e: 3008         	adds	r0, #0x8
 8005d90: 9007         	str	r0, [sp, #0x1c]
 8005d92: 980f         	ldr	r0, [sp, #0x3c]
 8005d94: 0285         	lsls	r5, r0, #0xa
 8005d96: 4619         	mov	r1, r3
 8005d98: 9308         	str	r3, [sp, #0x20]
 8005d9a: 9315         	str	r3, [sp, #0x54]
 8005d9c: 950b         	str	r5, [sp, #0x2c]
 8005d9e: 9111         	str	r1, [sp, #0x44]
 8005da0: 9815         	ldr	r0, [sp, #0x54]
 8005da2: 0080         	lsls	r0, r0, #0x2
 8005da4: 9907         	ldr	r1, [sp, #0x1c]
 8005da6: 5808         	ldr	r0, [r1, r0]
 8005da8: 9010         	str	r0, [sp, #0x40]
 8005daa: a8ff         	add	r0, sp, #0x3fc
 8005dac: 305c         	adds	r0, #0x5c
 8005dae: 9914         	ldr	r1, [sp, #0x50]
 8005db0: f7fa fa86    	bl	0x80002c0 <__aeabi_memclr4> @ imm = #-0x5af4
 8005db4: ae16         	add	r6, sp, #0x58
 8005db6: 9c08         	ldr	r4, [sp, #0x20]
 8005db8: 9815         	ldr	r0, [sp, #0x54]
 8005dba: 9000         	str	r0, [sp]
 8005dbc: 9401         	str	r4, [sp, #0x4]
 8005dbe: a8ff         	add	r0, sp, #0x3fc
 8005dc0: 305c         	adds	r0, #0x5c
 8005dc2: 4631         	mov	r1, r6
 8005dc4: 9a12         	ldr	r2, [sp, #0x48]
 8005dc6: 9b13         	ldr	r3, [sp, #0x4c]
 8005dc8: f7ff fba6    	bl	0x8005518 <pq_slipstream::mlkem::accum_matrix> @ imm = #-0x8b4
 8005dcc: 9814         	ldr	r0, [sp, #0x50]
 8005dce: 1836         	adds	r6, r6, r0
 8005dd0: 4852         	ldr	r0, [pc, #0x148]        @ 0x8005f1c <pq_slipstream::mlkem::encrypt+0x1fc>
 8005dd2: 182d         	adds	r5, r5, r0
 8005dd4: 1c64         	adds	r4, r4, #0x1
 8005dd6: 2d00         	cmp	r5, #0x0
 8005dd8: d1ee         	bne	0x8005db8 <pq_slipstream::mlkem::encrypt+0x98> @ imm = #-0x24
 8005dda: aeff         	add	r6, sp, #0x3fc
 8005ddc: 365c         	adds	r6, #0x5c
 8005dde: 4630         	mov	r0, r6
 8005de0: f7ff fb1c    	bl	0x800541c <pq_slipstream::mlkem::inverse_ntt> @ imm = #-0x9c8
 8005de4: 2402         	movs	r4, #0x2
 8005de6: 9400         	str	r4, [sp]
 8005de8: 9b15         	ldr	r3, [sp, #0x54]
 8005dea: 4323         	orrs	r3, r4
 8005dec: 4630         	mov	r0, r6
 8005dee: 990d         	ldr	r1, [sp, #0x34]
 8005df0: 9a0c         	ldr	r2, [sp, #0x30]
 8005df2: f000 f8a1    	bl	0x8005f38 <pq_slipstream::mlkem::add_noise> @ imm = #0x142
 8005df6: 230a         	movs	r3, #0xa
 8005df8: 980a         	ldr	r0, [sp, #0x28]
 8005dfa: 9910         	ldr	r1, [sp, #0x40]
 8005dfc: 4632         	mov	r2, r6
 8005dfe: f7fb faa3    	bl	0x8001348 <<pq_slipstream::mlkem::CipherSink>::encode> @ imm = #-0x4aba
 8005e02: 9811         	ldr	r0, [sp, #0x44]
 8005e04: 07c0         	lsls	r0, r0, #0x1f
 8005e06: 980f         	ldr	r0, [sp, #0x3c]
 8005e08: 4601         	mov	r1, r0
 8005e0a: 9015         	str	r0, [sp, #0x54]
 8005e0c: 9d0b         	ldr	r5, [sp, #0x2c]
 8005e0e: d0c6         	beq	0x8005d9e <pq_slipstream::mlkem::encrypt+0x7e> @ imm = #-0x74
 8005e10: 9411         	str	r4, [sp, #0x44]
 8005e12: 2001         	movs	r0, #0x1
 8005e14: 9012         	str	r0, [sp, #0x48]
 8005e16: 0241         	lsls	r1, r0, #0x9
 8005e18: a8ff         	add	r0, sp, #0x3fc
 8005e1a: 305c         	adds	r0, #0x5c
 8005e1c: 9115         	str	r1, [sp, #0x54]
 8005e1e: f7fa fa4f    	bl	0x80002c0 <__aeabi_memclr4> @ imm = #-0x5b62
 8005e22: 9804         	ldr	r0, [sp, #0x10]
 8005e24: 01c4         	lsls	r4, r0, #0x7
 8005e26: 9805         	ldr	r0, [sp, #0x14]
 8005e28: 4621         	mov	r1, r4
 8005e2a: f7fa fe25    	bl	0x8000a78 <__aeabi_uidivmod> @ imm = #-0x53b6
 8005e2e: 4623         	mov	r3, r4
 8005e30: 4360         	muls	r0, r4, r0
 8005e32: 1900         	adds	r0, r0, r4
 8005e34: 9013         	str	r0, [sp, #0x4c]
 8005e36: 2000         	movs	r0, #0x0
 8005e38: a916         	add	r1, sp, #0x58
 8005e3a: 9414         	str	r4, [sp, #0x50]
 8005e3c: 18c4         	adds	r4, r0, r3
 8005e3e: 9a13         	ldr	r2, [sp, #0x4c]
 8005e40: 42a2         	cmp	r2, r4
 8005e42: d060         	beq	0x8005f06 <pq_slipstream::mlkem::encrypt+0x1e6> @ imm = #0xc0
 8005e44: 4a35         	ldr	r2, [pc, #0xd4]         @ 0x8005f1c <pq_slipstream::mlkem::encrypt+0x1fc>
 8005e46: 18ad         	adds	r5, r5, r2
 8005e48: 9a15         	ldr	r2, [sp, #0x54]
 8005e4a: 188e         	adds	r6, r1, r2
 8005e4c: 9a09         	ldr	r2, [sp, #0x24]
 8005e4e: 1812         	adds	r2, r2, r0
 8005e50: a8ff         	add	r0, sp, #0x3fc
 8005e52: 305c         	adds	r0, #0x5c
 8005e54: 9b14         	ldr	r3, [sp, #0x50]
 8005e56: f7ff fbdb    	bl	0x8005610 <pq_slipstream::mlkem::accum_packed> @ imm = #-0x84a
 8005e5a: 9b14         	ldr	r3, [sp, #0x50]
 8005e5c: 2d00         	cmp	r5, #0x0
 8005e5e: 4631         	mov	r1, r6
 8005e60: 4620         	mov	r0, r4
 8005e62: d1eb         	bne	0x8005e3c <pq_slipstream::mlkem::encrypt+0x11c> @ imm = #-0x2a
 8005e64: acff         	add	r4, sp, #0x3fc
 8005e66: 345c         	adds	r4, #0x5c
 8005e68: 4620         	mov	r0, r4
 8005e6a: f7ff fad7    	bl	0x800541c <pq_slipstream::mlkem::inverse_ntt> @ imm = #-0xa52
 8005e6e: 9811         	ldr	r0, [sp, #0x44]
 8005e70: 9000         	str	r0, [sp]
 8005e72: 2304         	movs	r3, #0x4
 8005e74: 4620         	mov	r0, r4
 8005e76: 990d         	ldr	r1, [sp, #0x34]
 8005e78: 9a0c         	ldr	r2, [sp, #0x30]
 8005e7a: f000 f85d    	bl	0x8005f38 <pq_slipstream::mlkem::add_noise> @ imm = #0xba
 8005e7e: 2000         	movs	r0, #0x0
 8005e80: 4a28         	ldr	r2, [pc, #0xa0]         @ 0x8005f24 <pq_slipstream::mlkem::encrypt+0x204>
 8005e82: 4603         	mov	r3, r0
 8005e84: 2107         	movs	r1, #0x7
 8005e86: 4001         	ands	r1, r0
 8005e88: 08c4         	lsrs	r4, r0, #0x3
 8005e8a: 9d06         	ldr	r5, [sp, #0x18]
 8005e8c: 5d2d         	ldrb	r5, [r5, r4]
 8005e8e: 40cd         	lsrs	r5, r1
 8005e90: 9912         	ldr	r1, [sp, #0x48]
 8005e92: 400d         	ands	r5, r1
 8005e94: 4922         	ldr	r1, [pc, #0x88]         @ 0x8005f20 <pq_slipstream::mlkem::encrypt+0x200>
 8005e96: 434d         	muls	r5, r1, r5
 8005e98: acff         	add	r4, sp, #0x3fc
 8005e9a: 345c         	adds	r4, #0x5c
 8005e9c: 5ae1         	ldrh	r1, [r4, r3]
 8005e9e: 186d         	adds	r5, r5, r1
 8005ea0: 18a9         	adds	r1, r5, r2
 8005ea2: b20e         	sxth	r6, r1
 8005ea4: 2e00         	cmp	r6, #0x0
 8005ea6: d400         	bmi	0x8005eaa <pq_slipstream::mlkem::encrypt+0x18a> @ imm = #0x0
 8005ea8: 460d         	mov	r5, r1
 8005eaa: 52e5         	strh	r5, [r4, r3]
 8005eac: 1c40         	adds	r0, r0, #0x1
 8005eae: 1c9b         	adds	r3, r3, #0x2
 8005eb0: 9915         	ldr	r1, [sp, #0x54]
 8005eb2: 4299         	cmp	r1, r3
 8005eb4: d1e6         	bne	0x8005e84 <pq_slipstream::mlkem::encrypt+0x164> @ imm = #-0x34
 8005eb6: 9915         	ldr	r1, [sp, #0x54]
 8005eb8: 3180         	adds	r1, #0x80
 8005eba: aaff         	add	r2, sp, #0x3fc
 8005ebc: 325c         	adds	r2, #0x5c
 8005ebe: 2304         	movs	r3, #0x4
 8005ec0: 980a         	ldr	r0, [sp, #0x28]
 8005ec2: f7fb fa41    	bl	0x8001348 <<pq_slipstream::mlkem::CipherSink>::encode> @ imm = #-0x4b7e
 8005ec6: ad16         	add	r5, sp, #0x58
 8005ec8: 9e0b         	ldr	r6, [sp, #0x2c]
 8005eca: 4628         	mov	r0, r5
 8005ecc: 9915         	ldr	r1, [sp, #0x54]
 8005ece: f7fa f9d5    	bl	0x800027c <__aeabi_memclr> @ imm = #-0x5c56
 8005ed2: 9915         	ldr	r1, [sp, #0x54]
 8005ed4: 9c14         	ldr	r4, [sp, #0x50]
 8005ed6: 3c80         	subs	r4, #0x80
 8005ed8: 980e         	ldr	r0, [sp, #0x38]
 8005eda: 6005         	str	r5, [r0]
 8005edc: 6044         	str	r4, [r0, #0x4]
 8005ede: 4815         	ldr	r0, [pc, #0x54]         @ 0x8005f34 <pq_slipstream::mlkem::encrypt+0x214>
 8005ee0: 4468         	add	r0, sp, r0
 8005ee2: 186d         	adds	r5, r5, r1
 8005ee4: 480d         	ldr	r0, [pc, #0x34]         @ 0x8005f1c <pq_slipstream::mlkem::encrypt+0x1fc>
 8005ee6: 1836         	adds	r6, r6, r0
 8005ee8: d1ef         	bne	0x8005eca <pq_slipstream::mlkem::encrypt+0x1aa> @ imm = #-0x22
 8005eea: adff         	add	r5, sp, #0x3fc
 8005eec: 355c         	adds	r5, #0x5c
 8005eee: 4628         	mov	r0, r5
 8005ef0: f7fa f9e6    	bl	0x80002c0 <__aeabi_memclr4> @ imm = #-0x5c34
 8005ef4: 980e         	ldr	r0, [sp, #0x38]
 8005ef6: 6005         	str	r5, [r0]
 8005ef8: 6044         	str	r4, [r0, #0x4]
 8005efa: 480e         	ldr	r0, [pc, #0x38]         @ 0x8005f34 <pq_slipstream::mlkem::encrypt+0x214>
 8005efc: 4468         	add	r0, sp, r0
 8005efe: 1ffe         	subs	r6, r7, #0x7
 8005f00: 3e05         	subs	r6, #0x5
 8005f02: 46b5         	mov	sp, r6
 8005f04: bdf0         	pop	{r4, r5, r6, r7, pc}
 8005f06: 18c1         	adds	r1, r0, r3
 8005f08: 4b07         	ldr	r3, [pc, #0x1c]         @ 0x8005f28 <pq_slipstream::mlkem::encrypt+0x208>
 8005f0a: 9a05         	ldr	r2, [sp, #0x14]
 8005f0c: f001 ffcc    	bl	0x8007ea8 <core::slice::index::slice_index_fail> @ imm = #0x1f98
 8005f10: 4b06         	ldr	r3, [pc, #0x18]         @ 0x8005f2c <pq_slipstream::mlkem::encrypt+0x20c>
 8005f12: 4611         	mov	r1, r2
 8005f14: f001 ffc8    	bl	0x8007ea8 <core::slice::index::slice_index_fail> @ imm = #0x1f90
 8005f18: 00 fd ff ff  	.word	0xfffffd00
 8005f1c: 00 fe ff ff  	.word	0xfffffe00
 8005f20: 81 06 00 00  	.word	0x00000681
 8005f24: ff f2 ff ff  	.word	0xfffff2ff
 8005f28: ac 89 00 08  	.word	0x080089ac
 8005f2c: 9c 89 00 08  	.word	0x0800899c
 8005f30: 94 f9 ff ff  	.word	0xfffff994
 8005f34: 58 06 00 00  	.word	0x00000658

08005f38 <pq_slipstream::mlkem::add_noise>:
 8005f38: b5f0         	push	{r4, r5, r6, r7, lr}
 8005f3a: af03         	add	r7, sp, #0xc
 8005f3c: b0c1         	sub	sp, #0x104
 8005f3e: 9305         	str	r3, [sp, #0x14]
 8005f40: 9206         	str	r2, [sp, #0x18]
 8005f42: 9107         	str	r1, [sp, #0x1c]
 8005f44: 4604         	mov	r4, r0
 8005f46: ae08         	add	r6, sp, #0x20
 8005f48: 21c8         	movs	r1, #0xc8
 8005f4a: 4630         	mov	r0, r6
 8005f4c: f7fa f9da    	bl	0x8000304 <__aeabi_memclr8> @ imm = #-0x5c4c
 8005f50: 4630         	mov	r0, r6
 8005f52: 30c8         	adds	r0, #0xc8
 8005f54: 2500         	movs	r5, #0x0
 8005f56: 6045         	str	r5, [r0, #0x4]
 8005f58: 2088         	movs	r0, #0x88
 8005f5a: 903a         	str	r0, [sp, #0xe8]
 8005f5c: a840         	add	r0, sp, #0x100
 8005f5e: 9905         	ldr	r1, [sp, #0x14]
 8005f60: 7001         	strb	r1, [r0]
 8005f62: 903e         	str	r0, [sp, #0xf8]
 8005f64: 9806         	ldr	r0, [sp, #0x18]
 8005f66: 903d         	str	r0, [sp, #0xf4]
 8005f68: 9807         	ldr	r0, [sp, #0x1c]
 8005f6a: 903c         	str	r0, [sp, #0xf0]
 8005f6c: 2001         	movs	r0, #0x1
 8005f6e: 9006         	str	r0, [sp, #0x18]
 8005f70: 903f         	str	r0, [sp, #0xfc]
 8005f72: 211f         	movs	r1, #0x1f
 8005f74: aa3c         	add	r2, sp, #0xf0
 8005f76: 2302         	movs	r3, #0x2
 8005f78: 4630         	mov	r0, r6
 8005f7a: f7fd fb3b    	bl	0x80035f4 <<pq_slipstream::mlkem::keccak::Sponge>::absorb> @ imm = #-0x298a
 8005f7e: 1df8         	adds	r0, r7, #0x7
 8005f80: 3001         	adds	r0, #0x1
 8005f82: 7801         	ldrb	r1, [r0]
 8005f84: 43e8         	mvns	r0, r5
 8005f86: 4088         	lsls	r0, r1
 8005f88: 43c0         	mvns	r0, r0
 8005f8a: 9007         	str	r0, [sp, #0x1c]
 8005f8c: 9103         	str	r1, [sp, #0xc]
 8005f8e: 0048         	lsls	r0, r1, #0x1
 8005f90: 9002         	str	r0, [sp, #0x8]
 8005f92: b2c0         	uxtb	r0, r0
 8005f94: 9906         	ldr	r1, [sp, #0x18]
 8005f96: 0249         	lsls	r1, r1, #0x9
 8005f98: 462e         	mov	r6, r5
 8005f9a: 9001         	str	r0, [sp, #0x4]
 8005f9c: 9406         	str	r4, [sp, #0x18]
 8005f9e: b2f4         	uxtb	r4, r6
 8005fa0: 4284         	cmp	r4, r0
 8005fa2: 9105         	str	r1, [sp, #0x14]
 8005fa4: d207         	bhs	0x8005fb6 <pq_slipstream::mlkem::add_noise+0x7e> @ imm = #0xe
 8005fa6: a808         	add	r0, sp, #0x20
 8005fa8: f7fd fafe    	bl	0x80035a8 <<pq_slipstream::mlkem::keccak::Sponge>::byte> @ imm = #-0x2a04
 8005fac: b2c0         	uxtb	r0, r0
 8005fae: 40a0         	lsls	r0, r4
 8005fb0: 4328         	orrs	r0, r5
 8005fb2: 3608         	adds	r6, #0x8
 8005fb4: e000         	b	0x8005fb8 <pq_slipstream::mlkem::add_noise+0x80> @ imm = #0x0
 8005fb6: 4628         	mov	r0, r5
 8005fb8: 4601         	mov	r1, r0
 8005fba: 9a07         	ldr	r2, [sp, #0x1c]
 8005fbc: 4011         	ands	r1, r2
 8005fbe: 084a         	lsrs	r2, r1, #0x1
 8005fc0: 4b29         	ldr	r3, [pc, #0xa4]         @ 0x8006068 <pq_slipstream::mlkem::add_noise+0x130>
 8005fc2: 401a         	ands	r2, r3
 8005fc4: 1a89         	subs	r1, r1, r2
 8005fc6: 088a         	lsrs	r2, r1, #0x2
 8005fc8: 4b28         	ldr	r3, [pc, #0xa0]         @ 0x800606c <pq_slipstream::mlkem::add_noise+0x134>
 8005fca: 4019         	ands	r1, r3
 8005fcc: 401a         	ands	r2, r3
 8005fce: 1889         	adds	r1, r1, r2
 8005fd0: 090a         	lsrs	r2, r1, #0x4
 8005fd2: 188b         	adds	r3, r1, r2
 8005fd4: 210f         	movs	r1, #0xf
 8005fd6: 461c         	mov	r4, r3
 8005fd8: 400c         	ands	r4, r1
 8005fda: 020a         	lsls	r2, r1, #0x8
 8005fdc: 4013         	ands	r3, r2
 8005fde: 0a1b         	lsrs	r3, r3, #0x8
 8005fe0: 18e3         	adds	r3, r4, r3
 8005fe2: 4c1f         	ldr	r4, [pc, #0x7c]         @ 0x8006060 <pq_slipstream::mlkem::add_noise+0x128>
 8005fe4: 191b         	adds	r3, r3, r4
 8005fe6: 9304         	str	r3, [sp, #0x10]
 8005fe8: b285         	uxth	r5, r0
 8005fea: 4628         	mov	r0, r5
 8005fec: 9c03         	ldr	r4, [sp, #0xc]
 8005fee: 40e0         	lsrs	r0, r4
 8005ff0: 9b07         	ldr	r3, [sp, #0x1c]
 8005ff2: 4018         	ands	r0, r3
 8005ff4: 0844         	lsrs	r4, r0, #0x1
 8005ff6: 4b1c         	ldr	r3, [pc, #0x70]         @ 0x8006068 <pq_slipstream::mlkem::add_noise+0x130>
 8005ff8: 401c         	ands	r4, r3
 8005ffa: 1b00         	subs	r0, r0, r4
 8005ffc: 0884         	lsrs	r4, r0, #0x2
 8005ffe: 4b1b         	ldr	r3, [pc, #0x6c]         @ 0x800606c <pq_slipstream::mlkem::add_noise+0x134>
 8006000: 4018         	ands	r0, r3
 8006002: 401c         	ands	r4, r3
 8006004: 1900         	adds	r0, r0, r4
 8006006: 0904         	lsrs	r4, r0, #0x4
 8006008: 1900         	adds	r0, r0, r4
 800600a: 4001         	ands	r1, r0
 800600c: 4010         	ands	r0, r2
 800600e: 0a00         	lsrs	r0, r0, #0x8
 8006010: 1808         	adds	r0, r1, r0
 8006012: 9904         	ldr	r1, [sp, #0x10]
 8006014: 1a08         	subs	r0, r1, r0
 8006016: 4912         	ldr	r1, [pc, #0x48]         @ 0x8006060 <pq_slipstream::mlkem::add_noise+0x128>
 8006018: 4288         	cmp	r0, r1
 800601a: d303         	blo	0x8006024 <pq_slipstream::mlkem::add_noise+0xec> @ imm = #0x6
 800601c: 4a11         	ldr	r2, [pc, #0x44]         @ 0x8006064 <pq_slipstream::mlkem::add_noise+0x12c>
 800601e: 1880         	adds	r0, r0, r2
 8006020: 9c06         	ldr	r4, [sp, #0x18]
 8006022: e001         	b	0x8006028 <pq_slipstream::mlkem::add_noise+0xf0> @ imm = #0x2
 8006024: 9c06         	ldr	r4, [sp, #0x18]
 8006026: 4a0f         	ldr	r2, [pc, #0x3c]         @ 0x8006064 <pq_slipstream::mlkem::add_noise+0x12c>
 8006028: 8821         	ldrh	r1, [r4]
 800602a: 1840         	adds	r0, r0, r1
 800602c: 1881         	adds	r1, r0, r2
 800602e: b20a         	sxth	r2, r1
 8006030: 2a00         	cmp	r2, #0x0
 8006032: 9a05         	ldr	r2, [sp, #0x14]
 8006034: d400         	bmi	0x8006038 <pq_slipstream::mlkem::add_noise+0x100> @ imm = #0x0
 8006036: 4608         	mov	r0, r1
 8006038: 8020         	strh	r0, [r4]
 800603a: 9802         	ldr	r0, [sp, #0x8]
 800603c: 1a36         	subs	r6, r6, r0
 800603e: 9801         	ldr	r0, [sp, #0x4]
 8006040: 40c5         	lsrs	r5, r0
 8006042: 1ca4         	adds	r4, r4, #0x2
 8006044: 1e91         	subs	r1, r2, #0x2
 8006046: d1a9         	bne	0x8005f9c <pq_slipstream::mlkem::add_noise+0x64> @ imm = #-0xae
 8006048: ac08         	add	r4, sp, #0x20
 800604a: 21c8         	movs	r1, #0xc8
 800604c: 4620         	mov	r0, r4
 800604e: f7fa f959    	bl	0x8000304 <__aeabi_memclr8> @ imm = #-0x5d4e
 8006052: 2019         	movs	r0, #0x19
 8006054: 903d         	str	r0, [sp, #0xf4]
 8006056: 943c         	str	r4, [sp, #0xf0]
 8006058: a83c         	add	r0, sp, #0xf0
 800605a: b041         	add	sp, #0x104
 800605c: bdf0         	pop	{r4, r5, r6, r7, pc}
 800605e: 46c0         	mov	r8, r8
 8006060: 01 0d 00 00  	.word	0x00000d01
 8006064: ff f2 00 00  	.word	0x0000f2ff
 8006068: 55 55 00 00  	.word	0x00005555
 800606c: 33 33 00 00  	.word	0x00003333

08006070 <pq_slipstream::traffic::receipt>:
 8006070: b5f0         	push	{r4, r5, r6, r7, lr}
 8006072: af03         	add	r7, sp, #0xc
 8006074: b097         	sub	sp, #0x5c
 8006076: 4616         	mov	r6, r2
 8006078: 9102         	str	r1, [sp, #0x8]
 800607a: 9004         	str	r0, [sp, #0x10]
 800607c: ad05         	add	r5, sp, #0x14
 800607e: 1d6c         	adds	r4, r5, #0x5
 8006080: 2110         	movs	r1, #0x10
 8006082: 9103         	str	r1, [sp, #0xc]
 8006084: 4620         	mov	r0, r4
 8006086: f7fa f8f9    	bl	0x800027c <__aeabi_memclr> @ imm = #-0x5e0e
 800608a: ba30         	rev	r0, r6
 800608c: 0e01         	lsrs	r1, r0, #0x18
 800608e: 7129         	strb	r1, [r5, #0x4]
 8006090: 0c01         	lsrs	r1, r0, #0x10
 8006092: 70e9         	strb	r1, [r5, #0x3]
 8006094: 0a01         	lsrs	r1, r0, #0x8
 8006096: 70a9         	strb	r1, [r5, #0x2]
 8006098: 7068         	strb	r0, [r5, #0x1]
 800609a: 200c         	movs	r0, #0xc
 800609c: 7028         	strb	r0, [r5]
 800609e: 2005         	movs	r0, #0x5
 80060a0: 9016         	str	r0, [sp, #0x58]
 80060a2: 9515         	str	r5, [sp, #0x54]
 80060a4: 200d         	movs	r0, #0xd
 80060a6: 9014         	str	r0, [sp, #0x50]
 80060a8: 480b         	ldr	r0, [pc, #0x2c]         @ 0x80060d8 <pq_slipstream::traffic::receipt+0x68>
 80060aa: 9013         	str	r0, [sp, #0x4c]
 80060ac: 2002         	movs	r0, #0x2
 80060ae: 9000         	str	r0, [sp]
 80060b0: ae0b         	add	r6, sp, #0x2c
 80060b2: 2220         	movs	r2, #0x20
 80060b4: ab13         	add	r3, sp, #0x4c
 80060b6: 4630         	mov	r0, r6
 80060b8: 9902         	ldr	r1, [sp, #0x8]
 80060ba: f000 fca9    	bl	0x8006a10 <pq_slipstream::primitives::hash::hmac_parts> @ imm = #0x952
 80060be: 4620         	mov	r0, r4
 80060c0: 4631         	mov	r1, r6
 80060c2: 9a03         	ldr	r2, [sp, #0xc]
 80060c4: f7fa f853    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x5f5a
 80060c8: 2215         	movs	r2, #0x15
 80060ca: 9804         	ldr	r0, [sp, #0x10]
 80060cc: 4629         	mov	r1, r5
 80060ce: f7fa f84e    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x5f64
 80060d2: b017         	add	sp, #0x5c
 80060d4: bdf0         	pop	{r4, r5, r6, r7, pc}
 80060d6: 46c0         	mov	r8, r8
 80060d8: d4 89 00 08  	.word	0x080089d4

080060dc <pq_slipstream::handshake::check_rank>:
 80060dc: b5f0         	push	{r4, r5, r6, r7, lr}
 80060de: af03         	add	r7, sp, #0xc
 80060e0: b085         	sub	sp, #0x14
 80060e2: 461c         	mov	r4, r3
 80060e4: 4606         	mov	r6, r0
 80060e6: 68f8         	ldr	r0, [r7, #0xc]
 80060e8: 68bb         	ldr	r3, [r7, #0x8]
 80060ea: 2800         	cmp	r0, #0x0
 80060ec: d019         	beq	0x8006122 <pq_slipstream::handshake::check_rank+0x46> @ imm = #0x32
 80060ee: 4635         	mov	r5, r6
 80060f0: b2e6         	uxtb	r6, r4
 80060f2: 9102         	str	r1, [sp, #0x8]
 80060f4: 4611         	mov	r1, r2
 80060f6: 4622         	mov	r2, r4
 80060f8: 781c         	ldrb	r4, [r3]
 80060fa: 42b4         	cmp	r4, r6
 80060fc: 4614         	mov	r4, r2
 80060fe: 460a         	mov	r2, r1
 8006100: 9902         	ldr	r1, [sp, #0x8]
 8006102: 462e         	mov	r6, r5
 8006104: d10d         	bne	0x8006122 <pq_slipstream::handshake::check_rank+0x46> @ imm = #0x1a
 8006106: 9000         	str	r0, [sp]
 8006108: a803         	add	r0, sp, #0xc
 800610a: 4622         	mov	r2, r4
 800610c: f7fd fb7c    	bl	0x8003808 <<pq_slipstream::wire::Admission>::check> @ imm = #-0x2908
 8006110: 9803         	ldr	r0, [sp, #0xc]
 8006112: 2800         	cmp	r0, #0x0
 8006114: d01a         	beq	0x800614c <pq_slipstream::handshake::check_rank+0x70> @ imm = #0x34
 8006116: 9804         	ldr	r0, [sp, #0x10]
 8006118: 2800         	cmp	r0, #0x0
 800611a: d115         	bne	0x8006148 <pq_slipstream::handshake::check_rank+0x6c> @ imm = #0x2a
 800611c: 2000         	movs	r0, #0x0
 800611e: 6070         	str	r0, [r6, #0x4]
 8006120: e017         	b	0x8006152 <pq_slipstream::handshake::check_rank+0x76> @ imm = #0x2e
 8006122: 693c         	ldr	r4, [r7, #0x10]
 8006124: 9000         	str	r0, [sp]
 8006126: 9401         	str	r4, [sp, #0x4]
 8006128: ad03         	add	r5, sp, #0xc
 800612a: 4628         	mov	r0, r5
 800612c: f000 f814    	bl	0x8006158 <pq_slipstream::handshake::check_bitmap> @ imm = #0x28
 8006130: 7828         	ldrb	r0, [r5]
 8006132: 2800         	cmp	r0, #0x0
 8006134: d002         	beq	0x800613c <pq_slipstream::handshake::check_rank+0x60> @ imm = #0x4
 8006136: a803         	add	r0, sp, #0xc
 8006138: 7840         	ldrb	r0, [r0, #0x1]
 800613a: e008         	b	0x800614e <pq_slipstream::handshake::check_rank+0x72> @ imm = #0x10
 800613c: 9804         	ldr	r0, [sp, #0x10]
 800613e: 2800         	cmp	r0, #0x0
 8006140: d002         	beq	0x8006148 <pq_slipstream::handshake::check_rank+0x6c> @ imm = #0x4
 8006142: 6070         	str	r0, [r6, #0x4]
 8006144: 2000         	movs	r0, #0x0
 8006146: e004         	b	0x8006152 <pq_slipstream::handshake::check_rank+0x76> @ imm = #0x8
 8006148: 2000         	movs	r0, #0x0
 800614a: e000         	b	0x800614e <pq_slipstream::handshake::check_rank+0x72> @ imm = #0x0
 800614c: 9804         	ldr	r0, [sp, #0x10]
 800614e: 7070         	strb	r0, [r6, #0x1]
 8006150: 2001         	movs	r0, #0x1
 8006152: 7030         	strb	r0, [r6]
 8006154: b005         	add	sp, #0x14
 8006156: bdf0         	pop	{r4, r5, r6, r7, pc}

08006158 <pq_slipstream::handshake::check_bitmap>:
 8006158: b5f0         	push	{r4, r5, r6, r7, lr}
 800615a: af03         	add	r7, sp, #0xc
 800615c: b085         	sub	sp, #0x14
 800615e: 460d         	mov	r5, r1
 8006160: 4604         	mov	r4, r0
 8006162: 68b8         	ldr	r0, [r7, #0x8]
 8006164: 9000         	str	r0, [sp]
 8006166: a803         	add	r0, sp, #0xc
 8006168: f7fd fb4e    	bl	0x8003808 <<pq_slipstream::wire::Admission>::check> @ imm = #-0x2964
 800616c: 9e03         	ldr	r6, [sp, #0xc]
 800616e: 2e00         	cmp	r6, #0x0
 8006170: d026         	beq	0x80061c0 <pq_slipstream::handshake::check_bitmap+0x68> @ imm = #0x4c
 8006172: 9804         	ldr	r0, [sp, #0x10]
 8006174: 2804         	cmp	r0, #0x4
 8006176: d121         	bne	0x80061bc <pq_slipstream::handshake::check_bitmap+0x64> @ imm = #0x42
 8006178: 68f8         	ldr	r0, [r7, #0xc]
 800617a: 9001         	str	r0, [sp, #0x4]
 800617c: 2150         	movs	r1, #0x50
 800617e: 5c6a         	ldrb	r2, [r5, r1]
 8006180: 211f         	movs	r1, #0x1f
 8006182: 9102         	str	r1, [sp, #0x8]
 8006184: 400a         	ands	r2, r1
 8006186: 2540         	movs	r5, #0x40
 8006188: 4095         	lsls	r5, r2
 800618a: 3d25         	subs	r5, #0x25
 800618c: 4629         	mov	r1, r5
 800618e: f7fa fc73    	bl	0x8000a78 <__aeabi_uidivmod> @ imm = #-0x571a
 8006192: 4345         	muls	r5, r0, r5
 8006194: 9901         	ldr	r1, [sp, #0x4]
 8006196: 1b49         	subs	r1, r1, r5
 8006198: d000         	beq	0x800619c <pq_slipstream::handshake::check_bitmap+0x44> @ imm = #0x0
 800619a: 1c40         	adds	r0, r0, #0x1
 800619c: 9902         	ldr	r1, [sp, #0x8]
 800619e: 4008         	ands	r0, r1
 80061a0: 7831         	ldrb	r1, [r6]
 80061a2: 7872         	ldrb	r2, [r6, #0x1]
 80061a4: 0212         	lsls	r2, r2, #0x8
 80061a6: 1851         	adds	r1, r2, r1
 80061a8: 78b2         	ldrb	r2, [r6, #0x2]
 80061aa: 0412         	lsls	r2, r2, #0x10
 80061ac: 78f3         	ldrb	r3, [r6, #0x3]
 80061ae: 061b         	lsls	r3, r3, #0x18
 80061b0: 189a         	adds	r2, r3, r2
 80061b2: 1851         	adds	r1, r2, r1
 80061b4: ba09         	rev	r1, r1
 80061b6: 460a         	mov	r2, r1
 80061b8: 40c2         	lsrs	r2, r0
 80061ba: d007         	beq	0x80061cc <pq_slipstream::handshake::check_bitmap+0x74> @ imm = #0xe
 80061bc: 2000         	movs	r0, #0x0
 80061be: e000         	b	0x80061c2 <pq_slipstream::handshake::check_bitmap+0x6a> @ imm = #0x0
 80061c0: 9804         	ldr	r0, [sp, #0x10]
 80061c2: 7060         	strb	r0, [r4, #0x1]
 80061c4: 2001         	movs	r0, #0x1
 80061c6: 7020         	strb	r0, [r4]
 80061c8: b005         	add	sp, #0x14
 80061ca: bdf0         	pop	{r4, r5, r6, r7, pc}
 80061cc: 6061         	str	r1, [r4, #0x4]
 80061ce: 2000         	movs	r0, #0x0
 80061d0: e7f9         	b	0x80061c6 <pq_slipstream::handshake::check_bitmap+0x6e> @ imm = #-0xe

080061d2 <pq_slipstream::handshake::rank>:
 80061d2: b5f0         	push	{r4, r5, r6, r7, lr}
 80061d4: af03         	add	r7, sp, #0xc
 80061d6: b085         	sub	sp, #0x14
 80061d8: 693c         	ldr	r4, [r7, #0x10]
 80061da: 68fd         	ldr	r5, [r7, #0xc]
 80061dc: 68be         	ldr	r6, [r7, #0x8]
 80061de: 2e00         	cmp	r6, #0x0
 80061e0: d007         	beq	0x80061f2 <pq_slipstream::handshake::rank+0x20> @ imm = #0xe
 80061e2: ba33         	rev	r3, r6
 80061e4: 9304         	str	r3, [sp, #0x10]
 80061e6: 2304         	movs	r3, #0x4
 80061e8: 9300         	str	r3, [sp]
 80061ea: 9501         	str	r5, [sp, #0x4]
 80061ec: 9402         	str	r4, [sp, #0x8]
 80061ee: ab04         	add	r3, sp, #0x10
 80061f0: e006         	b	0x8006200 <pq_slipstream::handshake::rank+0x2e> @ imm = #0xc
 80061f2: 2200         	movs	r2, #0x0
 80061f4: 9200         	str	r2, [sp]
 80061f6: 9501         	str	r5, [sp, #0x4]
 80061f8: 9402         	str	r4, [sp, #0x8]
 80061fa: 2401         	movs	r4, #0x1
 80061fc: 461a         	mov	r2, r3
 80061fe: 4623         	mov	r3, r4
 8006200: f7fd fb9c    	bl	0x800393c <<pq_slipstream::wire::Admission>::control> @ imm = #-0x28c8
 8006204: b005         	add	sp, #0x14
 8006206: bdf0         	pop	{r4, r5, r6, r7, pc}

08006208 <pq_slipstream::handshake::confirm>:
 8006208: b5f0         	push	{r4, r5, r6, r7, lr}
 800620a: af03         	add	r7, sp, #0xc
 800620c: b099         	sub	sp, #0x64
 800620e: 461e         	mov	r6, r3
 8006210: 9202         	str	r2, [sp, #0x8]
 8006212: 9003         	str	r0, [sp, #0xc]
 8006214: 2000         	movs	r0, #0x0
 8006216: 900c         	str	r0, [sp, #0x30]
 8006218: 900b         	str	r0, [sp, #0x2c]
 800621a: 900a         	str	r0, [sp, #0x28]
 800621c: 9009         	str	r0, [sp, #0x24]
 800621e: 2050         	movs	r0, #0x50
 8006220: 5c0c         	ldrb	r4, [r1, r0]
 8006222: ad04         	add	r5, sp, #0x10
 8006224: 1d28         	adds	r0, r5, #0x4
 8006226: 3140         	adds	r1, #0x40
 8006228: 2210         	movs	r2, #0x10
 800622a: f7f9 ffa0    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x60c0
 800622e: 0620         	lsls	r0, r4, #0x18
 8006230: b2f1         	uxtb	r1, r6
 8006232: 1840         	adds	r0, r0, r1
 8006234: 490e         	ldr	r1, [pc, #0x38]         @ 0x8006270 <pq_slipstream::handshake::confirm+0x68>
 8006236: 1840         	adds	r0, r0, r1
 8006238: 9004         	str	r0, [sp, #0x10]
 800623a: 2014         	movs	r0, #0x14
 800623c: 9018         	str	r0, [sp, #0x60]
 800623e: 9517         	str	r5, [sp, #0x5c]
 8006240: 2011         	movs	r0, #0x11
 8006242: 9016         	str	r0, [sp, #0x58]
 8006244: 480b         	ldr	r0, [pc, #0x2c]         @ 0x8006274 <pq_slipstream::handshake::confirm+0x6c>
 8006246: 9015         	str	r0, [sp, #0x54]
 8006248: 2002         	movs	r0, #0x2
 800624a: 9000         	str	r0, [sp]
 800624c: ac0d         	add	r4, sp, #0x34
 800624e: 2220         	movs	r2, #0x20
 8006250: ab15         	add	r3, sp, #0x54
 8006252: 4620         	mov	r0, r4
 8006254: 9902         	ldr	r1, [sp, #0x8]
 8006256: f000 fbdb    	bl	0x8006a10 <pq_slipstream::primitives::hash::hmac_parts> @ imm = #0x7b6
 800625a: 4628         	mov	r0, r5
 800625c: 3014         	adds	r0, #0x14
 800625e: cc4e         	ldm	r4!, {r1, r2, r3, r6}
 8006260: c04e         	stm	r0!, {r1, r2, r3, r6}
 8006262: 2224         	movs	r2, #0x24
 8006264: 9803         	ldr	r0, [sp, #0xc]
 8006266: 4629         	mov	r1, r5
 8006268: f7f9 ff81    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x60fe
 800626c: b019         	add	sp, #0x64
 800626e: bdf0         	pop	{r4, r5, r6, r7, pc}
 8006270: 00 01 01 00  	.word	0x00010100
 8006274: e1 89 00 08  	.word	0x080089e1

08006278 <pq_slipstream::handshake::secrets>:
 8006278: b5f0         	push	{r4, r5, r6, r7, lr}
 800627a: af03         	add	r7, sp, #0xc
 800627c: b0cd         	sub	sp, #0x134
 800627e: 460c         	mov	r4, r1
 8006280: 9007         	str	r0, [sp, #0x1c]
 8006282: 68b8         	ldr	r0, [r7, #0x8]
 8006284: 9044         	str	r0, [sp, #0x110]
 8006286: 9343         	str	r3, [sp, #0x10c]
 8006288: 200d         	movs	r0, #0xd
 800628a: 0180         	lsls	r0, r0, #0x6
 800628c: 9042         	str	r0, [sp, #0x108]
 800628e: 9241         	str	r2, [sp, #0x104]
 8006290: 2520         	movs	r5, #0x20
 8006292: 9540         	str	r5, [sp, #0x100]
 8006294: 4608         	mov	r0, r1
 8006296: 3020         	adds	r0, #0x20
 8006298: 903f         	str	r0, [sp, #0xfc]
 800629a: 200f         	movs	r0, #0xf
 800629c: 903e         	str	r0, [sp, #0xf8]
 800629e: 4841         	ldr	r0, [pc, #0x104]        @ 0x80063a4 <pq_slipstream::handshake::secrets+0x12c>
 80062a0: 903d         	str	r0, [sp, #0xf4]
 80062a2: ae09         	add	r6, sp, #0x24
 80062a4: a93d         	add	r1, sp, #0xf4
 80062a6: 2204         	movs	r2, #0x4
 80062a8: 4630         	mov	r0, r6
 80062aa: f000 fc91    	bl	0x8006bd0 <pq_slipstream::primitives::hash::sha256_parts> @ imm = #0x922
 80062ae: 9540         	str	r5, [sp, #0x100]
 80062b0: 963f         	str	r6, [sp, #0xfc]
 80062b2: 2010         	movs	r0, #0x10
 80062b4: 903e         	str	r0, [sp, #0xf8]
 80062b6: 483c         	ldr	r0, [pc, #0xf0]         @ 0x80063a8 <pq_slipstream::handshake::secrets+0x130>
 80062b8: 903d         	str	r0, [sp, #0xf4]
 80062ba: 2002         	movs	r0, #0x2
 80062bc: 9002         	str	r0, [sp, #0x8]
 80062be: 9000         	str	r0, [sp]
 80062c0: ae11         	add	r6, sp, #0x44
 80062c2: ab3d         	add	r3, sp, #0xf4
 80062c4: 4630         	mov	r0, r6
 80062c6: 9606         	str	r6, [sp, #0x18]
 80062c8: 4621         	mov	r1, r4
 80062ca: 462a         	mov	r2, r5
 80062cc: f000 fba0    	bl	0x8006a10 <pq_slipstream::primitives::hash::hmac_parts> @ imm = #0x740
 80062d0: ac19         	add	r4, sp, #0x64
 80062d2: 68f9         	ldr	r1, [r7, #0xc]
 80062d4: 4620         	mov	r0, r4
 80062d6: 462a         	mov	r2, r5
 80062d8: f7f9 ff49    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x616e
 80062dc: 4620         	mov	r0, r4
 80062de: 3020         	adds	r0, #0x20
 80062e0: 6939         	ldr	r1, [r7, #0x10]
 80062e2: 462a         	mov	r2, r5
 80062e4: f7f9 ff43    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x617a
 80062e8: 2040         	movs	r0, #0x40
 80062ea: 9005         	str	r0, [sp, #0x14]
 80062ec: 903e         	str	r0, [sp, #0xf8]
 80062ee: 943d         	str	r4, [sp, #0xf4]
 80062f0: 2001         	movs	r0, #0x1
 80062f2: 9003         	str	r0, [sp, #0xc]
 80062f4: 9000         	str	r0, [sp]
 80062f6: a829         	add	r0, sp, #0xa4
 80062f8: 9008         	str	r0, [sp, #0x20]
 80062fa: ab3d         	add	r3, sp, #0xf4
 80062fc: 4631         	mov	r1, r6
 80062fe: 462a         	mov	r2, r5
 8006300: f000 fb86    	bl	0x8006a10 <pq_slipstream::primitives::hash::hmac_parts> @ imm = #0x70c
 8006304: ae31         	add	r6, sp, #0xc4
 8006306: 4630         	mov	r0, r6
 8006308: 4629         	mov	r1, r5
 800630a: f7f9 ffd9    	bl	0x80002c0 <__aeabi_memclr4> @ imm = #-0x604e
 800630e: 9500         	str	r5, [sp]
 8006310: 4926         	ldr	r1, [pc, #0x98]         @ 0x80063ac <pq_slipstream::handshake::secrets+0x134>
 8006312: 220b         	movs	r2, #0xb
 8006314: 9808         	ldr	r0, [sp, #0x20]
 8006316: 4633         	mov	r3, r6
 8006318: f000 fc10    	bl	0x8006b3c <pq_slipstream::primitives::hash::hkdf_expand> @ imm = #0x820
 800631c: 9004         	str	r0, [sp, #0x10]
 800631e: 4620         	mov	r0, r4
 8006320: 9e05         	ldr	r6, [sp, #0x14]
 8006322: 4631         	mov	r1, r6
 8006324: f7f9 ffcc    	bl	0x80002c0 <__aeabi_memclr4> @ imm = #-0x6068
 8006328: 963e         	str	r6, [sp, #0xf8]
 800632a: 943d         	str	r4, [sp, #0xf4]
 800632c: a83d         	add	r0, sp, #0xf4
 800632e: 9c06         	ldr	r4, [sp, #0x18]
 8006330: 4620         	mov	r0, r4
 8006332: 4629         	mov	r1, r5
 8006334: f7f9 ffc4    	bl	0x80002c0 <__aeabi_memclr4> @ imm = #-0x6078
 8006338: 953e         	str	r5, [sp, #0xf8]
 800633a: 943d         	str	r4, [sp, #0xf4]
 800633c: a83d         	add	r0, sp, #0xf4
 800633e: 9c08         	ldr	r4, [sp, #0x20]
 8006340: 4620         	mov	r0, r4
 8006342: 4629         	mov	r1, r5
 8006344: f7f9 ffbc    	bl	0x80002c0 <__aeabi_memclr4> @ imm = #-0x6088
 8006348: 953e         	str	r5, [sp, #0xf8]
 800634a: 943d         	str	r4, [sp, #0xf4]
 800634c: a83d         	add	r0, sp, #0xf4
 800634e: 9804         	ldr	r0, [sp, #0x10]
 8006350: 43c0         	mvns	r0, r0
 8006352: 0600         	lsls	r0, r0, #0x18
 8006354: d004         	beq	0x8006360 <pq_slipstream::handshake::secrets+0xe8> @ imm = #0x8
 8006356: 2008         	movs	r0, #0x8
 8006358: 9d07         	ldr	r5, [sp, #0x1c]
 800635a: 7068         	strb	r0, [r5, #0x1]
 800635c: 9803         	ldr	r0, [sp, #0xc]
 800635e: e01d         	b	0x800639c <pq_slipstream::handshake::secrets+0x124> @ imm = #0x3a
 8006360: 953c         	str	r5, [sp, #0xf0]
 8006362: a809         	add	r0, sp, #0x24
 8006364: 903b         	str	r0, [sp, #0xec]
 8006366: 2014         	movs	r0, #0x14
 8006368: 903a         	str	r0, [sp, #0xe8]
 800636a: 4811         	ldr	r0, [pc, #0x44]         @ 0x80063b0 <pq_slipstream::handshake::secrets+0x138>
 800636c: 9039         	str	r0, [sp, #0xe4]
 800636e: 9802         	ldr	r0, [sp, #0x8]
 8006370: 9000         	str	r0, [sp]
 8006372: ac3d         	add	r4, sp, #0xf4
 8006374: 4620         	mov	r0, r4
 8006376: 3020         	adds	r0, #0x20
 8006378: ae31         	add	r6, sp, #0xc4
 800637a: ab39         	add	r3, sp, #0xe4
 800637c: 4631         	mov	r1, r6
 800637e: 462a         	mov	r2, r5
 8006380: f000 fb46    	bl	0x8006a10 <pq_slipstream::primitives::hash::hmac_parts> @ imm = #0x68c
 8006384: 4620         	mov	r0, r4
 8006386: ce2e         	ldm	r6!, {r1, r2, r3, r5}
 8006388: c02e         	stm	r0!, {r1, r2, r3, r5}
 800638a: ce2e         	ldm	r6!, {r1, r2, r3, r5}
 800638c: c02e         	stm	r0!, {r1, r2, r3, r5}
 800638e: 9d07         	ldr	r5, [sp, #0x1c]
 8006390: 1c68         	adds	r0, r5, #0x1
 8006392: 2240         	movs	r2, #0x40
 8006394: 4621         	mov	r1, r4
 8006396: f7f9 feea    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x622c
 800639a: 2000         	movs	r0, #0x0
 800639c: 7028         	strb	r0, [r5]
 800639e: b04d         	add	sp, #0x134
 80063a0: bdf0         	pop	{r4, r5, r6, r7, pc}
 80063a2: 46c0         	mov	r8, r8
 80063a4: f2 89 00 08  	.word	0x080089f2
 80063a8: f0 84 00 08  	.word	0x080084f0
 80063ac: 01 8a 00 08  	.word	0x08008a01
 80063b0: 0c 8a 00 08  	.word	0x08008a0c

080063b4 <pq_slipstream::primitives::aead::xor_stream>:
 80063b4: b5f0         	push	{r4, r5, r6, r7, lr}
 80063b6: af03         	add	r7, sp, #0xc
 80063b8: b09b         	sub	sp, #0x6c
 80063ba: 9101         	str	r1, [sp, #0x4]
 80063bc: 9000         	str	r0, [sp]
 80063be: 2b00         	cmp	r3, #0x0
 80063c0: d024         	beq	0x800640c <pq_slipstream::primitives::aead::xor_stream+0x58> @ imm = #0x48
 80063c2: 461c         	mov	r4, r3
 80063c4: 4615         	mov	r5, r2
 80063c6: ae05         	add	r6, sp, #0x14
 80063c8: 3610         	adds	r6, #0x10
 80063ca: 2200         	movs	r2, #0x0
 80063cc: 9204         	str	r2, [sp, #0x10]
 80063ce: 1c52         	adds	r2, r2, #0x1
 80063d0: 4630         	mov	r0, r6
 80063d2: 9900         	ldr	r1, [sp]
 80063d4: 9203         	str	r2, [sp, #0xc]
 80063d6: 9b01         	ldr	r3, [sp, #0x4]
 80063d8: f000 f81a    	bl	0x8006410 <pq_slipstream::primitives::aead::chacha_block> @ imm = #0x34
 80063dc: 9804         	ldr	r0, [sp, #0x10]
 80063de: 901a         	str	r0, [sp, #0x68]
 80063e0: 9019         	str	r0, [sp, #0x64]
 80063e2: 2c40         	cmp	r4, #0x40
 80063e4: 4620         	mov	r0, r4
 80063e6: d300         	blo	0x80063ea <pq_slipstream::primitives::aead::xor_stream+0x36> @ imm = #0x0
 80063e8: 2040         	movs	r0, #0x40
 80063ea: 1a24         	subs	r4, r4, r0
 80063ec: 1829         	adds	r1, r5, r0
 80063ee: 9102         	str	r1, [sp, #0x8]
 80063f0: 9a04         	ldr	r2, [sp, #0x10]
 80063f2: 2a40         	cmp	r2, #0x40
 80063f4: d006         	beq	0x8006404 <pq_slipstream::primitives::aead::xor_stream+0x50> @ imm = #0xc
 80063f6: 5cb3         	ldrb	r3, [r6, r2]
 80063f8: 5ca9         	ldrb	r1, [r5, r2]
 80063fa: 4059         	eors	r1, r3
 80063fc: 54a9         	strb	r1, [r5, r2]
 80063fe: 1c52         	adds	r2, r2, #0x1
 8006400: 4290         	cmp	r0, r2
 8006402: d1f6         	bne	0x80063f2 <pq_slipstream::primitives::aead::xor_stream+0x3e> @ imm = #-0x14
 8006404: 2c00         	cmp	r4, #0x0
 8006406: 9d02         	ldr	r5, [sp, #0x8]
 8006408: 9a03         	ldr	r2, [sp, #0xc]
 800640a: d1e0         	bne	0x80063ce <pq_slipstream::primitives::aead::xor_stream+0x1a> @ imm = #-0x40
 800640c: b01b         	add	sp, #0x6c
 800640e: bdf0         	pop	{r4, r5, r6, r7, pc}

08006410 <pq_slipstream::primitives::aead::chacha_block>:
 8006410: b5f0         	push	{r4, r5, r6, r7, lr}
 8006412: af03         	add	r7, sp, #0xc
 8006414: b0c7         	sub	sp, #0x11c
 8006416: ac14         	add	r4, sp, #0x50
 8006418: c40e         	stm	r4!, {r1, r2, r3}
 800641a: 9000         	str	r0, [sp]
 800641c: 49a8         	ldr	r1, [pc, #0x2a0]        @ 0x80066c0 <pq_slipstream::primitives::aead::chacha_block+0x2b0>
 800641e: ac17         	add	r4, sp, #0x5c
 8006420: 4622         	mov	r2, r4
 8006422: c969         	ldm	r1!, {r0, r3, r5, r6}
 8006424: c269         	stm	r2!, {r0, r3, r5, r6}
 8006426: 4620         	mov	r0, r4
 8006428: 3010         	adds	r0, #0x10
 800642a: 2220         	movs	r2, #0x20
 800642c: 9914         	ldr	r1, [sp, #0x50]
 800642e: f7f9 fe9e    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x62c4
 8006432: 9815         	ldr	r0, [sp, #0x54]
 8006434: 9023         	str	r0, [sp, #0x8c]
 8006436: 4620         	mov	r0, r4
 8006438: 3034         	adds	r0, #0x34
 800643a: 220c         	movs	r2, #0xc
 800643c: 9916         	ldr	r1, [sp, #0x58]
 800643e: f7f9 fe96    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x62d4
 8006442: a827         	add	r0, sp, #0x9c
 8006444: cc2e         	ldm	r4!, {r1, r2, r3, r5}
 8006446: c02e         	stm	r0!, {r1, r2, r3, r5}
 8006448: cc2e         	ldm	r4!, {r1, r2, r3, r5}
 800644a: c02e         	stm	r0!, {r1, r2, r3, r5}
 800644c: cc2e         	ldm	r4!, {r1, r2, r3, r5}
 800644e: c02e         	stm	r0!, {r1, r2, r3, r5}
 8006450: cc2e         	ldm	r4!, {r1, r2, r3, r5}
 8006452: c02e         	stm	r0!, {r1, r2, r3, r5}
 8006454: 200a         	movs	r0, #0xa
 8006456: 9006         	str	r0, [sp, #0x18]
 8006458: 9836         	ldr	r0, [sp, #0xd8]
 800645a: 9014         	str	r0, [sp, #0x50]
 800645c: 9832         	ldr	r0, [sp, #0xc8]
 800645e: 900e         	str	r0, [sp, #0x38]
 8006460: 982e         	ldr	r0, [sp, #0xb8]
 8006462: 992a         	ldr	r1, [sp, #0xa8]
 8006464: 910d         	str	r1, [sp, #0x34]
 8006466: 9935         	ldr	r1, [sp, #0xd4]
 8006468: 9110         	str	r1, [sp, #0x40]
 800646a: 9931         	ldr	r1, [sp, #0xc4]
 800646c: 9108         	str	r1, [sp, #0x20]
 800646e: 992d         	ldr	r1, [sp, #0xb4]
 8006470: 9111         	str	r1, [sp, #0x44]
 8006472: 9929         	ldr	r1, [sp, #0xa4]
 8006474: 910b         	str	r1, [sp, #0x2c]
 8006476: 9e34         	ldr	r6, [sp, #0xd0]
 8006478: 9b30         	ldr	r3, [sp, #0xc0]
 800647a: 930c         	str	r3, [sp, #0x30]
 800647c: 9d2c         	ldr	r5, [sp, #0xb0]
 800647e: 9928         	ldr	r1, [sp, #0xa0]
 8006480: 910a         	str	r1, [sp, #0x28]
 8006482: 9b33         	ldr	r3, [sp, #0xcc]
 8006484: 992f         	ldr	r1, [sp, #0xbc]
 8006486: 9109         	str	r1, [sp, #0x24]
 8006488: 9c2b         	ldr	r4, [sp, #0xac]
 800648a: 9927         	ldr	r1, [sp, #0x9c]
 800648c: 9107         	str	r1, [sp, #0x1c]
 800648e: 9604         	str	r6, [sp, #0x10]
 8006490: 990d         	ldr	r1, [sp, #0x34]
 8006492: 1841         	adds	r1, r0, r1
 8006494: 9116         	str	r1, [sp, #0x58]
 8006496: 9a14         	ldr	r2, [sp, #0x50]
 8006498: 404a         	eors	r2, r1
 800649a: 2110         	movs	r1, #0x10
 800649c: 9115         	str	r1, [sp, #0x54]
 800649e: 41ca         	rors	r2, r1
 80064a0: 9214         	str	r2, [sp, #0x50]
 80064a2: 990e         	ldr	r1, [sp, #0x38]
 80064a4: 1851         	adds	r1, r2, r1
 80064a6: 9105         	str	r1, [sp, #0x14]
 80064a8: 4048         	eors	r0, r1
 80064aa: 2614         	movs	r6, #0x14
 80064ac: 41f0         	rors	r0, r6
 80064ae: 9613         	str	r6, [sp, #0x4c]
 80064b0: 9916         	ldr	r1, [sp, #0x58]
 80064b2: 1842         	adds	r2, r0, r1
 80064b4: 9203         	str	r2, [sp, #0xc]
 80064b6: 9907         	ldr	r1, [sp, #0x1c]
 80064b8: 1861         	adds	r1, r4, r1
 80064ba: 9116         	str	r1, [sp, #0x58]
 80064bc: 404b         	eors	r3, r1
 80064be: 9915         	ldr	r1, [sp, #0x54]
 80064c0: 41cb         	rors	r3, r1
 80064c2: 9909         	ldr	r1, [sp, #0x24]
 80064c4: 1859         	adds	r1, r3, r1
 80064c6: 9112         	str	r1, [sp, #0x48]
 80064c8: 404c         	eors	r4, r1
 80064ca: 41f4         	rors	r4, r6
 80064cc: 9916         	ldr	r1, [sp, #0x58]
 80064ce: 1861         	adds	r1, r4, r1
 80064d0: 9107         	str	r1, [sp, #0x1c]
 80064d2: 404b         	eors	r3, r1
 80064d4: 2118         	movs	r1, #0x18
 80064d6: 9116         	str	r1, [sp, #0x58]
 80064d8: 41cb         	rors	r3, r1
 80064da: 9302         	str	r3, [sp, #0x8]
 80064dc: 9912         	ldr	r1, [sp, #0x48]
 80064de: 1859         	adds	r1, r3, r1
 80064e0: 9109         	str	r1, [sp, #0x24]
 80064e2: 404c         	eors	r4, r1
 80064e4: 2119         	movs	r1, #0x19
 80064e6: 9112         	str	r1, [sp, #0x48]
 80064e8: 41cc         	rors	r4, r1
 80064ea: 9401         	str	r4, [sp, #0x4]
 80064ec: 1911         	adds	r1, r2, r4
 80064ee: 910d         	str	r1, [sp, #0x34]
 80064f0: 990b         	ldr	r1, [sp, #0x2c]
 80064f2: 9b11         	ldr	r3, [sp, #0x44]
 80064f4: 185a         	adds	r2, r3, r1
 80064f6: 920f         	str	r2, [sp, #0x3c]
 80064f8: 9910         	ldr	r1, [sp, #0x40]
 80064fa: 4051         	eors	r1, r2
 80064fc: 9a15         	ldr	r2, [sp, #0x54]
 80064fe: 41d1         	rors	r1, r2
 8006500: 460a         	mov	r2, r1
 8006502: 9908         	ldr	r1, [sp, #0x20]
 8006504: 1851         	adds	r1, r2, r1
 8006506: 910e         	str	r1, [sp, #0x38]
 8006508: 4619         	mov	r1, r3
 800650a: 9e0e         	ldr	r6, [sp, #0x38]
 800650c: 4071         	eors	r1, r6
 800650e: 9e04         	ldr	r6, [sp, #0x10]
 8006510: 9b13         	ldr	r3, [sp, #0x4c]
 8006512: 41d9         	rors	r1, r3
 8006514: 9b02         	ldr	r3, [sp, #0x8]
 8006516: 9111         	str	r1, [sp, #0x44]
 8006518: 9c0f         	ldr	r4, [sp, #0x3c]
 800651a: 1909         	adds	r1, r1, r4
 800651c: 9c01         	ldr	r4, [sp, #0x4]
 800651e: 910b         	str	r1, [sp, #0x2c]
 8006520: 404a         	eors	r2, r1
 8006522: 9916         	ldr	r1, [sp, #0x58]
 8006524: 41ca         	rors	r2, r1
 8006526: 9210         	str	r2, [sp, #0x40]
 8006528: 990d         	ldr	r1, [sp, #0x34]
 800652a: 4051         	eors	r1, r2
 800652c: 9a15         	ldr	r2, [sp, #0x54]
 800652e: 41d1         	rors	r1, r2
 8006530: 910f         	str	r1, [sp, #0x3c]
 8006532: 990a         	ldr	r1, [sp, #0x28]
 8006534: 1869         	adds	r1, r5, r1
 8006536: 910a         	str	r1, [sp, #0x28]
 8006538: 404e         	eors	r6, r1
 800653a: 41d6         	rors	r6, r2
 800653c: 990c         	ldr	r1, [sp, #0x30]
 800653e: 1871         	adds	r1, r6, r1
 8006540: 910c         	str	r1, [sp, #0x30]
 8006542: 404d         	eors	r5, r1
 8006544: 9a13         	ldr	r2, [sp, #0x4c]
 8006546: 41d5         	rors	r5, r2
 8006548: 9508         	str	r5, [sp, #0x20]
 800654a: 990a         	ldr	r1, [sp, #0x28]
 800654c: 1869         	adds	r1, r5, r1
 800654e: 910a         	str	r1, [sp, #0x28]
 8006550: 404e         	eors	r6, r1
 8006552: 9916         	ldr	r1, [sp, #0x58]
 8006554: 41ce         	rors	r6, r1
 8006556: 990c         	ldr	r1, [sp, #0x30]
 8006558: 1871         	adds	r1, r6, r1
 800655a: 9104         	str	r1, [sp, #0x10]
 800655c: 9d0f         	ldr	r5, [sp, #0x3c]
 800655e: 1869         	adds	r1, r5, r1
 8006560: 910c         	str	r1, [sp, #0x30]
 8006562: 404c         	eors	r4, r1
 8006564: 41d4         	rors	r4, r2
 8006566: 990d         	ldr	r1, [sp, #0x34]
 8006568: 1861         	adds	r1, r4, r1
 800656a: 910d         	str	r1, [sp, #0x34]
 800656c: 404d         	eors	r5, r1
 800656e: 9916         	ldr	r1, [sp, #0x58]
 8006570: 41cd         	rors	r5, r1
 8006572: 950f         	str	r5, [sp, #0x3c]
 8006574: 990c         	ldr	r1, [sp, #0x30]
 8006576: 1869         	adds	r1, r5, r1
 8006578: 9d08         	ldr	r5, [sp, #0x20]
 800657a: 910c         	str	r1, [sp, #0x30]
 800657c: 404c         	eors	r4, r1
 800657e: 9912         	ldr	r1, [sp, #0x48]
 8006580: 41cc         	rors	r4, r1
 8006582: 9914         	ldr	r1, [sp, #0x50]
 8006584: 9a03         	ldr	r2, [sp, #0xc]
 8006586: 4051         	eors	r1, r2
 8006588: 9a16         	ldr	r2, [sp, #0x58]
 800658a: 41d1         	rors	r1, r2
 800658c: 9114         	str	r1, [sp, #0x50]
 800658e: 9a05         	ldr	r2, [sp, #0x14]
 8006590: 1889         	adds	r1, r1, r2
 8006592: 9103         	str	r1, [sp, #0xc]
 8006594: 4048         	eors	r0, r1
 8006596: 9a12         	ldr	r2, [sp, #0x48]
 8006598: 41d0         	rors	r0, r2
 800659a: 990b         	ldr	r1, [sp, #0x2c]
 800659c: 1841         	adds	r1, r0, r1
 800659e: 910b         	str	r1, [sp, #0x2c]
 80065a0: 404e         	eors	r6, r1
 80065a2: 9915         	ldr	r1, [sp, #0x54]
 80065a4: 41ce         	rors	r6, r1
 80065a6: 9909         	ldr	r1, [sp, #0x24]
 80065a8: 1871         	adds	r1, r6, r1
 80065aa: 9109         	str	r1, [sp, #0x24]
 80065ac: 4048         	eors	r0, r1
 80065ae: 9913         	ldr	r1, [sp, #0x4c]
 80065b0: 41c8         	rors	r0, r1
 80065b2: 990b         	ldr	r1, [sp, #0x2c]
 80065b4: 1841         	adds	r1, r0, r1
 80065b6: 910b         	str	r1, [sp, #0x2c]
 80065b8: 404e         	eors	r6, r1
 80065ba: 9916         	ldr	r1, [sp, #0x58]
 80065bc: 41ce         	rors	r6, r1
 80065be: 9909         	ldr	r1, [sp, #0x24]
 80065c0: 1871         	adds	r1, r6, r1
 80065c2: 9109         	str	r1, [sp, #0x24]
 80065c4: 4048         	eors	r0, r1
 80065c6: 4611         	mov	r1, r2
 80065c8: 41d0         	rors	r0, r2
 80065ca: 9005         	str	r0, [sp, #0x14]
 80065cc: 980e         	ldr	r0, [sp, #0x38]
 80065ce: 9a10         	ldr	r2, [sp, #0x40]
 80065d0: 1810         	adds	r0, r2, r0
 80065d2: 9010         	str	r0, [sp, #0x40]
 80065d4: 9a11         	ldr	r2, [sp, #0x44]
 80065d6: 4042         	eors	r2, r0
 80065d8: 41ca         	rors	r2, r1
 80065da: 980a         	ldr	r0, [sp, #0x28]
 80065dc: 1811         	adds	r1, r2, r0
 80065de: 404b         	eors	r3, r1
 80065e0: 9815         	ldr	r0, [sp, #0x54]
 80065e2: 41c3         	rors	r3, r0
 80065e4: 9803         	ldr	r0, [sp, #0xc]
 80065e6: 18c0         	adds	r0, r0, r3
 80065e8: 9011         	str	r0, [sp, #0x44]
 80065ea: 4042         	eors	r2, r0
 80065ec: 9813         	ldr	r0, [sp, #0x4c]
 80065ee: 41c2         	rors	r2, r0
 80065f0: 1850         	adds	r0, r2, r1
 80065f2: 900a         	str	r0, [sp, #0x28]
 80065f4: 4043         	eors	r3, r0
 80065f6: 9816         	ldr	r0, [sp, #0x58]
 80065f8: 41c3         	rors	r3, r0
 80065fa: 9811         	ldr	r0, [sp, #0x44]
 80065fc: 1818         	adds	r0, r3, r0
 80065fe: 900e         	str	r0, [sp, #0x38]
 8006600: 4042         	eors	r2, r0
 8006602: 9912         	ldr	r1, [sp, #0x48]
 8006604: 41ca         	rors	r2, r1
 8006606: 9211         	str	r2, [sp, #0x44]
 8006608: 9804         	ldr	r0, [sp, #0x10]
 800660a: 4045         	eors	r5, r0
 800660c: 41cd         	rors	r5, r1
 800660e: 9807         	ldr	r0, [sp, #0x1c]
 8006610: 1829         	adds	r1, r5, r0
 8006612: 9814         	ldr	r0, [sp, #0x50]
 8006614: 4048         	eors	r0, r1
 8006616: 9a15         	ldr	r2, [sp, #0x54]
 8006618: 41d0         	rors	r0, r2
 800661a: 9a10         	ldr	r2, [sp, #0x40]
 800661c: 1882         	adds	r2, r0, r2
 800661e: 9215         	str	r2, [sp, #0x54]
 8006620: 4055         	eors	r5, r2
 8006622: 9a13         	ldr	r2, [sp, #0x4c]
 8006624: 41d5         	rors	r5, r2
 8006626: 186a         	adds	r2, r5, r1
 8006628: 9207         	str	r2, [sp, #0x1c]
 800662a: 4050         	eors	r0, r2
 800662c: 9a16         	ldr	r2, [sp, #0x58]
 800662e: 41d0         	rors	r0, r2
 8006630: 9014         	str	r0, [sp, #0x50]
 8006632: 9915         	ldr	r1, [sp, #0x54]
 8006634: 1840         	adds	r0, r0, r1
 8006636: 9008         	str	r0, [sp, #0x20]
 8006638: 4045         	eors	r5, r0
 800663a: 9812         	ldr	r0, [sp, #0x48]
 800663c: 41c5         	rors	r5, r0
 800663e: 9806         	ldr	r0, [sp, #0x18]
 8006640: 1e40         	subs	r0, r0, #0x1
 8006642: 9006         	str	r0, [sp, #0x18]
 8006644: 9805         	ldr	r0, [sp, #0x14]
 8006646: 990f         	ldr	r1, [sp, #0x3c]
 8006648: 9110         	str	r1, [sp, #0x40]
 800664a: d000         	beq	0x800664e <pq_slipstream::primitives::aead::chacha_block+0x23e> @ imm = #0x0
 800664c: e71f         	b	0x800648e <pq_slipstream::primitives::aead::chacha_block+0x7e> @ imm = #-0x1c2
 800664e: 9333         	str	r3, [sp, #0xcc]
 8006650: 9909         	ldr	r1, [sp, #0x24]
 8006652: 912f         	str	r1, [sp, #0xbc]
 8006654: 942b         	str	r4, [sp, #0xac]
 8006656: 9907         	ldr	r1, [sp, #0x1c]
 8006658: 9127         	str	r1, [sp, #0x9c]
 800665a: 9634         	str	r6, [sp, #0xd0]
 800665c: 990c         	ldr	r1, [sp, #0x30]
 800665e: 9130         	str	r1, [sp, #0xc0]
 8006660: 952c         	str	r5, [sp, #0xb0]
 8006662: 990a         	ldr	r1, [sp, #0x28]
 8006664: 9128         	str	r1, [sp, #0xa0]
 8006666: 990f         	ldr	r1, [sp, #0x3c]
 8006668: 9135         	str	r1, [sp, #0xd4]
 800666a: 9908         	ldr	r1, [sp, #0x20]
 800666c: 9131         	str	r1, [sp, #0xc4]
 800666e: 9911         	ldr	r1, [sp, #0x44]
 8006670: 912d         	str	r1, [sp, #0xb4]
 8006672: 990b         	ldr	r1, [sp, #0x2c]
 8006674: 9129         	str	r1, [sp, #0xa4]
 8006676: 9914         	ldr	r1, [sp, #0x50]
 8006678: 9136         	str	r1, [sp, #0xd8]
 800667a: 990e         	ldr	r1, [sp, #0x38]
 800667c: 9132         	str	r1, [sp, #0xc8]
 800667e: 902e         	str	r0, [sp, #0xb8]
 8006680: 980d         	ldr	r0, [sp, #0x34]
 8006682: 902a         	str	r0, [sp, #0xa8]
 8006684: a837         	add	r0, sp, #0xdc
 8006686: 2140         	movs	r1, #0x40
 8006688: f7f9 fe1a    	bl	0x80002c0 <__aeabi_memclr4> @ imm = #-0x63cc
 800668c: 2000         	movs	r0, #0x0
 800668e: a927         	add	r1, sp, #0x9c
 8006690: 5809         	ldr	r1, [r1, r0]
 8006692: aa17         	add	r2, sp, #0x5c
 8006694: 5812         	ldr	r2, [r2, r0]
 8006696: 1851         	adds	r1, r2, r1
 8006698: aa37         	add	r2, sp, #0xdc
 800669a: 5411         	strb	r1, [r2, r0]
 800669c: 0e0b         	lsrs	r3, r1, #0x18
 800669e: 1812         	adds	r2, r2, r0
 80066a0: 70d3         	strb	r3, [r2, #0x3]
 80066a2: 0c0b         	lsrs	r3, r1, #0x10
 80066a4: 7093         	strb	r3, [r2, #0x2]
 80066a6: 0a09         	lsrs	r1, r1, #0x8
 80066a8: 7051         	strb	r1, [r2, #0x1]
 80066aa: 1d00         	adds	r0, r0, #0x4
 80066ac: 2840         	cmp	r0, #0x40
 80066ae: d1ee         	bne	0x800668e <pq_slipstream::primitives::aead::chacha_block+0x27e> @ imm = #-0x24
 80066b0: a937         	add	r1, sp, #0xdc
 80066b2: 2240         	movs	r2, #0x40
 80066b4: 9800         	ldr	r0, [sp]
 80066b6: f7f9 fd5a    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x654c
 80066ba: b047         	add	sp, #0x11c
 80066bc: bdf0         	pop	{r4, r5, r6, r7, pc}
 80066be: 46c0         	mov	r8, r8
 80066c0: e0 84 00 08  	.word	0x080084e0

080066c4 <pq_slipstream::primitives::aead::tag>:
 80066c4: b5f0         	push	{r4, r5, r6, r7, lr}
 80066c6: af03         	add	r7, sp, #0xc
 80066c8: b0e7         	sub	sp, #0x19c
 80066ca: 9313         	str	r3, [sp, #0x4c]
 80066cc: 4613         	mov	r3, r2
 80066ce: 900a         	str	r0, [sp, #0x28]
 80066d0: ae1e         	add	r6, sp, #0x78
 80066d2: 2500         	movs	r5, #0x0
 80066d4: 4630         	mov	r0, r6
 80066d6: 462a         	mov	r2, r5
 80066d8: f7ff fe9a    	bl	0x8006410 <pq_slipstream::primitives::aead::chacha_block> @ imm = #-0x2cc
 80066dc: a94a         	add	r1, sp, #0x128
 80066de: 9115         	str	r1, [sp, #0x54]
 80066e0: ce1d         	ldm	r6!, {r0, r2, r3, r4}
 80066e2: c11d         	stm	r1!, {r0, r2, r3, r4}
 80066e4: 230f         	movs	r3, #0xf
 80066e6: 9359         	str	r3, [sp, #0x164]
 80066e8: 200b         	movs	r0, #0xb
 80066ea: 9058         	str	r0, [sp, #0x160]
 80066ec: 2007         	movs	r0, #0x7
 80066ee: 9057         	str	r0, [sp, #0x15c]
 80066f0: 2003         	movs	r0, #0x3
 80066f2: 9014         	str	r0, [sp, #0x50]
 80066f4: 9056         	str	r0, [sp, #0x158]
 80066f6: ac54         	add	r4, sp, #0x150
 80066f8: 3408         	adds	r4, #0x8
 80066fa: 9815         	ldr	r0, [sp, #0x54]
 80066fc: 1cc1         	adds	r1, r0, #0x3
 80066fe: 6938         	ldr	r0, [r7, #0x10]
 8006700: 9011         	str	r0, [sp, #0x44]
 8006702: 68f8         	ldr	r0, [r7, #0xc]
 8006704: 9010         	str	r0, [sp, #0x40]
 8006706: 68b8         	ldr	r0, [r7, #0x8]
 8006708: 9012         	str	r0, [sp, #0x48]
 800670a: 5960         	ldr	r0, [r4, r5]
 800670c: 2810         	cmp	r0, #0x10
 800670e: d300         	blo	0x8006712 <pq_slipstream::primitives::aead::tag+0x4e> @ imm = #0x0
 8006710: e144         	b	0x800699c <pq_slipstream::primitives::aead::tag+0x2d8> @ imm = #0x288
 8006712: aa4a         	add	r2, sp, #0x128
 8006714: 5c16         	ldrb	r6, [r2, r0]
 8006716: 401e         	ands	r6, r3
 8006718: 5416         	strb	r6, [r2, r0]
 800671a: 1d2d         	adds	r5, r5, #0x4
 800671c: 2d10         	cmp	r5, #0x10
 800671e: d1f4         	bne	0x800670a <pq_slipstream::primitives::aead::tag+0x46> @ imm = #-0x18
 8006720: 200c         	movs	r0, #0xc
 8006722: 900e         	str	r0, [sp, #0x38]
 8006724: 9058         	str	r0, [sp, #0x160]
 8006726: 2008         	movs	r0, #0x8
 8006728: 9057         	str	r0, [sp, #0x15c]
 800672a: 2004         	movs	r0, #0x4
 800672c: 9056         	str	r0, [sp, #0x158]
 800672e: ab54         	add	r3, sp, #0x150
 8006730: 3308         	adds	r3, #0x8
 8006732: 2400         	movs	r4, #0x0
 8006734: 5918         	ldr	r0, [r3, r4]
 8006736: 280f         	cmp	r0, #0xf
 8006738: d900         	bls	0x800673c <pq_slipstream::primitives::aead::tag+0x78> @ imm = #0x0
 800673a: e133         	b	0x80069a4 <pq_slipstream::primitives::aead::tag+0x2e0> @ imm = #0x266
 800673c: ad4a         	add	r5, sp, #0x128
 800673e: 5c2e         	ldrb	r6, [r5, r0]
 8006740: 22fc         	movs	r2, #0xfc
 8006742: 4032         	ands	r2, r6
 8006744: 542a         	strb	r2, [r5, r0]
 8006746: 1d24         	adds	r4, r4, #0x4
 8006748: 2c0c         	cmp	r4, #0xc
 800674a: d1f3         	bne	0x8006734 <pq_slipstream::primitives::aead::tag+0x70> @ imm = #-0x1a
 800674c: 9814         	ldr	r0, [sp, #0x50]
 800674e: 5a08         	ldrh	r0, [r1, r0]
 8006750: 9015         	str	r0, [sp, #0x54]
 8006752: 78c8         	ldrb	r0, [r1, #0x3]
 8006754: 900c         	str	r0, [sp, #0x30]
 8006756: 7888         	ldrb	r0, [r1, #0x2]
 8006758: 900b         	str	r0, [sp, #0x2c]
 800675a: 7808         	ldrb	r0, [r1]
 800675c: 9009         	str	r0, [sp, #0x24]
 800675e: 7848         	ldrb	r0, [r1, #0x1]
 8006760: 9008         	str	r0, [sp, #0x20]
 8006762: 1cc8         	adds	r0, r1, #0x3
 8006764: 8840         	ldrh	r0, [r0, #0x2]
 8006766: 9006         	str	r0, [sp, #0x18]
 8006768: 7a48         	ldrb	r0, [r1, #0x9]
 800676a: 9005         	str	r0, [sp, #0x14]
 800676c: 7a08         	ldrb	r0, [r1, #0x8]
 800676e: 9004         	str	r0, [sp, #0x10]
 8006770: 7988         	ldrb	r0, [r1, #0x6]
 8006772: 9003         	str	r0, [sp, #0xc]
 8006774: 79c8         	ldrb	r0, [r1, #0x7]
 8006776: 9002         	str	r0, [sp, #0x8]
 8006778: 984a         	ldr	r0, [sp, #0x128]
 800677a: 9007         	str	r0, [sp, #0x1c]
 800677c: 984d         	ldr	r0, [sp, #0x134]
 800677e: 9001         	str	r0, [sp, #0x4]
 8006780: ad2e         	add	r5, sp, #0xb8
 8006782: 4628         	mov	r0, r5
 8006784: 3038         	adds	r0, #0x38
 8006786: 900f         	str	r0, [sp, #0x3c]
 8006788: 2128         	movs	r1, #0x28
 800678a: 910d         	str	r1, [sp, #0x34]
 800678c: f7f9 fdba    	bl	0x8000304 <__aeabi_memclr8> @ imm = #-0x648c
 8006790: a81e         	add	r0, sp, #0x78
 8006792: 3010         	adds	r0, #0x10
 8006794: 4629         	mov	r1, r5
 8006796: c85c         	ldm	r0!, {r2, r3, r4, r6}
 8006798: c15c         	stm	r1!, {r2, r3, r4, r6}
 800679a: 2300         	movs	r3, #0x0
 800679c: 9314         	str	r3, [sp, #0x50]
 800679e: 933b         	str	r3, [sp, #0xec]
 80067a0: 9801         	ldr	r0, [sp, #0x4]
 80067a2: 0a00         	lsrs	r0, r0, #0x8
 80067a4: 903a         	str	r0, [sp, #0xe8]
 80067a6: 9339         	str	r3, [sp, #0xe4]
 80067a8: 9802         	ldr	r0, [sp, #0x8]
 80067aa: 0200         	lsls	r0, r0, #0x8
 80067ac: 9903         	ldr	r1, [sp, #0xc]
 80067ae: 1840         	adds	r0, r0, r1
 80067b0: 9904         	ldr	r1, [sp, #0x10]
 80067b2: 0409         	lsls	r1, r1, #0x10
 80067b4: 9a05         	ldr	r2, [sp, #0x14]
 80067b6: 0612         	lsls	r2, r2, #0x18
 80067b8: 1851         	adds	r1, r2, r1
 80067ba: 1808         	adds	r0, r1, r0
 80067bc: 0980         	lsrs	r0, r0, #0x6
 80067be: 9038         	str	r0, [sp, #0xe0]
 80067c0: 9337         	str	r3, [sp, #0xdc]
 80067c2: 9815         	ldr	r0, [sp, #0x54]
 80067c4: 0080         	lsls	r0, r0, #0x2
 80067c6: 9906         	ldr	r1, [sp, #0x18]
 80067c8: 0489         	lsls	r1, r1, #0x12
 80067ca: 1808         	adds	r0, r1, r0
 80067cc: 0980         	lsrs	r0, r0, #0x6
 80067ce: 9036         	str	r0, [sp, #0xd8]
 80067d0: 9335         	str	r3, [sp, #0xd4]
 80067d2: 9333         	str	r3, [sp, #0xcc]
 80067d4: 203f         	movs	r0, #0x3f
 80067d6: 0680         	lsls	r0, r0, #0x1a
 80067d8: 9015         	str	r0, [sp, #0x54]
 80067da: 9907         	ldr	r1, [sp, #0x1c]
 80067dc: 4381         	bics	r1, r0
 80067de: 9132         	str	r1, [sp, #0xc8]
 80067e0: 9808         	ldr	r0, [sp, #0x20]
 80067e2: 0200         	lsls	r0, r0, #0x8
 80067e4: 9909         	ldr	r1, [sp, #0x24]
 80067e6: 1840         	adds	r0, r0, r1
 80067e8: 990b         	ldr	r1, [sp, #0x2c]
 80067ea: 0409         	lsls	r1, r1, #0x10
 80067ec: 9a0c         	ldr	r2, [sp, #0x30]
 80067ee: 0612         	lsls	r2, r2, #0x18
 80067f0: 1851         	adds	r1, r2, r1
 80067f2: 1808         	adds	r0, r1, r0
 80067f4: 0100         	lsls	r0, r0, #0x4
 80067f6: 0980         	lsrs	r0, r0, #0x6
 80067f8: 9034         	str	r0, [sp, #0xd0]
 80067fa: 462e         	mov	r6, r5
 80067fc: 4628         	mov	r0, r5
 80067fe: 9913         	ldr	r1, [sp, #0x4c]
 8006800: 9c12         	ldr	r4, [sp, #0x48]
 8006802: 4622         	mov	r2, r4
 8006804: f7fb fce6    	bl	0x80021d4 <<pq_slipstream::primitives::aead::Poly1305>::padded> @ imm = #-0x4634
 8006808: 4628         	mov	r0, r5
 800680a: 9910         	ldr	r1, [sp, #0x40]
 800680c: 9d11         	ldr	r5, [sp, #0x44]
 800680e: 462a         	mov	r2, r5
 8006810: f7fb fce0    	bl	0x80021d4 <<pq_slipstream::primitives::aead::Poly1305>::padded> @ imm = #-0x4640
 8006814: 9814         	ldr	r0, [sp, #0x50]
 8006816: 9049         	str	r0, [sp, #0x124]
 8006818: 9548         	str	r5, [sp, #0x120]
 800681a: 9047         	str	r0, [sp, #0x11c]
 800681c: 9446         	str	r4, [sp, #0x118]
 800681e: a946         	add	r1, sp, #0x118
 8006820: 4630         	mov	r0, r6
 8006822: f7fb fafb    	bl	0x8001e1c <<pq_slipstream::primitives::aead::Poly1305>::block> @ imm = #-0x4a0a
 8006826: a84a         	add	r0, sp, #0x128
 8006828: 990d         	ldr	r1, [sp, #0x34]
 800682a: f7f9 fd6b    	bl	0x8000304 <__aeabi_memclr8> @ imm = #-0x652a
 800682e: a854         	add	r0, sp, #0x150
 8006830: 3010         	adds	r0, #0x10
 8006832: 4601         	mov	r1, r0
 8006834: 9e0f         	ldr	r6, [sp, #0x3c]
 8006836: ce2c         	ldm	r6!, {r2, r3, r5}
 8006838: c12c         	stm	r1!, {r2, r3, r5}
 800683a: ce2c         	ldm	r6!, {r2, r3, r5}
 800683c: c12c         	stm	r1!, {r2, r3, r5}
 800683e: ce3c         	ldm	r6!, {r2, r3, r4, r5}
 8006840: c13c         	stm	r1!, {r2, r3, r4, r5}
 8006842: 9e14         	ldr	r6, [sp, #0x50]
 8006844: 9663         	str	r6, [sp, #0x18c]
 8006846: 9662         	str	r6, [sp, #0x188]
 8006848: 2305         	movs	r3, #0x5
 800684a: 4632         	mov	r2, r6
 800684c: 4631         	mov	r1, r6
 800684e: 1844         	adds	r4, r0, r1
 8006850: 6864         	ldr	r4, [r4, #0x4]
 8006852: 5845         	ldr	r5, [r0, r1]
 8006854: 18eb         	adds	r3, r5, r3
 8006856: 4154         	adcs	r4, r2
 8006858: 461a         	mov	r2, r3
 800685a: 9d15         	ldr	r5, [sp, #0x54]
 800685c: 43aa         	bics	r2, r5
 800685e: ad4a         	add	r5, sp, #0x128
 8006860: 506a         	str	r2, [r5, r1]
 8006862: 186a         	adds	r2, r5, r1
 8006864: 6056         	str	r6, [r2, #0x4]
 8006866: 01a2         	lsls	r2, r4, #0x6
 8006868: 0e9b         	lsrs	r3, r3, #0x1a
 800686a: 189b         	adds	r3, r3, r2
 800686c: 0ea2         	lsrs	r2, r4, #0x1a
 800686e: 3108         	adds	r1, #0x8
 8006870: 2928         	cmp	r1, #0x28
 8006872: d1ec         	bne	0x800684e <pq_slipstream::primitives::aead::tag+0x18a> @ imm = #-0x28
 8006874: 2600         	movs	r6, #0x0
 8006876: 4258         	rsbs	r0, r3, #0
 8006878: 9054         	str	r0, [sp, #0x150]
 800687a: 4630         	mov	r0, r6
 800687c: 4190         	sbcs	r0, r2
 800687e: 9055         	str	r0, [sp, #0x154]
 8006880: a854         	add	r0, sp, #0x150
 8006882: 9855         	ldr	r0, [sp, #0x154]
 8006884: 900c         	str	r0, [sp, #0x30]
 8006886: 9854         	ldr	r0, [sp, #0x150]
 8006888: 900b         	str	r0, [sp, #0x2c]
 800688a: a854         	add	r0, sp, #0x150
 800688c: 3010         	adds	r0, #0x10
 800688e: a94a         	add	r1, sp, #0x128
 8006890: c91c         	ldm	r1!, {r2, r3, r4}
 8006892: c01c         	stm	r0!, {r2, r3, r4}
 8006894: c91c         	ldm	r1!, {r2, r3, r4}
 8006896: c01c         	stm	r0!, {r2, r3, r4}
 8006898: c93c         	ldm	r1!, {r2, r3, r4, r5}
 800689a: c03c         	stm	r0!, {r2, r3, r4, r5}
 800689c: 9664         	str	r6, [sp, #0x190]
 800689e: 9663         	str	r6, [sp, #0x18c]
 80068a0: 9662         	str	r6, [sp, #0x188]
 80068a2: 2110         	movs	r1, #0x10
 80068a4: 4634         	mov	r4, r6
 80068a6: 4632         	mov	r2, r6
 80068a8: 9613         	str	r6, [sp, #0x4c]
 80068aa: 9614         	str	r6, [sp, #0x50]
 80068ac: 960d         	str	r6, [sp, #0x34]
 80068ae: 9612         	str	r6, [sp, #0x48]
 80068b0: 9211         	str	r2, [sp, #0x44]
 80068b2: 9115         	str	r1, [sp, #0x54]
 80068b4: 980d         	ldr	r0, [sp, #0x34]
 80068b6: 901d         	str	r0, [sp, #0x74]
 80068b8: 901c         	str	r0, [sp, #0x70]
 80068ba: 9019         	str	r0, [sp, #0x64]
 80068bc: 9018         	str	r0, [sp, #0x60]
 80068be: 9017         	str	r0, [sp, #0x5c]
 80068c0: 9016         	str	r0, [sp, #0x58]
 80068c2: a82e         	add	r0, sp, #0xb8
 80068c4: 1840         	adds	r0, r0, r1
 80068c6: 6ac1         	ldr	r1, [r0, #0x2c]
 80068c8: 9a0c         	ldr	r2, [sp, #0x30]
 80068ca: 4391         	bics	r1, r2
 80068cc: ab54         	add	r3, sp, #0x150
 80068ce: 9d15         	ldr	r5, [sp, #0x54]
 80068d0: 195d         	adds	r5, r3, r5
 80068d2: 686d         	ldr	r5, [r5, #0x4]
 80068d4: 4015         	ands	r5, r2
 80068d6: 1869         	adds	r1, r5, r1
 80068d8: 911b         	str	r1, [sp, #0x6c]
 80068da: 9915         	ldr	r1, [sp, #0x54]
 80068dc: 5859         	ldr	r1, [r3, r1]
 80068de: 9a0b         	ldr	r2, [sp, #0x2c]
 80068e0: 4011         	ands	r1, r2
 80068e2: 6a80         	ldr	r0, [r0, #0x28]
 80068e4: 4390         	bics	r0, r2
 80068e6: 1808         	adds	r0, r1, r0
 80068e8: 901a         	str	r0, [sp, #0x68]
 80068ea: 261f         	movs	r6, #0x1f
 80068ec: 9410         	str	r4, [sp, #0x40]
 80068ee: 4621         	mov	r1, r4
 80068f0: 4031         	ands	r1, r6
 80068f2: 08e0         	lsrs	r0, r4, #0x3
 80068f4: 9a0e         	ldr	r2, [sp, #0x38]
 80068f6: 4010         	ands	r0, r2
 80068f8: ad16         	add	r5, sp, #0x58
 80068fa: 3510         	adds	r5, #0x10
 80068fc: 1a2a         	subs	r2, r5, r0
 80068fe: 6810         	ldr	r0, [r2]
 8006900: 900f         	str	r0, [sp, #0x3c]
 8006902: 6855         	ldr	r5, [r2, #0x4]
 8006904: 6893         	ldr	r3, [r2, #0x8]
 8006906: 68d2         	ldr	r2, [r2, #0xc]
 8006908: 408a         	lsls	r2, r1
 800690a: 404e         	eors	r6, r1
 800690c: 085c         	lsrs	r4, r3, #0x1
 800690e: 40f4         	lsrs	r4, r6
 8006910: 4314         	orrs	r4, r2
 8006912: 9812         	ldr	r0, [sp, #0x48]
 8006914: 4320         	orrs	r0, r4
 8006916: 9012         	str	r0, [sp, #0x48]
 8006918: 408b         	lsls	r3, r1
 800691a: 086a         	lsrs	r2, r5, #0x1
 800691c: 40f2         	lsrs	r2, r6
 800691e: 431a         	orrs	r2, r3
 8006920: 9814         	ldr	r0, [sp, #0x50]
 8006922: 4310         	orrs	r0, r2
 8006924: 9014         	str	r0, [sp, #0x50]
 8006926: 408d         	lsls	r5, r1
 8006928: 9b0f         	ldr	r3, [sp, #0x3c]
 800692a: 0858         	lsrs	r0, r3, #0x1
 800692c: 40f0         	lsrs	r0, r6
 800692e: 4328         	orrs	r0, r5
 8006930: 9a13         	ldr	r2, [sp, #0x4c]
 8006932: 4302         	orrs	r2, r0
 8006934: 9213         	str	r2, [sp, #0x4c]
 8006936: 9a11         	ldr	r2, [sp, #0x44]
 8006938: 408b         	lsls	r3, r1
 800693a: 9915         	ldr	r1, [sp, #0x54]
 800693c: 431a         	orrs	r2, r3
 800693e: 9c10         	ldr	r4, [sp, #0x40]
 8006940: 341a         	adds	r4, #0x1a
 8006942: 3108         	adds	r1, #0x8
 8006944: 2938         	cmp	r1, #0x38
 8006946: d1b3         	bne	0x80068b0 <pq_slipstream::primitives::aead::tag+0x1ec> @ imm = #-0x9a
 8006948: 982e         	ldr	r0, [sp, #0xb8]
 800694a: 1883         	adds	r3, r0, r2
 800694c: 9d0a         	ldr	r5, [sp, #0x28]
 800694e: 702b         	strb	r3, [r5]
 8006950: 9a2f         	ldr	r2, [sp, #0xbc]
 8006952: 9813         	ldr	r0, [sp, #0x4c]
 8006954: 4142         	adcs	r2, r0
 8006956: 712a         	strb	r2, [r5, #0x4]
 8006958: 9930         	ldr	r1, [sp, #0xc0]
 800695a: 9814         	ldr	r0, [sp, #0x50]
 800695c: 4141         	adcs	r1, r0
 800695e: 7229         	strb	r1, [r5, #0x8]
 8006960: 9831         	ldr	r0, [sp, #0xc4]
 8006962: 9c12         	ldr	r4, [sp, #0x48]
 8006964: 4160         	adcs	r0, r4
 8006966: 0c1c         	lsrs	r4, r3, #0x10
 8006968: 70ac         	strb	r4, [r5, #0x2]
 800696a: 0a1c         	lsrs	r4, r3, #0x8
 800696c: 706c         	strb	r4, [r5, #0x1]
 800696e: 0e1b         	lsrs	r3, r3, #0x18
 8006970: 70eb         	strb	r3, [r5, #0x3]
 8006972: 0c13         	lsrs	r3, r2, #0x10
 8006974: 71ab         	strb	r3, [r5, #0x6]
 8006976: 0e13         	lsrs	r3, r2, #0x18
 8006978: 71eb         	strb	r3, [r5, #0x7]
 800697a: 0a12         	lsrs	r2, r2, #0x8
 800697c: 716a         	strb	r2, [r5, #0x5]
 800697e: 7328         	strb	r0, [r5, #0xc]
 8006980: 0e0a         	lsrs	r2, r1, #0x18
 8006982: 72ea         	strb	r2, [r5, #0xb]
 8006984: 0c0a         	lsrs	r2, r1, #0x10
 8006986: 72aa         	strb	r2, [r5, #0xa]
 8006988: 0a09         	lsrs	r1, r1, #0x8
 800698a: 7269         	strb	r1, [r5, #0x9]
 800698c: 0e01         	lsrs	r1, r0, #0x18
 800698e: 73e9         	strb	r1, [r5, #0xf]
 8006990: 0c01         	lsrs	r1, r0, #0x10
 8006992: 73a9         	strb	r1, [r5, #0xe]
 8006994: 0a00         	lsrs	r0, r0, #0x8
 8006996: 7368         	strb	r0, [r5, #0xd]
 8006998: b067         	add	sp, #0x19c
 800699a: bdf0         	pop	{r4, r5, r6, r7, pc}
 800699c: 2110         	movs	r1, #0x10
 800699e: 4a03         	ldr	r2, [pc, #0xc]          @ 0x80069ac <pq_slipstream::primitives::aead::tag+0x2e8>
 80069a0: f000 fefc    	bl	0x800779c <core::panicking::panic_bounds_check> @ imm = #0xdf8
 80069a4: 2110         	movs	r1, #0x10
 80069a6: 4a02         	ldr	r2, [pc, #0x8]          @ 0x80069b0 <pq_slipstream::primitives::aead::tag+0x2ec>
 80069a8: f000 fef8    	bl	0x800779c <core::panicking::panic_bounds_check> @ imm = #0xdf0
 80069ac: c0 83 00 08  	.word	0x080083c0
 80069b0: b0 83 00 08  	.word	0x080083b0

080069b4 <pq_slipstream::primitives::aead::aead_open>:
 80069b4: b5f0         	push	{r4, r5, r6, r7, lr}
 80069b6: af03         	add	r7, sp, #0xc
 80069b8: b08b         	sub	sp, #0x2c
 80069ba: 4615         	mov	r5, r2
 80069bc: 460a         	mov	r2, r1
 80069be: 4606         	mov	r6, r0
 80069c0: 68f8         	ldr	r0, [r7, #0xc]
 80069c2: 9004         	str	r0, [sp, #0x10]
 80069c4: 9002         	str	r0, [sp, #0x8]
 80069c6: 68bc         	ldr	r4, [r7, #0x8]
 80069c8: 9401         	str	r4, [sp, #0x4]
 80069ca: 9300         	str	r3, [sp]
 80069cc: a806         	add	r0, sp, #0x18
 80069ce: 4631         	mov	r1, r6
 80069d0: 9205         	str	r2, [sp, #0x14]
 80069d2: 462b         	mov	r3, r5
 80069d4: f7ff fe76    	bl	0x80066c4 <pq_slipstream::primitives::aead::tag> @ imm = #-0x314
 80069d8: 2000         	movs	r0, #0x0
 80069da: 693a         	ldr	r2, [r7, #0x10]
 80069dc: 4601         	mov	r1, r0
 80069de: ab06         	add	r3, sp, #0x18
 80069e0: 5c1b         	ldrb	r3, [r3, r0]
 80069e2: 5c15         	ldrb	r5, [r2, r0]
 80069e4: 405d         	eors	r5, r3
 80069e6: 4329         	orrs	r1, r5
 80069e8: 1c40         	adds	r0, r0, #0x1
 80069ea: 2810         	cmp	r0, #0x10
 80069ec: d1f7         	bne	0x80069de <pq_slipstream::primitives::aead::aead_open+0x2a> @ imm = #-0x12
 80069ee: a80a         	add	r0, sp, #0x28
 80069f0: 7001         	strb	r1, [r0]
 80069f2: 7800         	ldrb	r0, [r0]
 80069f4: 2800         	cmp	r0, #0x0
 80069f6: d001         	beq	0x80069fc <pq_slipstream::primitives::aead::aead_open+0x48> @ imm = #0x2
 80069f8: 2001         	movs	r0, #0x1
 80069fa: e006         	b	0x8006a0a <pq_slipstream::primitives::aead::aead_open+0x56> @ imm = #0xc
 80069fc: 4630         	mov	r0, r6
 80069fe: 9905         	ldr	r1, [sp, #0x14]
 8006a00: 4622         	mov	r2, r4
 8006a02: 9b04         	ldr	r3, [sp, #0x10]
 8006a04: f7ff fcd6    	bl	0x80063b4 <pq_slipstream::primitives::aead::xor_stream> @ imm = #-0x654
 8006a08: 20ff         	movs	r0, #0xff
 8006a0a: b00b         	add	sp, #0x2c
 8006a0c: bdf0         	pop	{r4, r5, r6, r7, pc}
 8006a0e: d4d4         	bmi	0x80069ba <pq_slipstream::primitives::aead::aead_open+0x6> @ imm = #-0x58

08006a10 <pq_slipstream::primitives::hash::hmac_parts>:
 8006a10: b5f0         	push	{r4, r5, r6, r7, lr}
 8006a12: af03         	add	r7, sp, #0xc
 8006a14: b0d5         	sub	sp, #0x154
 8006a16: 461d         	mov	r5, r3
 8006a18: 4614         	mov	r4, r2
 8006a1a: 460e         	mov	r6, r1
 8006a1c: 9003         	str	r0, [sp, #0xc]
 8006a1e: a804         	add	r0, sp, #0x10
 8006a20: 2140         	movs	r1, #0x40
 8006a22: f7f9 fc4d    	bl	0x80002c0 <__aeabi_memclr4> @ imm = #-0x6766
 8006a26: 2c40         	cmp	r4, #0x40
 8006a28: d905         	bls	0x8006a36 <pq_slipstream::primitives::hash::hmac_parts+0x26> @ imm = #0xa
 8006a2a: a804         	add	r0, sp, #0x10
 8006a2c: 4631         	mov	r1, r6
 8006a2e: 4622         	mov	r2, r4
 8006a30: f000 f90e    	bl	0x8006c50 <pq_slipstream::primitives::hash::sha256> @ imm = #0x21c
 8006a34: e004         	b	0x8006a40 <pq_slipstream::primitives::hash::hmac_parts+0x30> @ imm = #0x8
 8006a36: a804         	add	r0, sp, #0x10
 8006a38: 4631         	mov	r1, r6
 8006a3a: 4622         	mov	r2, r4
 8006a3c: f7f9 fb97    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x68d2
 8006a40: 68b8         	ldr	r0, [r7, #0x8]
 8006a42: 9002         	str	r0, [sp, #0x8]
 8006a44: 2000         	movs	r0, #0x0
 8006a46: a904         	add	r1, sp, #0x10
 8006a48: 5c0a         	ldrb	r2, [r1, r0]
 8006a4a: 2336         	movs	r3, #0x36
 8006a4c: 4053         	eors	r3, r2
 8006a4e: 540b         	strb	r3, [r1, r0]
 8006a50: 1c40         	adds	r0, r0, #0x1
 8006a52: 2840         	cmp	r0, #0x40
 8006a54: d1f7         	bne	0x8006a46 <pq_slipstream::primitives::hash::hmac_parts+0x36> @ imm = #-0x12
 8006a56: ac14         	add	r4, sp, #0x50
 8006a58: 2140         	movs	r1, #0x40
 8006a5a: 9101         	str	r1, [sp, #0x4]
 8006a5c: 4620         	mov	r0, r4
 8006a5e: f7f9 fc51    	bl	0x8000304 <__aeabi_memclr8> @ imm = #-0x675e
 8006a62: 2600         	movs	r6, #0x0
 8006a64: 962d         	str	r6, [sp, #0xb4]
 8006a66: 962c         	str	r6, [sp, #0xb0]
 8006a68: 962e         	str	r6, [sp, #0xb8]
 8006a6a: 482c         	ldr	r0, [pc, #0xb0]         @ 0x8006b1c <pq_slipstream::primitives::hash::hmac_parts+0x10c>
 8006a6c: 902b         	str	r0, [sp, #0xac]
 8006a6e: 482c         	ldr	r0, [pc, #0xb0]         @ 0x8006b20 <pq_slipstream::primitives::hash::hmac_parts+0x110>
 8006a70: 902a         	str	r0, [sp, #0xa8]
 8006a72: 482c         	ldr	r0, [pc, #0xb0]         @ 0x8006b24 <pq_slipstream::primitives::hash::hmac_parts+0x114>
 8006a74: 9029         	str	r0, [sp, #0xa4]
 8006a76: 482c         	ldr	r0, [pc, #0xb0]         @ 0x8006b28 <pq_slipstream::primitives::hash::hmac_parts+0x118>
 8006a78: 9028         	str	r0, [sp, #0xa0]
 8006a7a: 482c         	ldr	r0, [pc, #0xb0]         @ 0x8006b2c <pq_slipstream::primitives::hash::hmac_parts+0x11c>
 8006a7c: 9027         	str	r0, [sp, #0x9c]
 8006a7e: 482c         	ldr	r0, [pc, #0xb0]         @ 0x8006b30 <pq_slipstream::primitives::hash::hmac_parts+0x120>
 8006a80: 9026         	str	r0, [sp, #0x98]
 8006a82: 482c         	ldr	r0, [pc, #0xb0]         @ 0x8006b34 <pq_slipstream::primitives::hash::hmac_parts+0x124>
 8006a84: 9025         	str	r0, [sp, #0x94]
 8006a86: 482c         	ldr	r0, [pc, #0xb0]         @ 0x8006b38 <pq_slipstream::primitives::hash::hmac_parts+0x128>
 8006a88: 9024         	str	r0, [sp, #0x90]
 8006a8a: a904         	add	r1, sp, #0x10
 8006a8c: 4620         	mov	r0, r4
 8006a8e: 9a01         	ldr	r2, [sp, #0x4]
 8006a90: f7fe fa7c    	bl	0x8004f8c <<pq_slipstream::primitives::hash::Sha256>::update> @ imm = #-0x1b08
 8006a94: 9802         	ldr	r0, [sp, #0x8]
 8006a96: 2800         	cmp	r0, #0x0
 8006a98: d009         	beq	0x8006aae <pq_slipstream::primitives::hash::hmac_parts+0x9e> @ imm = #0x12
 8006a9a: 00c0         	lsls	r0, r0, #0x3
 8006a9c: 182c         	adds	r4, r5, r0
 8006a9e: cd06         	ldm	r5!, {r1, r2}
 8006aa0: a814         	add	r0, sp, #0x50
 8006aa2: 3d08         	subs	r5, #0x8
 8006aa4: f7fe fa72    	bl	0x8004f8c <<pq_slipstream::primitives::hash::Sha256>::update> @ imm = #-0x1b1c
 8006aa8: 3508         	adds	r5, #0x8
 8006aaa: 42a5         	cmp	r5, r4
 8006aac: d1f7         	bne	0x8006a9e <pq_slipstream::primitives::hash::hmac_parts+0x8e> @ imm = #-0x12
 8006aae: a804         	add	r0, sp, #0x10
 8006ab0: 5d81         	ldrb	r1, [r0, r6]
 8006ab2: 226a         	movs	r2, #0x6a
 8006ab4: 404a         	eors	r2, r1
 8006ab6: 5582         	strb	r2, [r0, r6]
 8006ab8: 1c76         	adds	r6, r6, #0x1
 8006aba: 2e40         	cmp	r6, #0x40
 8006abc: d1f7         	bne	0x8006aae <pq_slipstream::primitives::hash::hmac_parts+0x9e> @ imm = #-0x12
 8006abe: ad30         	add	r5, sp, #0xc0
 8006ac0: 2440         	movs	r4, #0x40
 8006ac2: 4628         	mov	r0, r5
 8006ac4: 4621         	mov	r1, r4
 8006ac6: f7f9 fc1d    	bl	0x8000304 <__aeabi_memclr8> @ imm = #-0x67c6
 8006aca: 2000         	movs	r0, #0x0
 8006acc: 9049         	str	r0, [sp, #0x124]
 8006ace: 9048         	str	r0, [sp, #0x120]
 8006ad0: 904a         	str	r0, [sp, #0x128]
 8006ad2: 4812         	ldr	r0, [pc, #0x48]         @ 0x8006b1c <pq_slipstream::primitives::hash::hmac_parts+0x10c>
 8006ad4: 9047         	str	r0, [sp, #0x11c]
 8006ad6: 4812         	ldr	r0, [pc, #0x48]         @ 0x8006b20 <pq_slipstream::primitives::hash::hmac_parts+0x110>
 8006ad8: 9046         	str	r0, [sp, #0x118]
 8006ada: 4812         	ldr	r0, [pc, #0x48]         @ 0x8006b24 <pq_slipstream::primitives::hash::hmac_parts+0x114>
 8006adc: 9045         	str	r0, [sp, #0x114]
 8006ade: 4812         	ldr	r0, [pc, #0x48]         @ 0x8006b28 <pq_slipstream::primitives::hash::hmac_parts+0x118>
 8006ae0: 9044         	str	r0, [sp, #0x110]
 8006ae2: 4812         	ldr	r0, [pc, #0x48]         @ 0x8006b2c <pq_slipstream::primitives::hash::hmac_parts+0x11c>
 8006ae4: 9043         	str	r0, [sp, #0x10c]
 8006ae6: 4812         	ldr	r0, [pc, #0x48]         @ 0x8006b30 <pq_slipstream::primitives::hash::hmac_parts+0x120>
 8006ae8: 9042         	str	r0, [sp, #0x108]
 8006aea: 4812         	ldr	r0, [pc, #0x48]         @ 0x8006b34 <pq_slipstream::primitives::hash::hmac_parts+0x124>
 8006aec: 9041         	str	r0, [sp, #0x104]
 8006aee: 4812         	ldr	r0, [pc, #0x48]         @ 0x8006b38 <pq_slipstream::primitives::hash::hmac_parts+0x128>
 8006af0: 9040         	str	r0, [sp, #0x100]
 8006af2: a904         	add	r1, sp, #0x10
 8006af4: 4628         	mov	r0, r5
 8006af6: 4622         	mov	r2, r4
 8006af8: f7fe fa48    	bl	0x8004f8c <<pq_slipstream::primitives::hash::Sha256>::update> @ imm = #-0x1b70
 8006afc: ac4d         	add	r4, sp, #0x134
 8006afe: a914         	add	r1, sp, #0x50
 8006b00: 4620         	mov	r0, r4
 8006b02: f7fe fb49    	bl	0x8005198 <<pq_slipstream::primitives::hash::Sha256>::finalize> @ imm = #-0x196e
 8006b06: 2220         	movs	r2, #0x20
 8006b08: 4628         	mov	r0, r5
 8006b0a: 4621         	mov	r1, r4
 8006b0c: f7fe fa3e    	bl	0x8004f8c <<pq_slipstream::primitives::hash::Sha256>::update> @ imm = #-0x1b84
 8006b10: 9803         	ldr	r0, [sp, #0xc]
 8006b12: 4629         	mov	r1, r5
 8006b14: f7fe fb40    	bl	0x8005198 <<pq_slipstream::primitives::hash::Sha256>::finalize> @ imm = #-0x1980
 8006b18: b055         	add	sp, #0x154
 8006b1a: bdf0         	pop	{r4, r5, r6, r7, pc}
 8006b1c: 19 cd e0 5b  	.word	0x5be0cd19
 8006b20: ab d9 83 1f  	.word	0x1f83d9ab
 8006b24: 8c 68 05 9b  	.word	0x9b05688c
 8006b28: 7f 52 0e 51  	.word	0x510e527f
 8006b2c: 3a f5 4f a5  	.word	0xa54ff53a
 8006b30: 72 f3 6e 3c  	.word	0x3c6ef372
 8006b34: 85 ae 67 bb  	.word	0xbb67ae85
 8006b38: 67 e6 09 6a  	.word	0x6a09e667

08006b3c <pq_slipstream::primitives::hash::hkdf_expand>:
 8006b3c: b5f0         	push	{r4, r5, r6, r7, lr}
 8006b3e: af03         	add	r7, sp, #0xc
 8006b40: b0a1         	sub	sp, #0x84
 8006b42: ac03         	add	r4, sp, #0xc
 8006b44: c407         	stm	r4!, {r0, r1, r2}
 8006b46: 21ff         	movs	r1, #0xff
 8006b48: 0148         	lsls	r0, r1, #0x5
 8006b4a: 68bd         	ldr	r5, [r7, #0x8]
 8006b4c: 4285         	cmp	r5, r0
 8006b4e: d901         	bls	0x8006b54 <pq_slipstream::primitives::hash::hkdf_expand+0x18> @ imm = #0x2
 8006b50: 2000         	movs	r0, #0x0
 8006b52: e03a         	b	0x8006bca <pq_slipstream::primitives::hash::hkdf_expand+0x8e> @ imm = #0x74
 8006b54: 461e         	mov	r6, r3
 8006b56: 9102         	str	r1, [sp, #0x8]
 8006b58: a80a         	add	r0, sp, #0x28
 8006b5a: 2420         	movs	r4, #0x20
 8006b5c: 4621         	mov	r1, r4
 8006b5e: f7f9 fbaf    	bl	0x80002c0 <__aeabi_memclr4> @ imm = #-0x68a2
 8006b62: 2d00         	cmp	r5, #0x0
 8006b64: d030         	beq	0x8006bc8 <pq_slipstream::primitives::hash::hkdf_expand+0x8c> @ imm = #0x60
 8006b66: 2000         	movs	r0, #0x0
 8006b68: 4602         	mov	r2, r0
 8006b6a: 9406         	str	r4, [sp, #0x18]
 8006b6c: 9609         	str	r6, [sp, #0x24]
 8006b6e: 1c52         	adds	r2, r2, #0x1
 8006b70: a912         	add	r1, sp, #0x48
 8006b72: 9208         	str	r2, [sp, #0x20]
 8006b74: 700a         	strb	r2, [r1]
 8006b76: 2201         	movs	r2, #0x1
 8006b78: 9220         	str	r2, [sp, #0x80]
 8006b7a: 911f         	str	r1, [sp, #0x7c]
 8006b7c: 9905         	ldr	r1, [sp, #0x14]
 8006b7e: 911e         	str	r1, [sp, #0x78]
 8006b80: 9904         	ldr	r1, [sp, #0x10]
 8006b82: 911d         	str	r1, [sp, #0x74]
 8006b84: 901c         	str	r0, [sp, #0x70]
 8006b86: ae0a         	add	r6, sp, #0x28
 8006b88: 961b         	str	r6, [sp, #0x6c]
 8006b8a: 2003         	movs	r0, #0x3
 8006b8c: 9000         	str	r0, [sp]
 8006b8e: 4622         	mov	r2, r4
 8006b90: ac13         	add	r4, sp, #0x4c
 8006b92: ab1b         	add	r3, sp, #0x6c
 8006b94: 4620         	mov	r0, r4
 8006b96: 9903         	ldr	r1, [sp, #0xc]
 8006b98: f7ff ff3a    	bl	0x8006a10 <pq_slipstream::primitives::hash::hmac_parts> @ imm = #-0x18c
 8006b9c: 9607         	str	r6, [sp, #0x1c]
 8006b9e: 4630         	mov	r0, r6
 8006ba0: cc4e         	ldm	r4!, {r1, r2, r3, r6}
 8006ba2: c04e         	stm	r0!, {r1, r2, r3, r6}
 8006ba4: cc4e         	ldm	r4!, {r1, r2, r3, r6}
 8006ba6: c04e         	stm	r0!, {r1, r2, r3, r6}
 8006ba8: 2d20         	cmp	r5, #0x20
 8006baa: 462c         	mov	r4, r5
 8006bac: d300         	blo	0x8006bb0 <pq_slipstream::primitives::hash::hkdf_expand+0x74> @ imm = #0x0
 8006bae: 9c06         	ldr	r4, [sp, #0x18]
 8006bb0: 9e09         	ldr	r6, [sp, #0x24]
 8006bb2: 4630         	mov	r0, r6
 8006bb4: 9907         	ldr	r1, [sp, #0x1c]
 8006bb6: 4622         	mov	r2, r4
 8006bb8: f7f9 fad9    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x6a4e
 8006bbc: 1936         	adds	r6, r6, r4
 8006bbe: 1b2d         	subs	r5, r5, r4
 8006bc0: 9c06         	ldr	r4, [sp, #0x18]
 8006bc2: 4620         	mov	r0, r4
 8006bc4: 9a08         	ldr	r2, [sp, #0x20]
 8006bc6: d1d1         	bne	0x8006b6c <pq_slipstream::primitives::hash::hkdf_expand+0x30> @ imm = #-0x5e
 8006bc8: 9802         	ldr	r0, [sp, #0x8]
 8006bca: b021         	add	sp, #0x84
 8006bcc: bdf0         	pop	{r4, r5, r6, r7, pc}
 8006bce: d4d4         	bmi	0x8006b7a <pq_slipstream::primitives::hash::hkdf_expand+0x3e> @ imm = #-0x58

08006bd0 <pq_slipstream::primitives::hash::sha256_parts>:
 8006bd0: b5f0         	push	{r4, r5, r6, r7, lr}
 8006bd2: af03         	add	r7, sp, #0xc
 8006bd4: b09d         	sub	sp, #0x74
 8006bd6: 4616         	mov	r6, r2
 8006bd8: 460d         	mov	r5, r1
 8006bda: 4604         	mov	r4, r0
 8006bdc: 4668         	mov	r0, sp
 8006bde: 2140         	movs	r1, #0x40
 8006be0: f7f9 fb90    	bl	0x8000304 <__aeabi_memclr8> @ imm = #-0x68e0
 8006be4: 2000         	movs	r0, #0x0
 8006be6: 9019         	str	r0, [sp, #0x64]
 8006be8: 9018         	str	r0, [sp, #0x60]
 8006bea: 901a         	str	r0, [sp, #0x68]
 8006bec: 4810         	ldr	r0, [pc, #0x40]         @ 0x8006c30 <pq_slipstream::primitives::hash::sha256_parts+0x60>
 8006bee: 9017         	str	r0, [sp, #0x5c]
 8006bf0: 4810         	ldr	r0, [pc, #0x40]         @ 0x8006c34 <pq_slipstream::primitives::hash::sha256_parts+0x64>
 8006bf2: 9016         	str	r0, [sp, #0x58]
 8006bf4: 4810         	ldr	r0, [pc, #0x40]         @ 0x8006c38 <pq_slipstream::primitives::hash::sha256_parts+0x68>
 8006bf6: 9015         	str	r0, [sp, #0x54]
 8006bf8: 4810         	ldr	r0, [pc, #0x40]         @ 0x8006c3c <pq_slipstream::primitives::hash::sha256_parts+0x6c>
 8006bfa: 9014         	str	r0, [sp, #0x50]
 8006bfc: 4810         	ldr	r0, [pc, #0x40]         @ 0x8006c40 <pq_slipstream::primitives::hash::sha256_parts+0x70>
 8006bfe: 9013         	str	r0, [sp, #0x4c]
 8006c00: 4810         	ldr	r0, [pc, #0x40]         @ 0x8006c44 <pq_slipstream::primitives::hash::sha256_parts+0x74>
 8006c02: 9012         	str	r0, [sp, #0x48]
 8006c04: 4810         	ldr	r0, [pc, #0x40]         @ 0x8006c48 <pq_slipstream::primitives::hash::sha256_parts+0x78>
 8006c06: 9011         	str	r0, [sp, #0x44]
 8006c08: 4810         	ldr	r0, [pc, #0x40]         @ 0x8006c4c <pq_slipstream::primitives::hash::sha256_parts+0x7c>
 8006c0a: 9010         	str	r0, [sp, #0x40]
 8006c0c: 2e00         	cmp	r6, #0x0
 8006c0e: d009         	beq	0x8006c24 <pq_slipstream::primitives::hash::sha256_parts+0x54> @ imm = #0x12
 8006c10: 00f0         	lsls	r0, r6, #0x3
 8006c12: 182e         	adds	r6, r5, r0
 8006c14: cd06         	ldm	r5!, {r1, r2}
 8006c16: 4668         	mov	r0, sp
 8006c18: 3d08         	subs	r5, #0x8
 8006c1a: f7fe f9b7    	bl	0x8004f8c <<pq_slipstream::primitives::hash::Sha256>::update> @ imm = #-0x1c92
 8006c1e: 3508         	adds	r5, #0x8
 8006c20: 42b5         	cmp	r5, r6
 8006c22: d1f7         	bne	0x8006c14 <pq_slipstream::primitives::hash::sha256_parts+0x44> @ imm = #-0x12
 8006c24: 4669         	mov	r1, sp
 8006c26: 4620         	mov	r0, r4
 8006c28: f7fe fab6    	bl	0x8005198 <<pq_slipstream::primitives::hash::Sha256>::finalize> @ imm = #-0x1a94
 8006c2c: b01d         	add	sp, #0x74
 8006c2e: bdf0         	pop	{r4, r5, r6, r7, pc}
 8006c30: 19 cd e0 5b  	.word	0x5be0cd19
 8006c34: ab d9 83 1f  	.word	0x1f83d9ab
 8006c38: 8c 68 05 9b  	.word	0x9b05688c
 8006c3c: 7f 52 0e 51  	.word	0x510e527f
 8006c40: 3a f5 4f a5  	.word	0xa54ff53a
 8006c44: 72 f3 6e 3c  	.word	0x3c6ef372
 8006c48: 85 ae 67 bb  	.word	0xbb67ae85
 8006c4c: 67 e6 09 6a  	.word	0x6a09e667

08006c50 <pq_slipstream::primitives::hash::sha256>:
 8006c50: b5f0         	push	{r4, r5, r6, r7, lr}
 8006c52: af03         	add	r7, sp, #0xc
 8006c54: b09f         	sub	sp, #0x7c
 8006c56: 4616         	mov	r6, r2
 8006c58: 460c         	mov	r4, r1
 8006c5a: 9001         	str	r0, [sp, #0x4]
 8006c5c: ad02         	add	r5, sp, #0x8
 8006c5e: 2140         	movs	r1, #0x40
 8006c60: 4628         	mov	r0, r5
 8006c62: f7f9 fb4f    	bl	0x8000304 <__aeabi_memclr8> @ imm = #-0x6962
 8006c66: 2000         	movs	r0, #0x0
 8006c68: 901b         	str	r0, [sp, #0x6c]
 8006c6a: 901a         	str	r0, [sp, #0x68]
 8006c6c: 901c         	str	r0, [sp, #0x70]
 8006c6e: 480d         	ldr	r0, [pc, #0x34]         @ 0x8006ca4 <pq_slipstream::primitives::hash::sha256+0x54>
 8006c70: 9019         	str	r0, [sp, #0x64]
 8006c72: 480d         	ldr	r0, [pc, #0x34]         @ 0x8006ca8 <pq_slipstream::primitives::hash::sha256+0x58>
 8006c74: 9018         	str	r0, [sp, #0x60]
 8006c76: 480d         	ldr	r0, [pc, #0x34]         @ 0x8006cac <pq_slipstream::primitives::hash::sha256+0x5c>
 8006c78: 9017         	str	r0, [sp, #0x5c]
 8006c7a: 480d         	ldr	r0, [pc, #0x34]         @ 0x8006cb0 <pq_slipstream::primitives::hash::sha256+0x60>
 8006c7c: 9016         	str	r0, [sp, #0x58]
 8006c7e: 480d         	ldr	r0, [pc, #0x34]         @ 0x8006cb4 <pq_slipstream::primitives::hash::sha256+0x64>
 8006c80: 9015         	str	r0, [sp, #0x54]
 8006c82: 480d         	ldr	r0, [pc, #0x34]         @ 0x8006cb8 <pq_slipstream::primitives::hash::sha256+0x68>
 8006c84: 9014         	str	r0, [sp, #0x50]
 8006c86: 480d         	ldr	r0, [pc, #0x34]         @ 0x8006cbc <pq_slipstream::primitives::hash::sha256+0x6c>
 8006c88: 9013         	str	r0, [sp, #0x4c]
 8006c8a: 480d         	ldr	r0, [pc, #0x34]         @ 0x8006cc0 <pq_slipstream::primitives::hash::sha256+0x70>
 8006c8c: 9012         	str	r0, [sp, #0x48]
 8006c8e: 4628         	mov	r0, r5
 8006c90: 4621         	mov	r1, r4
 8006c92: 4632         	mov	r2, r6
 8006c94: f7fe f97a    	bl	0x8004f8c <<pq_slipstream::primitives::hash::Sha256>::update> @ imm = #-0x1d0c
 8006c98: 9801         	ldr	r0, [sp, #0x4]
 8006c9a: 4629         	mov	r1, r5
 8006c9c: f7fe fa7c    	bl	0x8005198 <<pq_slipstream::primitives::hash::Sha256>::finalize> @ imm = #-0x1b08
 8006ca0: b01f         	add	sp, #0x7c
 8006ca2: bdf0         	pop	{r4, r5, r6, r7, pc}
 8006ca4: 19 cd e0 5b  	.word	0x5be0cd19
 8006ca8: ab d9 83 1f  	.word	0x1f83d9ab
 8006cac: 8c 68 05 9b  	.word	0x9b05688c
 8006cb0: 7f 52 0e 51  	.word	0x510e527f
 8006cb4: 3a f5 4f a5  	.word	0xa54ff53a
 8006cb8: 72 f3 6e 3c  	.word	0x3c6ef372
 8006cbc: 85 ae 67 bb  	.word	0xbb67ae85
 8006cc0: 67 e6 09 6a  	.word	0x6a09e667

08006cc4 <pq_slipstream::primitives::curve::x25519_shared>:
 8006cc4: b5d0         	push	{r4, r6, r7, lr}
 8006cc6: af02         	add	r7, sp, #0x8
 8006cc8: b08a         	sub	sp, #0x28
 8006cca: 4604         	mov	r4, r0
 8006ccc: a801         	add	r0, sp, #0x4
 8006cce: f000 f81b    	bl	0x8006d08 <pq_slipstream::primitives::curve::x25519> @ imm = #0x36
 8006cd2: 2100         	movs	r1, #0x0
 8006cd4: 4608         	mov	r0, r1
 8006cd6: aa01         	add	r2, sp, #0x4
 8006cd8: 5c52         	ldrb	r2, [r2, r1]
 8006cda: 4310         	orrs	r0, r2
 8006cdc: 1c49         	adds	r1, r1, #0x1
 8006cde: 2920         	cmp	r1, #0x20
 8006ce0: d1f9         	bne	0x8006cd6 <pq_slipstream::primitives::curve::x25519_shared+0x12> @ imm = #-0xe
 8006ce2: a909         	add	r1, sp, #0x24
 8006ce4: 7008         	strb	r0, [r1]
 8006ce6: 7809         	ldrb	r1, [r1]
 8006ce8: 1c60         	adds	r0, r4, #0x1
 8006cea: 2900         	cmp	r1, #0x0
 8006cec: d005         	beq	0x8006cfa <pq_slipstream::primitives::curve::x25519_shared+0x36> @ imm = #0xa
 8006cee: a901         	add	r1, sp, #0x4
 8006cf0: 2220         	movs	r2, #0x20
 8006cf2: f7f9 fa3c    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x6b88
 8006cf6: 2000         	movs	r0, #0x0
 8006cf8: e002         	b	0x8006d00 <pq_slipstream::primitives::curve::x25519_shared+0x3c> @ imm = #0x4
 8006cfa: 2102         	movs	r1, #0x2
 8006cfc: 7001         	strb	r1, [r0]
 8006cfe: 2001         	movs	r0, #0x1
 8006d00: 7020         	strb	r0, [r4]
 8006d02: b00a         	add	sp, #0x28
 8006d04: bdd0         	pop	{r4, r6, r7, pc}
 8006d06: d4d4         	bmi	0x8006cb2 <pq_slipstream::primitives::hash::sha256+0x62> @ imm = #-0x58

08006d08 <pq_slipstream::primitives::curve::x25519>:
 8006d08: b5f0         	push	{r4, r5, r6, r7, lr}
 8006d0a: af03         	add	r7, sp, #0xc
 8006d0c: b0ff         	sub	sp, #0x1fc
 8006d0e: b0ff         	sub	sp, #0x1fc
 8006d10: b0e1         	sub	sp, #0x184
 8006d12: 4b78         	ldr	r3, [pc, #0x1e0]        @ 0x8006ef4 <pq_slipstream::primitives::curve::x25519+0x1ec>
 8006d14: 446b         	add	r3, sp, r3
 8006d16: 9317         	str	r3, [sp, #0x5c]
 8006d18: 4614         	mov	r4, r2
 8006d1a: 9009         	str	r0, [sp, #0x24]
 8006d1c: ad24         	add	r5, sp, #0x90
 8006d1e: 2220         	movs	r2, #0x20
 8006d20: 4628         	mov	r0, r5
 8006d22: f7f9 fa24    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x6bb8
 8006d26: 7828         	ldrb	r0, [r5]
 8006d28: 21f8         	movs	r1, #0xf8
 8006d2a: 4001         	ands	r1, r0
 8006d2c: 7029         	strb	r1, [r5]
 8006d2e: 7fe8         	ldrb	r0, [r5, #0x1f]
 8006d30: 213f         	movs	r1, #0x3f
 8006d32: 910a         	str	r1, [sp, #0x28]
 8006d34: 4008         	ands	r0, r1
 8006d36: 3040         	adds	r0, #0x40
 8006d38: 77e8         	strb	r0, [r5, #0x1f]
 8006d3a: 78e0         	ldrb	r0, [r4, #0x3]
 8006d3c: 9023         	str	r0, [sp, #0x8c]
 8006d3e: 78a0         	ldrb	r0, [r4, #0x2]
 8006d40: 9022         	str	r0, [sp, #0x88]
 8006d42: 7820         	ldrb	r0, [r4]
 8006d44: 9021         	str	r0, [sp, #0x84]
 8006d46: 7860         	ldrb	r0, [r4, #0x1]
 8006d48: 9020         	str	r0, [sp, #0x80]
 8006d4a: 7920         	ldrb	r0, [r4, #0x4]
 8006d4c: 901f         	str	r0, [sp, #0x7c]
 8006d4e: 7960         	ldrb	r0, [r4, #0x5]
 8006d50: 901e         	str	r0, [sp, #0x78]
 8006d52: 7a60         	ldrb	r0, [r4, #0x9]
 8006d54: 901d         	str	r0, [sp, #0x74]
 8006d56: 7a20         	ldrb	r0, [r4, #0x8]
 8006d58: 901c         	str	r0, [sp, #0x70]
 8006d5a: 79a0         	ldrb	r0, [r4, #0x6]
 8006d5c: 901b         	str	r0, [sp, #0x6c]
 8006d5e: 79e0         	ldrb	r0, [r4, #0x7]
 8006d60: 901a         	str	r0, [sp, #0x68]
 8006d62: 7ae0         	ldrb	r0, [r4, #0xb]
 8006d64: 9019         	str	r0, [sp, #0x64]
 8006d66: 7aa0         	ldrb	r0, [r4, #0xa]
 8006d68: 9018         	str	r0, [sp, #0x60]
 8006d6a: 7be0         	ldrb	r0, [r4, #0xf]
 8006d6c: 9011         	str	r0, [sp, #0x44]
 8006d6e: 7ba0         	ldrb	r0, [r4, #0xe]
 8006d70: 9010         	str	r0, [sp, #0x40]
 8006d72: 7b20         	ldrb	r0, [r4, #0xc]
 8006d74: 900f         	str	r0, [sp, #0x3c]
 8006d76: 7b60         	ldrb	r0, [r4, #0xd]
 8006d78: 900e         	str	r0, [sp, #0x38]
 8006d7a: 7ca0         	ldrb	r0, [r4, #0x12]
 8006d7c: 9012         	str	r0, [sp, #0x48]
 8006d7e: 7c20         	ldrb	r0, [r4, #0x10]
 8006d80: 900d         	str	r0, [sp, #0x34]
 8006d82: 7c60         	ldrb	r0, [r4, #0x11]
 8006d84: 900c         	str	r0, [sp, #0x30]
 8006d86: 7da0         	ldrb	r0, [r4, #0x16]
 8006d88: 9013         	str	r0, [sp, #0x4c]
 8006d8a: 7d60         	ldrb	r0, [r4, #0x15]
 8006d8c: 900b         	str	r0, [sp, #0x2c]
 8006d8e: 7ce0         	ldrb	r0, [r4, #0x13]
 8006d90: 9008         	str	r0, [sp, #0x20]
 8006d92: 7d20         	ldrb	r0, [r4, #0x14]
 8006d94: 9007         	str	r0, [sp, #0x1c]
 8006d96: 7e20         	ldrb	r0, [r4, #0x18]
 8006d98: 9014         	str	r0, [sp, #0x50]
 8006d9a: 7de0         	ldrb	r0, [r4, #0x17]
 8006d9c: 9006         	str	r0, [sp, #0x18]
 8006d9e: 7e60         	ldrb	r0, [r4, #0x19]
 8006da0: 9005         	str	r0, [sp, #0x14]
 8006da2: 7ee0         	ldrb	r0, [r4, #0x1b]
 8006da4: 9015         	str	r0, [sp, #0x54]
 8006da6: 7ea0         	ldrb	r0, [r4, #0x1a]
 8006da8: 9004         	str	r0, [sp, #0x10]
 8006daa: 7f20         	ldrb	r0, [r4, #0x1c]
 8006dac: 9003         	str	r0, [sp, #0xc]
 8006dae: 7f60         	ldrb	r0, [r4, #0x1d]
 8006db0: 9016         	str	r0, [sp, #0x58]
 8006db2: 7fe0         	ldrb	r0, [r4, #0x1f]
 8006db4: 9002         	str	r0, [sp, #0x8]
 8006db6: 7fa0         	ldrb	r0, [r4, #0x1e]
 8006db8: 9001         	str	r0, [sp, #0x4]
 8006dba: 4c4f         	ldr	r4, [pc, #0x13c]        @ 0x8006ef8 <pq_slipstream::primitives::curve::x25519+0x1f0>
 8006dbc: a82c         	add	r0, sp, #0xb0
 8006dbe: 4621         	mov	r1, r4
 8006dc0: c94c         	ldm	r1!, {r2, r3, r6}
 8006dc2: c04c         	stm	r0!, {r2, r3, r6}
 8006dc4: c94c         	ldm	r1!, {r2, r3, r6}
 8006dc6: c04c         	stm	r0!, {r2, r3, r6}
 8006dc8: c96c         	ldm	r1!, {r2, r3, r5, r6}
 8006dca: c06c         	stm	r0!, {r2, r3, r5, r6}
 8006dcc: a836         	add	r0, sp, #0xd8
 8006dce: 2128         	movs	r1, #0x28
 8006dd0: f7f9 fa98    	bl	0x8000304 <__aeabi_memclr8> @ imm = #-0x6ad0
 8006dd4: 9801         	ldr	r0, [sp, #0x4]
 8006dd6: 0400         	lsls	r0, r0, #0x10
 8006dd8: 9902         	ldr	r1, [sp, #0x8]
 8006dda: 0609         	lsls	r1, r1, #0x18
 8006ddc: 1808         	adds	r0, r1, r0
 8006dde: 9916         	ldr	r1, [sp, #0x58]
 8006de0: 0209         	lsls	r1, r1, #0x8
 8006de2: 1840         	adds	r0, r0, r1
 8006de4: 0040         	lsls	r0, r0, #0x1
 8006de6: 0b40         	lsrs	r0, r0, #0xd
 8006de8: 9016         	str	r0, [sp, #0x58]
 8006dea: 9049         	str	r0, [sp, #0x124]
 8006dec: 9803         	ldr	r0, [sp, #0xc]
 8006dee: 1808         	adds	r0, r1, r0
 8006df0: 0500         	lsls	r0, r0, #0x14
 8006df2: 9904         	ldr	r1, [sp, #0x10]
 8006df4: 0409         	lsls	r1, r1, #0x10
 8006df6: 9a15         	ldr	r2, [sp, #0x54]
 8006df8: 0612         	lsls	r2, r2, #0x18
 8006dfa: 1851         	adds	r1, r2, r1
 8006dfc: 9b05         	ldr	r3, [sp, #0x14]
 8006dfe: 021a         	lsls	r2, r3, #0x8
 8006e00: 1889         	adds	r1, r1, r2
 8006e02: 0b09         	lsrs	r1, r1, #0xc
 8006e04: 1808         	adds	r0, r1, r0
 8006e06: 9015         	str	r0, [sp, #0x54]
 8006e08: 9048         	str	r0, [sp, #0x120]
 8006e0a: 9d06         	ldr	r5, [sp, #0x18]
 8006e0c: 0328         	lsls	r0, r5, #0xc
 8006e0e: 9914         	ldr	r1, [sp, #0x50]
 8006e10: 0509         	lsls	r1, r1, #0x14
 8006e12: 1808         	adds	r0, r1, r0
 8006e14: 0719         	lsls	r1, r3, #0x1c
 8006e16: 1808         	adds	r0, r1, r0
 8006e18: 0b40         	lsrs	r0, r0, #0xd
 8006e1a: 9014         	str	r0, [sp, #0x50]
 8006e1c: 9047         	str	r0, [sp, #0x11c]
 8006e1e: 9807         	ldr	r0, [sp, #0x1c]
 8006e20: 0200         	lsls	r0, r0, #0x8
 8006e22: 9b08         	ldr	r3, [sp, #0x20]
 8006e24: 18c0         	adds	r0, r0, r3
 8006e26: 990b         	ldr	r1, [sp, #0x2c]
 8006e28: 0409         	lsls	r1, r1, #0x10
 8006e2a: 9a13         	ldr	r2, [sp, #0x4c]
 8006e2c: 0612         	lsls	r2, r2, #0x18
 8006e2e: 1851         	adds	r1, r2, r1
 8006e30: 1808         	adds	r0, r1, r0
 8006e32: 0840         	lsrs	r0, r0, #0x1
 8006e34: 07e9         	lsls	r1, r5, #0x1f
 8006e36: 1840         	adds	r0, r0, r1
 8006e38: 9013         	str	r0, [sp, #0x4c]
 8006e3a: 9046         	str	r0, [sp, #0x118]
 8006e3c: 980c         	ldr	r0, [sp, #0x30]
 8006e3e: 0200         	lsls	r0, r0, #0x8
 8006e40: 9d0d         	ldr	r5, [sp, #0x34]
 8006e42: 1940         	adds	r0, r0, r5
 8006e44: 9912         	ldr	r1, [sp, #0x48]
 8006e46: 0409         	lsls	r1, r1, #0x10
 8006e48: 061a         	lsls	r2, r3, #0x18
 8006e4a: 1851         	adds	r1, r2, r1
 8006e4c: 1808         	adds	r0, r1, r0
 8006e4e: 01c0         	lsls	r0, r0, #0x7
 8006e50: 0b40         	lsrs	r0, r0, #0xd
 8006e52: 9012         	str	r0, [sp, #0x48]
 8006e54: 9045         	str	r0, [sp, #0x114]
 8006e56: 980e         	ldr	r0, [sp, #0x38]
 8006e58: 0200         	lsls	r0, r0, #0x8
 8006e5a: 9b0f         	ldr	r3, [sp, #0x3c]
 8006e5c: 18c0         	adds	r0, r0, r3
 8006e5e: 9910         	ldr	r1, [sp, #0x40]
 8006e60: 0409         	lsls	r1, r1, #0x10
 8006e62: 9a11         	ldr	r2, [sp, #0x44]
 8006e64: 0612         	lsls	r2, r2, #0x18
 8006e66: 1851         	adds	r1, r2, r1
 8006e68: 1808         	adds	r0, r1, r0
 8006e6a: 0980         	lsrs	r0, r0, #0x6
 8006e6c: 06a9         	lsls	r1, r5, #0x1a
 8006e6e: 1840         	adds	r0, r0, r1
 8006e70: 9011         	str	r0, [sp, #0x44]
 8006e72: 9044         	str	r0, [sp, #0x110]
 8006e74: 9d18         	ldr	r5, [sp, #0x60]
 8006e76: 02a8         	lsls	r0, r5, #0xa
 8006e78: 9919         	ldr	r1, [sp, #0x64]
 8006e7a: 0489         	lsls	r1, r1, #0x12
 8006e7c: 1808         	adds	r0, r1, r0
 8006e7e: 0699         	lsls	r1, r3, #0x1a
 8006e80: 1808         	adds	r0, r1, r0
 8006e82: 0b40         	lsrs	r0, r0, #0xd
 8006e84: 9010         	str	r0, [sp, #0x40]
 8006e86: 9043         	str	r0, [sp, #0x10c]
 8006e88: 981a         	ldr	r0, [sp, #0x68]
 8006e8a: 0200         	lsls	r0, r0, #0x8
 8006e8c: 9b1b         	ldr	r3, [sp, #0x6c]
 8006e8e: 18c0         	adds	r0, r0, r3
 8006e90: 991c         	ldr	r1, [sp, #0x70]
 8006e92: 0409         	lsls	r1, r1, #0x10
 8006e94: 9a1d         	ldr	r2, [sp, #0x74]
 8006e96: 0612         	lsls	r2, r2, #0x18
 8006e98: 1851         	adds	r1, r2, r1
 8006e9a: 1808         	adds	r0, r1, r0
 8006e9c: 08c0         	lsrs	r0, r0, #0x3
 8006e9e: 0769         	lsls	r1, r5, #0x1d
 8006ea0: 1840         	adds	r0, r0, r1
 8006ea2: 900f         	str	r0, [sp, #0x3c]
 8006ea4: 9042         	str	r0, [sp, #0x108]
 8006ea6: 981e         	ldr	r0, [sp, #0x78]
 8006ea8: 0200         	lsls	r0, r0, #0x8
 8006eaa: 991f         	ldr	r1, [sp, #0x7c]
 8006eac: 1840         	adds	r0, r0, r1
 8006eae: 0419         	lsls	r1, r3, #0x10
 8006eb0: 1809         	adds	r1, r1, r0
 8006eb2: 4812         	ldr	r0, [pc, #0x48]         @ 0x8006efc <pq_slipstream::primitives::curve::x25519+0x1f4>
 8006eb4: 4001         	ands	r1, r0
 8006eb6: 910e         	str	r1, [sp, #0x38]
 8006eb8: 9141         	str	r1, [sp, #0x104]
 8006eba: 9820         	ldr	r0, [sp, #0x80]
 8006ebc: 0200         	lsls	r0, r0, #0x8
 8006ebe: 9921         	ldr	r1, [sp, #0x84]
 8006ec0: 1840         	adds	r0, r0, r1
 8006ec2: 9922         	ldr	r1, [sp, #0x88]
 8006ec4: 0409         	lsls	r1, r1, #0x10
 8006ec6: 9a23         	ldr	r2, [sp, #0x8c]
 8006ec8: 0612         	lsls	r2, r2, #0x18
 8006eca: 1851         	adds	r1, r2, r1
 8006ecc: 1808         	adds	r0, r1, r0
 8006ece: 900d         	str	r0, [sp, #0x34]
 8006ed0: 9040         	str	r0, [sp, #0x100]
 8006ed2: a84a         	add	r0, sp, #0x128
 8006ed4: cc0e         	ldm	r4!, {r1, r2, r3}
 8006ed6: c00e         	stm	r0!, {r1, r2, r3}
 8006ed8: cc0e         	ldm	r4!, {r1, r2, r3}
 8006eda: c00e         	stm	r0!, {r1, r2, r3}
 8006edc: cc2e         	ldm	r4!, {r1, r2, r3, r5}
 8006ede: c02e         	stm	r0!, {r1, r2, r3, r5}
 8006ee0: 2400         	movs	r4, #0x0
 8006ee2: 43e0         	mvns	r0, r4
 8006ee4: 9008         	str	r0, [sp, #0x20]
 8006ee6: 4803         	ldr	r0, [pc, #0xc]          @ 0x8006ef4 <pq_slipstream::primitives::curve::x25519+0x1ec>
 8006ee8: 4468         	add	r0, sp, r0
 8006eea: 3008         	adds	r0, #0x8
 8006eec: 900b         	str	r0, [sp, #0x2c]
 8006eee: 21fe         	movs	r1, #0xfe
 8006ef0: 940c         	str	r4, [sp, #0x30]
 8006ef2: e005         	b	0x8006f00 <pq_slipstream::primitives::curve::x25519+0x1f8> @ imm = #0xa
 8006ef4: 10 05 00 00  	.word	0x00000510
 8006ef8: 20 8a 00 08  	.word	0x08008a20
 8006efc: ff ff 07 00  	.word	0x0007ffff
 8006f00: 9122         	str	r1, [sp, #0x88]
 8006f02: 2007         	movs	r0, #0x7
 8006f04: 4008         	ands	r0, r1
 8006f06: 9922         	ldr	r1, [sp, #0x88]
 8006f08: 08c9         	lsrs	r1, r1, #0x3
 8006f0a: aa24         	add	r2, sp, #0x90
 8006f0c: 5c51         	ldrb	r1, [r2, r1]
 8006f0e: 40c1         	lsrs	r1, r0
 8006f10: 2001         	movs	r0, #0x1
 8006f12: 4008         	ands	r0, r1
 8006f14: 901e         	str	r0, [sp, #0x78]
 8006f16: 4044         	eors	r4, r0
 8006f18: ad2c         	add	r5, sp, #0xb0
 8006f1a: a940         	add	r1, sp, #0x100
 8006f1c: 911a         	str	r1, [sp, #0x68]
 8006f1e: 4628         	mov	r0, r5
 8006f20: 4622         	mov	r2, r4
 8006f22: f7fc fb13    	bl	0x800354c <<pq_slipstream::primitives::curve::Field>::cswap> @ imm = #-0x39da
 8006f26: ae36         	add	r6, sp, #0xd8
 8006f28: 9621         	str	r6, [sp, #0x84]
 8006f2a: a94a         	add	r1, sp, #0x128
 8006f2c: 9120         	str	r1, [sp, #0x80]
 8006f2e: 4630         	mov	r0, r6
 8006f30: 4622         	mov	r2, r4
 8006f32: f7fc fb0b    	bl	0x800354c <<pq_slipstream::primitives::curve::Field>::cswap> @ imm = #-0x39ea
 8006f36: ac54         	add	r4, sp, #0x150
 8006f38: 4620         	mov	r0, r4
 8006f3a: 951c         	str	r5, [sp, #0x70]
 8006f3c: 4629         	mov	r1, r5
 8006f3e: 4632         	mov	r2, r6
 8006f40: f7fb f978    	bl	0x8002234 <<pq_slipstream::primitives::curve::Field>::add> @ imm = #-0x4d10
 8006f44: a85e         	add	r0, sp, #0x178
 8006f46: 9023         	str	r0, [sp, #0x8c]
 8006f48: 9419         	str	r4, [sp, #0x64]
 8006f4a: 4621         	mov	r1, r4
 8006f4c: 4622         	mov	r2, r4
 8006f4e: f7fb f997    	bl	0x8002280 <<pq_slipstream::primitives::curve::Field>::mul> @ imm = #-0x4cd2
 8006f52: ae68         	add	r6, sp, #0x1a0
 8006f54: 4630         	mov	r0, r6
 8006f56: 4629         	mov	r1, r5
 8006f58: 9a21         	ldr	r2, [sp, #0x84]
 8006f5a: f7fc fa33    	bl	0x80033c4 <<pq_slipstream::primitives::curve::Field>::sub> @ imm = #-0x3b9a
 8006f5e: ac72         	add	r4, sp, #0x1c8
 8006f60: 941b         	str	r4, [sp, #0x6c]
 8006f62: 4620         	mov	r0, r4
 8006f64: 9618         	str	r6, [sp, #0x60]
 8006f66: 4631         	mov	r1, r6
 8006f68: 4632         	mov	r2, r6
 8006f6a: f7fb f989    	bl	0x8002280 <<pq_slipstream::primitives::curve::Field>::mul> @ imm = #-0x4cee
 8006f6e: a87c         	add	r0, sp, #0x1f0
 8006f70: 901d         	str	r0, [sp, #0x74]
 8006f72: 9923         	ldr	r1, [sp, #0x8c]
 8006f74: 4622         	mov	r2, r4
 8006f76: f7fc fa25    	bl	0x80033c4 <<pq_slipstream::primitives::curve::Field>::sub> @ imm = #-0x3bb6
 8006f7a: 4c3d         	ldr	r4, [pc, #0xf4]         @ 0x8007070 <pq_slipstream::primitives::curve::x25519+0x368>
 8006f7c: 446c         	add	r4, sp, r4
 8006f7e: 4620         	mov	r0, r4
 8006f80: 9e1a         	ldr	r6, [sp, #0x68]
 8006f82: 4631         	mov	r1, r6
 8006f84: 9d20         	ldr	r5, [sp, #0x80]
 8006f86: 462a         	mov	r2, r5
 8006f88: f7fc fa1c    	bl	0x80033c4 <<pq_slipstream::primitives::curve::Field>::sub> @ imm = #-0x3bc8
 8006f8c: a886         	add	r0, sp, #0x218
 8006f8e: 901f         	str	r0, [sp, #0x7c]
 8006f90: 4621         	mov	r1, r4
 8006f92: 9a19         	ldr	r2, [sp, #0x64]
 8006f94: f7fb f974    	bl	0x8002280 <<pq_slipstream::primitives::curve::Field>::mul> @ imm = #-0x4d18
 8006f98: 4c35         	ldr	r4, [pc, #0xd4]         @ 0x8007070 <pq_slipstream::primitives::curve::x25519+0x368>
 8006f9a: 446c         	add	r4, sp, r4
 8006f9c: 4620         	mov	r0, r4
 8006f9e: 4631         	mov	r1, r6
 8006fa0: 462a         	mov	r2, r5
 8006fa2: f7fb f947    	bl	0x8002234 <<pq_slipstream::primitives::curve::Field>::add> @ imm = #-0x4d72
 8006fa6: ad90         	add	r5, sp, #0x240
 8006fa8: 4628         	mov	r0, r5
 8006faa: 4621         	mov	r1, r4
 8006fac: 9a18         	ldr	r2, [sp, #0x60]
 8006fae: f7fb f967    	bl	0x8002280 <<pq_slipstream::primitives::curve::Field>::mul> @ imm = #-0x4d32
 8006fb2: 4c2f         	ldr	r4, [pc, #0xbc]         @ 0x8007070 <pq_slipstream::primitives::curve::x25519+0x368>
 8006fb4: 446c         	add	r4, sp, r4
 8006fb6: 4620         	mov	r0, r4
 8006fb8: 991f         	ldr	r1, [sp, #0x7c]
 8006fba: 462a         	mov	r2, r5
 8006fbc: f7fb f93a    	bl	0x8002234 <<pq_slipstream::primitives::curve::Field>::add> @ imm = #-0x4d8c
 8006fc0: 4630         	mov	r0, r6
 8006fc2: 4621         	mov	r1, r4
 8006fc4: 4622         	mov	r2, r4
 8006fc6: f7fb f95b    	bl	0x8002280 <<pq_slipstream::primitives::curve::Field>::mul> @ imm = #-0x4d4a
 8006fca: 4e29         	ldr	r6, [pc, #0xa4]         @ 0x8007070 <pq_slipstream::primitives::curve::x25519+0x368>
 8006fcc: 446e         	add	r6, sp, r6
 8006fce: 4630         	mov	r0, r6
 8006fd0: 991f         	ldr	r1, [sp, #0x7c]
 8006fd2: 462a         	mov	r2, r5
 8006fd4: f7fc f9f6    	bl	0x80033c4 <<pq_slipstream::primitives::curve::Field>::sub> @ imm = #-0x3c14
 8006fd8: acff         	add	r4, sp, #0x3fc
 8006fda: 34ec         	adds	r4, #0xec
 8006fdc: 4620         	mov	r0, r4
 8006fde: 4631         	mov	r1, r6
 8006fe0: 4632         	mov	r2, r6
 8006fe2: f7fb f94d    	bl	0x8002280 <<pq_slipstream::primitives::curve::Field>::mul> @ imm = #-0x4d66
 8006fe6: 9d17         	ldr	r5, [sp, #0x5c]
 8006fe8: 9815         	ldr	r0, [sp, #0x54]
 8006fea: 6228         	str	r0, [r5, #0x20]
 8006fec: 9816         	ldr	r0, [sp, #0x58]
 8006fee: 6268         	str	r0, [r5, #0x24]
 8006ff0: 980d         	ldr	r0, [sp, #0x34]
 8006ff2: 6028         	str	r0, [r5]
 8006ff4: 980e         	ldr	r0, [sp, #0x38]
 8006ff6: 6068         	str	r0, [r5, #0x4]
 8006ff8: 980f         	ldr	r0, [sp, #0x3c]
 8006ffa: 60a8         	str	r0, [r5, #0x8]
 8006ffc: 9810         	ldr	r0, [sp, #0x40]
 8006ffe: 60e8         	str	r0, [r5, #0xc]
 8007000: 9811         	ldr	r0, [sp, #0x44]
 8007002: 6128         	str	r0, [r5, #0x10]
 8007004: 9812         	ldr	r0, [sp, #0x48]
 8007006: 6168         	str	r0, [r5, #0x14]
 8007008: 9813         	ldr	r0, [sp, #0x4c]
 800700a: 61a8         	str	r0, [r5, #0x18]
 800700c: 9814         	ldr	r0, [sp, #0x50]
 800700e: 61e8         	str	r0, [r5, #0x1c]
 8007010: 4917         	ldr	r1, [pc, #0x5c]         @ 0x8007070 <pq_slipstream::primitives::curve::x25519+0x368>
 8007012: 4469         	add	r1, sp, r1
 8007014: 9820         	ldr	r0, [sp, #0x80]
 8007016: 4622         	mov	r2, r4
 8007018: f7fb f932    	bl	0x8002280 <<pq_slipstream::primitives::curve::Field>::mul> @ imm = #-0x4d9c
 800701c: 981c         	ldr	r0, [sp, #0x70]
 800701e: 9923         	ldr	r1, [sp, #0x8c]
 8007020: 9a1b         	ldr	r2, [sp, #0x6c]
 8007022: f7fb f92d    	bl	0x8002280 <<pq_slipstream::primitives::curve::Field>::mul> @ imm = #-0x4da6
 8007026: 4813         	ldr	r0, [pc, #0x4c]         @ 0x8007074 <pq_slipstream::primitives::curve::x25519+0x36c>
 8007028: 6028         	str	r0, [r5]
 800702a: 980c         	ldr	r0, [sp, #0x30]
 800702c: 6068         	str	r0, [r5, #0x4]
 800702e: 2120         	movs	r1, #0x20
 8007030: 980b         	ldr	r0, [sp, #0x2c]
 8007032: 911f         	str	r1, [sp, #0x7c]
 8007034: f7f9 f966    	bl	0x8000304 <__aeabi_memclr8> @ imm = #-0x6d34
 8007038: acff         	add	r4, sp, #0x3fc
 800703a: 34ec         	adds	r4, #0xec
 800703c: 490c         	ldr	r1, [pc, #0x30]         @ 0x8007070 <pq_slipstream::primitives::curve::x25519+0x368>
 800703e: 4469         	add	r1, sp, r1
 8007040: 4620         	mov	r0, r4
 8007042: 9e1d         	ldr	r6, [sp, #0x74]
 8007044: 4632         	mov	r2, r6
 8007046: f7fb f91b    	bl	0x8002280 <<pq_slipstream::primitives::curve::Field>::mul> @ imm = #-0x4dca
 800704a: 4dfd         	ldr	r5, [pc, #0x3f4]        @ 0x8007440 <pq_slipstream::primitives::curve::x25519+0x738>
 800704c: 446d         	add	r5, sp, r5
 800704e: 4628         	mov	r0, r5
 8007050: 9923         	ldr	r1, [sp, #0x8c]
 8007052: 4622         	mov	r2, r4
 8007054: f7fb f8ee    	bl	0x8002234 <<pq_slipstream::primitives::curve::Field>::add> @ imm = #-0x4e24
 8007058: 9821         	ldr	r0, [sp, #0x84]
 800705a: 4631         	mov	r1, r6
 800705c: 462a         	mov	r2, r5
 800705e: f7fb f90f    	bl	0x8002280 <<pq_slipstream::primitives::curve::Field>::mul> @ imm = #-0x4de2
 8007062: 9922         	ldr	r1, [sp, #0x88]
 8007064: 1e49         	subs	r1, r1, #0x1
 8007066: 1c48         	adds	r0, r1, #0x1
 8007068: 9c1e         	ldr	r4, [sp, #0x78]
 800706a: d205         	bhs	0x8007078 <pq_slipstream::primitives::curve::x25519+0x370> @ imm = #0xa
 800706c: e748         	b	0x8006f00 <pq_slipstream::primitives::curve::x25519+0x1f8> @ imm = #-0x170
 800706e: 46c0         	mov	r8, r8
 8007070: 10 05 00 00  	.word	0x00000510
 8007074: 41 db 01 00  	.word	0x0001db41
 8007078: 4622         	mov	r2, r4
 800707a: a82c         	add	r0, sp, #0xb0
 800707c: a940         	add	r1, sp, #0x100
 800707e: f7fc fa65    	bl	0x800354c <<pq_slipstream::primitives::curve::Field>::cswap> @ imm = #-0x3b36
 8007082: ad36         	add	r5, sp, #0xd8
 8007084: a94a         	add	r1, sp, #0x128
 8007086: 4628         	mov	r0, r5
 8007088: 4622         	mov	r2, r4
 800708a: f7fc fa5f    	bl	0x800354c <<pq_slipstream::primitives::curve::Field>::cswap> @ imm = #-0x3b42
 800708e: ac9a         	add	r4, sp, #0x268
 8007090: 4620         	mov	r0, r4
 8007092: 4629         	mov	r1, r5
 8007094: 462a         	mov	r2, r5
 8007096: f7fb f8f3    	bl	0x8002280 <<pq_slipstream::primitives::curve::Field>::mul> @ imm = #-0x4e1a
 800709a: a8ff         	add	r0, sp, #0x3fc
 800709c: 3024         	adds	r0, #0x24
 800709e: cc0e         	ldm	r4!, {r1, r2, r3}
 80070a0: c00e         	stm	r0!, {r1, r2, r3}
 80070a2: cc0e         	ldm	r4!, {r1, r2, r3}
 80070a4: c00e         	stm	r0!, {r1, r2, r3}
 80070a6: cc2e         	ldm	r4!, {r1, r2, r3, r5}
 80070a8: c02e         	stm	r0!, {r1, r2, r3, r5}
 80070aa: 2602         	movs	r6, #0x2
 80070ac: 4ce4         	ldr	r4, [pc, #0x390]        @ 0x8007440 <pq_slipstream::primitives::curve::x25519+0x738>
 80070ae: 446c         	add	r4, sp, r4
 80070b0: adff         	add	r5, sp, #0x3fc
 80070b2: 3524         	adds	r5, #0x24
 80070b4: 4620         	mov	r0, r4
 80070b6: 4629         	mov	r1, r5
 80070b8: 462a         	mov	r2, r5
 80070ba: f7fb f8e1    	bl	0x8002280 <<pq_slipstream::primitives::curve::Field>::mul> @ imm = #-0x4e3e
 80070be: cc07         	ldm	r4!, {r0, r1, r2}
 80070c0: c507         	stm	r5!, {r0, r1, r2}
 80070c2: cc07         	ldm	r4!, {r0, r1, r2}
 80070c4: c507         	stm	r5!, {r0, r1, r2}
 80070c6: cc0f         	ldm	r4!, {r0, r1, r2, r3}
 80070c8: c50f         	stm	r5!, {r0, r1, r2, r3}
 80070ca: 1e76         	subs	r6, r6, #0x1
 80070cc: d1ee         	bne	0x80070ac <pq_slipstream::primitives::curve::x25519+0x3a4> @ imm = #-0x24
 80070ce: aca4         	add	r4, sp, #0x290
 80070d0: a9ff         	add	r1, sp, #0x3fc
 80070d2: 3124         	adds	r1, #0x24
 80070d4: aa36         	add	r2, sp, #0xd8
 80070d6: 4620         	mov	r0, r4
 80070d8: f7fb f8d2    	bl	0x8002280 <<pq_slipstream::primitives::curve::Field>::mul> @ imm = #-0x4e5c
 80070dc: adae         	add	r5, sp, #0x2b8
 80070de: aa9a         	add	r2, sp, #0x268
 80070e0: 4628         	mov	r0, r5
 80070e2: 4621         	mov	r1, r4
 80070e4: f7fb f8cc    	bl	0x8002280 <<pq_slipstream::primitives::curve::Field>::mul> @ imm = #-0x4e68
 80070e8: 4ed5         	ldr	r6, [pc, #0x354]        @ 0x8007440 <pq_slipstream::primitives::curve::x25519+0x738>
 80070ea: 446e         	add	r6, sp, r6
 80070ec: 4630         	mov	r0, r6
 80070ee: 4629         	mov	r1, r5
 80070f0: 462a         	mov	r2, r5
 80070f2: f7fb f8c5    	bl	0x8002280 <<pq_slipstream::primitives::curve::Field>::mul> @ imm = #-0x4e76
 80070f6: adb8         	add	r5, sp, #0x2e0
 80070f8: 4628         	mov	r0, r5
 80070fa: 4631         	mov	r1, r6
 80070fc: 4622         	mov	r2, r4
 80070fe: f7fb f8bf    	bl	0x8002280 <<pq_slipstream::primitives::curve::Field>::mul> @ imm = #-0x4e82
 8007102: a8ff         	add	r0, sp, #0x3fc
 8007104: 304c         	adds	r0, #0x4c
 8007106: cd0e         	ldm	r5!, {r1, r2, r3}
 8007108: c00e         	stm	r0!, {r1, r2, r3}
 800710a: cd0e         	ldm	r5!, {r1, r2, r3}
 800710c: c00e         	stm	r0!, {r1, r2, r3}
 800710e: cd1e         	ldm	r5!, {r1, r2, r3, r4}
 8007110: c01e         	stm	r0!, {r1, r2, r3, r4}
 8007112: 2605         	movs	r6, #0x5
 8007114: 4cca         	ldr	r4, [pc, #0x328]        @ 0x8007440 <pq_slipstream::primitives::curve::x25519+0x738>
 8007116: 446c         	add	r4, sp, r4
 8007118: adff         	add	r5, sp, #0x3fc
 800711a: 354c         	adds	r5, #0x4c
 800711c: 4620         	mov	r0, r4
 800711e: 4629         	mov	r1, r5
 8007120: 462a         	mov	r2, r5
 8007122: f7fb f8ad    	bl	0x8002280 <<pq_slipstream::primitives::curve::Field>::mul> @ imm = #-0x4ea6
 8007126: cc07         	ldm	r4!, {r0, r1, r2}
 8007128: c507         	stm	r5!, {r0, r1, r2}
 800712a: cc07         	ldm	r4!, {r0, r1, r2}
 800712c: c507         	stm	r5!, {r0, r1, r2}
 800712e: cc0f         	ldm	r4!, {r0, r1, r2, r3}
 8007130: c50f         	stm	r5!, {r0, r1, r2, r3}
 8007132: 1e76         	subs	r6, r6, #0x1
 8007134: d1ee         	bne	0x8007114 <pq_slipstream::primitives::curve::x25519+0x40c> @ imm = #-0x24
 8007136: acc2         	add	r4, sp, #0x308
 8007138: a9ff         	add	r1, sp, #0x3fc
 800713a: 314c         	adds	r1, #0x4c
 800713c: aab8         	add	r2, sp, #0x2e0
 800713e: 4620         	mov	r0, r4
 8007140: f7fb f89e    	bl	0x8002280 <<pq_slipstream::primitives::curve::Field>::mul> @ imm = #-0x4ec4
 8007144: a8ff         	add	r0, sp, #0x3fc
 8007146: 3074         	adds	r0, #0x74
 8007148: cc0e         	ldm	r4!, {r1, r2, r3}
 800714a: c00e         	stm	r0!, {r1, r2, r3}
 800714c: cc0e         	ldm	r4!, {r1, r2, r3}
 800714e: c00e         	stm	r0!, {r1, r2, r3}
 8007150: cc2e         	ldm	r4!, {r1, r2, r3, r5}
 8007152: c02e         	stm	r0!, {r1, r2, r3, r5}
 8007154: 260a         	movs	r6, #0xa
 8007156: 4cba         	ldr	r4, [pc, #0x2e8]        @ 0x8007440 <pq_slipstream::primitives::curve::x25519+0x738>
 8007158: 446c         	add	r4, sp, r4
 800715a: adff         	add	r5, sp, #0x3fc
 800715c: 3574         	adds	r5, #0x74
 800715e: 4620         	mov	r0, r4
 8007160: 4629         	mov	r1, r5
 8007162: 462a         	mov	r2, r5
 8007164: f7fb f88c    	bl	0x8002280 <<pq_slipstream::primitives::curve::Field>::mul> @ imm = #-0x4ee8
 8007168: cc07         	ldm	r4!, {r0, r1, r2}
 800716a: c507         	stm	r5!, {r0, r1, r2}
 800716c: cc07         	ldm	r4!, {r0, r1, r2}
 800716e: c507         	stm	r5!, {r0, r1, r2}
 8007170: cc0f         	ldm	r4!, {r0, r1, r2, r3}
 8007172: c50f         	stm	r5!, {r0, r1, r2, r3}
 8007174: 1e76         	subs	r6, r6, #0x1
 8007176: d1ee         	bne	0x8007156 <pq_slipstream::primitives::curve::x25519+0x44e> @ imm = #-0x24
 8007178: accc         	add	r4, sp, #0x330
 800717a: a9ff         	add	r1, sp, #0x3fc
 800717c: 3174         	adds	r1, #0x74
 800717e: aac2         	add	r2, sp, #0x308
 8007180: 4620         	mov	r0, r4
 8007182: f7fb f87d    	bl	0x8002280 <<pq_slipstream::primitives::curve::Field>::mul> @ imm = #-0x4f06
 8007186: a8ff         	add	r0, sp, #0x3fc
 8007188: 309c         	adds	r0, #0x9c
 800718a: cc0e         	ldm	r4!, {r1, r2, r3}
 800718c: c00e         	stm	r0!, {r1, r2, r3}
 800718e: cc0e         	ldm	r4!, {r1, r2, r3}
 8007190: c00e         	stm	r0!, {r1, r2, r3}
 8007192: cc2e         	ldm	r4!, {r1, r2, r3, r5}
 8007194: c02e         	stm	r0!, {r1, r2, r3, r5}
 8007196: 2614         	movs	r6, #0x14
 8007198: 4ca9         	ldr	r4, [pc, #0x2a4]        @ 0x8007440 <pq_slipstream::primitives::curve::x25519+0x738>
 800719a: 446c         	add	r4, sp, r4
 800719c: adff         	add	r5, sp, #0x3fc
 800719e: 359c         	adds	r5, #0x9c
 80071a0: 4620         	mov	r0, r4
 80071a2: 4629         	mov	r1, r5
 80071a4: 462a         	mov	r2, r5
 80071a6: f7fb f86b    	bl	0x8002280 <<pq_slipstream::primitives::curve::Field>::mul> @ imm = #-0x4f2a
 80071aa: cc07         	ldm	r4!, {r0, r1, r2}
 80071ac: c507         	stm	r5!, {r0, r1, r2}
 80071ae: cc07         	ldm	r4!, {r0, r1, r2}
 80071b0: c507         	stm	r5!, {r0, r1, r2}
 80071b2: cc0f         	ldm	r4!, {r0, r1, r2, r3}
 80071b4: c50f         	stm	r5!, {r0, r1, r2, r3}
 80071b6: 1e76         	subs	r6, r6, #0x1
 80071b8: d1ee         	bne	0x8007198 <pq_slipstream::primitives::curve::x25519+0x490> @ imm = #-0x24
 80071ba: a8d6         	add	r0, sp, #0x358
 80071bc: a9ff         	add	r1, sp, #0x3fc
 80071be: 319c         	adds	r1, #0x9c
 80071c0: aacc         	add	r2, sp, #0x330
 80071c2: f7fb f85d    	bl	0x8002280 <<pq_slipstream::primitives::curve::Field>::mul> @ imm = #-0x4f46
 80071c6: 260a         	movs	r6, #0xa
 80071c8: 4c9d         	ldr	r4, [pc, #0x274]        @ 0x8007440 <pq_slipstream::primitives::curve::x25519+0x738>
 80071ca: 446c         	add	r4, sp, r4
 80071cc: add6         	add	r5, sp, #0x358
 80071ce: 4620         	mov	r0, r4
 80071d0: 4629         	mov	r1, r5
 80071d2: 462a         	mov	r2, r5
 80071d4: f7fb f854    	bl	0x8002280 <<pq_slipstream::primitives::curve::Field>::mul> @ imm = #-0x4f58
 80071d8: cc07         	ldm	r4!, {r0, r1, r2}
 80071da: c507         	stm	r5!, {r0, r1, r2}
 80071dc: cc07         	ldm	r4!, {r0, r1, r2}
 80071de: c507         	stm	r5!, {r0, r1, r2}
 80071e0: cc0f         	ldm	r4!, {r0, r1, r2, r3}
 80071e2: c50f         	stm	r5!, {r0, r1, r2, r3}
 80071e4: 1e76         	subs	r6, r6, #0x1
 80071e6: d1ef         	bne	0x80071c8 <pq_slipstream::primitives::curve::x25519+0x4c0> @ imm = #-0x22
 80071e8: ace0         	add	r4, sp, #0x380
 80071ea: a9d6         	add	r1, sp, #0x358
 80071ec: aac2         	add	r2, sp, #0x308
 80071ee: 4620         	mov	r0, r4
 80071f0: f7fb f846    	bl	0x8002280 <<pq_slipstream::primitives::curve::Field>::mul> @ imm = #-0x4f74
 80071f4: a8ff         	add	r0, sp, #0x3fc
 80071f6: 30c4         	adds	r0, #0xc4
 80071f8: cc0e         	ldm	r4!, {r1, r2, r3}
 80071fa: c00e         	stm	r0!, {r1, r2, r3}
 80071fc: cc0e         	ldm	r4!, {r1, r2, r3}
 80071fe: c00e         	stm	r0!, {r1, r2, r3}
 8007200: cc2e         	ldm	r4!, {r1, r2, r3, r5}
 8007202: c02e         	stm	r0!, {r1, r2, r3, r5}
 8007204: 2632         	movs	r6, #0x32
 8007206: 4c8e         	ldr	r4, [pc, #0x238]        @ 0x8007440 <pq_slipstream::primitives::curve::x25519+0x738>
 8007208: 446c         	add	r4, sp, r4
 800720a: adff         	add	r5, sp, #0x3fc
 800720c: 35c4         	adds	r5, #0xc4
 800720e: 4620         	mov	r0, r4
 8007210: 4629         	mov	r1, r5
 8007212: 462a         	mov	r2, r5
 8007214: f7fb f834    	bl	0x8002280 <<pq_slipstream::primitives::curve::Field>::mul> @ imm = #-0x4f98
 8007218: cc07         	ldm	r4!, {r0, r1, r2}
 800721a: c507         	stm	r5!, {r0, r1, r2}
 800721c: cc07         	ldm	r4!, {r0, r1, r2}
 800721e: c507         	stm	r5!, {r0, r1, r2}
 8007220: cc0f         	ldm	r4!, {r0, r1, r2, r3}
 8007222: c50f         	stm	r5!, {r0, r1, r2, r3}
 8007224: 1e76         	subs	r6, r6, #0x1
 8007226: d1ee         	bne	0x8007206 <pq_slipstream::primitives::curve::x25519+0x4fe> @ imm = #-0x24
 8007228: acea         	add	r4, sp, #0x3a8
 800722a: a9ff         	add	r1, sp, #0x3fc
 800722c: 31c4         	adds	r1, #0xc4
 800722e: aae0         	add	r2, sp, #0x380
 8007230: 4620         	mov	r0, r4
 8007232: f7fb f825    	bl	0x8002280 <<pq_slipstream::primitives::curve::Field>::mul> @ imm = #-0x4fb6
 8007236: a8ff         	add	r0, sp, #0x3fc
 8007238: 30ec         	adds	r0, #0xec
 800723a: cc0e         	ldm	r4!, {r1, r2, r3}
 800723c: c00e         	stm	r0!, {r1, r2, r3}
 800723e: cc0e         	ldm	r4!, {r1, r2, r3}
 8007240: c00e         	stm	r0!, {r1, r2, r3}
 8007242: cc2e         	ldm	r4!, {r1, r2, r3, r5}
 8007244: c02e         	stm	r0!, {r1, r2, r3, r5}
 8007246: 2664         	movs	r6, #0x64
 8007248: 4c7d         	ldr	r4, [pc, #0x1f4]        @ 0x8007440 <pq_slipstream::primitives::curve::x25519+0x738>
 800724a: 446c         	add	r4, sp, r4
 800724c: adff         	add	r5, sp, #0x3fc
 800724e: 35ec         	adds	r5, #0xec
 8007250: 4620         	mov	r0, r4
 8007252: 4629         	mov	r1, r5
 8007254: 462a         	mov	r2, r5
 8007256: f7fb f813    	bl	0x8002280 <<pq_slipstream::primitives::curve::Field>::mul> @ imm = #-0x4fda
 800725a: cc07         	ldm	r4!, {r0, r1, r2}
 800725c: c507         	stm	r5!, {r0, r1, r2}
 800725e: cc07         	ldm	r4!, {r0, r1, r2}
 8007260: c507         	stm	r5!, {r0, r1, r2}
 8007262: cc0f         	ldm	r4!, {r0, r1, r2, r3}
 8007264: c50f         	stm	r5!, {r0, r1, r2, r3}
 8007266: 1e76         	subs	r6, r6, #0x1
 8007268: d1ee         	bne	0x8007248 <pq_slipstream::primitives::curve::x25519+0x540> @ imm = #-0x24
 800726a: a8f4         	add	r0, sp, #0x3d0
 800726c: a9ff         	add	r1, sp, #0x3fc
 800726e: 31ec         	adds	r1, #0xec
 8007270: aaea         	add	r2, sp, #0x3a8
 8007272: f7fb f805    	bl	0x8002280 <<pq_slipstream::primitives::curve::Field>::mul> @ imm = #-0x4ff6
 8007276: 2632         	movs	r6, #0x32
 8007278: 4c71         	ldr	r4, [pc, #0x1c4]        @ 0x8007440 <pq_slipstream::primitives::curve::x25519+0x738>
 800727a: 446c         	add	r4, sp, r4
 800727c: adf4         	add	r5, sp, #0x3d0
 800727e: 4620         	mov	r0, r4
 8007280: 4629         	mov	r1, r5
 8007282: 462a         	mov	r2, r5
 8007284: f7fa fffc    	bl	0x8002280 <<pq_slipstream::primitives::curve::Field>::mul> @ imm = #-0x5008
 8007288: cc07         	ldm	r4!, {r0, r1, r2}
 800728a: c507         	stm	r5!, {r0, r1, r2}
 800728c: cc07         	ldm	r4!, {r0, r1, r2}
 800728e: c507         	stm	r5!, {r0, r1, r2}
 8007290: cc0f         	ldm	r4!, {r0, r1, r2, r3}
 8007292: c50f         	stm	r5!, {r0, r1, r2, r3}
 8007294: 1e76         	subs	r6, r6, #0x1
 8007296: d1ef         	bne	0x8007278 <pq_slipstream::primitives::curve::x25519+0x570> @ imm = #-0x22
 8007298: a8fe         	add	r0, sp, #0x3f8
 800729a: a9f4         	add	r1, sp, #0x3d0
 800729c: aae0         	add	r2, sp, #0x380
 800729e: f7fa ffef    	bl	0x8002280 <<pq_slipstream::primitives::curve::Field>::mul> @ imm = #-0x5022
 80072a2: 2605         	movs	r6, #0x5
 80072a4: 4c66         	ldr	r4, [pc, #0x198]        @ 0x8007440 <pq_slipstream::primitives::curve::x25519+0x738>
 80072a6: 446c         	add	r4, sp, r4
 80072a8: adfe         	add	r5, sp, #0x3f8
 80072aa: 4620         	mov	r0, r4
 80072ac: 4629         	mov	r1, r5
 80072ae: 462a         	mov	r2, r5
 80072b0: f7fa ffe6    	bl	0x8002280 <<pq_slipstream::primitives::curve::Field>::mul> @ imm = #-0x5034
 80072b4: cc07         	ldm	r4!, {r0, r1, r2}
 80072b6: c507         	stm	r5!, {r0, r1, r2}
 80072b8: cc07         	ldm	r4!, {r0, r1, r2}
 80072ba: c507         	stm	r5!, {r0, r1, r2}
 80072bc: cc0f         	ldm	r4!, {r0, r1, r2, r3}
 80072be: c50f         	stm	r5!, {r0, r1, r2, r3}
 80072c0: 1e76         	subs	r6, r6, #0x1
 80072c2: d1ef         	bne	0x80072a4 <pq_slipstream::primitives::curve::x25519+0x59c> @ imm = #-0x22
 80072c4: 4d5e         	ldr	r5, [pc, #0x178]        @ 0x8007440 <pq_slipstream::primitives::curve::x25519+0x738>
 80072c6: 446d         	add	r5, sp, r5
 80072c8: a9fe         	add	r1, sp, #0x3f8
 80072ca: aaae         	add	r2, sp, #0x2b8
 80072cc: 4628         	mov	r0, r5
 80072ce: f7fa ffd7    	bl	0x8002280 <<pq_slipstream::primitives::curve::Field>::mul> @ imm = #-0x5052
 80072d2: acff         	add	r4, sp, #0x3fc
 80072d4: 34c4         	adds	r4, #0xc4
 80072d6: a92c         	add	r1, sp, #0xb0
 80072d8: 4620         	mov	r0, r4
 80072da: 462a         	mov	r2, r5
 80072dc: f7fa ffd0    	bl	0x8002280 <<pq_slipstream::primitives::curve::Field>::mul> @ imm = #-0x5060
 80072e0: a8ff         	add	r0, sp, #0x3fc
 80072e2: 30ec         	adds	r0, #0xec
 80072e4: 2128         	movs	r1, #0x28
 80072e6: f7f9 f80d    	bl	0x8000304 <__aeabi_memclr8> @ imm = #-0x6fe6
 80072ea: 4855         	ldr	r0, [pc, #0x154]        @ 0x8007440 <pq_slipstream::primitives::curve::x25519+0x738>
 80072ec: 4468         	add	r0, sp, r0
 80072ee: 3010         	adds	r0, #0x10
 80072f0: 4601         	mov	r1, r0
 80072f2: cc2c         	ldm	r4!, {r2, r3, r5}
 80072f4: c12c         	stm	r1!, {r2, r3, r5}
 80072f6: cc2c         	ldm	r4!, {r2, r3, r5}
 80072f8: c12c         	stm	r1!, {r2, r3, r5}
 80072fa: cc6c         	ldm	r4!, {r2, r3, r5, r6}
 80072fc: c16c         	stm	r1!, {r2, r3, r5, r6}
 80072fe: 2100         	movs	r1, #0x0
 8007300: 9a17         	ldr	r2, [sp, #0x5c]
 8007302: 6391         	str	r1, [r2, #0x38]
 8007304: 63d1         	str	r1, [r2, #0x3c]
 8007306: 2313         	movs	r3, #0x13
 8007308: 9123         	str	r1, [sp, #0x8c]
 800730a: 460a         	mov	r2, r1
 800730c: 9e08         	ldr	r6, [sp, #0x20]
 800730e: 1884         	adds	r4, r0, r2
 8007310: 6864         	ldr	r4, [r4, #0x4]
 8007312: 5885         	ldr	r5, [r0, r2]
 8007314: 18eb         	adds	r3, r5, r3
 8007316: 9923         	ldr	r1, [sp, #0x8c]
 8007318: 414c         	adcs	r4, r1
 800731a: 4033         	ands	r3, r6
 800731c: adff         	add	r5, sp, #0x3fc
 800731e: 35ec         	adds	r5, #0xec
 8007320: 50ab         	str	r3, [r5, r2]
 8007322: 0ce3         	lsrs	r3, r4, #0x13
 8007324: 4944         	ldr	r1, [pc, #0x110]        @ 0x8007438 <pq_slipstream::primitives::curve::x25519+0x730>
 8007326: 400c         	ands	r4, r1
 8007328: 18ad         	adds	r5, r5, r2
 800732a: 606c         	str	r4, [r5, #0x4]
 800732c: 3208         	adds	r2, #0x8
 800732e: 2a28         	cmp	r2, #0x28
 8007330: d1ed         	bne	0x800730e <pq_slipstream::primitives::curve::x25519+0x606> @ imm = #-0x26
 8007332: 2200         	movs	r2, #0x0
 8007334: 9223         	str	r2, [sp, #0x8c]
 8007336: 4258         	rsbs	r0, r3, #0
 8007338: 9917         	ldr	r1, [sp, #0x5c]
 800733a: 6008         	str	r0, [r1]
 800733c: 4610         	mov	r0, r2
 800733e: 4190         	sbcs	r0, r2
 8007340: 6048         	str	r0, [r1, #0x4]
 8007342: 483f         	ldr	r0, [pc, #0xfc]         @ 0x8007440 <pq_slipstream::primitives::curve::x25519+0x738>
 8007344: 4468         	add	r0, sp, r0
 8007346: 6808         	ldr	r0, [r1]
 8007348: 901e         	str	r0, [sp, #0x78]
 800734a: 6848         	ldr	r0, [r1, #0x4]
 800734c: 901d         	str	r0, [sp, #0x74]
 800734e: 211f         	movs	r1, #0x1f
 8007350: 9809         	ldr	r0, [sp, #0x24]
 8007352: f7f8 ff93    	bl	0x800027c <__aeabi_memclr> @ imm = #-0x70da
 8007356: 4e3a         	ldr	r6, [pc, #0xe8]         @ 0x8007440 <pq_slipstream::primitives::curve::x25519+0x738>
 8007358: 446e         	add	r6, sp, r6
 800735a: 4631         	mov	r1, r6
 800735c: 3138         	adds	r1, #0x38
 800735e: a8ff         	add	r0, sp, #0x3fc
 8007360: 30ec         	adds	r0, #0xec
 8007362: 911b         	str	r1, [sp, #0x6c]
 8007364: c81c         	ldm	r0!, {r2, r3, r4}
 8007366: c11c         	stm	r1!, {r2, r3, r4}
 8007368: c81c         	ldm	r0!, {r2, r3, r4}
 800736a: c11c         	stm	r1!, {r2, r3, r4}
 800736c: c83c         	ldm	r0!, {r2, r3, r4, r5}
 800736e: c13c         	stm	r1!, {r2, r3, r4, r5}
 8007370: 3608         	adds	r6, #0x8
 8007372: a8ff         	add	r0, sp, #0x3fc
 8007374: 30c4         	adds	r0, #0xc4
 8007376: 961c         	str	r6, [sp, #0x70]
 8007378: 4631         	mov	r1, r6
 800737a: c81c         	ldm	r0!, {r2, r3, r4}
 800737c: c11c         	stm	r1!, {r2, r3, r4}
 800737e: c81c         	ldm	r0!, {r2, r3, r4}
 8007380: c11c         	stm	r1!, {r2, r3, r4}
 8007382: c83c         	ldm	r0!, {r2, r3, r4, r5}
 8007384: c13c         	stm	r1!, {r2, r3, r4, r5}
 8007386: 9923         	ldr	r1, [sp, #0x8c]
 8007388: 9a17         	ldr	r2, [sp, #0x5c]
 800738a: 6611         	str	r1, [r2, #0x60]
 800738c: 6651         	str	r1, [r2, #0x64]
 800738e: 2005         	movs	r0, #0x5
 8007390: 6311         	str	r1, [r2, #0x30]
 8007392: 6350         	str	r0, [r2, #0x34]
 8007394: 9122         	str	r1, [sp, #0x88]
 8007396: 460e         	mov	r6, r1
 8007398: 9120         	str	r1, [sp, #0x80]
 800739a: 4608         	mov	r0, r1
 800739c: 9021         	str	r0, [sp, #0x84]
 800739e: 00c1         	lsls	r1, r0, #0x3
 80073a0: 9c1c         	ldr	r4, [sp, #0x70]
 80073a2: 5860         	ldr	r0, [r4, r1]
 80073a4: 9b1e         	ldr	r3, [sp, #0x78]
 80073a6: 4398         	bics	r0, r3
 80073a8: 9d1b         	ldr	r5, [sp, #0x6c]
 80073aa: 586a         	ldr	r2, [r5, r1]
 80073ac: 401a         	ands	r2, r3
 80073ae: 1810         	adds	r0, r2, r0
 80073b0: 1862         	adds	r2, r4, r1
 80073b2: 6852         	ldr	r2, [r2, #0x4]
 80073b4: 9b1d         	ldr	r3, [sp, #0x74]
 80073b6: 439a         	bics	r2, r3
 80073b8: 1869         	adds	r1, r5, r1
 80073ba: 6849         	ldr	r1, [r1, #0x4]
 80073bc: 4019         	ands	r1, r3
 80073be: 1889         	adds	r1, r1, r2
 80073c0: 4632         	mov	r2, r6
 80073c2: 9b0a         	ldr	r3, [sp, #0x28]
 80073c4: 401a         	ands	r2, r3
 80073c6: f7f9 fb39    	bl	0x8000a3c <__aeabi_llsl> @ imm = #-0x698e
 80073ca: 9a22         	ldr	r2, [sp, #0x88]
 80073cc: 4311         	orrs	r1, r2
 80073ce: 9a23         	ldr	r2, [sp, #0x8c]
 80073d0: 4310         	orrs	r0, r2
 80073d2: 4632         	mov	r2, r6
 80073d4: 3233         	adds	r2, #0x33
 80073d6: 232a         	movs	r3, #0x2a
 80073d8: 43db         	mvns	r3, r3
 80073da: 429e         	cmp	r6, r3
 80073dc: db19         	blt	0x8007412 <pq_slipstream::primitives::curve::x25519+0x70a> @ imm = #0x32
 80073de: 9b20         	ldr	r3, [sp, #0x80]
 80073e0: 2b20         	cmp	r3, #0x20
 80073e2: d800         	bhi	0x80073e6 <pq_slipstream::primitives::curve::x25519+0x6de> @ imm = #0x0
 80073e4: 9b1f         	ldr	r3, [sp, #0x7c]
 80073e6: 9c20         	ldr	r4, [sp, #0x80]
 80073e8: 9323         	str	r3, [sp, #0x8c]
 80073ea: 1b1d         	subs	r5, r3, r4
 80073ec: 9b09         	ldr	r3, [sp, #0x24]
 80073ee: 191b         	adds	r3, r3, r4
 80073f0: 362b         	adds	r6, #0x2b
 80073f2: 08f6         	lsrs	r6, r6, #0x3
 80073f4: 1c76         	adds	r6, r6, #0x1
 80073f6: 1934         	adds	r4, r6, r4
 80073f8: 9420         	str	r4, [sp, #0x80]
 80073fa: 2d00         	cmp	r5, #0x0
 80073fc: d017         	beq	0x800742e <pq_slipstream::primitives::curve::x25519+0x726> @ imm = #0x2e
 80073fe: 7018         	strb	r0, [r3]
 8007400: 0a00         	lsrs	r0, r0, #0x8
 8007402: 060c         	lsls	r4, r1, #0x18
 8007404: 1900         	adds	r0, r0, r4
 8007406: 1e6d         	subs	r5, r5, #0x1
 8007408: 1c5b         	adds	r3, r3, #0x1
 800740a: 3a08         	subs	r2, #0x8
 800740c: 0a09         	lsrs	r1, r1, #0x8
 800740e: 1e76         	subs	r6, r6, #0x1
 8007410: d1f3         	bne	0x80073fa <pq_slipstream::primitives::curve::x25519+0x6f2> @ imm = #-0x1a
 8007412: 4616         	mov	r6, r2
 8007414: 9023         	str	r0, [sp, #0x8c]
 8007416: 9122         	str	r1, [sp, #0x88]
 8007418: 9821         	ldr	r0, [sp, #0x84]
 800741a: 1c40         	adds	r0, r0, #0x1
 800741c: 2805         	cmp	r0, #0x5
 800741e: d1bd         	bne	0x800739c <pq_slipstream::primitives::curve::x25519+0x694> @ imm = #-0x86
 8007420: 9809         	ldr	r0, [sp, #0x24]
 8007422: 9923         	ldr	r1, [sp, #0x8c]
 8007424: 77c1         	strb	r1, [r0, #0x1f]
 8007426: 1ffe         	subs	r6, r7, #0x7
 8007428: 3e05         	subs	r6, #0x5
 800742a: 46b5         	mov	sp, r6
 800742c: bdf0         	pop	{r4, r5, r6, r7, pc}
 800742e: 2120         	movs	r1, #0x20
 8007430: 4a02         	ldr	r2, [pc, #0x8]          @ 0x800743c <pq_slipstream::primitives::curve::x25519+0x734>
 8007432: 9823         	ldr	r0, [sp, #0x8c]
 8007434: f000 f9b2    	bl	0x800779c <core::panicking::panic_bounds_check> @ imm = #0x364
 8007438: ff ff 07 00  	.word	0x0007ffff
 800743c: d0 83 00 08  	.word	0x080083d0
 8007440: 10 05 00 00  	.word	0x00000510

08007444 <pq_slipstream::mlkem::keccak::g>:
 8007444: b5f0         	push	{r4, r5, r6, r7, lr}
 8007446: af03         	add	r7, sp, #0xc
 8007448: b0cd         	sub	sp, #0x134
 800744a: 9301         	str	r3, [sp, #0x4]
 800744c: 4616         	mov	r6, r2
 800744e: 9102         	str	r1, [sp, #0x8]
 8007450: 9003         	str	r0, [sp, #0xc]
 8007452: a804         	add	r0, sp, #0x10
 8007454: 2140         	movs	r1, #0x40
 8007456: f7f8 ff33    	bl	0x80002c0 <__aeabi_memclr4> @ imm = #-0x719a
 800745a: ad14         	add	r5, sp, #0x50
 800745c: 21c8         	movs	r1, #0xc8
 800745e: 4628         	mov	r0, r5
 8007460: f7f8 ff50    	bl	0x8000304 <__aeabi_memclr8> @ imm = #-0x7160
 8007464: 4628         	mov	r0, r5
 8007466: 30c8         	adds	r0, #0xc8
 8007468: 2400         	movs	r4, #0x0
 800746a: 6044         	str	r4, [r0, #0x4]
 800746c: 2048         	movs	r0, #0x48
 800746e: 9046         	str	r0, [sp, #0x118]
 8007470: 9801         	ldr	r0, [sp, #0x4]
 8007472: 904c         	str	r0, [sp, #0x130]
 8007474: 964b         	str	r6, [sp, #0x12c]
 8007476: 2020         	movs	r0, #0x20
 8007478: 904a         	str	r0, [sp, #0x128]
 800747a: 9802         	ldr	r0, [sp, #0x8]
 800747c: 9049         	str	r0, [sp, #0x124]
 800747e: 2106         	movs	r1, #0x6
 8007480: aa49         	add	r2, sp, #0x124
 8007482: 2302         	movs	r3, #0x2
 8007484: 4628         	mov	r0, r5
 8007486: f7fc f8b5    	bl	0x80035f4 <<pq_slipstream::mlkem::keccak::Sponge>::absorb> @ imm = #-0x3e96
 800748a: a814         	add	r0, sp, #0x50
 800748c: f7fc f88c    	bl	0x80035a8 <<pq_slipstream::mlkem::keccak::Sponge>::byte> @ imm = #-0x3ee8
 8007490: a904         	add	r1, sp, #0x10
 8007492: 5508         	strb	r0, [r1, r4]
 8007494: 1c64         	adds	r4, r4, #0x1
 8007496: 2c40         	cmp	r4, #0x40
 8007498: d1f7         	bne	0x800748a <pq_slipstream::mlkem::keccak::g+0x46> @ imm = #-0x12
 800749a: a904         	add	r1, sp, #0x10
 800749c: 2240         	movs	r2, #0x40
 800749e: 9803         	ldr	r0, [sp, #0xc]
 80074a0: f7f8 fe65    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x7336
 80074a4: ac14         	add	r4, sp, #0x50
 80074a6: 21c8         	movs	r1, #0xc8
 80074a8: 4620         	mov	r0, r4
 80074aa: f7f8 ff2b    	bl	0x8000304 <__aeabi_memclr8> @ imm = #-0x71aa
 80074ae: 2019         	movs	r0, #0x19
 80074b0: 904a         	str	r0, [sp, #0x128]
 80074b2: 9449         	str	r4, [sp, #0x124]
 80074b4: a849         	add	r0, sp, #0x124
 80074b6: b04d         	add	sp, #0x134
 80074b8: bdf0         	pop	{r4, r5, r6, r7, pc}

080074ba <pq_slipstream::mlkem::keccak::h>:
 80074ba: b5f0         	push	{r4, r5, r6, r7, lr}
 80074bc: af03         	add	r7, sp, #0xc
 80074be: b0c1         	sub	sp, #0x104
 80074c0: 4616         	mov	r6, r2
 80074c2: 9100         	str	r1, [sp]
 80074c4: 9001         	str	r0, [sp, #0x4]
 80074c6: a802         	add	r0, sp, #0x8
 80074c8: 2120         	movs	r1, #0x20
 80074ca: f7f8 fef9    	bl	0x80002c0 <__aeabi_memclr4> @ imm = #-0x720e
 80074ce: ac0a         	add	r4, sp, #0x28
 80074d0: 21c8         	movs	r1, #0xc8
 80074d2: 4620         	mov	r0, r4
 80074d4: f7f8 ff16    	bl	0x8000304 <__aeabi_memclr8> @ imm = #-0x71d4
 80074d8: 4620         	mov	r0, r4
 80074da: 30c8         	adds	r0, #0xc8
 80074dc: 2500         	movs	r5, #0x0
 80074de: 6045         	str	r5, [r0, #0x4]
 80074e0: 2088         	movs	r0, #0x88
 80074e2: 903c         	str	r0, [sp, #0xf0]
 80074e4: 9640         	str	r6, [sp, #0x100]
 80074e6: 9800         	ldr	r0, [sp]
 80074e8: 903f         	str	r0, [sp, #0xfc]
 80074ea: 2106         	movs	r1, #0x6
 80074ec: aa3f         	add	r2, sp, #0xfc
 80074ee: 2301         	movs	r3, #0x1
 80074f0: 4620         	mov	r0, r4
 80074f2: f7fc f87f    	bl	0x80035f4 <<pq_slipstream::mlkem::keccak::Sponge>::absorb> @ imm = #-0x3f02
 80074f6: a80a         	add	r0, sp, #0x28
 80074f8: f7fc f856    	bl	0x80035a8 <<pq_slipstream::mlkem::keccak::Sponge>::byte> @ imm = #-0x3f54
 80074fc: a902         	add	r1, sp, #0x8
 80074fe: 5548         	strb	r0, [r1, r5]
 8007500: 1c6d         	adds	r5, r5, #0x1
 8007502: 2d20         	cmp	r5, #0x20
 8007504: d1f7         	bne	0x80074f6 <pq_slipstream::mlkem::keccak::h+0x3c> @ imm = #-0x12
 8007506: a902         	add	r1, sp, #0x8
 8007508: 2220         	movs	r2, #0x20
 800750a: 9801         	ldr	r0, [sp, #0x4]
 800750c: f7f8 fe2f    	bl	0x800016e <__aeabi_memcpy> @ imm = #-0x73a2
 8007510: ac0a         	add	r4, sp, #0x28
 8007512: 21c8         	movs	r1, #0xc8
 8007514: 4620         	mov	r0, r4
 8007516: f7f8 fef5    	bl	0x8000304 <__aeabi_memclr8> @ imm = #-0x7216
 800751a: 2019         	movs	r0, #0x19
 800751c: 9040         	str	r0, [sp, #0x100]
 800751e: 943f         	str	r4, [sp, #0xfc]
 8007520: a83f         	add	r0, sp, #0xfc
 8007522: b041         	add	sp, #0x104
 8007524: bdf0         	pop	{r4, r5, r6, r7, pc}
 8007526: d4d4         	bmi	0x80074d2 <pq_slipstream::mlkem::keccak::h+0x18> @ imm = #-0x58

08007528 <pq_slipstream::mlkem::keccak::permute>:
 8007528: b5f0         	push	{r4, r5, r6, r7, lr}
 800752a: af03         	add	r7, sp, #0xc
 800752c: b0cb         	sub	sp, #0x12c
 800752e: 4606         	mov	r6, r0
 8007530: a80e         	add	r0, sp, #0x38
 8007532: 3008         	adds	r0, #0x8
 8007534: 496b         	ldr	r1, [pc, #0x1ac]        @ 0x80076e4 <pq_slipstream::mlkem::keccak::permute+0x1bc>
 8007536: 22c0         	movs	r2, #0xc0
 8007538: 9001         	str	r0, [sp, #0x4]
 800753a: f7f8 fe72    	bl	0x8000222 <__aeabi_memcpy8> @ imm = #-0x731c
 800753e: 2000         	movs	r0, #0x0
 8007540: 9005         	str	r0, [sp, #0x14]
 8007542: 960b         	str	r6, [sp, #0x2c]
 8007544: 9004         	str	r0, [sp, #0x10]
 8007546: 00c0         	lsls	r0, r0, #0x3
 8007548: 9901         	ldr	r1, [sp, #0x4]
 800754a: 580a         	ldr	r2, [r1, r0]
 800754c: 9202         	str	r2, [sp, #0x8]
 800754e: 1808         	adds	r0, r1, r0
 8007550: 6840         	ldr	r0, [r0, #0x4]
 8007552: 9003         	str	r0, [sp, #0xc]
 8007554: a840         	add	r0, sp, #0x100
 8007556: 2128         	movs	r1, #0x28
 8007558: f7f8 fed4    	bl	0x8000304 <__aeabi_memclr8> @ imm = #-0x7258
 800755c: 9805         	ldr	r0, [sp, #0x14]
 800755e: 1831         	adds	r1, r6, r0
 8007560: 9a05         	ldr	r2, [sp, #0x14]
 8007562: 588b         	ldr	r3, [r1, r2]
 8007564: ac40         	add	r4, sp, #0x100
 8007566: 58a5         	ldr	r5, [r4, r2]
 8007568: 405d         	eors	r5, r3
 800756a: 50a5         	str	r5, [r4, r2]
 800756c: 188b         	adds	r3, r1, r2
 800756e: 685b         	ldr	r3, [r3, #0x4]
 8007570: 18a4         	adds	r4, r4, r2
 8007572: 6865         	ldr	r5, [r4, #0x4]
 8007574: 405d         	eors	r5, r3
 8007576: 6065         	str	r5, [r4, #0x4]
 8007578: 3208         	adds	r2, #0x8
 800757a: 2a28         	cmp	r2, #0x28
 800757c: d1f1         	bne	0x8007562 <pq_slipstream::mlkem::keccak::permute+0x3a> @ imm = #-0x1e
 800757e: 3028         	adds	r0, #0x28
 8007580: 28c8         	cmp	r0, #0xc8
 8007582: d1ec         	bne	0x800755e <pq_slipstream::mlkem::keccak::permute+0x36> @ imm = #-0x28
 8007584: 2300         	movs	r3, #0x0
 8007586: 4631         	mov	r1, r6
 8007588: 930d         	str	r3, [sp, #0x34]
 800758a: 1c58         	adds	r0, r3, #0x1
 800758c: 2b04         	cmp	r3, #0x4
 800758e: 9c0d         	ldr	r4, [sp, #0x34]
 8007590: d000         	beq	0x8007594 <pq_slipstream::mlkem::keccak::permute+0x6c> @ imm = #0x0
 8007592: 4604         	mov	r4, r0
 8007594: 00e6         	lsls	r6, r4, #0x3
 8007596: ac40         	add	r4, sp, #0x100
 8007598: 59a5         	ldr	r5, [r4, r6]
 800759a: 19a6         	adds	r6, r4, r6
 800759c: 6876         	ldr	r6, [r6, #0x4]
 800759e: 2b00         	cmp	r3, #0x0
 80075a0: 900c         	str	r0, [sp, #0x30]
 80075a2: d001         	beq	0x80075a8 <pq_slipstream::mlkem::keccak::permute+0x80> @ imm = #0x2
 80075a4: 1e5b         	subs	r3, r3, #0x1
 80075a6: e000         	b	0x80075aa <pq_slipstream::mlkem::keccak::permute+0x82> @ imm = #0x0
 80075a8: 2304         	movs	r3, #0x4
 80075aa: 0fe8         	lsrs	r0, r5, #0x1f
 80075ac: 0072         	lsls	r2, r6, #0x1
 80075ae: 1810         	adds	r0, r2, r0
 80075b0: 00da         	lsls	r2, r3, #0x3
 80075b2: 18a3         	adds	r3, r4, r2
 80075b4: 685b         	ldr	r3, [r3, #0x4]
 80075b6: 4043         	eors	r3, r0
 80075b8: 0068         	lsls	r0, r5, #0x1
 80075ba: 0ff5         	lsrs	r5, r6, #0x1f
 80075bc: 1940         	adds	r0, r0, r5
 80075be: 58a4         	ldr	r4, [r4, r2]
 80075c0: 4044         	eors	r4, r0
 80075c2: 9d0d         	ldr	r5, [sp, #0x34]
 80075c4: 5948         	ldr	r0, [r1, r5]
 80075c6: 4060         	eors	r0, r4
 80075c8: 5148         	str	r0, [r1, r5]
 80075ca: 1948         	adds	r0, r1, r5
 80075cc: 6842         	ldr	r2, [r0, #0x4]
 80075ce: 405a         	eors	r2, r3
 80075d0: 6042         	str	r2, [r0, #0x4]
 80075d2: 3528         	adds	r5, #0x28
 80075d4: 2dc8         	cmp	r5, #0xc8
 80075d6: d1f5         	bne	0x80075c4 <pq_slipstream::mlkem::keccak::permute+0x9c> @ imm = #-0x16
 80075d8: 3108         	adds	r1, #0x8
 80075da: 9b0c         	ldr	r3, [sp, #0x30]
 80075dc: 2b05         	cmp	r3, #0x5
 80075de: 9e0b         	ldr	r6, [sp, #0x2c]
 80075e0: d1d3         	bne	0x800758a <pq_slipstream::mlkem::keccak::permute+0x62> @ imm = #-0x5a
 80075e2: 68b4         	ldr	r4, [r6, #0x8]
 80075e4: 68f1         	ldr	r1, [r6, #0xc]
 80075e6: 2000         	movs	r0, #0x0
 80075e8: 4a3f         	ldr	r2, [pc, #0xfc]         @ 0x80076e8 <pq_slipstream::mlkem::keccak::permute+0x1c0>
 80075ea: 5812         	ldr	r2, [r2, r0]
 80075ec: 2320         	movs	r3, #0x20
 80075ee: 421a         	tst	r2, r3
 80075f0: 4623         	mov	r3, r4
 80075f2: d100         	bne	0x80075f6 <pq_slipstream::mlkem::keccak::permute+0xce> @ imm = #0x0
 80075f4: 460b         	mov	r3, r1
 80075f6: d100         	bne	0x80075fa <pq_slipstream::mlkem::keccak::permute+0xd2> @ imm = #0x0
 80075f8: 4621         	mov	r1, r4
 80075fa: 261f         	movs	r6, #0x1f
 80075fc: 4614         	mov	r4, r2
 80075fe: 4034         	ands	r4, r6
 8007600: 084d         	lsrs	r5, r1, #0x1
 8007602: 40a1         	lsls	r1, r4
 8007604: 4396         	bics	r6, r2
 8007606: 085a         	lsrs	r2, r3, #0x1
 8007608: 40f2         	lsrs	r2, r6
 800760a: 430a         	orrs	r2, r1
 800760c: 4937         	ldr	r1, [pc, #0xdc]         @ 0x80076ec <pq_slipstream::mlkem::keccak::permute+0x1c4>
 800760e: 5809         	ldr	r1, [r1, r0]
 8007610: 00c9         	lsls	r1, r1, #0x3
 8007612: 910d         	str	r1, [sp, #0x34]
 8007614: 900c         	str	r0, [sp, #0x30]
 8007616: 4618         	mov	r0, r3
 8007618: 9b0b         	ldr	r3, [sp, #0x2c]
 800761a: 990d         	ldr	r1, [sp, #0x34]
 800761c: 5859         	ldr	r1, [r3, r1]
 800761e: 910a         	str	r1, [sp, #0x28]
 8007620: 990d         	ldr	r1, [sp, #0x34]
 8007622: 505a         	str	r2, [r3, r1]
 8007624: 40a0         	lsls	r0, r4
 8007626: 9c0a         	ldr	r4, [sp, #0x28]
 8007628: 40f5         	lsrs	r5, r6
 800762a: 4305         	orrs	r5, r0
 800762c: 980c         	ldr	r0, [sp, #0x30]
 800762e: 185a         	adds	r2, r3, r1
 8007630: 6851         	ldr	r1, [r2, #0x4]
 8007632: 6055         	str	r5, [r2, #0x4]
 8007634: 1d00         	adds	r0, r0, #0x4
 8007636: 2860         	cmp	r0, #0x60
 8007638: d1d6         	bne	0x80075e8 <pq_slipstream::mlkem::keccak::permute+0xc0> @ imm = #-0x54
 800763a: 461e         	mov	r6, r3
 800763c: 2000         	movs	r0, #0x0
 800763e: 900d         	str	r0, [sp, #0x34]
 8007640: 1831         	adds	r1, r6, r0
 8007642: 688d         	ldr	r5, [r1, #0x8]
 8007644: 6908         	ldr	r0, [r1, #0x10]
 8007646: 900a         	str	r0, [sp, #0x28]
 8007648: 43a8         	bics	r0, r5
 800764a: 9a0d         	ldr	r2, [sp, #0x34]
 800764c: 58b3         	ldr	r3, [r6, r2]
 800764e: 4058         	eors	r0, r3
 8007650: 9306         	str	r3, [sp, #0x18]
 8007652: 9a0d         	ldr	r2, [sp, #0x34]
 8007654: 50b0         	str	r0, [r6, r2]
 8007656: 68ce         	ldr	r6, [r1, #0xc]
 8007658: 6948         	ldr	r0, [r1, #0x14]
 800765a: 9007         	str	r0, [sp, #0x1c]
 800765c: 43b0         	bics	r0, r6
 800765e: 684a         	ldr	r2, [r1, #0x4]
 8007660: 9209         	str	r2, [sp, #0x24]
 8007662: 4050         	eors	r0, r2
 8007664: 6048         	str	r0, [r1, #0x4]
 8007666: 6a0c         	ldr	r4, [r1, #0x20]
 8007668: 4618         	mov	r0, r3
 800766a: 43a0         	bics	r0, r4
 800766c: 698a         	ldr	r2, [r1, #0x18]
 800766e: 9208         	str	r2, [sp, #0x20]
 8007670: 4050         	eors	r0, r2
 8007672: 6188         	str	r0, [r1, #0x18]
 8007674: 6a48         	ldr	r0, [r1, #0x24]
 8007676: 9b09         	ldr	r3, [sp, #0x24]
 8007678: 4383         	bics	r3, r0
 800767a: 69ca         	ldr	r2, [r1, #0x1c]
 800767c: 920c         	str	r2, [sp, #0x30]
 800767e: 9a0c         	ldr	r2, [sp, #0x30]
 8007680: 4053         	eors	r3, r2
 8007682: 61cb         	str	r3, [r1, #0x1c]
 8007684: 9b08         	ldr	r3, [sp, #0x20]
 8007686: 9a0a         	ldr	r2, [sp, #0x28]
 8007688: 4393         	bics	r3, r2
 800768a: 406b         	eors	r3, r5
 800768c: 608b         	str	r3, [r1, #0x8]
 800768e: 9b0c         	ldr	r3, [sp, #0x30]
 8007690: 9a07         	ldr	r2, [sp, #0x1c]
 8007692: 4393         	bics	r3, r2
 8007694: 4073         	eors	r3, r6
 8007696: 60cb         	str	r3, [r1, #0xc]
 8007698: 9b06         	ldr	r3, [sp, #0x18]
 800769a: 439d         	bics	r5, r3
 800769c: 4065         	eors	r5, r4
 800769e: 620d         	str	r5, [r1, #0x20]
 80076a0: 9b09         	ldr	r3, [sp, #0x24]
 80076a2: 439e         	bics	r6, r3
 80076a4: 4046         	eors	r6, r0
 80076a6: 624e         	str	r6, [r1, #0x24]
 80076a8: 9e0b         	ldr	r6, [sp, #0x2c]
 80076aa: 9b08         	ldr	r3, [sp, #0x20]
 80076ac: 439c         	bics	r4, r3
 80076ae: 9b0a         	ldr	r3, [sp, #0x28]
 80076b0: 405c         	eors	r4, r3
 80076b2: 610c         	str	r4, [r1, #0x10]
 80076b4: 9b0c         	ldr	r3, [sp, #0x30]
 80076b6: 4398         	bics	r0, r3
 80076b8: 4050         	eors	r0, r2
 80076ba: 6148         	str	r0, [r1, #0x14]
 80076bc: 980d         	ldr	r0, [sp, #0x34]
 80076be: 3028         	adds	r0, #0x28
 80076c0: 28c8         	cmp	r0, #0xc8
 80076c2: d1bc         	bne	0x800763e <pq_slipstream::mlkem::keccak::permute+0x116> @ imm = #-0x88
 80076c4: 6830         	ldr	r0, [r6]
 80076c6: 9902         	ldr	r1, [sp, #0x8]
 80076c8: 4048         	eors	r0, r1
 80076ca: 6030         	str	r0, [r6]
 80076cc: 6870         	ldr	r0, [r6, #0x4]
 80076ce: 9903         	ldr	r1, [sp, #0xc]
 80076d0: 4048         	eors	r0, r1
 80076d2: 6070         	str	r0, [r6, #0x4]
 80076d4: 9804         	ldr	r0, [sp, #0x10]
 80076d6: 1c40         	adds	r0, r0, #0x1
 80076d8: 2818         	cmp	r0, #0x18
 80076da: d000         	beq	0x80076de <pq_slipstream::mlkem::keccak::permute+0x1b6> @ imm = #0x0
 80076dc: e732         	b	0x8007544 <pq_slipstream::mlkem::keccak::permute+0x1c> @ imm = #-0x19c
 80076de: b04b         	add	sp, #0x12c
 80076e0: bdf0         	pop	{r4, r5, r6, r7, pc}
 80076e2: 46c0         	mov	r8, r8
 80076e4: 48 8a 00 08  	.word	0x08008a48
 80076e8: 68 8b 00 08  	.word	0x08008b68
 80076ec: 08 8b 00 08  	.word	0x08008b08

080076f0 <<pq_slipstream::wire::Guard as core::ops::drop::Drop>::drop>:
 80076f0: b5b0         	push	{r4, r5, r7, lr}
 80076f2: af02         	add	r7, sp, #0x8
 80076f4: b082         	sub	sp, #0x8
 80076f6: 4604         	mov	r4, r0
 80076f8: 2520         	movs	r5, #0x20
 80076fa: 4629         	mov	r1, r5
 80076fc: f7f8 fde0    	bl	0x80002c0 <__aeabi_memclr4> @ imm = #-0x7440
 8007700: 9501         	str	r5, [sp, #0x4]
 8007702: 9400         	str	r4, [sp]
 8007704: 4668         	mov	r0, sp
 8007706: b002         	add	sp, #0x8
 8007708: bdb0         	pop	{r4, r5, r7, pc}

0800770a <<pq_slipstream::traffic::Channel as core::ops::drop::Drop>::drop>:
 800770a: b5b0         	push	{r4, r5, r7, lr}
 800770c: af02         	add	r7, sp, #0x8
 800770e: b082         	sub	sp, #0x8
 8007710: 4604         	mov	r4, r0
 8007712: 2520         	movs	r5, #0x20
 8007714: 4629         	mov	r1, r5
 8007716: f7f8 fdf5    	bl	0x8000304 <__aeabi_memclr8> @ imm = #-0x7416
 800771a: 9501         	str	r5, [sp, #0x4]
 800771c: 9400         	str	r4, [sp]
 800771e: 4668         	mov	r0, sp
 8007720: 3420         	adds	r4, #0x20
 8007722: 4620         	mov	r0, r4
 8007724: 4629         	mov	r1, r5
 8007726: f7f8 fded    	bl	0x8000304 <__aeabi_memclr8> @ imm = #-0x7426
 800772a: 9501         	str	r5, [sp, #0x4]
 800772c: 9400         	str	r4, [sp]
 800772e: 4668         	mov	r0, sp
 8007730: b002         	add	sp, #0x8
 8007732: bdb0         	pop	{r4, r5, r7, pc}

08007734 <<pq_slipstream::wire::Admission as core::ops::drop::Drop>::drop>:
 8007734: b5b0         	push	{r4, r5, r7, lr}
 8007736: af02         	add	r7, sp, #0x8
 8007738: b082         	sub	sp, #0x8
 800773a: 4604         	mov	r4, r0
 800773c: 2520         	movs	r5, #0x20
 800773e: 4629         	mov	r1, r5
 8007740: f7f8 fd9c    	bl	0x800027c <__aeabi_memclr> @ imm = #-0x74c8
 8007744: 9501         	str	r5, [sp, #0x4]
 8007746: 9400         	str	r4, [sp]
 8007748: 4668         	mov	r0, sp
 800774a: b002         	add	sp, #0x8
 800774c: bdb0         	pop	{r4, r5, r7, pc}

0800774e <<pq_slipstream::handshake::Client as core::ops::drop::Drop>::drop>:
 800774e: b5f0         	push	{r4, r5, r6, r7, lr}
 8007750: af03         	add	r7, sp, #0xc
 8007752: b083         	sub	sp, #0xc
 8007754: 4604         	mov	r4, r0
 8007756: 200d         	movs	r0, #0xd
 8007758: 0180         	lsls	r0, r0, #0x6
 800775a: 1825         	adds	r5, r4, r0
 800775c: 2620         	movs	r6, #0x20
 800775e: 4628         	mov	r0, r5
 8007760: 4631         	mov	r1, r6
 8007762: f7f8 fdcf    	bl	0x8000304 <__aeabi_memclr8> @ imm = #-0x7462
 8007766: 9602         	str	r6, [sp, #0x8]
 8007768: 9501         	str	r5, [sp, #0x4]
 800776a: a801         	add	r0, sp, #0x4
 800776c: 201b         	movs	r0, #0x1b
 800776e: 0140         	lsls	r0, r0, #0x5
 8007770: 1824         	adds	r4, r4, r0
 8007772: 2033         	movs	r0, #0x33
 8007774: 0145         	lsls	r5, r0, #0x5
 8007776: 4620         	mov	r0, r4
 8007778: 4629         	mov	r1, r5
 800777a: f7f8 fdc3    	bl	0x8000304 <__aeabi_memclr8> @ imm = #-0x747a
 800777e: 9502         	str	r5, [sp, #0x8]
 8007780: 9401         	str	r4, [sp, #0x4]
 8007782: a801         	add	r0, sp, #0x4
 8007784: b003         	add	sp, #0xc
 8007786: bdf0         	pop	{r4, r5, r6, r7, pc}

08007788 <core::panicking::panic_const::panic_const_rem_by_zero>:
 8007788: b580         	push	{r7, lr}
 800778a: af00         	add	r7, sp, #0x0
 800778c: 4602         	mov	r2, r0
 800778e: 4802         	ldr	r0, [pc, #0x8]          @ 0x8007798 <core::panicking::panic_const::panic_const_rem_by_zero+0x10>
 8007790: 2173         	movs	r1, #0x73
 8007792: f000 f81d    	bl	0x80077d0 <core::panicking::panic_fmt> @ imm = #0x3a
 8007796: 46c0         	mov	r8, r8
 8007798: c8 8b 00 08  	.word	0x08008bc8

0800779c <core::panicking::panic_bounds_check>:
 800779c: b5fe         	push	{r1, r2, r3, r4, r5, r6, r7, lr}
 800779e: af06         	add	r7, sp, #0x18
 80077a0: 9101         	str	r1, [sp, #0x4]
 80077a2: 9000         	str	r0, [sp]
 80077a4: 4805         	ldr	r0, [pc, #0x14]         @ 0x80077bc <core::panicking::panic_bounds_check+0x20>
 80077a6: 9005         	str	r0, [sp, #0x14]
 80077a8: 4669         	mov	r1, sp
 80077aa: 9104         	str	r1, [sp, #0x10]
 80077ac: 9003         	str	r0, [sp, #0xc]
 80077ae: a801         	add	r0, sp, #0x4
 80077b0: 9002         	str	r0, [sp, #0x8]
 80077b2: 4803         	ldr	r0, [pc, #0xc]          @ 0x80077c0 <core::panicking::panic_bounds_check+0x24>
 80077b4: a902         	add	r1, sp, #0x8
 80077b6: f000 f80b    	bl	0x80077d0 <core::panicking::panic_fmt> @ imm = #0x16
 80077ba: 46c0         	mov	r8, r8
 80077bc: 5d 7f 00 08  	.word	0x08007f5d
 80077c0: a6 81 00 08  	.word	0x080081a6

080077c4 <core::panicking::panic>:
 80077c4: b580         	push	{r7, lr}
 80077c6: af00         	add	r7, sp, #0x0
 80077c8: 0049         	lsls	r1, r1, #0x1
 80077ca: 1c49         	adds	r1, r1, #0x1
 80077cc: f000 f800    	bl	0x80077d0 <core::panicking::panic_fmt> @ imm = #0x0

080077d0 <core::panicking::panic_fmt>:
 80077d0: b580         	push	{r7, lr}
 80077d2: af00         	add	r7, sp, #0x0
 80077d4: b086         	sub	sp, #0x18
 80077d6: 9102         	str	r1, [sp, #0x8]
 80077d8: 9001         	str	r0, [sp, #0x4]
 80077da: a803         	add	r0, sp, #0xc
 80077dc: 2101         	movs	r1, #0x1
 80077de: 8101         	strh	r1, [r0, #0x8]
 80077e0: 9204         	str	r2, [sp, #0x10]
 80077e2: a901         	add	r1, sp, #0x4
 80077e4: 9103         	str	r1, [sp, #0xc]
 80077e6: f7f9 f95c    	bl	0x8000aa2 <__rustc::rust_begin_unwind> @ imm = #-0x6d48
 80077ea: d4d4         	bmi	0x8007796 <core::panicking::panic_const::panic_const_rem_by_zero+0xe> @ imm = #-0x58

080077ec <core::option::unwrap_failed>:
 80077ec: b580         	push	{r7, lr}
 80077ee: af00         	add	r7, sp, #0x0
 80077f0: 4602         	mov	r2, r0
 80077f2: 4802         	ldr	r0, [pc, #0x8]          @ 0x80077fc <core::option::unwrap_failed+0x10>
 80077f4: 212b         	movs	r1, #0x2b
 80077f6: f7ff ffe5    	bl	0x80077c4 <core::panicking::panic> @ imm = #-0x36
 80077fa: 46c0         	mov	r8, r8
 80077fc: 01 8c 00 08  	.word	0x08008c01

08007800 <core::str::count::do_count_chars>:
 8007800: b5f0         	push	{r4, r5, r6, r7, lr}
 8007802: af03         	add	r7, sp, #0xc
 8007804: b088         	sub	sp, #0x20
 8007806: 4602         	mov	r2, r0
 8007808: 1cc3         	adds	r3, r0, #0x3
 800780a: 2003         	movs	r0, #0x3
 800780c: 4383         	bics	r3, r0
 800780e: 1a9c         	subs	r4, r3, r2
 8007810: 42a1         	cmp	r1, r4
 8007812: d20b         	bhs	0x800782c <core::str::count::do_count_chars+0x2c> @ imm = #0x16
 8007814: 2900         	cmp	r1, #0x0
 8007816: d100         	bne	0x800781a <core::str::count::do_count_chars+0x1a> @ imm = #0x0
 8007818: e199         	b	0x8007b4e <core::str::count::do_count_chars+0x34e> @ imm = #0x332
 800781a: 460b         	mov	r3, r1
 800781c: 4003         	ands	r3, r0
 800781e: 9306         	str	r3, [sp, #0x18]
 8007820: 2904         	cmp	r1, #0x4
 8007822: d300         	blo	0x8007826 <core::str::count::do_count_chars+0x26> @ imm = #0x0
 8007824: e198         	b	0x8007b58 <core::str::count::do_count_chars+0x358> @ imm = #0x330
 8007826: 2400         	movs	r4, #0x0
 8007828: 9407         	str	r4, [sp, #0x1c]
 800782a: e1c5         	b	0x8007bb8 <core::str::count::do_count_chars+0x3b8> @ imm = #0x38a
 800782c: 1b0d         	subs	r5, r1, r4
 800782e: 9405         	str	r4, [sp, #0x14]
 8007830: 08ac         	lsrs	r4, r5, #0x2
 8007832: 9406         	str	r4, [sp, #0x18]
 8007834: d0ee         	beq	0x8007814 <core::str::count::do_count_chars+0x14> @ imm = #-0x24
 8007836: 9504         	str	r5, [sp, #0x10]
 8007838: 4629         	mov	r1, r5
 800783a: 4001         	ands	r1, r0
 800783c: 9107         	str	r1, [sp, #0x1c]
 800783e: 2500         	movs	r5, #0x0
 8007840: 4293         	cmp	r3, r2
 8007842: 462c         	mov	r4, r5
 8007844: d021         	beq	0x800788a <core::str::count::do_count_chars+0x8a> @ imm = #0x42
 8007846: 1ad3         	subs	r3, r2, r3
 8007848: 43c1         	mvns	r1, r0
 800784a: 428b         	cmp	r3, r1
 800784c: 9503         	str	r5, [sp, #0xc]
 800784e: d800         	bhi	0x8007852 <core::str::count::do_count_chars+0x52> @ imm = #0x0
 8007850: e1d2         	b	0x8007bf8 <core::str::count::do_count_chars+0x3f8> @ imm = #0x3a4
 8007852: 2100         	movs	r1, #0x0
 8007854: 460c         	mov	r4, r1
 8007856: 5655         	ldrsb	r5, [r2, r1]
 8007858: 2340         	movs	r3, #0x40
 800785a: 43db         	mvns	r3, r3
 800785c: 429d         	cmp	r5, r3
 800785e: dd00         	ble	0x8007862 <core::str::count::do_count_chars+0x62> @ imm = #0x0
 8007860: 1c64         	adds	r4, r4, #0x1
 8007862: 9d03         	ldr	r5, [sp, #0xc]
 8007864: 9e05         	ldr	r6, [sp, #0x14]
 8007866: 2e01         	cmp	r6, #0x1
 8007868: d00f         	beq	0x800788a <core::str::count::do_count_chars+0x8a> @ imm = #0x1e
 800786a: 462e         	mov	r6, r5
 800786c: 1851         	adds	r1, r2, r1
 800786e: 2501         	movs	r5, #0x1
 8007870: 574d         	ldrsb	r5, [r1, r5]
 8007872: 429d         	cmp	r5, r3
 8007874: dd00         	ble	0x8007878 <core::str::count::do_count_chars+0x78> @ imm = #0x0
 8007876: 1c64         	adds	r4, r4, #0x1
 8007878: 9d05         	ldr	r5, [sp, #0x14]
 800787a: 2d02         	cmp	r5, #0x2
 800787c: d004         	beq	0x8007888 <core::str::count::do_count_chars+0x88> @ imm = #0x8
 800787e: 2502         	movs	r5, #0x2
 8007880: 5749         	ldrsb	r1, [r1, r5]
 8007882: 4299         	cmp	r1, r3
 8007884: dd00         	ble	0x8007888 <core::str::count::do_count_chars+0x88> @ imm = #0x0
 8007886: 1c64         	adds	r4, r4, #0x1
 8007888: 4635         	mov	r5, r6
 800788a: 9905         	ldr	r1, [sp, #0x14]
 800788c: 1853         	adds	r3, r2, r1
 800788e: 9907         	ldr	r1, [sp, #0x1c]
 8007890: 2900         	cmp	r1, #0x0
 8007892: d01c         	beq	0x80078ce <core::str::count::do_count_chars+0xce> @ imm = #0x38
 8007894: 49ea         	ldr	r1, [pc, #0x3a8]        @ 0x8007c40 <core::str::count::do_count_chars+0x440>
 8007896: 9a04         	ldr	r2, [sp, #0x10]
 8007898: 400a         	ands	r2, r1
 800789a: 461e         	mov	r6, r3
 800789c: 1899         	adds	r1, r3, r2
 800789e: 2500         	movs	r5, #0x0
 80078a0: 574b         	ldrsb	r3, [r1, r5]
 80078a2: 2240         	movs	r2, #0x40
 80078a4: 43d2         	mvns	r2, r2
 80078a6: 4293         	cmp	r3, r2
 80078a8: dd00         	ble	0x80078ac <core::str::count::do_count_chars+0xac> @ imm = #0x0
 80078aa: 2501         	movs	r5, #0x1
 80078ac: 9b07         	ldr	r3, [sp, #0x1c]
 80078ae: 2b01         	cmp	r3, #0x1
 80078b0: d00c         	beq	0x80078cc <core::str::count::do_count_chars+0xcc> @ imm = #0x18
 80078b2: 2301         	movs	r3, #0x1
 80078b4: 56cb         	ldrsb	r3, [r1, r3]
 80078b6: 4293         	cmp	r3, r2
 80078b8: dd00         	ble	0x80078bc <core::str::count::do_count_chars+0xbc> @ imm = #0x0
 80078ba: 1c6d         	adds	r5, r5, #0x1
 80078bc: 9b07         	ldr	r3, [sp, #0x1c]
 80078be: 2b02         	cmp	r3, #0x2
 80078c0: d004         	beq	0x80078cc <core::str::count::do_count_chars+0xcc> @ imm = #0x8
 80078c2: 2302         	movs	r3, #0x2
 80078c4: 56c9         	ldrsb	r1, [r1, r3]
 80078c6: 4291         	cmp	r1, r2
 80078c8: dd00         	ble	0x80078cc <core::str::count::do_count_chars+0xcc> @ imm = #0x0
 80078ca: 1c6d         	adds	r5, r5, #0x1
 80078cc: 4633         	mov	r3, r6
 80078ce: 192c         	adds	r4, r5, r4
 80078d0: 4dde         	ldr	r5, [pc, #0x378]        @ 0x8007c4c <core::str::count::do_count_chars+0x44c>
 80078d2: 9001         	str	r0, [sp, #0x4]
 80078d4: 9a06         	ldr	r2, [sp, #0x18]
 80078d6: e016         	b	0x8007906 <core::str::count::do_count_chars+0x106> @ imm = #0x2c
 80078d8: 2300         	movs	r3, #0x0
 80078da: 9c07         	ldr	r4, [sp, #0x1c]
 80078dc: 9e03         	ldr	r6, [sp, #0xc]
 80078de: 9a06         	ldr	r2, [sp, #0x18]
 80078e0: 1b92         	subs	r2, r2, r6
 80078e2: 9805         	ldr	r0, [sp, #0x14]
 80078e4: 1840         	adds	r0, r0, r1
 80078e6: 9006         	str	r0, [sp, #0x18]
 80078e8: 0a18         	lsrs	r0, r3, #0x8
 80078ea: 49d7         	ldr	r1, [pc, #0x35c]        @ 0x8007c48 <core::str::count::do_count_chars+0x448>
 80078ec: 400b         	ands	r3, r1
 80078ee: 4008         	ands	r0, r1
 80078f0: 18c0         	adds	r0, r0, r3
 80078f2: 9b06         	ldr	r3, [sp, #0x18]
 80078f4: 49d3         	ldr	r1, [pc, #0x34c]        @ 0x8007c44 <core::str::count::do_count_chars+0x444>
 80078f6: 4348         	muls	r0, r1, r0
 80078f8: 0c00         	lsrs	r0, r0, #0x10
 80078fa: 1904         	adds	r4, r0, r4
 80078fc: 9804         	ldr	r0, [sp, #0x10]
 80078fe: 2800         	cmp	r0, #0x0
 8007900: 9801         	ldr	r0, [sp, #0x4]
 8007902: d000         	beq	0x8007906 <core::str::count::do_count_chars+0x106> @ imm = #0x0
 8007904: e0f5         	b	0x8007af2 <core::str::count::do_count_chars+0x2f2> @ imm = #0x1ea
 8007906: 2a00         	cmp	r2, #0x0
 8007908: 9407         	str	r4, [sp, #0x1c]
 800790a: d100         	bne	0x800790e <core::str::count::do_count_chars+0x10e> @ imm = #0x0
 800790c: e11c         	b	0x8007b48 <core::str::count::do_count_chars+0x348> @ imm = #0x238
 800790e: 461e         	mov	r6, r3
 8007910: 2ac0         	cmp	r2, #0xc0
 8007912: 4613         	mov	r3, r2
 8007914: d300         	blo	0x8007918 <core::str::count::do_count_chars+0x118> @ imm = #0x0
 8007916: 23c0         	movs	r3, #0xc0
 8007918: 4619         	mov	r1, r3
 800791a: 4001         	ands	r1, r0
 800791c: 9104         	str	r1, [sp, #0x10]
 800791e: 9303         	str	r3, [sp, #0xc]
 8007920: 0099         	lsls	r1, r3, #0x2
 8007922: 9206         	str	r2, [sp, #0x18]
 8007924: 2a04         	cmp	r2, #0x4
 8007926: 9605         	str	r6, [sp, #0x14]
 8007928: d3d6         	blo	0x80078d8 <core::str::count::do_count_chars+0xd8> @ imm = #-0x54
 800792a: 4604         	mov	r4, r0
 800792c: 9102         	str	r1, [sp, #0x8]
 800792e: 460b         	mov	r3, r1
 8007930: 3b10         	subs	r3, #0x10
 8007932: 0919         	lsrs	r1, r3, #0x4
 8007934: 1c49         	adds	r1, r1, #0x1
 8007936: 4608         	mov	r0, r1
 8007938: 4020         	ands	r0, r4
 800793a: 2b30         	cmp	r3, #0x30
 800793c: d201         	bhs	0x8007942 <core::str::count::do_count_chars+0x142> @ imm = #0x2
 800793e: 2300         	movs	r3, #0x0
 8007940: e07b         	b	0x8007a3a <core::str::count::do_count_chars+0x23a> @ imm = #0xf6
 8007942: 9000         	str	r0, [sp]
 8007944: 43a1         	bics	r1, r4
 8007946: 2300         	movs	r3, #0x0
 8007948: 6872         	ldr	r2, [r6, #0x4]
 800794a: 0994         	lsrs	r4, r2, #0x6
 800794c: 43d2         	mvns	r2, r2
 800794e: 09d2         	lsrs	r2, r2, #0x7
 8007950: 4322         	orrs	r2, r4
 8007952: 402a         	ands	r2, r5
 8007954: 6834         	ldr	r4, [r6]
 8007956: 09a0         	lsrs	r0, r4, #0x6
 8007958: 43e4         	mvns	r4, r4
 800795a: 09e4         	lsrs	r4, r4, #0x7
 800795c: 4304         	orrs	r4, r0
 800795e: 402c         	ands	r4, r5
 8007960: 18e0         	adds	r0, r4, r3
 8007962: 1880         	adds	r0, r0, r2
 8007964: 68b2         	ldr	r2, [r6, #0x8]
 8007966: 0993         	lsrs	r3, r2, #0x6
 8007968: 43d2         	mvns	r2, r2
 800796a: 09d2         	lsrs	r2, r2, #0x7
 800796c: 431a         	orrs	r2, r3
 800796e: 402a         	ands	r2, r5
 8007970: 1880         	adds	r0, r0, r2
 8007972: 68f2         	ldr	r2, [r6, #0xc]
 8007974: 0993         	lsrs	r3, r2, #0x6
 8007976: 43d2         	mvns	r2, r2
 8007978: 09d2         	lsrs	r2, r2, #0x7
 800797a: 431a         	orrs	r2, r3
 800797c: 402a         	ands	r2, r5
 800797e: 1880         	adds	r0, r0, r2
 8007980: 6932         	ldr	r2, [r6, #0x10]
 8007982: 0993         	lsrs	r3, r2, #0x6
 8007984: 43d2         	mvns	r2, r2
 8007986: 09d2         	lsrs	r2, r2, #0x7
 8007988: 431a         	orrs	r2, r3
 800798a: 402a         	ands	r2, r5
 800798c: 1810         	adds	r0, r2, r0
 800798e: 6972         	ldr	r2, [r6, #0x14]
 8007990: 0993         	lsrs	r3, r2, #0x6
 8007992: 43d2         	mvns	r2, r2
 8007994: 09d2         	lsrs	r2, r2, #0x7
 8007996: 431a         	orrs	r2, r3
 8007998: 402a         	ands	r2, r5
 800799a: 1880         	adds	r0, r0, r2
 800799c: 69b2         	ldr	r2, [r6, #0x18]
 800799e: 0993         	lsrs	r3, r2, #0x6
 80079a0: 43d2         	mvns	r2, r2
 80079a2: 09d2         	lsrs	r2, r2, #0x7
 80079a4: 431a         	orrs	r2, r3
 80079a6: 402a         	ands	r2, r5
 80079a8: 1880         	adds	r0, r0, r2
 80079aa: 69f2         	ldr	r2, [r6, #0x1c]
 80079ac: 0993         	lsrs	r3, r2, #0x6
 80079ae: 43d2         	mvns	r2, r2
 80079b0: 09d2         	lsrs	r2, r2, #0x7
 80079b2: 431a         	orrs	r2, r3
 80079b4: 402a         	ands	r2, r5
 80079b6: 1880         	adds	r0, r0, r2
 80079b8: 6a32         	ldr	r2, [r6, #0x20]
 80079ba: 0993         	lsrs	r3, r2, #0x6
 80079bc: 43d2         	mvns	r2, r2
 80079be: 09d2         	lsrs	r2, r2, #0x7
 80079c0: 431a         	orrs	r2, r3
 80079c2: 402a         	ands	r2, r5
 80079c4: 1810         	adds	r0, r2, r0
 80079c6: 6a72         	ldr	r2, [r6, #0x24]
 80079c8: 0993         	lsrs	r3, r2, #0x6
 80079ca: 43d2         	mvns	r2, r2
 80079cc: 09d2         	lsrs	r2, r2, #0x7
 80079ce: 431a         	orrs	r2, r3
 80079d0: 402a         	ands	r2, r5
 80079d2: 1880         	adds	r0, r0, r2
 80079d4: 6ab2         	ldr	r2, [r6, #0x28]
 80079d6: 0993         	lsrs	r3, r2, #0x6
 80079d8: 43d2         	mvns	r2, r2
 80079da: 09d2         	lsrs	r2, r2, #0x7
 80079dc: 431a         	orrs	r2, r3
 80079de: 402a         	ands	r2, r5
 80079e0: 1880         	adds	r0, r0, r2
 80079e2: 6af2         	ldr	r2, [r6, #0x2c]
 80079e4: 0993         	lsrs	r3, r2, #0x6
 80079e6: 43d2         	mvns	r2, r2
 80079e8: 09d2         	lsrs	r2, r2, #0x7
 80079ea: 431a         	orrs	r2, r3
 80079ec: 402a         	ands	r2, r5
 80079ee: 1880         	adds	r0, r0, r2
 80079f0: 6b32         	ldr	r2, [r6, #0x30]
 80079f2: 0993         	lsrs	r3, r2, #0x6
 80079f4: 43d2         	mvns	r2, r2
 80079f6: 09d2         	lsrs	r2, r2, #0x7
 80079f8: 431a         	orrs	r2, r3
 80079fa: 402a         	ands	r2, r5
 80079fc: 1810         	adds	r0, r2, r0
 80079fe: 6b72         	ldr	r2, [r6, #0x34]
 8007a00: 0993         	lsrs	r3, r2, #0x6
 8007a02: 43d2         	mvns	r2, r2
 8007a04: 09d2         	lsrs	r2, r2, #0x7
 8007a06: 431a         	orrs	r2, r3
 8007a08: 402a         	ands	r2, r5
 8007a0a: 1880         	adds	r0, r0, r2
 8007a0c: 6bb2         	ldr	r2, [r6, #0x38]
 8007a0e: 0993         	lsrs	r3, r2, #0x6
 8007a10: 43d2         	mvns	r2, r2
 8007a12: 09d2         	lsrs	r2, r2, #0x7
 8007a14: 431a         	orrs	r2, r3
 8007a16: 402a         	ands	r2, r5
 8007a18: 1880         	adds	r0, r0, r2
 8007a1a: 6bf2         	ldr	r2, [r6, #0x3c]
 8007a1c: 0993         	lsrs	r3, r2, #0x6
 8007a1e: 43d2         	mvns	r2, r2
 8007a20: 09d2         	lsrs	r2, r2, #0x7
 8007a22: 431a         	orrs	r2, r3
 8007a24: 402a         	ands	r2, r5
 8007a26: 1883         	adds	r3, r0, r2
 8007a28: 3640         	adds	r6, #0x40
 8007a2a: 1f09         	subs	r1, r1, #0x4
 8007a2c: d18c         	bne	0x8007948 <core::str::count::do_count_chars+0x148> @ imm = #-0xe8
 8007a2e: 9800         	ldr	r0, [sp]
 8007a30: 2800         	cmp	r0, #0x0
 8007a32: 9c07         	ldr	r4, [sp, #0x1c]
 8007a34: 9902         	ldr	r1, [sp, #0x8]
 8007a36: d100         	bne	0x8007a3a <core::str::count::do_count_chars+0x23a> @ imm = #0x0
 8007a38: e750         	b	0x80078dc <core::str::count::do_count_chars+0xdc> @ imm = #-0x160
 8007a3a: 4604         	mov	r4, r0
 8007a3c: 6870         	ldr	r0, [r6, #0x4]
 8007a3e: 0981         	lsrs	r1, r0, #0x6
 8007a40: 43c0         	mvns	r0, r0
 8007a42: 09c0         	lsrs	r0, r0, #0x7
 8007a44: 4308         	orrs	r0, r1
 8007a46: 4028         	ands	r0, r5
 8007a48: 6831         	ldr	r1, [r6]
 8007a4a: 098a         	lsrs	r2, r1, #0x6
 8007a4c: 43c9         	mvns	r1, r1
 8007a4e: 09c9         	lsrs	r1, r1, #0x7
 8007a50: 4311         	orrs	r1, r2
 8007a52: 4029         	ands	r1, r5
 8007a54: 18c9         	adds	r1, r1, r3
 8007a56: 1808         	adds	r0, r1, r0
 8007a58: 68b1         	ldr	r1, [r6, #0x8]
 8007a5a: 098a         	lsrs	r2, r1, #0x6
 8007a5c: 43c9         	mvns	r1, r1
 8007a5e: 09c9         	lsrs	r1, r1, #0x7
 8007a60: 4311         	orrs	r1, r2
 8007a62: 4029         	ands	r1, r5
 8007a64: 1840         	adds	r0, r0, r1
 8007a66: 68f1         	ldr	r1, [r6, #0xc]
 8007a68: 098a         	lsrs	r2, r1, #0x6
 8007a6a: 43c9         	mvns	r1, r1
 8007a6c: 09c9         	lsrs	r1, r1, #0x7
 8007a6e: 4311         	orrs	r1, r2
 8007a70: 4029         	ands	r1, r5
 8007a72: 1843         	adds	r3, r0, r1
 8007a74: 2c01         	cmp	r4, #0x1
 8007a76: d039         	beq	0x8007aec <core::str::count::do_count_chars+0x2ec> @ imm = #0x72
 8007a78: 6970         	ldr	r0, [r6, #0x14]
 8007a7a: 0981         	lsrs	r1, r0, #0x6
 8007a7c: 43c0         	mvns	r0, r0
 8007a7e: 09c0         	lsrs	r0, r0, #0x7
 8007a80: 4308         	orrs	r0, r1
 8007a82: 4028         	ands	r0, r5
 8007a84: 6931         	ldr	r1, [r6, #0x10]
 8007a86: 098a         	lsrs	r2, r1, #0x6
 8007a88: 43c9         	mvns	r1, r1
 8007a8a: 09c9         	lsrs	r1, r1, #0x7
 8007a8c: 4311         	orrs	r1, r2
 8007a8e: 4029         	ands	r1, r5
 8007a90: 18c9         	adds	r1, r1, r3
 8007a92: 1808         	adds	r0, r1, r0
 8007a94: 69b1         	ldr	r1, [r6, #0x18]
 8007a96: 098a         	lsrs	r2, r1, #0x6
 8007a98: 43c9         	mvns	r1, r1
 8007a9a: 09c9         	lsrs	r1, r1, #0x7
 8007a9c: 4311         	orrs	r1, r2
 8007a9e: 4029         	ands	r1, r5
 8007aa0: 1840         	adds	r0, r0, r1
 8007aa2: 69f1         	ldr	r1, [r6, #0x1c]
 8007aa4: 098a         	lsrs	r2, r1, #0x6
 8007aa6: 43c9         	mvns	r1, r1
 8007aa8: 09c9         	lsrs	r1, r1, #0x7
 8007aaa: 4311         	orrs	r1, r2
 8007aac: 4029         	ands	r1, r5
 8007aae: 1843         	adds	r3, r0, r1
 8007ab0: 2c02         	cmp	r4, #0x2
 8007ab2: d01b         	beq	0x8007aec <core::str::count::do_count_chars+0x2ec> @ imm = #0x36
 8007ab4: 6a70         	ldr	r0, [r6, #0x24]
 8007ab6: 0981         	lsrs	r1, r0, #0x6
 8007ab8: 43c0         	mvns	r0, r0
 8007aba: 09c0         	lsrs	r0, r0, #0x7
 8007abc: 4308         	orrs	r0, r1
 8007abe: 4028         	ands	r0, r5
 8007ac0: 6a31         	ldr	r1, [r6, #0x20]
 8007ac2: 098a         	lsrs	r2, r1, #0x6
 8007ac4: 43c9         	mvns	r1, r1
 8007ac6: 09c9         	lsrs	r1, r1, #0x7
 8007ac8: 4311         	orrs	r1, r2
 8007aca: 4029         	ands	r1, r5
 8007acc: 18c9         	adds	r1, r1, r3
 8007ace: 1808         	adds	r0, r1, r0
 8007ad0: 6ab1         	ldr	r1, [r6, #0x28]
 8007ad2: 098a         	lsrs	r2, r1, #0x6
 8007ad4: 43c9         	mvns	r1, r1
 8007ad6: 09c9         	lsrs	r1, r1, #0x7
 8007ad8: 4311         	orrs	r1, r2
 8007ada: 4029         	ands	r1, r5
 8007adc: 1840         	adds	r0, r0, r1
 8007ade: 6af1         	ldr	r1, [r6, #0x2c]
 8007ae0: 098a         	lsrs	r2, r1, #0x6
 8007ae2: 43c9         	mvns	r1, r1
 8007ae4: 09c9         	lsrs	r1, r1, #0x7
 8007ae6: 4311         	orrs	r1, r2
 8007ae8: 4029         	ands	r1, r5
 8007aea: 1843         	adds	r3, r0, r1
 8007aec: 9c07         	ldr	r4, [sp, #0x1c]
 8007aee: 9902         	ldr	r1, [sp, #0x8]
 8007af0: e6f4         	b	0x80078dc <core::str::count::do_count_chars+0xdc> @ imm = #-0x218
 8007af2: 9407         	str	r4, [sp, #0x1c]
 8007af4: 20fc         	movs	r0, #0xfc
 8007af6: 4006         	ands	r6, r0
 8007af8: 00b2         	lsls	r2, r6, #0x2
 8007afa: 9e05         	ldr	r6, [sp, #0x14]
 8007afc: 58b0         	ldr	r0, [r6, r2]
 8007afe: 0983         	lsrs	r3, r0, #0x6
 8007b00: 43c0         	mvns	r0, r0
 8007b02: 09c1         	lsrs	r1, r0, #0x7
 8007b04: 4319         	orrs	r1, r3
 8007b06: 9b04         	ldr	r3, [sp, #0x10]
 8007b08: 4029         	ands	r1, r5
 8007b0a: 2b01         	cmp	r3, #0x1
 8007b0c: d011         	beq	0x8007b32 <core::str::count::do_count_chars+0x332> @ imm = #0x22
 8007b0e: 18b2         	adds	r2, r6, r2
 8007b10: 6850         	ldr	r0, [r2, #0x4]
 8007b12: 461c         	mov	r4, r3
 8007b14: 0983         	lsrs	r3, r0, #0x6
 8007b16: 43c0         	mvns	r0, r0
 8007b18: 09c0         	lsrs	r0, r0, #0x7
 8007b1a: 4318         	orrs	r0, r3
 8007b1c: 4028         	ands	r0, r5
 8007b1e: 1841         	adds	r1, r0, r1
 8007b20: 2c02         	cmp	r4, #0x2
 8007b22: d006         	beq	0x8007b32 <core::str::count::do_count_chars+0x332> @ imm = #0xc
 8007b24: 6890         	ldr	r0, [r2, #0x8]
 8007b26: 0982         	lsrs	r2, r0, #0x6
 8007b28: 43c0         	mvns	r0, r0
 8007b2a: 09c0         	lsrs	r0, r0, #0x7
 8007b2c: 4310         	orrs	r0, r2
 8007b2e: 4028         	ands	r0, r5
 8007b30: 1841         	adds	r1, r0, r1
 8007b32: 0a08         	lsrs	r0, r1, #0x8
 8007b34: 4a44         	ldr	r2, [pc, #0x110]        @ 0x8007c48 <core::str::count::do_count_chars+0x448>
 8007b36: 4011         	ands	r1, r2
 8007b38: 4010         	ands	r0, r2
 8007b3a: 1840         	adds	r0, r0, r1
 8007b3c: 4941         	ldr	r1, [pc, #0x104]        @ 0x8007c44 <core::str::count::do_count_chars+0x444>
 8007b3e: 4341         	muls	r1, r0, r1
 8007b40: 0c08         	lsrs	r0, r1, #0x10
 8007b42: 9907         	ldr	r1, [sp, #0x1c]
 8007b44: 1841         	adds	r1, r0, r1
 8007b46: 9107         	str	r1, [sp, #0x1c]
 8007b48: 9807         	ldr	r0, [sp, #0x1c]
 8007b4a: b008         	add	sp, #0x20
 8007b4c: bdf0         	pop	{r4, r5, r6, r7, pc}
 8007b4e: 2000         	movs	r0, #0x0
 8007b50: 9007         	str	r0, [sp, #0x1c]
 8007b52: 9807         	ldr	r0, [sp, #0x1c]
 8007b54: b008         	add	sp, #0x20
 8007b56: bdf0         	pop	{r4, r5, r6, r7, pc}
 8007b58: 4381         	bics	r1, r0
 8007b5a: 2400         	movs	r4, #0x0
 8007b5c: 9407         	str	r4, [sp, #0x1c]
 8007b5e: e002         	b	0x8007b66 <core::str::count::do_count_chars+0x366> @ imm = #0x4
 8007b60: 1d24         	adds	r4, r4, #0x4
 8007b62: 42a1         	cmp	r1, r4
 8007b64: d025         	beq	0x8007bb2 <core::str::count::do_count_chars+0x3b2> @ imm = #0x4a
 8007b66: 5716         	ldrsb	r6, [r2, r4]
 8007b68: 2540         	movs	r5, #0x40
 8007b6a: 43ed         	mvns	r5, r5
 8007b6c: 42ae         	cmp	r6, r5
 8007b6e: dd02         	ble	0x8007b76 <core::str::count::do_count_chars+0x376> @ imm = #0x4
 8007b70: 9b07         	ldr	r3, [sp, #0x1c]
 8007b72: 1c5b         	adds	r3, r3, #0x1
 8007b74: 9307         	str	r3, [sp, #0x1c]
 8007b76: 1916         	adds	r6, r2, r4
 8007b78: 2301         	movs	r3, #0x1
 8007b7a: 56f3         	ldrsb	r3, [r6, r3]
 8007b7c: 42ab         	cmp	r3, r5
 8007b7e: dc07         	bgt	0x8007b90 <core::str::count::do_count_chars+0x390> @ imm = #0xe
 8007b80: 2302         	movs	r3, #0x2
 8007b82: 56f3         	ldrsb	r3, [r6, r3]
 8007b84: 42ab         	cmp	r3, r5
 8007b86: dc0a         	bgt	0x8007b9e <core::str::count::do_count_chars+0x39e> @ imm = #0x14
 8007b88: 5633         	ldrsb	r3, [r6, r0]
 8007b8a: 42ab         	cmp	r3, r5
 8007b8c: dde8         	ble	0x8007b60 <core::str::count::do_count_chars+0x360> @ imm = #-0x30
 8007b8e: e00c         	b	0x8007baa <core::str::count::do_count_chars+0x3aa> @ imm = #0x18
 8007b90: 9b07         	ldr	r3, [sp, #0x1c]
 8007b92: 1c5b         	adds	r3, r3, #0x1
 8007b94: 9307         	str	r3, [sp, #0x1c]
 8007b96: 2302         	movs	r3, #0x2
 8007b98: 56f3         	ldrsb	r3, [r6, r3]
 8007b9a: 42ab         	cmp	r3, r5
 8007b9c: ddf4         	ble	0x8007b88 <core::str::count::do_count_chars+0x388> @ imm = #-0x18
 8007b9e: 9b07         	ldr	r3, [sp, #0x1c]
 8007ba0: 1c5b         	adds	r3, r3, #0x1
 8007ba2: 9307         	str	r3, [sp, #0x1c]
 8007ba4: 5633         	ldrsb	r3, [r6, r0]
 8007ba6: 42ab         	cmp	r3, r5
 8007ba8: ddda         	ble	0x8007b60 <core::str::count::do_count_chars+0x360> @ imm = #-0x4c
 8007baa: 9b07         	ldr	r3, [sp, #0x1c]
 8007bac: 1c5b         	adds	r3, r3, #0x1
 8007bae: 9307         	str	r3, [sp, #0x1c]
 8007bb0: e7d6         	b	0x8007b60 <core::str::count::do_count_chars+0x360> @ imm = #-0x54
 8007bb2: 9806         	ldr	r0, [sp, #0x18]
 8007bb4: 2800         	cmp	r0, #0x0
 8007bb6: d0c7         	beq	0x8007b48 <core::str::count::do_count_chars+0x348> @ imm = #-0x72
 8007bb8: 5713         	ldrsb	r3, [r2, r4]
 8007bba: 2140         	movs	r1, #0x40
 8007bbc: 43c9         	mvns	r1, r1
 8007bbe: 428b         	cmp	r3, r1
 8007bc0: dd02         	ble	0x8007bc8 <core::str::count::do_count_chars+0x3c8> @ imm = #0x4
 8007bc2: 9807         	ldr	r0, [sp, #0x1c]
 8007bc4: 1c40         	adds	r0, r0, #0x1
 8007bc6: 9007         	str	r0, [sp, #0x1c]
 8007bc8: 9806         	ldr	r0, [sp, #0x18]
 8007bca: 2801         	cmp	r0, #0x1
 8007bcc: d0bc         	beq	0x8007b48 <core::str::count::do_count_chars+0x348> @ imm = #-0x88
 8007bce: 1912         	adds	r2, r2, r4
 8007bd0: 2301         	movs	r3, #0x1
 8007bd2: 56d3         	ldrsb	r3, [r2, r3]
 8007bd4: 428b         	cmp	r3, r1
 8007bd6: dd02         	ble	0x8007bde <core::str::count::do_count_chars+0x3de> @ imm = #0x4
 8007bd8: 9807         	ldr	r0, [sp, #0x1c]
 8007bda: 1c40         	adds	r0, r0, #0x1
 8007bdc: 9007         	str	r0, [sp, #0x1c]
 8007bde: 9806         	ldr	r0, [sp, #0x18]
 8007be0: 2802         	cmp	r0, #0x2
 8007be2: d0b1         	beq	0x8007b48 <core::str::count::do_count_chars+0x348> @ imm = #-0x9e
 8007be4: 2302         	movs	r3, #0x2
 8007be6: 56d2         	ldrsb	r2, [r2, r3]
 8007be8: 428a         	cmp	r2, r1
 8007bea: ddad         	ble	0x8007b48 <core::str::count::do_count_chars+0x348> @ imm = #-0xa6
 8007bec: 9807         	ldr	r0, [sp, #0x1c]
 8007bee: 1c40         	adds	r0, r0, #0x1
 8007bf0: 9007         	str	r0, [sp, #0x1c]
 8007bf2: 9807         	ldr	r0, [sp, #0x1c]
 8007bf4: b008         	add	sp, #0x20
 8007bf6: bdf0         	pop	{r4, r5, r6, r7, pc}
 8007bf8: 2100         	movs	r1, #0x0
 8007bfa: 460c         	mov	r4, r1
 8007bfc: e002         	b	0x8007c04 <core::str::count::do_count_chars+0x404> @ imm = #0x4
 8007bfe: 1d09         	adds	r1, r1, #0x4
 8007c00: d100         	bne	0x8007c04 <core::str::count::do_count_chars+0x404> @ imm = #0x0
 8007c02: e628         	b	0x8007856 <core::str::count::do_count_chars+0x56> @ imm = #-0x3b0
 8007c04: 5655         	ldrsb	r5, [r2, r1]
 8007c06: 2340         	movs	r3, #0x40
 8007c08: 43db         	mvns	r3, r3
 8007c0a: 429d         	cmp	r5, r3
 8007c0c: dd00         	ble	0x8007c10 <core::str::count::do_count_chars+0x410> @ imm = #0x0
 8007c0e: 1c64         	adds	r4, r4, #0x1
 8007c10: 1855         	adds	r5, r2, r1
 8007c12: 2601         	movs	r6, #0x1
 8007c14: 57ae         	ldrsb	r6, [r5, r6]
 8007c16: 429e         	cmp	r6, r3
 8007c18: dc07         	bgt	0x8007c2a <core::str::count::do_count_chars+0x42a> @ imm = #0xe
 8007c1a: 2602         	movs	r6, #0x2
 8007c1c: 57ae         	ldrsb	r6, [r5, r6]
 8007c1e: 429e         	cmp	r6, r3
 8007c20: dc08         	bgt	0x8007c34 <core::str::count::do_count_chars+0x434> @ imm = #0x10
 8007c22: 562d         	ldrsb	r5, [r5, r0]
 8007c24: 429d         	cmp	r5, r3
 8007c26: ddea         	ble	0x8007bfe <core::str::count::do_count_chars+0x3fe> @ imm = #-0x2c
 8007c28: e008         	b	0x8007c3c <core::str::count::do_count_chars+0x43c> @ imm = #0x10
 8007c2a: 1c64         	adds	r4, r4, #0x1
 8007c2c: 2602         	movs	r6, #0x2
 8007c2e: 57ae         	ldrsb	r6, [r5, r6]
 8007c30: 429e         	cmp	r6, r3
 8007c32: ddf6         	ble	0x8007c22 <core::str::count::do_count_chars+0x422> @ imm = #-0x14
 8007c34: 1c64         	adds	r4, r4, #0x1
 8007c36: 562d         	ldrsb	r5, [r5, r0]
 8007c38: 429d         	cmp	r5, r3
 8007c3a: dde0         	ble	0x8007bfe <core::str::count::do_count_chars+0x3fe> @ imm = #-0x40
 8007c3c: 1c64         	adds	r4, r4, #0x1
 8007c3e: e7de         	b	0x8007bfe <core::str::count::do_count_chars+0x3fe> @ imm = #-0x44
 8007c40: fc ff ff 7f  	.word	0x7ffffffc
 8007c44: 01 00 01 00  	.word	0x00010001
 8007c48: ff 00 ff 00  	.word	0x00ff00ff
 8007c4c: 01 01 01 01  	.word	0x01010101

08007c50 <<core::fmt::Formatter>::pad_integral>:
 8007c50: b5f0         	push	{r4, r5, r6, r7, lr}
 8007c52: af03         	add	r7, sp, #0xc
 8007c54: b08b         	sub	sp, #0x2c
 8007c56: 9306         	str	r3, [sp, #0x18]
 8007c58: 4615         	mov	r5, r2
 8007c5a: 4606         	mov	r6, r0
 8007c5c: 488f         	ldr	r0, [pc, #0x23c]        @ 0x8007e9c <<core::fmt::Formatter>::pad_integral+0x24c>
 8007c5e: 900a         	str	r0, [sp, #0x28]
 8007c60: 1c42         	adds	r2, r0, #0x1
 8007c62: 68b3         	ldr	r3, [r6, #0x8]
 8007c64: 2000         	movs	r0, #0x0
 8007c66: 9307         	str	r3, [sp, #0x1c]
 8007c68: 401a         	ands	r2, r3
 8007c6a: d001         	beq	0x8007c70 <<core::fmt::Formatter>::pad_integral+0x20> @ imm = #0x2
 8007c6c: 232b         	movs	r3, #0x2b
 8007c6e: e000         	b	0x8007c72 <<core::fmt::Formatter>::pad_integral+0x22> @ imm = #0x0
 8007c70: 43c3         	mvns	r3, r0
 8007c72: 9305         	str	r3, [sp, #0x14]
 8007c74: 0d52         	lsrs	r2, r2, #0x15
 8007c76: 2301         	movs	r3, #0x1
 8007c78: 242d         	movs	r4, #0x2d
 8007c7a: 2900         	cmp	r1, #0x0
 8007c7c: d100         	bne	0x8007c80 <<core::fmt::Formatter>::pad_integral+0x30> @ imm = #0x0
 8007c7e: 9405         	str	r4, [sp, #0x14]
 8007c80: d100         	bne	0x8007c84 <<core::fmt::Formatter>::pad_integral+0x34> @ imm = #0x0
 8007c82: 461a         	mov	r2, r3
 8007c84: 68f9         	ldr	r1, [r7, #0xc]
 8007c86: 9104         	str	r1, [sp, #0x10]
 8007c88: 1851         	adds	r1, r2, r1
 8007c8a: 9109         	str	r1, [sp, #0x24]
 8007c8c: 9a07         	ldr	r2, [sp, #0x1c]
 8007c8e: 0211         	lsls	r1, r2, #0x8
 8007c90: d402         	bmi	0x8007c98 <<core::fmt::Formatter>::pad_integral+0x48> @ imm = #0x4
 8007c92: 4605         	mov	r5, r0
 8007c94: 9809         	ldr	r0, [sp, #0x24]
 8007c96: e054         	b	0x8007d42 <<core::fmt::Formatter>::pad_integral+0xf2> @ imm = #0xa8
 8007c98: 9906         	ldr	r1, [sp, #0x18]
 8007c9a: 2910         	cmp	r1, #0x10
 8007c9c: d20b         	bhs	0x8007cb6 <<core::fmt::Formatter>::pad_integral+0x66> @ imm = #0x16
 8007c9e: 2900         	cmp	r1, #0x0
 8007ca0: d00d         	beq	0x8007cbe <<core::fmt::Formatter>::pad_integral+0x6e> @ imm = #0x1a
 8007ca2: 2203         	movs	r2, #0x3
 8007ca4: 4608         	mov	r0, r1
 8007ca6: 9208         	str	r2, [sp, #0x20]
 8007ca8: 4010         	ands	r0, r2
 8007caa: 9002         	str	r0, [sp, #0x8]
 8007cac: 2904         	cmp	r1, #0x4
 8007cae: d208         	bhs	0x8007cc2 <<core::fmt::Formatter>::pad_integral+0x72> @ imm = #0x10
 8007cb0: 2200         	movs	r2, #0x0
 8007cb2: 4610         	mov	r0, r2
 8007cb4: e02b         	b	0x8007d0e <<core::fmt::Formatter>::pad_integral+0xbe> @ imm = #0x56
 8007cb6: 4628         	mov	r0, r5
 8007cb8: f7ff fda2    	bl	0x8007800 <core::str::count::do_count_chars> @ imm = #-0x4bc
 8007cbc: e03e         	b	0x8007d3c <<core::fmt::Formatter>::pad_integral+0xec> @ imm = #0x7c
 8007cbe: 2000         	movs	r0, #0x0
 8007cc0: e03c         	b	0x8007d3c <<core::fmt::Formatter>::pad_integral+0xec> @ imm = #0x78
 8007cc2: 9603         	str	r6, [sp, #0xc]
 8007cc4: 260c         	movs	r6, #0xc
 8007cc6: 400e         	ands	r6, r1
 8007cc8: 2200         	movs	r2, #0x0
 8007cca: 4610         	mov	r0, r2
 8007ccc: e002         	b	0x8007cd4 <<core::fmt::Formatter>::pad_integral+0x84> @ imm = #0x4
 8007cce: 1d12         	adds	r2, r2, #0x4
 8007cd0: 4296         	cmp	r6, r2
 8007cd2: d018         	beq	0x8007d06 <<core::fmt::Formatter>::pad_integral+0xb6> @ imm = #0x30
 8007cd4: 56a9         	ldrsb	r1, [r5, r2]
 8007cd6: 2440         	movs	r4, #0x40
 8007cd8: 43e4         	mvns	r4, r4
 8007cda: 42a1         	cmp	r1, r4
 8007cdc: dd00         	ble	0x8007ce0 <<core::fmt::Formatter>::pad_integral+0x90> @ imm = #0x0
 8007cde: 1c40         	adds	r0, r0, #0x1
 8007ce0: 462b         	mov	r3, r5
 8007ce2: 18a9         	adds	r1, r5, r2
 8007ce4: 2501         	movs	r5, #0x1
 8007ce6: 574d         	ldrsb	r5, [r1, r5]
 8007ce8: 42a5         	cmp	r5, r4
 8007cea: dd00         	ble	0x8007cee <<core::fmt::Formatter>::pad_integral+0x9e> @ imm = #0x0
 8007cec: 1c40         	adds	r0, r0, #0x1
 8007cee: 2502         	movs	r5, #0x2
 8007cf0: 574d         	ldrsb	r5, [r1, r5]
 8007cf2: 42a5         	cmp	r5, r4
 8007cf4: dd00         	ble	0x8007cf8 <<core::fmt::Formatter>::pad_integral+0xa8> @ imm = #0x0
 8007cf6: 1c40         	adds	r0, r0, #0x1
 8007cf8: 461d         	mov	r5, r3
 8007cfa: 9b08         	ldr	r3, [sp, #0x20]
 8007cfc: 56c9         	ldrsb	r1, [r1, r3]
 8007cfe: 42a1         	cmp	r1, r4
 8007d00: dde5         	ble	0x8007cce <<core::fmt::Formatter>::pad_integral+0x7e> @ imm = #-0x36
 8007d02: 1c40         	adds	r0, r0, #0x1
 8007d04: e7e3         	b	0x8007cce <<core::fmt::Formatter>::pad_integral+0x7e> @ imm = #-0x3a
 8007d06: 9902         	ldr	r1, [sp, #0x8]
 8007d08: 2900         	cmp	r1, #0x0
 8007d0a: 9e03         	ldr	r6, [sp, #0xc]
 8007d0c: d016         	beq	0x8007d3c <<core::fmt::Formatter>::pad_integral+0xec> @ imm = #0x2c
 8007d0e: 56a9         	ldrsb	r1, [r5, r2]
 8007d10: 2340         	movs	r3, #0x40
 8007d12: 43db         	mvns	r3, r3
 8007d14: 4299         	cmp	r1, r3
 8007d16: dd00         	ble	0x8007d1a <<core::fmt::Formatter>::pad_integral+0xca> @ imm = #0x0
 8007d18: 1c40         	adds	r0, r0, #0x1
 8007d1a: 9902         	ldr	r1, [sp, #0x8]
 8007d1c: 2901         	cmp	r1, #0x1
 8007d1e: d00d         	beq	0x8007d3c <<core::fmt::Formatter>::pad_integral+0xec> @ imm = #0x1a
 8007d20: 18a9         	adds	r1, r5, r2
 8007d22: 2201         	movs	r2, #0x1
 8007d24: 568a         	ldrsb	r2, [r1, r2]
 8007d26: 429a         	cmp	r2, r3
 8007d28: dd00         	ble	0x8007d2c <<core::fmt::Formatter>::pad_integral+0xdc> @ imm = #0x0
 8007d2a: 1c40         	adds	r0, r0, #0x1
 8007d2c: 9a02         	ldr	r2, [sp, #0x8]
 8007d2e: 2a02         	cmp	r2, #0x2
 8007d30: d004         	beq	0x8007d3c <<core::fmt::Formatter>::pad_integral+0xec> @ imm = #0x8
 8007d32: 2202         	movs	r2, #0x2
 8007d34: 5689         	ldrsb	r1, [r1, r2]
 8007d36: 4299         	cmp	r1, r3
 8007d38: dd00         	ble	0x8007d3c <<core::fmt::Formatter>::pad_integral+0xec> @ imm = #0x0
 8007d3a: 1c40         	adds	r0, r0, #0x1
 8007d3c: 9909         	ldr	r1, [sp, #0x24]
 8007d3e: 1840         	adds	r0, r0, r1
 8007d40: 9a07         	ldr	r2, [sp, #0x1c]
 8007d42: 68b9         	ldr	r1, [r7, #0x8]
 8007d44: 9108         	str	r1, [sp, #0x20]
 8007d46: 89b4         	ldrh	r4, [r6, #0xc]
 8007d48: 42a0         	cmp	r0, r4
 8007d4a: d215         	bhs	0x8007d78 <<core::fmt::Formatter>::pad_integral+0x128> @ imm = #0x2a
 8007d4c: 9009         	str	r0, [sp, #0x24]
 8007d4e: 01d0         	lsls	r0, r2, #0x7
 8007d50: d426         	bmi	0x8007da0 <<core::fmt::Formatter>::pad_integral+0x150> @ imm = #0x4c
 8007d52: 980a         	ldr	r0, [sp, #0x28]
 8007d54: 4010         	ands	r0, r2
 8007d56: 900a         	str	r0, [sp, #0x28]
 8007d58: 9809         	ldr	r0, [sp, #0x24]
 8007d5a: 1a23         	subs	r3, r4, r0
 8007d5c: 0050         	lsls	r0, r2, #0x1
 8007d5e: 0f80         	lsrs	r0, r0, #0x1e
 8007d60: 2400         	movs	r4, #0x0
 8007d62: 4632         	mov	r2, r6
 8007d64: 9507         	str	r5, [sp, #0x1c]
 8007d66: 4626         	mov	r6, r4
 8007d68: 4478         	add	r0, pc
 8007d6a: 7900         	ldrb	r0, [r0, #0x4]
 8007d6c: 0040         	lsls	r0, r0, #0x1
 8007d6e: 4487         	add	pc, r0
 8007d70: 55 01 53 01  	.word	0x01530155
 8007d74: 461e         	mov	r6, r3
 8007d76: e051         	b	0x8007e1c <<core::fmt::Formatter>::pad_integral+0x1cc> @ imm = #0xa2
 8007d78: 462b         	mov	r3, r5
 8007d7a: ce60         	ldm	r6, {r5, r6}
 8007d7c: 9806         	ldr	r0, [sp, #0x18]
 8007d7e: 9000         	str	r0, [sp]
 8007d80: 4628         	mov	r0, r5
 8007d82: 4631         	mov	r1, r6
 8007d84: 9a05         	ldr	r2, [sp, #0x14]
 8007d86: f000 f8cb    	bl	0x8007f20 <<core::fmt::Formatter>::pad_integral::write_prefix> @ imm = #0x196
 8007d8a: 2800         	cmp	r0, #0x0
 8007d8c: d155         	bne	0x8007e3a <<core::fmt::Formatter>::pad_integral+0x1ea> @ imm = #0xaa
 8007d8e: 68f3         	ldr	r3, [r6, #0xc]
 8007d90: 4628         	mov	r0, r5
 8007d92: 9908         	ldr	r1, [sp, #0x20]
 8007d94: 9a04         	ldr	r2, [sp, #0x10]
 8007d96: 4798         	blx	r3
 8007d98: 4601         	mov	r1, r0
 8007d9a: 4608         	mov	r0, r1
 8007d9c: b00b         	add	sp, #0x2c
 8007d9e: bdf0         	pop	{r4, r5, r6, r7, pc}
 8007da0: 68b1         	ldr	r1, [r6, #0x8]
 8007da2: 483f         	ldr	r0, [pc, #0xfc]         @ 0x8007ea0 <<core::fmt::Formatter>::pad_integral+0x250>
 8007da4: 9107         	str	r1, [sp, #0x1c]
 8007da6: 4008         	ands	r0, r1
 8007da8: 493e         	ldr	r1, [pc, #0xf8]         @ 0x8007ea4 <<core::fmt::Formatter>::pad_integral+0x254>
 8007daa: 1840         	adds	r0, r0, r1
 8007dac: 60b0         	str	r0, [r6, #0x8]
 8007dae: 68f0         	ldr	r0, [r6, #0xc]
 8007db0: 9002         	str	r0, [sp, #0x8]
 8007db2: 6831         	ldr	r1, [r6]
 8007db4: 9603         	str	r6, [sp, #0xc]
 8007db6: 6876         	ldr	r6, [r6, #0x4]
 8007db8: 9806         	ldr	r0, [sp, #0x18]
 8007dba: 9000         	str	r0, [sp]
 8007dbc: 910a         	str	r1, [sp, #0x28]
 8007dbe: 4608         	mov	r0, r1
 8007dc0: 4631         	mov	r1, r6
 8007dc2: 9a05         	ldr	r2, [sp, #0x14]
 8007dc4: 462b         	mov	r3, r5
 8007dc6: f000 f8ab    	bl	0x8007f20 <<core::fmt::Formatter>::pad_integral::write_prefix> @ imm = #0x156
 8007dca: 2101         	movs	r1, #0x1
 8007dcc: 2800         	cmp	r0, #0x0
 8007dce: d1e4         	bne	0x8007d9a <<core::fmt::Formatter>::pad_integral+0x14a> @ imm = #-0x38
 8007dd0: 9106         	str	r1, [sp, #0x18]
 8007dd2: 9809         	ldr	r0, [sp, #0x24]
 8007dd4: 1a20         	subs	r0, r4, r0
 8007dd6: 2400         	movs	r4, #0x0
 8007dd8: b285         	uxth	r5, r0
 8007dda: b2a0         	uxth	r0, r4
 8007ddc: 42a8         	cmp	r0, r5
 8007dde: d20a         	bhs	0x8007df6 <<core::fmt::Formatter>::pad_integral+0x1a6> @ imm = #0x14
 8007de0: 6932         	ldr	r2, [r6, #0x10]
 8007de2: 2130         	movs	r1, #0x30
 8007de4: 980a         	ldr	r0, [sp, #0x28]
 8007de6: 4790         	blx	r2
 8007de8: 1c64         	adds	r4, r4, #0x1
 8007dea: 2800         	cmp	r0, #0x0
 8007dec: d0f5         	beq	0x8007dda <<core::fmt::Formatter>::pad_integral+0x18a> @ imm = #-0x16
 8007dee: 9906         	ldr	r1, [sp, #0x18]
 8007df0: 4608         	mov	r0, r1
 8007df2: b00b         	add	sp, #0x2c
 8007df4: bdf0         	pop	{r4, r5, r6, r7, pc}
 8007df6: 68f3         	ldr	r3, [r6, #0xc]
 8007df8: 980a         	ldr	r0, [sp, #0x28]
 8007dfa: 9908         	ldr	r1, [sp, #0x20]
 8007dfc: 9a04         	ldr	r2, [sp, #0x10]
 8007dfe: 4798         	blx	r3
 8007e00: 2800         	cmp	r0, #0x0
 8007e02: 9906         	ldr	r1, [sp, #0x18]
 8007e04: d1c9         	bne	0x8007d9a <<core::fmt::Formatter>::pad_integral+0x14a> @ imm = #-0x6e
 8007e06: 9803         	ldr	r0, [sp, #0xc]
 8007e08: 9907         	ldr	r1, [sp, #0x1c]
 8007e0a: 6081         	str	r1, [r0, #0x8]
 8007e0c: 9902         	ldr	r1, [sp, #0x8]
 8007e0e: 60c1         	str	r1, [r0, #0xc]
 8007e10: 2100         	movs	r1, #0x0
 8007e12: 4608         	mov	r0, r1
 8007e14: b00b         	add	sp, #0x2c
 8007e16: bdf0         	pop	{r4, r5, r6, r7, pc}
 8007e18: b298         	uxth	r0, r3
 8007e1a: 0846         	lsrs	r6, r0, #0x1
 8007e1c: 9303         	str	r3, [sp, #0xc]
 8007e1e: 6810         	ldr	r0, [r2]
 8007e20: 9009         	str	r0, [sp, #0x24]
 8007e22: 6855         	ldr	r5, [r2, #0x4]
 8007e24: b2b0         	uxth	r0, r6
 8007e26: b2a1         	uxth	r1, r4
 8007e28: 4281         	cmp	r1, r0
 8007e2a: d20a         	bhs	0x8007e42 <<core::fmt::Formatter>::pad_integral+0x1f2> @ imm = #0x14
 8007e2c: 692a         	ldr	r2, [r5, #0x10]
 8007e2e: 9809         	ldr	r0, [sp, #0x24]
 8007e30: 990a         	ldr	r1, [sp, #0x28]
 8007e32: 4790         	blx	r2
 8007e34: 1c64         	adds	r4, r4, #0x1
 8007e36: 2800         	cmp	r0, #0x0
 8007e38: d0f4         	beq	0x8007e24 <<core::fmt::Formatter>::pad_integral+0x1d4> @ imm = #-0x18
 8007e3a: 2101         	movs	r1, #0x1
 8007e3c: 4608         	mov	r0, r1
 8007e3e: b00b         	add	sp, #0x2c
 8007e40: bdf0         	pop	{r4, r5, r6, r7, pc}
 8007e42: 9806         	ldr	r0, [sp, #0x18]
 8007e44: 9000         	str	r0, [sp]
 8007e46: 9c09         	ldr	r4, [sp, #0x24]
 8007e48: 4620         	mov	r0, r4
 8007e4a: 4629         	mov	r1, r5
 8007e4c: 9a05         	ldr	r2, [sp, #0x14]
 8007e4e: 9b07         	ldr	r3, [sp, #0x1c]
 8007e50: f000 f866    	bl	0x8007f20 <<core::fmt::Formatter>::pad_integral::write_prefix> @ imm = #0xcc
 8007e54: 2101         	movs	r1, #0x1
 8007e56: 2800         	cmp	r0, #0x0
 8007e58: d19f         	bne	0x8007d9a <<core::fmt::Formatter>::pad_integral+0x14a> @ imm = #-0xc2
 8007e5a: 68eb         	ldr	r3, [r5, #0xc]
 8007e5c: 4620         	mov	r0, r4
 8007e5e: 460c         	mov	r4, r1
 8007e60: 9908         	ldr	r1, [sp, #0x20]
 8007e62: 9a04         	ldr	r2, [sp, #0x10]
 8007e64: 4798         	blx	r3
 8007e66: 4621         	mov	r1, r4
 8007e68: 2800         	cmp	r0, #0x0
 8007e6a: d196         	bne	0x8007d9a <<core::fmt::Formatter>::pad_integral+0x14a> @ imm = #-0xd4
 8007e6c: 9803         	ldr	r0, [sp, #0xc]
 8007e6e: 1b80         	subs	r0, r0, r6
 8007e70: 2400         	movs	r4, #0x0
 8007e72: b280         	uxth	r0, r0
 8007e74: 9008         	str	r0, [sp, #0x20]
 8007e76: 9407         	str	r4, [sp, #0x1c]
 8007e78: b2a0         	uxth	r0, r4
 8007e7a: 2101         	movs	r1, #0x1
 8007e7c: 9a08         	ldr	r2, [sp, #0x20]
 8007e7e: 4290         	cmp	r0, r2
 8007e80: d300         	blo	0x8007e84 <<core::fmt::Formatter>::pad_integral+0x234> @ imm = #0x0
 8007e82: 9907         	ldr	r1, [sp, #0x1c]
 8007e84: d289         	bhs	0x8007d9a <<core::fmt::Formatter>::pad_integral+0x14a> @ imm = #-0xee
 8007e86: 692a         	ldr	r2, [r5, #0x10]
 8007e88: 9809         	ldr	r0, [sp, #0x24]
 8007e8a: 460e         	mov	r6, r1
 8007e8c: 990a         	ldr	r1, [sp, #0x28]
 8007e8e: 4790         	blx	r2
 8007e90: 4631         	mov	r1, r6
 8007e92: 1c64         	adds	r4, r4, #0x1
 8007e94: 2800         	cmp	r0, #0x0
 8007e96: d0ef         	beq	0x8007e78 <<core::fmt::Formatter>::pad_integral+0x228> @ imm = #-0x22
 8007e98: e77f         	b	0x8007d9a <<core::fmt::Formatter>::pad_integral+0x14a> @ imm = #-0x102
 8007e9a: 46c0         	mov	r8, r8
 8007e9c: ff ff 1f 00  	.word	0x001fffff
 8007ea0: 00 00 e0 9f  	.word	0x9fe00000
 8007ea4: 30 00 00 20  	.word	0x20000030

08007ea8 <core::slice::index::slice_index_fail>:
 8007ea8: b580         	push	{r7, lr}
 8007eaa: af00         	add	r7, sp, #0x0
 8007eac: b086         	sub	sp, #0x18
 8007eae: 4290         	cmp	r0, r2
 8007eb0: d90d         	bls	0x8007ece <core::slice::index::slice_index_fail+0x26> @ imm = #0x1a
 8007eb2: 9000         	str	r0, [sp]
 8007eb4: 9201         	str	r2, [sp, #0x4]
 8007eb6: 4816         	ldr	r0, [pc, #0x58]         @ 0x8007f10 <core::slice::index::slice_index_fail+0x68>
 8007eb8: 9005         	str	r0, [sp, #0x14]
 8007eba: a901         	add	r1, sp, #0x4
 8007ebc: 9104         	str	r1, [sp, #0x10]
 8007ebe: 9003         	str	r0, [sp, #0xc]
 8007ec0: 4668         	mov	r0, sp
 8007ec2: 9002         	str	r0, [sp, #0x8]
 8007ec4: 4815         	ldr	r0, [pc, #0x54]         @ 0x8007f1c <core::slice::index::slice_index_fail+0x74>
 8007ec6: a902         	add	r1, sp, #0x8
 8007ec8: 461a         	mov	r2, r3
 8007eca: f7ff fc81    	bl	0x80077d0 <core::panicking::panic_fmt> @ imm = #-0x6fe
 8007ece: 4291         	cmp	r1, r2
 8007ed0: d80f         	bhi	0x8007ef2 <core::slice::index::slice_index_fail+0x4a> @ imm = #0x1e
 8007ed2: 4288         	cmp	r0, r1
 8007ed4: d90d         	bls	0x8007ef2 <core::slice::index::slice_index_fail+0x4a> @ imm = #0x1a
 8007ed6: 9000         	str	r0, [sp]
 8007ed8: 9101         	str	r1, [sp, #0x4]
 8007eda: 480d         	ldr	r0, [pc, #0x34]         @ 0x8007f10 <core::slice::index::slice_index_fail+0x68>
 8007edc: 9005         	str	r0, [sp, #0x14]
 8007ede: a901         	add	r1, sp, #0x4
 8007ee0: 9104         	str	r1, [sp, #0x10]
 8007ee2: 9003         	str	r0, [sp, #0xc]
 8007ee4: 4668         	mov	r0, sp
 8007ee6: 9002         	str	r0, [sp, #0x8]
 8007ee8: 480b         	ldr	r0, [pc, #0x2c]         @ 0x8007f18 <core::slice::index::slice_index_fail+0x70>
 8007eea: a902         	add	r1, sp, #0x8
 8007eec: 461a         	mov	r2, r3
 8007eee: f7ff fc6f    	bl	0x80077d0 <core::panicking::panic_fmt> @ imm = #-0x722
 8007ef2: 9100         	str	r1, [sp]
 8007ef4: 9201         	str	r2, [sp, #0x4]
 8007ef6: 4806         	ldr	r0, [pc, #0x18]         @ 0x8007f10 <core::slice::index::slice_index_fail+0x68>
 8007ef8: 9005         	str	r0, [sp, #0x14]
 8007efa: a901         	add	r1, sp, #0x4
 8007efc: 9104         	str	r1, [sp, #0x10]
 8007efe: 9003         	str	r0, [sp, #0xc]
 8007f00: 4668         	mov	r0, sp
 8007f02: 9002         	str	r0, [sp, #0x8]
 8007f04: 4803         	ldr	r0, [pc, #0xc]          @ 0x8007f14 <core::slice::index::slice_index_fail+0x6c>
 8007f06: a902         	add	r1, sp, #0x8
 8007f08: 461a         	mov	r2, r3
 8007f0a: f7ff fc61    	bl	0x80077d0 <core::panicking::panic_fmt> @ imm = #-0x73e
 8007f0e: 46c0         	mov	r8, r8
 8007f10: 5d 7f 00 08  	.word	0x08007f5d
 8007f14: f4 81 00 08  	.word	0x080081f4
 8007f18: 7e 81 00 08  	.word	0x0800817e
 8007f1c: 2b 82 00 08  	.word	0x0800822b

08007f20 <<core::fmt::Formatter>::pad_integral::write_prefix>:
 8007f20: b5f0         	push	{r4, r5, r6, r7, lr}
 8007f22: af03         	add	r7, sp, #0xc
 8007f24: b081         	sub	sp, #0x4
 8007f26: 461c         	mov	r4, r3
 8007f28: 460e         	mov	r6, r1
 8007f2a: 4605         	mov	r5, r0
 8007f2c: 1c50         	adds	r0, r2, #0x1
 8007f2e: d008         	beq	0x8007f42 <<core::fmt::Formatter>::pad_integral::write_prefix+0x22> @ imm = #0x10
 8007f30: 6933         	ldr	r3, [r6, #0x10]
 8007f32: 4628         	mov	r0, r5
 8007f34: 4611         	mov	r1, r2
 8007f36: 4798         	blx	r3
 8007f38: 2800         	cmp	r0, #0x0
 8007f3a: d002         	beq	0x8007f42 <<core::fmt::Formatter>::pad_integral::write_prefix+0x22> @ imm = #0x4
 8007f3c: 2001         	movs	r0, #0x1
 8007f3e: b001         	add	sp, #0x4
 8007f40: bdf0         	pop	{r4, r5, r6, r7, pc}
 8007f42: 2c00         	cmp	r4, #0x0
 8007f44: d006         	beq	0x8007f54 <<core::fmt::Formatter>::pad_integral::write_prefix+0x34> @ imm = #0xc
 8007f46: 68ba         	ldr	r2, [r7, #0x8]
 8007f48: 68f3         	ldr	r3, [r6, #0xc]
 8007f4a: 4628         	mov	r0, r5
 8007f4c: 4621         	mov	r1, r4
 8007f4e: 4798         	blx	r3
 8007f50: b001         	add	sp, #0x4
 8007f52: bdf0         	pop	{r4, r5, r6, r7, pc}
 8007f54: 2000         	movs	r0, #0x0
 8007f56: b001         	add	sp, #0x4
 8007f58: bdf0         	pop	{r4, r5, r6, r7, pc}
 8007f5a: d4d4         	bmi	0x8007f06 <core::slice::index::slice_index_fail+0x5e> @ imm = #-0x58

08007f5c <<usize as core::fmt::Display>::fmt>:
 8007f5c: b5f0         	push	{r4, r5, r6, r7, lr}
 8007f5e: af03         	add	r7, sp, #0xc
 8007f60: b089         	sub	sp, #0x24
 8007f62: 9103         	str	r1, [sp, #0xc]
 8007f64: 6806         	ldr	r6, [r0]
 8007f66: 08f0         	lsrs	r0, r6, #0x3
 8007f68: 287d         	cmp	r0, #0x7d
 8007f6a: 9602         	str	r6, [sp, #0x8]
 8007f6c: d34b         	blo	0x8008006 <<usize as core::fmt::Display>::fmt+0xaa> @ imm = #0x96
 8007f6e: 250a         	movs	r5, #0xa
 8007f70: 4630         	mov	r0, r6
 8007f72: 4c35         	ldr	r4, [pc, #0xd4]         @ 0x8008048 <<usize as core::fmt::Display>::fmt+0xec>
 8007f74: 4621         	mov	r1, r4
 8007f76: f7f8 fd7f    	bl	0x8000a78 <__aeabi_uidivmod> @ imm = #-0x7502
 8007f7a: 9005         	str	r0, [sp, #0x14]
 8007f7c: 4344         	muls	r4, r0, r4
 8007f7e: 1b30         	subs	r0, r6, r4
 8007f80: 9004         	str	r0, [sp, #0x10]
 8007f82: b282         	uxth	r2, r0
 8007f84: 0892         	lsrs	r2, r2, #0x2
 8007f86: 4831         	ldr	r0, [pc, #0xc4]         @ 0x800804c <<usize as core::fmt::Display>::fmt+0xf0>
 8007f88: 4342         	muls	r2, r0, r2
 8007f8a: 0c53         	lsrs	r3, r2, #0x11
 8007f8c: 4628         	mov	r0, r5
 8007f8e: 005d         	lsls	r5, r3, #0x1
 8007f90: 492f         	ldr	r1, [pc, #0xbc]         @ 0x8008050 <<usize as core::fmt::Display>::fmt+0xf4>
 8007f92: 5d4c         	ldrb	r4, [r1, r5]
 8007f94: aa06         	add	r2, sp, #0x18
 8007f96: 1812         	adds	r2, r2, r0
 8007f98: 1f11         	subs	r1, r2, #0x4
 8007f9a: 700c         	strb	r4, [r1]
 8007f9c: 1ed1         	subs	r1, r2, #0x3
 8007f9e: 4c2c         	ldr	r4, [pc, #0xb0]         @ 0x8008050 <<usize as core::fmt::Display>::fmt+0xf4>
 8007fa0: 1964         	adds	r4, r4, r5
 8007fa2: 4605         	mov	r5, r0
 8007fa4: 7864         	ldrb	r4, [r4, #0x1]
 8007fa6: 700c         	strb	r4, [r1]
 8007fa8: 2164         	movs	r1, #0x64
 8007faa: 4359         	muls	r1, r3, r1
 8007fac: 9804         	ldr	r0, [sp, #0x10]
 8007fae: 1a40         	subs	r0, r0, r1
 8007fb0: b280         	uxth	r0, r0
 8007fb2: 0040         	lsls	r0, r0, #0x1
 8007fb4: 4c26         	ldr	r4, [pc, #0x98]         @ 0x8008050 <<usize as core::fmt::Display>::fmt+0xf4>
 8007fb6: 5c21         	ldrb	r1, [r4, r0]
 8007fb8: 1e93         	subs	r3, r2, #0x2
 8007fba: 7019         	strb	r1, [r3]
 8007fbc: 1820         	adds	r0, r4, r0
 8007fbe: 7840         	ldrb	r0, [r0, #0x1]
 8007fc0: 1e51         	subs	r1, r2, #0x1
 8007fc2: 9a05         	ldr	r2, [sp, #0x14]
 8007fc4: 7008         	strb	r0, [r1]
 8007fc6: 1f2d         	subs	r5, r5, #0x4
 8007fc8: 4822         	ldr	r0, [pc, #0x88]         @ 0x8008054 <<usize as core::fmt::Display>::fmt+0xf8>
 8007fca: 4286         	cmp	r6, r0
 8007fcc: 4616         	mov	r6, r2
 8007fce: d8cf         	bhi	0x8007f70 <<usize as core::fmt::Display>::fmt+0x14> @ imm = #-0x62
 8007fd0: 2a09         	cmp	r2, #0x9
 8007fd2: d91c         	bls	0x800800e <<usize as core::fmt::Display>::fmt+0xb2> @ imm = #0x38
 8007fd4: b290         	uxth	r0, r2
 8007fd6: 0880         	lsrs	r0, r0, #0x2
 8007fd8: 491c         	ldr	r1, [pc, #0x70]         @ 0x800804c <<usize as core::fmt::Display>::fmt+0xf0>
 8007fda: 4341         	muls	r1, r0, r1
 8007fdc: 0c49         	lsrs	r1, r1, #0x11
 8007fde: 2064         	movs	r0, #0x64
 8007fe0: 4348         	muls	r0, r1, r0
 8007fe2: 1a10         	subs	r0, r2, r0
 8007fe4: b280         	uxth	r0, r0
 8007fe6: 0042         	lsls	r2, r0, #0x1
 8007fe8: 4b19         	ldr	r3, [pc, #0x64]         @ 0x8008050 <<usize as core::fmt::Display>::fmt+0xf4>
 8007fea: 5c9c         	ldrb	r4, [r3, r2]
 8007fec: 1ea8         	subs	r0, r5, #0x2
 8007fee: 462e         	mov	r6, r5
 8007ff0: ad06         	add	r5, sp, #0x18
 8007ff2: 542c         	strb	r4, [r5, r0]
 8007ff4: 19ac         	adds	r4, r5, r6
 8007ff6: 1e64         	subs	r4, r4, #0x1
 8007ff8: 189a         	adds	r2, r3, r2
 8007ffa: 7852         	ldrb	r2, [r2, #0x1]
 8007ffc: 7022         	strb	r2, [r4]
 8007ffe: 9a02         	ldr	r2, [sp, #0x8]
 8008000: 2a00         	cmp	r2, #0x0
 8008002: d109         	bne	0x8008018 <<usize as core::fmt::Display>::fmt+0xbc> @ imm = #0x12
 8008004: e00a         	b	0x800801c <<usize as core::fmt::Display>::fmt+0xc0> @ imm = #0x14
 8008006: 250a         	movs	r5, #0xa
 8008008: 4632         	mov	r2, r6
 800800a: 2a09         	cmp	r2, #0x9
 800800c: d8e2         	bhi	0x8007fd4 <<usize as core::fmt::Display>::fmt+0x78> @ imm = #-0x3c
 800800e: 4611         	mov	r1, r2
 8008010: 4628         	mov	r0, r5
 8008012: 9a02         	ldr	r2, [sp, #0x8]
 8008014: 2a00         	cmp	r2, #0x0
 8008016: d001         	beq	0x800801c <<usize as core::fmt::Display>::fmt+0xc0> @ imm = #0x2
 8008018: 2900         	cmp	r1, #0x0
 800801a: d006         	beq	0x800802a <<usize as core::fmt::Display>::fmt+0xce> @ imm = #0xc
 800801c: 0049         	lsls	r1, r1, #0x1
 800801e: 4a0c         	ldr	r2, [pc, #0x30]         @ 0x8008050 <<usize as core::fmt::Display>::fmt+0xf4>
 8008020: 1851         	adds	r1, r2, r1
 8008022: 7849         	ldrb	r1, [r1, #0x1]
 8008024: 1e40         	subs	r0, r0, #0x1
 8008026: aa06         	add	r2, sp, #0x18
 8008028: 5411         	strb	r1, [r2, r0]
 800802a: 210a         	movs	r1, #0xa
 800802c: 1a09         	subs	r1, r1, r0
 800802e: 9101         	str	r1, [sp, #0x4]
 8008030: a906         	add	r1, sp, #0x18
 8008032: 1808         	adds	r0, r1, r0
 8008034: 9000         	str	r0, [sp]
 8008036: 2101         	movs	r1, #0x1
 8008038: 2300         	movs	r3, #0x0
 800803a: 9803         	ldr	r0, [sp, #0xc]
 800803c: 460a         	mov	r2, r1
 800803e: f7ff fe07    	bl	0x8007c50 <<core::fmt::Formatter>::pad_integral> @ imm = #-0x3f2
 8008042: b009         	add	sp, #0x24
 8008044: bdf0         	pop	{r4, r5, r6, r7, pc}
 8008046: 46c0         	mov	r8, r8
 8008048: 10 27 00 00  	.word	0x00002710
 800804c: 7b 14 00 00  	.word	0x0000147b
 8008050: 2c 8c 00 08  	.word	0x08008c2c
 8008054: 7f 96 98 00  	.word	0x0098967f

08008058 <core::slice::copy_from_slice_impl::len_mismatch_fail>:
 8008058: b580         	push	{r7, lr}
 800805a: af00         	add	r7, sp, #0x0
 800805c: b086         	sub	sp, #0x18
 800805e: 9100         	str	r1, [sp]
 8008060: 9001         	str	r0, [sp, #0x4]
 8008062: 4805         	ldr	r0, [pc, #0x14]         @ 0x8008078 <core::slice::copy_from_slice_impl::len_mismatch_fail+0x20>
 8008064: 9005         	str	r0, [sp, #0x14]
 8008066: a901         	add	r1, sp, #0x4
 8008068: 9104         	str	r1, [sp, #0x10]
 800806a: 9003         	str	r0, [sp, #0xc]
 800806c: 4668         	mov	r0, sp
 800806e: 9002         	str	r0, [sp, #0x8]
 8008070: 4802         	ldr	r0, [pc, #0x8]          @ 0x800807c <core::slice::copy_from_slice_impl::len_mismatch_fail+0x24>
 8008072: a902         	add	r1, sp, #0x8
 8008074: f7ff fbac    	bl	0x80077d0 <core::panicking::panic_fmt> @ imm = #-0x8a8
 8008078: 5d 7f 00 08  	.word	0x08007f5d
 800807c: cc 80 00 08  	.word	0x080080cc
 8008080: 63 31 31 5f  	.word	0x5f313163
 8008084: 66 66 69 2f  	.word	0x2f696666
 8008088: 73 72 63 2f  	.word	0x2f637273
 800808c: 6c 69 62 2e  	.word	0x2e62696c
 8008090: 72 73 00 72  	.word	0x72007372
 8008094: 75 73 74 5f  	.word	0x5f747375
 8008098: 63 6f 72 65  	.word	0x65726f63
 800809c: 2f 73 72 63  	.word	0x6372732f
 80080a0: 2f 68 61 6e  	.word	0x6e61682f
 80080a4: 64 73 68 61  	.word	0x61687364
 80080a8: 6b 65 2e 72  	.word	0x722e656b
 80080ac: 73 00 72 75  	.word	0x75720073
 80080b0: 73 74 5f 63  	.word	0x635f7473
 80080b4: 6f 72 65 2f  	.word	0x2f65726f
 80080b8: 73 72 63 2f  	.word	0x2f637273
 80080bc: 6d 6c 6b 65  	.word	0x656b6c6d
 80080c0: 6d 5f 6b 65  	.word	0x656b5f6d
 80080c4: 63 63 61 6b  	.word	0x6b616363
 80080c8: 2e 72 73 00  	.word	0x0073722e
 80080cc: 26 63 6f 70  	.word	0x706f6326
 80080d0: 79 5f 66 72  	.word	0x72665f79
 80080d4: 6f 6d 5f 73  	.word	0x735f6d6f
 80080d8: 6c 69 63 65  	.word	0x6563696c
 80080dc: 3a 20 73 6f  	.word	0x6f73203a
 80080e0: 75 72 63 65  	.word	0x65637275
 80080e4: 20 73 6c 69  	.word	0x696c7320
 80080e8: 63 65 20 6c  	.word	0x6c206563
 80080ec: 65 6e 67 74  	.word	0x74676e65
 80080f0: 68 20 28 c0  	.word	0xc0282068
 80080f4: 2b 29 20 64  	.word	0x6420292b
 80080f8: 6f 65 73 20  	.word	0x2073656f
 80080fc: 6e 6f 74 20  	.word	0x20746f6e
 8008100: 6d 61 74 63  	.word	0x6374616d
 8008104: 68 20 64 65  	.word	0x65642068
 8008108: 73 74 69 6e  	.word	0x6e697473
 800810c: 61 74 69 6f  	.word	0x6f697461
 8008110: 6e 20 73 6c  	.word	0x6c73206e
 8008114: 69 63 65 20  	.word	0x20656369
 8008118: 6c 65 6e 67  	.word	0x676e656c
 800811c: 74 68 20 28  	.word	0x28206874
 8008120: c0 01 29 00  	.word	0x002901c0
 8008124: 72 75 73 74  	.word	0x74737572
 8008128: 5f 63 6f 72  	.word	0x726f635f
 800812c: 65 2f 73 72  	.word	0x72732f65
 8008130: 63 2f 70 72  	.word	0x72702f63
 8008134: 69 6d 69 74  	.word	0x74696d69
 8008138: 69 76 65 73  	.word	0x73657669
 800813c: 5f 61 65 61  	.word	0x6165615f
 8008140: 64 2e 72 73  	.word	0x73722e64
 8008144: 00 72 75 73  	.word	0x73757200
 8008148: 74 5f 63 6f  	.word	0x6f635f74
 800814c: 72 65 2f 73  	.word	0x732f6572
 8008150: 72 63 2f 77  	.word	0x772f6372
 8008154: 69 72 65 2e  	.word	0x2e657269
 8008158: 72 73 00 72  	.word	0x72007372
 800815c: 75 73 74 5f  	.word	0x5f747375
 8008160: 63 6f 72 65  	.word	0x65726f63
 8008164: 2f 73 72 63  	.word	0x6372732f
 8008168: 2f 70 72 69  	.word	0x6972702f
 800816c: 6d 69 74 69  	.word	0x6974696d
 8008170: 76 65 73 5f  	.word	0x5f736576
 8008174: 78 32 35 35  	.word	0x35353278
 8008178: 31 39 2e 72  	.word	0x722e3931
 800817c: 73 00 16 73  	.word	0x73160073
 8008180: 6c 69 63 65  	.word	0x6563696c
 8008184: 20 69 6e 64  	.word	0x646e6920
 8008188: 65 78 20 73  	.word	0x73207865
 800818c: 74 61 72 74  	.word	0x74726174
 8008190: 73 20 61 74  	.word	0x74612073
 8008194: 20 c0 0d 20  	.word	0x200dc020
 8008198: 62 75 74 20  	.word	0x20747562
 800819c: 65 6e 64 73  	.word	0x73646e65
 80081a0: 20 61 74 20  	.word	0x20746120
 80081a4: c0 00 20 69  	.word	0x692000c0
 80081a8: 6e 64 65 78  	.word	0x7865646e
 80081ac: 20 6f 75 74  	.word	0x74756f20
 80081b0: 20 6f 66 20  	.word	0x20666f20
 80081b4: 62 6f 75 6e  	.word	0x6e756f62
 80081b8: 64 73 3a 20  	.word	0x203a7364
 80081bc: 74 68 65 20  	.word	0x20656874
 80081c0: 6c 65 6e 20  	.word	0x206e656c
 80081c4: 69 73 20 c0  	.word	0xc0207369
 80081c8: 12 20 62 75  	.word	0x75622012
 80081cc: 74 20 74 68  	.word	0x68742074
 80081d0: 65 20 69 6e  	.word	0x6e692065
 80081d4: 64 65 78 20  	.word	0x20786564
 80081d8: 69 73 20 c0  	.word	0xc0207369
 80081dc: 00 72 75 73  	.word	0x73757200
 80081e0: 74 5f 63 6f  	.word	0x6f635f74
 80081e4: 72 65 2f 73  	.word	0x732f6572
 80081e8: 72 63 2f 6d  	.word	0x6d2f6372
 80081ec: 6c 6b 65 6d  	.word	0x6d656b6c
 80081f0: 2e 72 73 00  	.word	0x0073722e
 80081f4: 10 72 61 6e  	.word	0x6e617210
 80081f8: 67 65 20 65  	.word	0x65206567
 80081fc: 6e 64 20 69  	.word	0x6920646e
 8008200: 6e 64 65 78  	.word	0x7865646e
 8008204: 20 c0 22 20  	.word	0x2022c020
 8008208: 6f 75 74 20  	.word	0x2074756f
 800820c: 6f 66 20 72  	.word	0x7220666f
 8008210: 61 6e 67 65  	.word	0x65676e61
 8008214: 20 66 6f 72  	.word	0x726f6620
 8008218: 20 73 6c 69  	.word	0x696c7320
 800821c: 63 65 20 6f  	.word	0x6f206563
 8008220: 66 20 6c 65  	.word	0x656c2066
 8008224: 6e 67 74 68  	.word	0x6874676e
 8008228: 20 c0 00 12  	.word	0x1200c020
 800822c: 72 61 6e 67  	.word	0x676e6172
 8008230: 65 20 73 74  	.word	0x74732065
 8008234: 61 72 74 20  	.word	0x20747261
 8008238: 69 6e 64 65  	.word	0x65646e69
 800823c: 78 20 c0 22  	.word	0x22c02078
 8008240: 20 6f 75 74  	.word	0x74756f20
 8008244: 20 6f 66 20  	.word	0x20666f20
 8008248: 72 61 6e 67  	.word	0x676e6172
 800824c: 65 20 66 6f  	.word	0x6f662065
 8008250: 72 20 73 6c  	.word	0x6c732072
 8008254: 69 63 65 20  	.word	0x20656369
 8008258: 6f 66 20 6c  	.word	0x6c20666f
 800825c: 65 6e 67 74  	.word	0x74676e65
 8008260: 68 20 c0 00  	.word	0x00c02068
 8008264: 72 75 73 74  	.word	0x74737572
 8008268: 5f 63 6f 72  	.word	0x726f635f
 800826c: 65 2f 73 72  	.word	0x72732f65
 8008270: 63 2f 70 72  	.word	0x72702f63
 8008274: 69 6d 69 74  	.word	0x74696d69
 8008278: 69 76 65 73  	.word	0x73657669
 800827c: 5f 73 68 61  	.word	0x6168735f
 8008280: 2e 72 73 00  	.word	0x0073722e
 8008284: 2f 55 73 65  	.word	0x6573552f
 8008288: 72 73 2f 6d  	.word	0x6d2f7372
 800828c: 61 63 2f 44  	.word	0x442f6361
 8008290: 65 73 6b 74  	.word	0x746b7365
 8008294: 6f 70 2f 77  	.word	0x772f706f
 8008298: 69 6e 2f 74  	.word	0x742f6e69
 800829c: 6f 75 72 6e  	.word	0x6e72756f
 80082a0: 61 6d 65 6e  	.word	0x6e656d61
 80082a4: 74 2f 70 33  	.word	0x33702f74
 80082a8: 5f 63 61 6e  	.word	0x6e61635f
 80082ac: 64 5f 44 5f  	.word	0x5f445f64
 80082b0: 66 6f 72 6d  	.word	0x6d726f66
 80082b4: 61 6c 5f 67  	.word	0x675f6c61
 80082b8: 75 61 72 64  	.word	0x64726175
 80082bc: 2f 74 61 72  	.word	0x7261742f
 80082c0: 67 65 74 2f  	.word	0x2f746567
 80082c4: 63 6f 72 74  	.word	0x74726f63
 80082c8: 65 78 2d 6d  	.word	0x6d2d7865
 80082cc: 30 2f 73 79  	.word	0x79732f30
 80082d0: 73 72 6f 6f  	.word	0x6f6f7273
 80082d4: 74 2f 6c 69  	.word	0x696c2f74
 80082d8: 62 72 61 72  	.word	0x72617262
 80082dc: 79 2f 63 6f  	.word	0x6f632f79
 80082e0: 72 65 2f 73  	.word	0x732f6572
 80082e4: 72 63 2f 73  	.word	0x732f6372
 80082e8: 6c 69 63 65  	.word	0x6563696c
 80082ec: 2f 69 6e 64  	.word	0x646e692f
 80082f0: 65 78 2e 72  	.word	0x722e7865
 80082f4: 73 00 d4 d4  	.word	0xd4d40073
 80082f8: 80 80 00 08  	.word	0x08008080
 80082fc: 12 00 00 00  	.word	0x00000012
 8008300: 28 00 00 00  	.word	0x00000028
 8008304: 18 00 00 00  	.word	0x00000018
 8008308: 80 80 00 08  	.word	0x08008080
 800830c: 12 00 00 00  	.word	0x00000012
 8008310: ce 00 00 00  	.word	0x000000ce
 8008314: 10 00 00 00  	.word	0x00000010
 8008318: 80 80 00 08  	.word	0x08008080
 800831c: 12 00 00 00  	.word	0x00000012
 8008320: ce 00 00 00  	.word	0x000000ce
 8008324: 1c 00 00 00  	.word	0x0000001c
 8008328: 84 82 00 08  	.word	0x08008284
 800832c: 71 00 00 00  	.word	0x00000071
 8008330: f1 03 00 00  	.word	0x000003f1
 8008334: 33 00 00 00  	.word	0x00000033
 8008338: 84 82 00 08  	.word	0x08008284
 800833c: 71 00 00 00  	.word	0x00000071
 8008340: fc 03 00 00  	.word	0x000003fc
 8008344: 37 00 00 00  	.word	0x00000037
 8008348: da ff ff ff  	.word	0xffffffda
 800834c: ff ff 0f 00  	.word	0x000fffff
 8008350: fe ff ff ff  	.word	0xfffffffe
 8008354: ff ff 0f 00  	.word	0x000fffff
 8008358: fe ff ff ff  	.word	0xfffffffe
 800835c: ff ff 0f 00  	.word	0x000fffff
 8008360: fe ff ff ff  	.word	0xfffffffe
 8008364: ff ff 0f 00  	.word	0x000fffff
 8008368: fe ff ff ff  	.word	0xfffffffe
 800836c: ff ff 0f 00  	.word	0x000fffff
 8008370: dd 81 00 08  	.word	0x080081dd
 8008374: 16 00 00 00  	.word	0x00000016
 8008378: 6c 01 00 00  	.word	0x0000016c
 800837c: 29 00 00 00  	.word	0x00000029
 8008380: dd 81 00 08  	.word	0x080081dd
 8008384: 16 00 00 00  	.word	0x00000016
 8008388: 6d 01 00 00  	.word	0x0000016d
 800838c: 3a 00 00 00  	.word	0x0000003a
 8008390: 93 80 00 08  	.word	0x08008093
 8008394: 1a 00 00 00  	.word	0x0000001a
 8008398: e2 00 00 00  	.word	0x000000e2
 800839c: 21 00 00 00  	.word	0x00000021
 80083a0: 93 80 00 08  	.word	0x08008093
 80083a4: 1a 00 00 00  	.word	0x0000001a
 80083a8: d0 00 00 00  	.word	0x000000d0
 80083ac: 0e 00 00 00  	.word	0x0000000e
 80083b0: 24 81 00 08  	.word	0x08008124
 80083b4: 20 00 00 00  	.word	0x00000020
 80083b8: 52 00 00 00  	.word	0x00000052
 80083bc: 0d 00 00 00  	.word	0x0000000d
 80083c0: 24 81 00 08  	.word	0x08008124
 80083c4: 20 00 00 00  	.word	0x00000020
 80083c8: 4f 00 00 00  	.word	0x0000004f
 80083cc: 0d 00 00 00  	.word	0x0000000d
 80083d0: 5b 81 00 08  	.word	0x0800815b
 80083d4: 22 00 00 00  	.word	0x00000022
 80083d8: 2a 00 00 00  	.word	0x0000002a
 80083dc: 11 00 00 00  	.word	0x00000011
 80083e0: ae 80 00 08  	.word	0x080080ae
 80083e4: 1d 00 00 00  	.word	0x0000001d
 80083e8: 6d 00 00 00  	.word	0x0000006d
 80083ec: 0a 00 00 00  	.word	0x0000000a
 80083f0: ae 80 00 08  	.word	0x080080ae
 80083f4: 1d 00 00 00  	.word	0x0000001d
 80083f8: 61 00 00 00  	.word	0x00000061
 80083fc: 09 00 00 00  	.word	0x00000009
 8008400: ae 80 00 08  	.word	0x080080ae
 8008404: 1d 00 00 00  	.word	0x0000001d
 8008408: 62 00 00 00  	.word	0x00000062
 800840c: 09 00 00 00  	.word	0x00000009
 8008410: ae 80 00 08  	.word	0x080080ae
 8008414: 1d 00 00 00  	.word	0x0000001d
 8008418: 59 00 00 00  	.word	0x00000059
 800841c: 11 00 00 00  	.word	0x00000011
 8008420: 50 51 53 31  	.word	0x31535150
 8008424: 2f 72 65 70  	.word	0x7065722f
 8008428: 61 69 72 d4  	.word	0xd4726961
 800842c: 45 81 00 08  	.word	0x08008145
 8008430: 15 00 00 00  	.word	0x00000015
 8008434: 2a 01 00 00  	.word	0x0000012a
 8008438: 1a 00 00 00  	.word	0x0000001a
 800843c: 50 51 53 31  	.word	0x31535150
 8008440: 2f 6f 70 65  	.word	0x65706f2f
 8008444: 6e 50 51 53  	.word	0x5351506e
 8008448: 31 2f 66 72  	.word	0x72662f31
 800844c: 61 67 6d 65  	.word	0x656d6761
 8008450: 6e 74 73 d4  	.word	0xd473746e
 8008454: 45 81 00 08  	.word	0x08008145
 8008458: 15 00 00 00  	.word	0x00000015
 800845c: 11 01 00 00  	.word	0x00000111
 8008460: 0c 00 00 00  	.word	0x0000000c
 8008464: 45 81 00 08  	.word	0x08008145
 8008468: 15 00 00 00  	.word	0x00000015
 800846c: 12 01 00 00  	.word	0x00000112
 8008470: 09 00 00 00  	.word	0x00000009
 8008474: 45 81 00 08  	.word	0x08008145
 8008478: 15 00 00 00  	.word	0x00000015
 800847c: 13 01 00 00  	.word	0x00000113
 8008480: 1f 00 00 00  	.word	0x0000001f
 8008484: 45 81 00 08  	.word	0x08008145
 8008488: 15 00 00 00  	.word	0x00000015
 800848c: 1e 01 00 00  	.word	0x0000011e
 8008490: 0c 00 00 00  	.word	0x0000000c
 8008494: 45 81 00 08  	.word	0x08008145
 8008498: 15 00 00 00  	.word	0x00000015
 800849c: 18 01 00 00  	.word	0x00000118
 80084a0: 3b 00 00 00  	.word	0x0000003b
 80084a4: 45 81 00 08  	.word	0x08008145
 80084a8: 15 00 00 00  	.word	0x00000015
 80084ac: dd 00 00 00  	.word	0x000000dd
 80084b0: 0c 00 00 00  	.word	0x0000000c
 80084b4: 45 81 00 08  	.word	0x08008145
 80084b8: 15 00 00 00  	.word	0x00000015
 80084bc: e5 00 00 00  	.word	0x000000e5
 80084c0: 11 00 00 00  	.word	0x00000011
 80084c4: 50 51 53 31  	.word	0x31535150
 80084c8: 2f 61 64 6d  	.word	0x6d64612f
 80084cc: 69 74 02 d4  	.word	0xd4027469
 80084d0: 93 80 00 08  	.word	0x08008093
 80084d4: 1a 00 00 00  	.word	0x0000001a
 80084d8: 56 02 00 00  	.word	0x00000256
 80084dc: 0e 00 00 00  	.word	0x0000000e
 80084e0: 65 78 70 61  	.word	0x61707865
 80084e4: 6e 64 20 33  	.word	0x3320646e
 80084e8: 32 2d 62 79  	.word	0x79622d32
 80084ec: 74 65 20 6b  	.word	0x6b206574
 80084f0: 50 51 53 31  	.word	0x31535150
 80084f4: 2f 68 79 62  	.word	0x6279682f
 80084f8: 72 69 64 2d  	.word	0x2d646972
 80084fc: 73 61 6c 74  	.word	0x746c6173
 8008500: 45 81 00 08  	.word	0x08008145
 8008504: 15 00 00 00  	.word	0x00000015
 8008508: 69 01 00 00  	.word	0x00000169
 800850c: 0c 00 00 00  	.word	0x0000000c
 8008510: 45 81 00 08  	.word	0x08008145
 8008514: 15 00 00 00  	.word	0x00000015
 8008518: 6f 01 00 00  	.word	0x0000016f
 800851c: 10 00 00 00  	.word	0x00000010
 8008520: 45 81 00 08  	.word	0x08008145
 8008524: 15 00 00 00  	.word	0x00000015
 8008528: 70 01 00 00  	.word	0x00000170
 800852c: 17 00 00 00  	.word	0x00000017
 8008530: 45 81 00 08  	.word	0x08008145
 8008534: 15 00 00 00  	.word	0x00000015
 8008538: 73 01 00 00  	.word	0x00000173
 800853c: 15 00 00 00  	.word	0x00000015
 8008540: 45 81 00 08  	.word	0x08008145
 8008544: 15 00 00 00  	.word	0x00000015
 8008548: 73 01 00 00  	.word	0x00000173
 800854c: 36 00 00 00  	.word	0x00000036
 8008550: 45 81 00 08  	.word	0x08008145
 8008554: 15 00 00 00  	.word	0x00000015
 8008558: 74 01 00 00  	.word	0x00000174
 800855c: 1d 00 00 00  	.word	0x0000001d
 8008560: 45 81 00 08  	.word	0x08008145
 8008564: 15 00 00 00  	.word	0x00000015
 8008568: 81 01 00 00  	.word	0x00000181
 800856c: 1c 00 00 00  	.word	0x0000001c
 8008570: 45 81 00 08  	.word	0x08008145
 8008574: 15 00 00 00  	.word	0x00000015
 8008578: 8e 01 00 00  	.word	0x0000018e
 800857c: 1d 00 00 00  	.word	0x0000001d
 8008580: 45 81 00 08  	.word	0x08008145
 8008584: 15 00 00 00  	.word	0x00000015
 8008588: 92 01 00 00  	.word	0x00000192
 800858c: 27 00 00 00  	.word	0x00000027
 8008590: 45 81 00 08  	.word	0x08008145
 8008594: 15 00 00 00  	.word	0x00000015
 8008598: 94 01 00 00  	.word	0x00000194
 800859c: 20 00 00 00  	.word	0x00000020
 80085a0: 45 81 00 08  	.word	0x08008145
 80085a4: 15 00 00 00  	.word	0x00000015
 80085a8: 7a 01 00 00  	.word	0x0000017a
 80085ac: 22 00 00 00  	.word	0x00000022
 80085b0: 45 81 00 08  	.word	0x08008145
 80085b4: 15 00 00 00  	.word	0x00000015
 80085b8: 7c 01 00 00  	.word	0x0000017c
 80085bc: 1a 00 00 00  	.word	0x0000001a
 80085c0: 45 81 00 08  	.word	0x08008145
 80085c4: 15 00 00 00  	.word	0x00000015
 80085c8: 7c 01 00 00  	.word	0x0000017c
 80085cc: 41 00 00 00  	.word	0x00000041
 80085d0: 50 51 53 31  	.word	0x31535150
 80085d4: 2f 73 32 63  	.word	0x6332732f
 80085d8: 50 51 53 31  	.word	0x31535150
 80085dc: 2f 63 32 73  	.word	0x7332632f
 80085e0: d8 85 00 08  	.word	0x080085d8
 80085e4: 08 00 00 00  	.word	0x00000008
 80085e8: d0 85 00 08  	.word	0x080085d0
 80085ec: 08 00 00 00  	.word	0x00000008
 80085f0: 64 82 00 08  	.word	0x08008264
 80085f4: 1f 00 00 00  	.word	0x0000001f
 80085f8: 56 00 00 00  	.word	0x00000056
 80085fc: 17 00 00 00  	.word	0x00000017
 8008600: 98 2f 8a 42  	.word	0x428a2f98
 8008604: 91 44 37 71  	.word	0x71374491
 8008608: cf fb c0 b5  	.word	0xb5c0fbcf
 800860c: a5 db b5 e9  	.word	0xe9b5dba5
 8008610: 5b c2 56 39  	.word	0x3956c25b
 8008614: f1 11 f1 59  	.word	0x59f111f1
 8008618: a4 82 3f 92  	.word	0x923f82a4
 800861c: d5 5e 1c ab  	.word	0xab1c5ed5
 8008620: 98 aa 07 d8  	.word	0xd807aa98
 8008624: 01 5b 83 12  	.word	0x12835b01
 8008628: be 85 31 24  	.word	0x243185be
 800862c: c3 7d 0c 55  	.word	0x550c7dc3
 8008630: 74 5d be 72  	.word	0x72be5d74
 8008634: fe b1 de 80  	.word	0x80deb1fe
 8008638: a7 06 dc 9b  	.word	0x9bdc06a7
 800863c: 74 f1 9b c1  	.word	0xc19bf174
 8008640: c1 69 9b e4  	.word	0xe49b69c1
 8008644: 86 47 be ef  	.word	0xefbe4786
 8008648: c6 9d c1 0f  	.word	0x0fc19dc6
 800864c: cc a1 0c 24  	.word	0x240ca1cc
 8008650: 6f 2c e9 2d  	.word	0x2de92c6f
 8008654: aa 84 74 4a  	.word	0x4a7484aa
 8008658: dc a9 b0 5c  	.word	0x5cb0a9dc
 800865c: da 88 f9 76  	.word	0x76f988da
 8008660: 52 51 3e 98  	.word	0x983e5152
 8008664: 6d c6 31 a8  	.word	0xa831c66d
 8008668: c8 27 03 b0  	.word	0xb00327c8
 800866c: c7 7f 59 bf  	.word	0xbf597fc7
 8008670: f3 0b e0 c6  	.word	0xc6e00bf3
 8008674: 47 91 a7 d5  	.word	0xd5a79147
 8008678: 51 63 ca 06  	.word	0x06ca6351
 800867c: 67 29 29 14  	.word	0x14292967
 8008680: 85 0a b7 27  	.word	0x27b70a85
 8008684: 38 21 1b 2e  	.word	0x2e1b2138
 8008688: fc 6d 2c 4d  	.word	0x4d2c6dfc
 800868c: 13 0d 38 53  	.word	0x53380d13
 8008690: 54 73 0a 65  	.word	0x650a7354
 8008694: bb 0a 6a 76  	.word	0x766a0abb
 8008698: 2e c9 c2 81  	.word	0x81c2c92e
 800869c: 85 2c 72 92  	.word	0x92722c85
 80086a0: a1 e8 bf a2  	.word	0xa2bfe8a1
 80086a4: 4b 66 1a a8  	.word	0xa81a664b
 80086a8: 70 8b 4b c2  	.word	0xc24b8b70
 80086ac: a3 51 6c c7  	.word	0xc76c51a3
 80086b0: 19 e8 92 d1  	.word	0xd192e819
 80086b4: 24 06 99 d6  	.word	0xd6990624
 80086b8: 85 35 0e f4  	.word	0xf40e3585
 80086bc: 70 a0 6a 10  	.word	0x106aa070
 80086c0: 16 c1 a4 19  	.word	0x19a4c116
 80086c4: 08 6c 37 1e  	.word	0x1e376c08
 80086c8: 4c 77 48 27  	.word	0x2748774c
 80086cc: b5 bc b0 34  	.word	0x34b0bcb5
 80086d0: b3 0c 1c 39  	.word	0x391c0cb3
 80086d4: 4a aa d8 4e  	.word	0x4ed8aa4a
 80086d8: 4f ca 9c 5b  	.word	0x5b9cca4f
 80086dc: f3 6f 2e 68  	.word	0x682e6ff3
 80086e0: ee 82 8f 74  	.word	0x748f82ee
 80086e4: 6f 63 a5 78  	.word	0x78a5636f
 80086e8: 14 78 c8 84  	.word	0x84c87814
 80086ec: 08 02 c7 8c  	.word	0x8cc70208
 80086f0: fa ff be 90  	.word	0x90befffa
 80086f4: eb 6c 50 a4  	.word	0xa4506ceb
 80086f8: f7 a3 f9 be  	.word	0xbef9a3f7
 80086fc: f2 78 71 c6  	.word	0xc67178f2
 8008700: 64 82 00 08  	.word	0x08008264
 8008704: 1f 00 00 00  	.word	0x0000001f
 8008708: 68 00 00 00  	.word	0x00000068
 800870c: 09 00 00 00  	.word	0x00000009
 8008710: 64 82 00 08  	.word	0x08008264
 8008714: 1f 00 00 00  	.word	0x0000001f
 8008718: 69 00 00 00  	.word	0x00000069
 800871c: 13 00 00 00  	.word	0x00000013
 8008720: 50 51 53 31  	.word	0x31535150
 8008724: 2f 73 6f 75  	.word	0x756f732f
 8008728: 72 63 65 2d  	.word	0x2d656372
 800872c: 63 6f 6f 6b  	.word	0x6b6f6f63
 8008730: 69 65 50 51  	.word	0x51506569
 8008734: 53 31 2f 77  	.word	0x772f3153
 8008738: 6f 72 6b d4  	.word	0xd46b726f
 800873c: dd 81 00 08  	.word	0x080081dd
 8008740: 16 00 00 00  	.word	0x00000016
 8008744: 8c 00 00 00  	.word	0x0000008c
 8008748: 0d 00 00 00  	.word	0x0000000d
 800874c: 11 00 f0 0c  	.word	0x0cf00011
 8008750: c9 0a 38 02  	.word	0x02380ac9
 8008754: 47 02 ba 0a  	.word	0x0aba0247
 8008758: 59 0a a8 02  	.word	0x02a80a59
 800875c: 65 06 9c 06  	.word	0x069c0665
 8008760: d3 02 2e 0a  	.word	0x0a2e02d3
 8008764: f0 08 11 04  	.word	0x041108f0
 8008768: 4c 04 b5 08  	.word	0x08b5044c
 800876c: 81 05 80 07  	.word	0x07800581
 8008770: 66 0a 9b 02  	.word	0x029b0a66
 8008774: d1 0c 30 00  	.word	0x00300cd1
 8008778: e9 00 18 0c  	.word	0x0c1800e9
 800877c: f4 02 0d 0a  	.word	0x0a0d02f4
 8008780: 6c 08 95 04  	.word	0x0495086c
 8008784: c7 0b 3a 01  	.word	0x013a0bc7
 8008788: ea 0b 17 01  	.word	0x01170bea
 800878c: a7 06 5a 06  	.word	0x065a06a7
 8008790: 73 06 8e 06  	.word	0x068e0673
 8008794: e5 0a 1c 02  	.word	0x021c0ae5
 8008798: fd 06 04 06  	.word	0x060406fd
 800879c: 37 07 ca 05  	.word	0x05ca0737
 80087a0: b8 03 49 09  	.word	0x094903b8
 80087a4: b5 05 4c 07  	.word	0x074c05b5
 80087a8: 7f 0a 82 02  	.word	0x02820a7f
 80087ac: ab 03 56 09  	.word	0x095603ab
 80087b0: 04 09 fd 03  	.word	0x03fd0904
 80087b4: 85 09 7c 03  	.word	0x037c0985
 80087b8: 54 09 ad 03  	.word	0x03ad0954
 80087bc: dd 02 24 0a  	.word	0x0a2402dd
 80087c0: 21 09 e0 03  	.word	0x03e00921
 80087c4: 0c 01 f5 0b  	.word	0x0bf5010c
 80087c8: 81 02 80 0a  	.word	0x0a800281
 80087cc: 30 06 d1 06  	.word	0x06d10630
 80087d0: fa 08 07 04  	.word	0x040708fa
 80087d4: f5 07 0c 05  	.word	0x050c07f5
 80087d8: 94 0c 6d 00  	.word	0x006d0c94
 80087dc: 77 01 8a 0b  	.word	0x0b8a0177
 80087e0: f5 09 0c 03  	.word	0x030c09f5
 80087e4: 2a 08 d7 04  	.word	0x04d7082a
 80087e8: 6d 06 94 06  	.word	0x0694066d
 80087ec: 27 04 da 08  	.word	0x08da0427
 80087f0: 3f 01 c2 0b  	.word	0x0bc2013f
 80087f4: d5 0a 2c 02  	.word	0x022c0ad5
 80087f8: f5 02 0c 0a  	.word	0x0a0c02f5
 80087fc: 33 08 ce 04  	.word	0x04ce0833
 8008800: 31 02 d0 0a  	.word	0x0ad00231
 8008804: a2 09 5f 03  	.word	0x035f09a2
 8008808: 22 0a df 02  	.word	0x02df0a22
 800880c: f4 0a 0d 02  	.word	0x020d0af4
 8008810: 44 04 bd 08  	.word	0x08bd0444
 8008814: 93 01 6e 0b  	.word	0x0b6e0193
 8008818: 02 04 ff 08  	.word	0x08ff0402
 800881c: 77 04 8a 08  	.word	0x088a0477
 8008820: 66 08 9b 04  	.word	0x049b0866
 8008824: d7 0a 2a 02  	.word	0x022a0ad7
 8008828: 76 03 8b 09  	.word	0x098b0376
 800882c: ba 06 47 06  	.word	0x064706ba
 8008830: bc 04 45 08  	.word	0x084504bc
 8008834: 52 07 af 05  	.word	0x05af0752
 8008838: 05 04 fc 08  	.word	0x08fc0405
 800883c: 3e 08 c3 04  	.word	0x04c3083e
 8008840: 77 0b 8a 01  	.word	0x018a0b77
 8008844: 75 03 8c 09  	.word	0x098c0375
 8008848: 6a 08 97 04  	.word	0x0497086a
 800884c: dd 81 00 08  	.word	0x080081dd
 8008850: 16 00 00 00  	.word	0x00000016
 8008854: 8e 00 00 00  	.word	0x0000008e
 8008858: 2e 00 00 00  	.word	0x0000002e
 800885c: 01 00 c1 06  	.word	0x06c10001
 8008860: 14 0a d9 0c  	.word	0x0cd90a14
 8008864: 52 0a 76 02  	.word	0x02760a52
 8008868: 69 07 50 03  	.word	0x03500769
 800886c: 26 04 7f 07  	.word	0x077f0426
 8008870: c1 00 1d 03  	.word	0x031d00c1
 8008874: e2 0a bc 0c  	.word	0x0cbc0ae2
 8008878: 39 02 d2 06  	.word	0x06d20239
 800887c: 28 01 8f 09  	.word	0x098f0128
 8008880: 3b 05 c4 05  	.word	0x05c4053b
 8008884: e6 0b 38 00  	.word	0x00380be6
 8008888: c0 08 35 05  	.word	0x053508c0
 800888c: 92 05 2e 08  	.word	0x082e0592
 8008890: 17 02 42 0b  	.word	0x0b420217
 8008894: 59 09 3f 0b  	.word	0x0b3f0959
 8008898: b6 07 35 03  	.word	0x033507b6
 800889c: 21 01 4b 01  	.word	0x014b0121
 80088a0: b5 0c dc 06  	.word	0x06dc0cb5
 80088a4: ad 04 00 09  	.word	0x090004ad
 80088a8: e5 08 07 08  	.word	0x080708e5
 80088ac: 8a 02 b9 07  	.word	0x07b9028a
 80088b0: d1 09 78 02  	.word	0x027809d1
 80088b4: 31 0b 21 00  	.word	0x00210b31
 80088b8: 28 05 7b 07  	.word	0x077b0528
 80088bc: 0f 09 9b 05  	.word	0x059b090f
 80088c0: 27 03 c4 01  	.word	0x01c40327
 80088c4: 9e 05 34 0b  	.word	0x0b34059e
 80088c8: fe 05 62 09  	.word	0x096205fe
 80088cc: 57 0a 39 0a  	.word	0x0a390a57
 80088d0: c9 05 88 02  	.word	0x028805c9
 80088d4: aa 09 26 0c  	.word	0x0c2609aa
 80088d8: cb 04 8e 03  	.word	0x038e04cb
 80088dc: 11 00 c9 0a  	.word	0x0ac90011
 80088e0: 47 02 59 0a  	.word	0x0a590247
 80088e4: 65 06 d3 02  	.word	0x02d30665
 80088e8: f0 08 4c 04  	.word	0x044c08f0
 80088ec: 81 05 66 0a  	.word	0x0a660581
 80088f0: d1 0c e9 00  	.word	0x00e90cd1
 80088f4: f4 02 6c 08  	.word	0x086c02f4
 80088f8: c7 0b ea 0b  	.word	0x0bea0bc7
 80088fc: a7 06 73 06  	.word	0x067306a7
 8008900: e5 0a fd 06  	.word	0x06fd0ae5
 8008904: 37 07 b8 03  	.word	0x03b80737
 8008908: b5 05 7f 0a  	.word	0x0a7f05b5
 800890c: ab 03 04 09  	.word	0x090403ab
 8008910: 85 09 54 09  	.word	0x09540985
 8008914: dd 02 21 09  	.word	0x092102dd
 8008918: 0c 01 81 02  	.word	0x0281010c
 800891c: 30 06 fa 08  	.word	0x08fa0630
 8008920: f5 07 94 0c  	.word	0x0c9407f5
 8008924: 77 01 f5 09  	.word	0x09f50177
 8008928: 2a 08 6d 06  	.word	0x066d082a
 800892c: 27 04 3f 01  	.word	0x013f0427
 8008930: d5 0a f5 02  	.word	0x02f50ad5
 8008934: 33 08 31 02  	.word	0x02310833
 8008938: a2 09 22 0a  	.word	0x0a2209a2
 800893c: f4 0a 44 04  	.word	0x04440af4
 8008940: 93 01 02 04  	.word	0x04020193
 8008944: 77 04 66 08  	.word	0x08660477
 8008948: d7 0a 76 03  	.word	0x03760ad7
 800894c: ba 06 bc 04  	.word	0x04bc06ba
 8008950: 52 07 05 04  	.word	0x04050752
 8008954: 3e 08 77 0b  	.word	0x0b77083e
 8008958: 75 03 6a 08  	.word	0x086a0375
 800895c: dd 81 00 08  	.word	0x080081dd
 8008960: 16 00 00 00  	.word	0x00000016
 8008964: 79 00 00 00  	.word	0x00000079
 8008968: 18 00 00 00  	.word	0x00000018
 800896c: dd 81 00 08  	.word	0x080081dd
 8008970: 16 00 00 00  	.word	0x00000016
 8008974: a5 01 00 00  	.word	0x000001a5
 8008978: 24 00 00 00  	.word	0x00000024
 800897c: dd 81 00 08  	.word	0x080081dd
 8008980: 16 00 00 00  	.word	0x00000016
 8008984: 67 00 00 00  	.word	0x00000067
 8008988: 18 00 00 00  	.word	0x00000018
 800898c: dd 81 00 08  	.word	0x080081dd
 8008990: 16 00 00 00  	.word	0x00000016
 8008994: b6 01 00 00  	.word	0x000001b6
 8008998: 2a 00 00 00  	.word	0x0000002a
 800899c: dd 81 00 08  	.word	0x080081dd
 80089a0: 16 00 00 00  	.word	0x00000016
 80089a4: 7b 01 00 00  	.word	0x0000017b
 80089a8: 12 00 00 00  	.word	0x00000012
 80089ac: dd 81 00 08  	.word	0x080081dd
 80089b0: 16 00 00 00  	.word	0x00000016
 80089b4: 8f 01 00 00  	.word	0x0000018f
 80089b8: 25 00 00 00  	.word	0x00000025
 80089bc: 50 51 53 31  	.word	0x31535150
 80089c0: 2f 6e 65 78  	.word	0x78656e2f
 80089c4: 74 2d 65 70  	.word	0x70652d74
 80089c8: 6f 63 68 d4  	.word	0xd468636f
 80089cc: bc 89 00 08  	.word	0x080089bc
 80089d0: 0f 00 00 00  	.word	0x0000000f
 80089d4: 50 51 53 31  	.word	0x31535150
 80089d8: 2f 72 65 63  	.word	0x6365722f
 80089dc: 65 69 76 65  	.word	0x65766965
 80089e0: 64 50 51 53  	.word	0x53515064
 80089e4: 31 2f 63 6f  	.word	0x6f632f31
 80089e8: 6e 66 69 72  	.word	0x7269666e
 80089ec: 6d 61 74 69  	.word	0x6974616d
 80089f0: 6f 6e 50 51  	.word	0x51506e6f
 80089f4: 53 31 2f 74  	.word	0x742f3153
 80089f8: 72 61 6e 73  	.word	0x736e6172
 80089fc: 63 72 69 70  	.word	0x70697263
 8008a00: 74 50 51 53  	.word	0x53515074
 8008a04: 31 2f 6d 61  	.word	0x616d2f31
 8008a08: 73 74 65 72  	.word	0x72657473
 8008a0c: 50 51 53 31  	.word	0x31535150
 8008a10: 2f 73 65 72  	.word	0x7265732f
 8008a14: 76 65 72 2d  	.word	0x2d726576
 8008a18: 66 69 6e 69  	.word	0x696e6966
 8008a1c: 73 68 65 64  	.word	0x64656873
 8008a20: 01 00 00 00  	.word	0x00000001
 8008a24: 00 00 00 00  	.word	0x00000000
 8008a28: 00 00 00 00  	.word	0x00000000
 8008a2c: 00 00 00 00  	.word	0x00000000
 8008a30: 00 00 00 00  	.word	0x00000000
 8008a34: 00 00 00 00  	.word	0x00000000
 8008a38: 00 00 00 00  	.word	0x00000000
 8008a3c: 00 00 00 00  	.word	0x00000000
 8008a40: 00 00 00 00  	.word	0x00000000
 8008a44: 00 00 00 00  	.word	0x00000000
 8008a48: 01 00 00 00  	.word	0x00000001
 8008a4c: 00 00 00 00  	.word	0x00000000
 8008a50: 82 80 00 00  	.word	0x00008082
 8008a54: 00 00 00 00  	.word	0x00000000
 8008a58: 8a 80 00 00  	.word	0x0000808a
 8008a5c: 00 00 00 80  	.word	0x80000000
 8008a60: 00 80 00 80  	.word	0x80008000
 8008a64: 00 00 00 80  	.word	0x80000000
 8008a68: 8b 80 00 00  	.word	0x0000808b
 8008a6c: 00 00 00 00  	.word	0x00000000
 8008a70: 01 00 00 80  	.word	0x80000001
 8008a74: 00 00 00 00  	.word	0x00000000
 8008a78: 81 80 00 80  	.word	0x80008081
 8008a7c: 00 00 00 80  	.word	0x80000000
 8008a80: 09 80 00 00  	.word	0x00008009
 8008a84: 00 00 00 80  	.word	0x80000000
 8008a88: 8a 00 00 00  	.word	0x0000008a
 8008a8c: 00 00 00 00  	.word	0x00000000
 8008a90: 88 00 00 00  	.word	0x00000088
 8008a94: 00 00 00 00  	.word	0x00000000
 8008a98: 09 80 00 80  	.word	0x80008009
 8008a9c: 00 00 00 00  	.word	0x00000000
 8008aa0: 0a 00 00 80  	.word	0x8000000a
 8008aa4: 00 00 00 00  	.word	0x00000000
 8008aa8: 8b 80 00 80  	.word	0x8000808b
 8008aac: 00 00 00 00  	.word	0x00000000
 8008ab0: 8b 00 00 00  	.word	0x0000008b
 8008ab4: 00 00 00 80  	.word	0x80000000
 8008ab8: 89 80 00 00  	.word	0x00008089
 8008abc: 00 00 00 80  	.word	0x80000000
 8008ac0: 03 80 00 00  	.word	0x00008003
 8008ac4: 00 00 00 80  	.word	0x80000000
 8008ac8: 02 80 00 00  	.word	0x00008002
 8008acc: 00 00 00 80  	.word	0x80000000
 8008ad0: 80 00 00 00  	.word	0x00000080
 8008ad4: 00 00 00 80  	.word	0x80000000
 8008ad8: 0a 80 00 00  	.word	0x0000800a
 8008adc: 00 00 00 00  	.word	0x00000000
 8008ae0: 0a 00 00 80  	.word	0x8000000a
 8008ae4: 00 00 00 80  	.word	0x80000000
 8008ae8: 81 80 00 80  	.word	0x80008081
 8008aec: 00 00 00 80  	.word	0x80000000
 8008af0: 80 80 00 00  	.word	0x00008080
 8008af4: 00 00 00 80  	.word	0x80000000
 8008af8: 01 00 00 80  	.word	0x80000001
 8008afc: 00 00 00 00  	.word	0x00000000
 8008b00: 08 80 00 80  	.word	0x80008008
 8008b04: 00 00 00 80  	.word	0x80000000
 8008b08: 0a 00 00 00  	.word	0x0000000a
 8008b0c: 07 00 00 00  	.word	0x00000007
 8008b10: 0b 00 00 00  	.word	0x0000000b
 8008b14: 11 00 00 00  	.word	0x00000011
 8008b18: 12 00 00 00  	.word	0x00000012
 8008b1c: 03 00 00 00  	.word	0x00000003
 8008b20: 05 00 00 00  	.word	0x00000005
 8008b24: 10 00 00 00  	.word	0x00000010
 8008b28: 08 00 00 00  	.word	0x00000008
 8008b2c: 15 00 00 00  	.word	0x00000015
 8008b30: 18 00 00 00  	.word	0x00000018
 8008b34: 04 00 00 00  	.word	0x00000004
 8008b38: 0f 00 00 00  	.word	0x0000000f
 8008b3c: 17 00 00 00  	.word	0x00000017
 8008b40: 13 00 00 00  	.word	0x00000013
 8008b44: 0d 00 00 00  	.word	0x0000000d
 8008b48: 0c 00 00 00  	.word	0x0000000c
 8008b4c: 02 00 00 00  	.word	0x00000002
 8008b50: 14 00 00 00  	.word	0x00000014
 8008b54: 0e 00 00 00  	.word	0x0000000e
 8008b58: 16 00 00 00  	.word	0x00000016
 8008b5c: 09 00 00 00  	.word	0x00000009
 8008b60: 06 00 00 00  	.word	0x00000006
 8008b64: 01 00 00 00  	.word	0x00000001
 8008b68: 01 00 00 00  	.word	0x00000001
 8008b6c: 03 00 00 00  	.word	0x00000003
 8008b70: 06 00 00 00  	.word	0x00000006
 8008b74: 0a 00 00 00  	.word	0x0000000a
 8008b78: 0f 00 00 00  	.word	0x0000000f
 8008b7c: 15 00 00 00  	.word	0x00000015
 8008b80: 1c 00 00 00  	.word	0x0000001c
 8008b84: 24 00 00 00  	.word	0x00000024
 8008b88: 2d 00 00 00  	.word	0x0000002d
 8008b8c: 37 00 00 00  	.word	0x00000037
 8008b90: 02 00 00 00  	.word	0x00000002
 8008b94: 0e 00 00 00  	.word	0x0000000e
 8008b98: 1b 00 00 00  	.word	0x0000001b
 8008b9c: 29 00 00 00  	.word	0x00000029
 8008ba0: 38 00 00 00  	.word	0x00000038
 8008ba4: 08 00 00 00  	.word	0x00000008
 8008ba8: 19 00 00 00  	.word	0x00000019
 8008bac: 2b 00 00 00  	.word	0x0000002b
 8008bb0: 3e 00 00 00  	.word	0x0000003e
 8008bb4: 12 00 00 00  	.word	0x00000012
 8008bb8: 27 00 00 00  	.word	0x00000027
 8008bbc: 3d 00 00 00  	.word	0x0000003d
 8008bc0: 14 00 00 00  	.word	0x00000014
 8008bc4: 2c 00 00 00  	.word	0x0000002c
 8008bc8: 61 74 74 65  	.word	0x65747461
 8008bcc: 6d 70 74 20  	.word	0x2074706d
 8008bd0: 74 6f 20 63  	.word	0x63206f74
 8008bd4: 61 6c 63 75  	.word	0x75636c61
 8008bd8: 6c 61 74 65  	.word	0x6574616c
 8008bdc: 20 74 68 65  	.word	0x65687420
 8008be0: 20 72 65 6d  	.word	0x6d657220
 8008be4: 61 69 6e 64  	.word	0x646e6961
 8008be8: 65 72 20 77  	.word	0x77207265
 8008bec: 69 74 68 20  	.word	0x20687469
 8008bf0: 61 20 64 69  	.word	0x69642061
 8008bf4: 76 69 73 6f  	.word	0x6f736976
 8008bf8: 72 20 6f 66  	.word	0x666f2072
 8008bfc: 20 7a 65 72  	.word	0x72657a20
 8008c00: 6f 63 61 6c  	.word	0x6c61636f
 8008c04: 6c 65 64 20  	.word	0x2064656c
 8008c08: 60 4f 70 74  	.word	0x74704f60
 8008c0c: 69 6f 6e 3a  	.word	0x3a6e6f69
 8008c10: 3a 75 6e 77  	.word	0x776e753a
 8008c14: 72 61 70 28  	.word	0x28706172
 8008c18: 29 60 20 6f  	.word	0x6f206029
 8008c1c: 6e 20 61 20  	.word	0x2061206e
 8008c20: 60 4e 6f 6e  	.word	0x6e6f4e60
 8008c24: 65 60 20 76  	.word	0x76206065
 8008c28: 61 6c 75 65  	.word	0x65756c61

08008c2c <anon.c8d8579e7a2028da844f6a2e79ded3da.8.llvm.683475547312885486>:
 8008c2c: 30 30 30 31 30 32 30 33         00010203
 8008c34: 30 34 30 35 30 36 30 37         04050607
 8008c3c: 30 38 30 39 31 30 31 31         08091011
 8008c44: 31 32 31 33 31 34 31 35         12131415
 8008c4c: 31 36 31 37 31 38 31 39         16171819
 8008c54: 32 30 32 31 32 32 32 33         20212223
 8008c5c: 32 34 32 35 32 36 32 37         24252627
 8008c64: 32 38 32 39 33 30 33 31         28293031
 8008c6c: 33 32 33 33 33 34 33 35         32333435
 8008c74: 33 36 33 37 33 38 33 39         36373839
 8008c7c: 34 30 34 31 34 32 34 33         40414243
 8008c84: 34 34 34 35 34 36 34 37         44454647
 8008c8c: 34 38 34 39 35 30 35 31         48495051
 8008c94: 35 32 35 33 35 34 35 35         52535455
 8008c9c: 35 36 35 37 35 38 35 39         56575859
 8008ca4: 36 30 36 31 36 32 36 33         60616263
 8008cac: 36 34 36 35 36 36 36 37         64656667
 8008cb4: 36 38 36 39 37 30 37 31         68697071
 8008cbc: 37 32 37 33 37 34 37 35         72737475
 8008cc4: 37 36 37 37 37 38 37 39         76777879
 8008ccc: 38 30 38 31 38 32 38 33         80818283
 8008cd4: 38 34 38 35 38 36 38 37         84858687
 8008cdc: 38 38 38 39 39 30 39 31         88899091
 8008ce4: 39 32 39 33 39 34 39 35         92939495
 8008cec: 39 36 39 37 39 38 39 39         96979899
