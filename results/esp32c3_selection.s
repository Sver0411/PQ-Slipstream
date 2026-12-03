# ESP32-C3 linked consumer excerpts. ELF SHA-256 cd26e7462e346893fd0f52518ac12dce35ca228ecea9e8a0e1d8711d9cdc3e0a
42012eb4 <pq_slipstream::mlkem::decaps>:
42012eb4:	addi	sp,sp,-560
42012eb8:	sw	ra,556(sp)
42012ebc:	sw	s0,552(sp)
42012ec0:	sw	s1,548(sp)
42012ec4:	sw	s2,544(sp)
42012ec8:	sw	s3,540(sp)
42012ecc:	sw	s4,536(sp)
42012ed0:	sw	s5,532(sp)
42012ed4:	sw	s6,528(sp)
42012ed8:	sw	s7,524(sp)
42012edc:	sw	s8,520(sp)
42012ee0:	sw	s9,516(sp)
42012ee4:	sw	s10,512(sp)
42012ee8:	sw	s11,508(sp)
42012eec:	mv	s10,a2
42012eee:	mv	s2,a1
42012ef0:	mv	s1,a0
42012ef2:	addi	s3,a0,768
42012ef6:	addi	s4,a0,1568
42012efa:	addi	a0,sp,280
42012efc:	addi	s5,sp,280
42012f00:	mv	a1,s3
42012f02:	auipc	ra,0x6
42012f06:	jalr	-496(ra) # 42018d12 <pq_slipstream::mlkem::keccak::h>
42012f0a:	addi	a0,sp,280
42012f0c:	li	a2,32
42012f10:	li	s0,32
42012f14:	mv	a1,s4
42012f16:	auipc	ra,0xfdfed
42012f1a:	jalr	1098(ra) # 40000360 <memcmp>
42012f1e:	beqz	a0,42012f24 <pq_slipstream::mlkem::decaps+0x70>
42012f20:	li	a0,1
42012f22:	j	42013456 <pq_slipstream::mlkem::decaps+0x5a2>
42012f24:	addi	a0,sp,180
42012f26:	mv	a1,s1
42012f28:	mv	a2,s2
42012f2a:	auipc	ra,0x1
42012f2e:	jalr	-1208(ra) # 42013a72 <pq_slipstream::mlkem::decrypt>
42012f32:	addi	a0,sp,215
42012f36:	addi	a1,sp,180
42012f38:	li	a3,32
42012f3c:	mv	a2,s4
42012f3e:	auipc	ra,0x6
42012f42:	jalr	-920(ra) # 42018ba6 <pq_slipstream::mlkem::keccak::g>
42012f46:	addi	s1,s1,1600
42012f4a:	addi	a0,sp,280
42012f4c:	li	a2,200
42012f50:	li	s4,200
42012f54:	li	a1,0
42012f56:	auipc	ra,0xfdfed
42012f5a:	jalr	1022(ra) # 40000354 <memset>
42012f5e:	li	a0,136
42012f62:	li	a1,768
42012f66:	sw	a0,480(sp)
42012f6a:	sw	zero,484(sp)
42012f6e:	sw	s1,492(sp)
42012f72:	sw	s0,496(sp)
42012f76:	sw	s2,500(sp)
42012f7a:	sw	a1,504(sp)
42012f7e:	addi	a0,sp,280
42012f80:	li	a1,31
42012f82:	addi	a2,sp,492
42012f84:	li	a3,2
42012f86:	auipc	ra,0xffffc
42012f8a:	jalr	-1320(ra) # 4200ea5e <<pq_slipstream::mlkem::keccak::Sponge>::absorb>
42012f8e:	lw	a2,484(sp)
42012f92:	mv	s1,s10
42012f94:	j	42012fa6 <pq_slipstream::mlkem::decaps+0xf2>
42012f96:	srl	a0,a0,a3
42012f9a:	sb	a0,0(s1)
42012f9e:	addi	s0,s0,-1
42012fa0:	addi	s1,s1,1
42012fa2:	mv	a2,a1
42012fa4:	beqz	s0,42013008 <pq_slipstream::mlkem::decaps+0x154>
42012fa6:	lw	a0,480(sp)
42012faa:	bne	a2,a0,42012fc4 <pq_slipstream::mlkem::decaps+0x110>
42012fae:	addi	a0,sp,280
42012fb0:	auipc	ra,0x6
42012fb4:	jalr	-350(ra) # 42018e52 <pq_slipstream::mlkem::keccak::permute>
42012fb8:	li	a0,0
42012fba:	li	a2,0
42012fbc:	li	a1,1
42012fbe:	sw	a1,484(sp)
42012fc2:	j	42012fd4 <pq_slipstream::mlkem::decaps+0x120>
42012fc4:	addi	a1,a2,1
42012fc8:	sw	a1,484(sp)
42012fcc:	srli	a0,a2,0x3
42012fd0:	bgeu	a2,s4,42013490 <pq_slipstream::mlkem::decaps+0x5dc>
42012fd4:	slli	a0,a0,0x3
42012fd6:	add	a4,s5,a0
42012fda:	lw	a0,4(a4)
42012fdc:	slli	a2,a2,0x3
42012fde:	andi	a3,a2,56
42012fe2:	addi	a5,a3,-32
42012fe6:	bgez	a5,42012f96 <pq_slipstream::mlkem::decaps+0xe2>
42012fea:	lw	a4,0(a4)
42012fec:	slli	a0,a0,0x1
42012fee:	not	a3,a3
42012ff2:	srl	a2,a4,a2
42012ff6:	sll	a0,a0,a3
42012ffa:	or	a0,a0,a2
42012ffc:	sb	a0,0(s1)
42013000:	addi	s0,s0,-1
42013002:	addi	s1,s1,1
42013004:	mv	a2,a1
42013006:	bnez	s0,42012fa6 <pq_slipstream::mlkem::decaps+0xf2>
42013008:	addi	a0,sp,280
4201300a:	li	a2,200
4201300e:	addi	s0,sp,280
42013010:	li	a1,0
42013012:	auipc	ra,0xfdfed
42013016:	jalr	834(ra) # 40000354 <memset>
4201301a:	li	a0,25
4201301c:	sw	s0,492(sp)
42013020:	sw	a0,496(sp)
42013024:	addi	a0,sp,492
42013026:	addi	s1,sp,492
42013028:	sb	zero,279(sp)
4201302c:	addi	a2,sp,247
42013030:	addi	s0,sp,180
42013032:	addi	a1,sp,180
42013034:	addi	a4,sp,279
42013038:	mv	a0,s3
4201303a:	mv	a3,s2
4201303c:	auipc	ra,0x1
42013040:	jalr	-92(ra) # 42013fe0 <pq_slipstream::mlkem::encrypt>
42013044:	sw	zero,196(sp)
42013046:	sw	zero,200(sp)
42013048:	sw	zero,204(sp)
4201304a:	sw	zero,208(sp)
4201304c:	sw	zero,180(sp)
4201304e:	sw	zero,184(sp)
42013050:	sw	zero,188(sp)
42013052:	sw	zero,192(sp)
42013054:	li	a0,32
42013058:	addi	a1,sp,280
4201305a:	sw	s0,280(sp)
4201305e:	sw	a0,284(sp)
42013062:	lbu	a0,279(sp)
42013066:	addi	a0,a0,-1
42013068:	srli	a0,a0,0x8
4201306a:	sb	a0,492(sp)
4201306e:	lbu	a6,215(sp)
42013072:	lbu	a7,216(sp)
42013076:	lbu	t0,217(sp)
4201307a:	lbu	t1,218(sp)
4201307e:	lbu	s2,0(s10)
42013082:	sw	s2,176(sp)
42013084:	lbu	s3,1(s10)
42013088:	sw	s3,172(sp)
4201308a:	lbu	s5,2(s10)
4201308e:	sw	s5,168(sp)
42013090:	lbu	s4,3(s10)
42013094:	sw	s4,164(sp)
42013096:	lbu	t2,219(sp)
4201309a:	lbu	t3,220(sp)
4201309e:	lbu	t4,221(sp)
420130a2:	lbu	t5,222(sp)
420130a6:	lbu	a0,4(s10)
420130aa:	sw	a0,160(sp)
420130ac:	lbu	a4,5(s10)
420130b0:	sw	a4,156(sp)
420130b2:	lbu	a5,6(s10)
420130b6:	sw	a5,152(sp)
420130b8:	lbu	s0,7(s10)
420130bc:	sw	s0,148(sp)
420130be:	lbu	t6,223(sp)
420130c2:	lbu	s6,224(sp)
420130c6:	lbu	s7,225(sp)
420130ca:	lbu	s8,226(sp)
420130ce:	lbu	s1,8(s10)
420130d2:	sw	s1,144(sp)
420130d4:	lbu	a1,9(s10)
420130d8:	sw	a1,140(sp)
420130da:	lbu	a2,10(s10)
420130de:	sw	a2,136(sp)
420130e0:	lbu	a3,11(s10)
420130e4:	sw	a3,132(sp)
420130e6:	xor	a6,s2,a6
420130ea:	xor	a7,s3,a7
420130ee:	xor	t0,s5,t0
420130f2:	xor	t1,s4,t1
420130f6:	xor	t2,a0,t2
420130fa:	xor	t3,a4,t3
420130fe:	xor	t4,a5,t4
42013102:	xor	t5,s0,t5
42013106:	xor	t6,s1,t6
4201310a:	xor	s2,a1,s6
4201310e:	xor	s3,a2,s7
42013112:	xor	s4,a3,s8
42013116:	lbu	a0,227(sp)
4201311a:	lbu	a1,228(sp)
4201311e:	lbu	a2,229(sp)
42013122:	lbu	a3,230(sp)
42013126:	lbu	a4,12(s10)
4201312a:	sw	a4,128(sp)
4201312c:	lbu	a5,13(s10)
42013130:	sw	a5,124(sp)
42013132:	lbu	s1,14(s10)
42013136:	sw	s1,120(sp)
42013138:	lbu	s0,15(s10)
4201313c:	sw	s0,116(sp)
4201313e:	xor	s5,a4,a0
42013142:	xor	s6,a5,a1
42013146:	xor	s7,s1,a2
4201314a:	xor	s8,s0,a3
4201314e:	lbu	a0,231(sp)
42013152:	lbu	a1,232(sp)
42013156:	lbu	a2,233(sp)
4201315a:	lbu	a3,234(sp)
4201315e:	lbu	a4,16(s10)
42013162:	sw	a4,112(sp)
42013164:	lbu	a5,17(s10)
42013168:	sw	a5,108(sp)
4201316a:	lbu	s0,18(s10)
4201316e:	sw	s0,104(sp)
42013170:	lbu	s1,19(s10)
42013174:	sw	s1,100(sp)
42013176:	xor	s9,a4,a0
4201317a:	xor	s11,a5,a1
4201317e:	xor	ra,s0,a2
42013182:	xor	a3,a3,s1
42013184:	sw	a3,80(sp)
42013186:	lbu	a0,235(sp)
4201318a:	lbu	a1,236(sp)
4201318e:	lbu	a2,237(sp)
42013192:	lbu	a3,238(sp)
42013196:	lbu	a4,20(s10)
4201319a:	sw	a4,96(sp)
4201319c:	lbu	a5,21(s10)
420131a0:	sw	a5,92(sp)
420131a2:	lbu	s0,22(s10)
420131a6:	sw	s0,88(sp)
420131a8:	lbu	s1,23(s10)
420131ac:	sw	s1,84(sp)
420131ae:	xor	a0,a0,a4
420131b0:	sw	a0,60(sp)
420131b2:	xor	a1,a1,a5
420131b4:	sw	a1,56(sp)
420131b6:	xor	a2,a2,s0
420131b8:	sw	a2,52(sp)
420131ba:	xor	a3,a3,s1
420131bc:	sw	a3,48(sp)
420131be:	lbu	a0,239(sp)
420131c2:	lbu	a1,240(sp)
420131c6:	lbu	a2,241(sp)
420131ca:	lbu	a3,242(sp)
420131ce:	lbu	a4,24(s10)
420131d2:	sw	a4,76(sp)
420131d4:	lbu	a5,25(s10)
420131d8:	sw	a5,72(sp)
420131da:	lbu	s0,26(s10)
420131de:	sw	s0,68(sp)
420131e0:	lbu	s1,27(s10)
420131e4:	sw	s1,64(sp)
420131e6:	xor	a0,a0,a4
420131e8:	sw	a0,28(sp)
420131ea:	xor	a1,a1,a5
420131ec:	sw	a1,24(sp)
420131ee:	xor	a2,a2,s0
420131f0:	sw	a2,20(sp)
420131f2:	xor	a3,a3,s1
420131f4:	sw	a3,16(sp)
420131f6:	lbu	a0,243(sp)
420131fa:	lbu	a3,244(sp)
420131fe:	lbu	a2,245(sp)
42013202:	lbu	a1,246(sp)
42013206:	lbu	a4,28(s10)
4201320a:	sw	a4,44(sp)
4201320c:	lbu	a5,29(s10)
42013210:	sw	a5,40(sp)
42013212:	lbu	s0,30(s10)
42013216:	sw	s0,36(sp)
42013218:	lbu	s1,31(s10)
4201321c:	sw	s1,32(sp)
4201321e:	xor	a0,a0,a4
42013220:	sw	a0,12(sp)
42013222:	lbu	a0,492(sp)
42013226:	xor	a3,a3,a5
42013228:	xor	a2,a2,s0
4201322a:	xor	a1,a1,s1
4201322c:	sw	a1,8(sp)
4201322e:	and	a4,a6,a0
42013232:	and	a5,a7,a0
42013236:	and	a6,t0,a0
4201323a:	and	a7,t1,a0
4201323e:	and	t0,t2,a0
42013242:	and	t1,t3,a0
42013246:	and	t2,t4,a0
4201324a:	and	t3,t5,a0
4201324e:	and	t4,t6,a0
42013252:	and	t5,s2,a0
42013256:	and	t6,s3,a0
4201325a:	and	s0,s4,a0
4201325e:	and	s1,s5,a0
42013262:	and	s2,s6,a0
42013266:	and	s3,s7,a0
4201326a:	and	s4,s8,a0
4201326e:	and	s5,s9,a0
42013272:	and	s6,s11,a0
42013276:	and	s7,ra,a0
4201327a:	lw	a1,80(sp)
4201327c:	and	s8,a1,a0
42013280:	lw	a1,60(sp)
42013282:	and	s9,a1,a0
42013286:	lw	a1,56(sp)
42013288:	and	s11,a1,a0
4201328c:	lw	a1,52(sp)
4201328e:	and	ra,a1,a0
42013292:	lw	a1,48(sp)
42013294:	and	a1,a1,a0
42013296:	sw	a1,80(sp)
42013298:	lw	a1,28(sp)
4201329a:	and	a1,a1,a0
4201329c:	sw	a1,60(sp)
4201329e:	lw	a1,24(sp)
420132a0:	and	a1,a1,a0
420132a2:	sw	a1,56(sp)
420132a4:	lw	a1,20(sp)
420132a6:	and	a1,a1,a0
420132a8:	sw	a1,52(sp)
420132aa:	lw	a1,16(sp)
420132ac:	and	a1,a1,a0
420132ae:	sw	a1,48(sp)
420132b0:	lw	a1,12(sp)
420132b2:	and	a1,a1,a0
420132b4:	sw	a1,28(sp)
420132b6:	and	a3,a3,a0
420132b8:	and	a2,a2,a0
420132ba:	lw	a1,8(sp)
420132bc:	and	a0,a0,a1
420132be:	sw	a0,24(sp)
420132c0:	lw	a1,176(sp)
420132c2:	xor	a1,a1,a4
420132c4:	sw	a1,176(sp)
420132c6:	lw	a4,172(sp)
420132c8:	xor	a4,a4,a5
420132ca:	lw	a5,168(sp)
420132cc:	xor	a5,a6,a5
420132d0:	lw	a0,164(sp)
420132d2:	xor	a6,a7,a0
420132d6:	lw	a0,160(sp)
420132d8:	xor	a7,t0,a0
420132dc:	lw	a0,156(sp)
420132de:	xor	t0,t1,a0
420132e2:	lw	a0,152(sp)
420132e4:	xor	t1,t2,a0
420132e8:	lw	a0,148(sp)
420132ea:	xor	t2,t3,a0
420132ee:	lw	a0,144(sp)
420132f0:	xor	t3,t4,a0
420132f4:	lw	a0,140(sp)
420132f6:	xor	t4,t5,a0
420132fa:	lw	a0,136(sp)
420132fc:	xor	t5,t6,a0
42013300:	lw	a0,132(sp)
42013302:	xor	s0,s0,a0
42013304:	lw	a0,128(sp)
42013306:	xor	s1,s1,a0
42013308:	lw	a0,124(sp)
4201330a:	xor	t6,s2,a0
4201330e:	lw	a0,120(sp)
42013310:	xor	s2,s3,a0
42013314:	lw	a0,116(sp)
42013316:	xor	s3,s4,a0
4201331a:	lw	a0,112(sp)
4201331c:	xor	s4,s5,a0
42013320:	lw	a0,108(sp)
42013322:	xor	s5,s6,a0
42013326:	lw	a0,104(sp)
42013328:	xor	s6,s7,a0
4201332c:	lw	a0,100(sp)
4201332e:	xor	s7,s8,a0
42013332:	lw	a0,96(sp)
42013334:	xor	s8,s9,a0
42013338:	lw	a0,92(sp)
4201333a:	xor	s9,s11,a0
4201333e:	lw	a0,88(sp)
42013340:	xor	s11,ra,a0
42013344:	lw	a0,84(sp)
42013346:	lw	a1,80(sp)
42013348:	xor	ra,a1,a0
4201334c:	lw	a0,76(sp)
4201334e:	lw	a1,60(sp)
42013350:	xor	a0,a0,a1
42013352:	sw	a0,172(sp)
42013354:	lw	a0,72(sp)
42013356:	lw	a1,56(sp)
42013358:	xor	a0,a0,a1
4201335a:	sw	a0,168(sp)
4201335c:	lw	a0,68(sp)
4201335e:	lw	a1,52(sp)
42013360:	xor	a0,a0,a1
42013362:	sw	a0,164(sp)
42013364:	lw	a0,64(sp)
42013366:	lw	a1,48(sp)
42013368:	xor	a0,a0,a1
4201336a:	sw	a0,160(sp)
4201336c:	lw	a0,44(sp)
4201336e:	lw	a1,28(sp)
42013370:	xor	a0,a0,a1
42013372:	sw	a0,156(sp)
42013374:	lw	a0,40(sp)
42013376:	xor	a3,a3,a0
42013378:	lw	a0,36(sp)
4201337a:	xor	a2,a2,a0
4201337c:	lw	a0,32(sp)
4201337e:	lw	a1,24(sp)
42013380:	xor	a0,a0,a1
42013382:	lw	a1,176(sp)
42013384:	sb	a1,0(s10)
42013388:	sb	a4,1(s10)
4201338c:	sb	a5,2(s10)
42013390:	sb	a6,3(s10)
42013394:	sb	a7,4(s10)
42013398:	sb	t0,5(s10)
4201339c:	sb	t1,6(s10)
420133a0:	sb	t2,7(s10)
420133a4:	sb	t3,8(s10)
420133a8:	sb	t4,9(s10)
420133ac:	sb	t5,10(s10)
420133b0:	sb	s0,11(s10)
420133b4:	sb	s1,12(s10)
420133b8:	sb	t6,13(s10)
420133bc:	sb	s2,14(s10)
420133c0:	sb	s3,15(s10)
420133c4:	sb	s4,16(s10)
420133c8:	sb	s5,17(s10)
420133cc:	sb	s6,18(s10)
420133d0:	sb	s7,19(s10)
420133d4:	sb	s8,20(s10)
420133d8:	sb	s9,21(s10)
420133dc:	sb	s11,22(s10)
420133e0:	sb	ra,23(s10)
420133e4:	lw	a1,172(sp)
420133e6:	sb	a1,24(s10)
420133ea:	lw	a1,168(sp)
420133ec:	sb	a1,25(s10)
420133f0:	lw	a1,164(sp)
420133f2:	sb	a1,26(s10)
420133f6:	lw	a1,160(sp)
420133f8:	sb	a1,27(s10)
420133fc:	lw	a1,156(sp)
420133fe:	sb	a1,28(s10)
42013402:	sb	a3,29(s10)
42013406:	sb	a2,30(s10)
4201340a:	sb	a0,31(s10)
4201340e:	addi	s0,sp,215
42013412:	addi	a0,sp,215
42013416:	li	a2,64
4201341a:	li	s1,64
4201341e:	li	a1,0
42013420:	auipc	ra,0xfdfed
42013424:	jalr	-204(ra) # 40000354 <memset>
42013428:	sw	s0,280(sp)
4201342c:	sw	s1,284(sp)
42013430:	addi	a0,sp,280
42013432:	li	a1,1
42013434:	sb	zero,279(sp)
42013438:	addi	a2,sp,279
4201343c:	sw	a2,280(sp)
42013440:	sw	a1,284(sp)
42013444:	sb	zero,492(sp)
42013448:	addi	a0,sp,492
4201344a:	sw	a0,280(sp)
4201344e:	sw	a1,284(sp)
42013452:	addi	a0,sp,280
42013454:	li	a0,2
42013456:	lw	ra,556(sp)
4201345a:	lw	s0,552(sp)
4201345e:	lw	s1,548(sp)
42013462:	lw	s2,544(sp)
42013466:	lw	s3,540(sp)
4201346a:	lw	s4,536(sp)
4201346e:	lw	s5,532(sp)
42013472:	lw	s6,528(sp)
42013476:	lw	s7,524(sp)
4201347a:	lw	s8,520(sp)
4201347e:	lw	s9,516(sp)
42013482:	lw	s10,512(sp)
42013486:	lw	s11,508(sp)
4201348a:	addi	sp,sp,560
4201348e:	ret
42013490:	lui	a2,0x3c026
42013494:	addi	a2,a2,1136 # 3c026470 <__func__.1+0x734>
42013498:	li	a1,25
4201349a:	auipc	ra,0x6
4201349e:	jalr	1008(ra) # 4201988a <core::panicking::panic_bounds_check>

42013fe0 <pq_slipstream::mlkem::encrypt>:
42013fe0:	addi	sp,sp,-1600
42013fe4:	sw	ra,1596(sp)
42013fe8:	sw	s0,1592(sp)
42013fec:	sw	s1,1588(sp)
42013ff0:	sw	s2,1584(sp)
42013ff4:	sw	s3,1580(sp)
42013ff8:	sw	s4,1576(sp)
42013ffc:	sw	s5,1572(sp)
42014000:	sw	s6,1568(sp)
42014004:	sw	s7,1564(sp)
42014008:	sw	s8,1560(sp)
4201400c:	sw	s9,1556(sp)
42014010:	sw	s10,1552(sp)
42014014:	sw	s11,1548(sp)
42014018:	mv	s1,a4
4201401a:	mv	s4,a3
4201401c:	mv	s5,a2
4201401e:	mv	s9,a1
42014020:	mv	s6,a0
42014022:	lui	a0,0xf
42014024:	lui	a1,0x5
42014026:	addi	s2,sp,6
4201402a:	addi	s3,a0,767 # f2ff <RvExcFrameSize+0xf26b>
4201402e:	addi	s10,a1,-322 # 4ebe <RvExcFrameSize+0x4e2a>
42014032:	addi	s0,sp,516
42014034:	addi	a0,sp,4
42014036:	li	a2,1024
4201403a:	li	a1,0
4201403c:	auipc	ra,0xfdfec
42014040:	jalr	792(ra) # 40000354 <memset>
42014044:	addi	a0,sp,4
42014046:	li	a2,32
4201404a:	mv	a1,s5
4201404c:	auipc	ra,0xfffff
42014050:	jalr	-1060(ra) # 42012c28 <pq_slipstream::mlkem::sample_ntt_vector>
42014054:	addi	s8,s6,768
42014058:	addi	a0,sp,1028
4201405c:	li	a2,512
42014060:	addi	s11,sp,1028
42014064:	li	a1,0
42014066:	auipc	ra,0xfdfec
4201406a:	jalr	750(ra) # 40000354 <memset>
4201406e:	addi	a0,sp,1028
42014072:	addi	a1,sp,4
42014074:	li	a3,32
42014078:	mv	a2,s8
4201407a:	li	a4,0
4201407c:	li	a5,0
4201407e:	auipc	ra,0xfffff
42014082:	jalr	-1792(ra) # 4201297e <pq_slipstream::mlkem::accum_matrix>
42014086:	addi	a0,sp,1028
4201408a:	li	a3,32
4201408e:	li	a5,1
42014090:	mv	a1,s0
42014092:	mv	a2,s8
42014094:	li	a4,0
42014096:	auipc	ra,0xfffff
4201409a:	jalr	-1816(ra) # 4201297e <pq_slipstream::mlkem::accum_matrix>
4201409e:	addi	a0,sp,1028
420140a2:	auipc	ra,0xffffe
420140a6:	jalr	1934(ra) # 42012830 <pq_slipstream::mlkem::inverse_ntt>
420140aa:	addi	a0,sp,1028
420140ae:	li	a2,32
420140b2:	li	a3,2
420140b4:	li	a4,2
420140b6:	li	s7,2
420140b8:	mv	a1,s5
420140ba:	auipc	ra,0x0
420140be:	jalr	1340(ra) # 420145f6 <pq_slipstream::mlkem::add_noise>
420140c2:	addi	a3,sp,1028
420140c6:	li	a4,10
420140c8:	mv	a0,s4
420140ca:	mv	a1,s1
420140cc:	li	a2,0
420140ce:	auipc	ra,0xffff8
420140d2:	jalr	-1226(ra) # 4200bc04 <<pq_slipstream::mlkem::CipherSink>::encode>
420140d6:	addi	a0,sp,1028
420140da:	li	a2,512
420140de:	li	a1,0
420140e0:	auipc	ra,0xfdfec
420140e4:	jalr	628(ra) # 40000354 <memset>
420140e8:	addi	a0,sp,1028
420140ec:	addi	a1,sp,4
420140ee:	li	a3,32
420140f2:	li	a4,1
420140f4:	mv	a2,s8
420140f6:	li	a5,0
420140f8:	auipc	ra,0xfffff
420140fc:	jalr	-1914(ra) # 4201297e <pq_slipstream::mlkem::accum_matrix>
42014100:	addi	a0,sp,1028
42014104:	li	a3,32
42014108:	li	a4,1
4201410a:	li	a5,1
4201410c:	mv	a1,s0
4201410e:	mv	a2,s8
42014110:	mv	s8,s1
42014112:	auipc	ra,0xfffff
42014116:	jalr	-1940(ra) # 4201297e <pq_slipstream::mlkem::accum_matrix>
4201411a:	addi	a0,sp,1028
4201411e:	auipc	ra,0xffffe
42014122:	jalr	1810(ra) # 42012830 <pq_slipstream::mlkem::inverse_ntt>
42014126:	addi	a0,sp,1028
4201412a:	li	a2,32
4201412e:	li	a3,3
42014130:	li	a4,2
42014132:	mv	a1,s5
42014134:	auipc	ra,0x0
42014138:	jalr	1218(ra) # 420145f6 <pq_slipstream::mlkem::add_noise>
4201413c:	li	a2,320
42014140:	addi	a3,sp,1028
42014144:	li	a4,10
42014146:	mv	a0,s4
42014148:	mv	a1,s1
4201414a:	auipc	ra,0xffff8
4201414e:	jalr	-1350(ra) # 4200bc04 <<pq_slipstream::mlkem::CipherSink>::encode>
42014152:	addi	a0,sp,1028
42014156:	li	a2,512
4201415a:	li	a1,0
4201415c:	auipc	ra,0xfdfec
42014160:	jalr	504(ra) # 40000354 <memset>
42014164:	addi	a1,s6,2
42014168:	addi	t4,s6,386
4201416c:	lui	a2,0x3c026
42014170:	addi	a2,a2,1980 # 3c0267bc <__func__.1+0xa80>
42014174:	lui	a0,0x1
42014176:	lui	a7,0x10
42014178:	addi	a6,a0,-767 # d01 <RvExcFrameSize+0xc6d>
4201417c:	addi	a7,a7,-1 # ffff <RvExcFrameSize+0xff6b>
4201417e:	j	42014190 <pq_slipstream::mlkem::encrypt+0x1b0>
42014180:	sh	a3,0(s1)
42014184:	addi	a1,a1,3
42014186:	addi	a2,a2,2
42014188:	addi	s7,s7,4
4201418a:	addi	s2,s2,4
4201418c:	beq	a1,t4,4201431c <pq_slipstream::mlkem::encrypt+0x33c>
42014190:	lbu	a4,-1(a1)
42014194:	lbu	a0,-2(a1)
42014198:	andi	a3,a4,15
4201419c:	slli	a3,a3,0x8
4201419e:	or	a0,a0,a3
420141a0:	sltu	a3,a0,a6
420141a4:	addi	a3,a3,-1
420141a6:	lhu	t0,-2(s2)
420141aa:	and	a3,a3,s3
420141ae:	add	a0,a0,a3
420141b0:	and	t1,a0,a7
420141b4:	mul	s1,t0,t1
420141b8:	srli	a0,s1,0x8
420141bc:	mul	a0,a0,s10
420141c0:	srli	a0,a0,0x12
420141c2:	mul	a0,a0,s3
420141c6:	add	s1,s1,a0
420141c8:	add	a0,s1,s3
420141cc:	slli	a5,a0,0x10
420141d0:	bltz	a5,420141d6 <pq_slipstream::mlkem::encrypt+0x1f6>
420141d4:	mv	s1,a0
420141d6:	lbu	a0,0(a1)
420141da:	srli	a4,a4,0x4
420141dc:	slli	a0,a0,0x4
420141de:	or	a0,a0,a4
420141e0:	sltu	a4,a0,a6
420141e4:	addi	a4,a4,-1
420141e6:	lhu	a5,0(s2)
420141ea:	and	a4,a4,s3
420141ee:	add	a0,a0,a4
420141f0:	and	a4,a0,a7
420141f4:	mul	s0,a5,a4
420141f8:	srli	a0,s0,0x8
420141fc:	mul	a0,a0,s10
42014200:	srli	a0,a0,0x12
42014202:	mul	a0,a0,s3
42014206:	add	a0,a0,s0
42014208:	add	a3,a0,s3
4201420c:	slli	s0,a3,0x10
42014210:	bltz	s0,42014216 <pq_slipstream::mlkem::encrypt+0x236>
42014214:	mv	a0,a3
42014216:	lhu	a3,0(a2)
4201421a:	and	a0,a0,a7
4201421e:	mul	a0,a0,a3
42014222:	srli	a3,a0,0x8
42014226:	mul	a3,a3,s10
4201422a:	srli	a3,a3,0x12
4201422c:	mul	a3,a3,s3
42014230:	add	a0,a0,a3
42014232:	add	s0,a0,s3
42014236:	slli	a3,s0,0x10
4201423a:	bgez	a3,420142cc <pq_slipstream::mlkem::encrypt+0x2ec>
4201423e:	add	a0,a0,s1
42014240:	add	s1,a0,s3
42014244:	slli	a3,s1,0x10
42014248:	bgez	a3,420142dc <pq_slipstream::mlkem::encrypt+0x2fc>
4201424c:	add	s1,s11,s7
42014250:	lh	a3,-2(s1)
42014254:	add	a0,a0,a3
42014256:	add	s0,a0,s3
4201425a:	slli	a3,s0,0x10
4201425e:	bltz	a3,42014264 <pq_slipstream::mlkem::encrypt+0x284>
42014262:	mv	a0,s0
42014264:	mul	a3,a5,t1
42014268:	srli	a5,a3,0x8
4201426c:	mul	a5,a5,s10
42014270:	srli	a5,a5,0x12
42014272:	mul	a5,a5,s3
42014276:	add	a3,a3,a5
42014278:	add	a5,a3,s3
4201427c:	slli	s0,a5,0x10
42014280:	sh	a0,-2(s1)
42014284:	bltz	s0,4201428a <pq_slipstream::mlkem::encrypt+0x2aa>
42014288:	mv	a3,a5
4201428a:	mul	a0,t0,a4
4201428e:	srli	a4,a0,0x8
42014292:	mul	a4,a4,s10
42014296:	srli	a4,a4,0x12
42014298:	mul	a4,a4,s3
4201429c:	add	a0,a0,a4
4201429e:	add	a4,a0,s3
420142a2:	slli	a5,a4,0x10
420142a6:	bgez	a5,420142f6 <pq_slipstream::mlkem::encrypt+0x316>
420142aa:	add	a3,a3,a0
420142ac:	add	a0,a3,s3
420142b0:	slli	a4,a0,0x10
420142b4:	bgez	a4,42014304 <pq_slipstream::mlkem::encrypt+0x324>
420142b8:	lh	a0,0(s1)
420142bc:	add	a3,a3,a0
420142be:	add	a0,a3,s3
420142c2:	slli	a4,a0,0x10
420142c6:	bltz	a4,42014180 <pq_slipstream::mlkem::encrypt+0x1a0>
420142ca:	j	42014318 <pq_slipstream::mlkem::encrypt+0x338>
420142cc:	add	a0,s0,s1
420142d0:	add	s1,a0,s3
420142d4:	slli	a3,s1,0x10
420142d8:	bltz	a3,4201424c <pq_slipstream::mlkem::encrypt+0x26c>
420142dc:	mv	a0,s1
420142de:	add	s1,s11,s7
420142e2:	lh	a3,-2(s1)
420142e6:	add	a0,a0,a3
420142e8:	add	s0,a0,s3
420142ec:	slli	a3,s0,0x10
420142f0:	bgez	a3,42014262 <pq_slipstream::mlkem::encrypt+0x282>
420142f4:	j	42014264 <pq_slipstream::mlkem::encrypt+0x284>
420142f6:	add	a3,a3,a4
420142f8:	add	a0,a3,s3
420142fc:	slli	a4,a0,0x10
42014300:	bltz	a4,420142b8 <pq_slipstream::mlkem::encrypt+0x2d8>
42014304:	mv	a3,a0
42014306:	lh	a0,0(s1)
4201430a:	add	a3,a3,a0
4201430c:	add	a0,a3,s3
42014310:	slli	a4,a0,0x10
42014314:	bltz	a4,42014180 <pq_slipstream::mlkem::encrypt+0x1a0>
42014318:	mv	a3,a0
4201431a:	j	42014180 <pq_slipstream::mlkem::encrypt+0x1a0>
4201431c:	addi	a1,sp,518
42014320:	addi	a7,s6,770
42014324:	lui	a3,0x3c026
42014328:	addi	a3,a3,1980 # 3c0267bc <__func__.1+0xa80>
4201432c:	li	a2,2
4201432e:	lui	a0,0x1
42014330:	lui	t1,0x10
42014332:	addi	t0,a0,-767 # d01 <RvExcFrameSize+0xc6d>
42014336:	addi	t1,t1,-1 # ffff <RvExcFrameSize+0xff6b>
42014338:	addi	a6,sp,1028
4201433c:	j	4201434e <pq_slipstream::mlkem::encrypt+0x36e>
4201433e:	sh	a5,0(a4)
42014342:	addi	t4,t4,3
42014344:	addi	a3,a3,2
42014346:	addi	a2,a2,4
42014348:	addi	a1,a1,4
4201434a:	beq	t4,a7,420144dc <pq_slipstream::mlkem::encrypt+0x4fc>
4201434e:	lbu	a5,-1(t4)
42014352:	lbu	a0,-2(t4)
42014356:	andi	a4,a5,15
4201435a:	slli	a4,a4,0x8
4201435c:	or	a0,a0,a4
4201435e:	sltu	a4,a0,t0
42014362:	addi	a4,a4,-1
42014364:	lhu	t2,-2(a1)
42014368:	and	a4,a4,s3
4201436c:	add	a0,a0,a4
4201436e:	and	t3,a0,t1
42014372:	mul	a4,t2,t3
42014376:	srli	a0,a4,0x8
4201437a:	mul	a0,a0,s10
4201437e:	srli	a0,a0,0x12
42014380:	mul	a0,a0,s3
42014384:	add	s0,a0,a4
42014388:	add	a4,s0,s3
4201438c:	slli	a0,a4,0x10
42014390:	bltz	a0,42014396 <pq_slipstream::mlkem::encrypt+0x3b6>
42014394:	mv	s0,a4
42014396:	lbu	a0,0(t4)
4201439a:	srli	a5,a5,0x4
4201439c:	slli	a0,a0,0x4
4201439e:	or	a0,a0,a5
420143a0:	sltu	a4,a0,t0
420143a4:	addi	a4,a4,-1
420143a6:	lhu	a5,0(a1)
420143aa:	and	a4,a4,s3
420143ae:	add	a0,a0,a4
420143b0:	and	t5,a0,t1
420143b4:	mul	a0,a5,t5
420143b8:	srli	a4,a0,0x8
420143bc:	mul	a4,a4,s10
420143c0:	srli	a4,a4,0x12
420143c2:	mul	a4,a4,s3
420143c6:	add	a0,a0,a4
420143c8:	add	s1,a0,s3
420143cc:	slli	a4,s1,0x10
420143d0:	bltz	a4,420143d6 <pq_slipstream::mlkem::encrypt+0x3f6>
420143d4:	mv	a0,s1
420143d6:	lhu	a4,0(a3)
420143da:	and	a0,a0,t1
420143de:	mul	a0,a0,a4
420143e2:	srli	a4,a0,0x8
420143e6:	mul	a4,a4,s10
420143ea:	srli	a4,a4,0x12
420143ec:	mul	a4,a4,s3
420143f0:	add	a0,a0,a4
420143f2:	add	s1,a0,s3
420143f6:	slli	a4,s1,0x10
420143fa:	bgez	a4,4201448e <pq_slipstream::mlkem::encrypt+0x4ae>
420143fe:	add	s0,s0,a0
42014400:	add	s1,s0,s3
42014404:	slli	a4,s1,0x10
42014408:	bgez	a4,4201449c <pq_slipstream::mlkem::encrypt+0x4bc>
4201440c:	add	a4,a6,a2
42014410:	lh	a0,-2(a4)
42014414:	add	a0,a0,s0
42014416:	add	s0,a0,s3
4201441a:	slli	s1,s0,0x10
4201441e:	bltz	s1,42014424 <pq_slipstream::mlkem::encrypt+0x444>
42014422:	mv	a0,s0
42014424:	mul	s1,a5,t3
42014428:	srli	a5,s1,0x8
4201442c:	mul	a5,a5,s10
42014430:	srli	a5,a5,0x12
42014432:	mul	a5,a5,s3
42014436:	add	s1,s1,a5
42014438:	add	a5,s1,s3
4201443c:	slli	s0,a5,0x10
42014440:	sh	a0,-2(a4)
42014444:	bltz	s0,4201444a <pq_slipstream::mlkem::encrypt+0x46a>
42014448:	mv	s1,a5
4201444a:	mul	a0,t2,t5
4201444e:	srli	a5,a0,0x8
42014452:	mul	a5,a5,s10
42014456:	srli	a5,a5,0x12
42014458:	mul	a5,a5,s3
4201445c:	add	a0,a0,a5
4201445e:	add	s0,a0,s3
42014462:	slli	a5,s0,0x10
42014466:	bgez	a5,420144b4 <pq_slipstream::mlkem::encrypt+0x4d4>
4201446a:	add	a5,a0,s1
4201446e:	add	s1,a5,s3
42014472:	slli	a0,s1,0x10
42014476:	bgez	a0,420144c4 <pq_slipstream::mlkem::encrypt+0x4e4>
4201447a:	lh	a0,0(a4)
4201447e:	add	a5,a5,a0
42014480:	add	s1,a5,s3
42014484:	slli	a0,s1,0x10
42014488:	bltz	a0,4201433e <pq_slipstream::mlkem::encrypt+0x35e>
4201448c:	j	420144d8 <pq_slipstream::mlkem::encrypt+0x4f8>
4201448e:	add	s0,s0,s1
42014490:	add	s1,s0,s3
42014494:	slli	a4,s1,0x10
42014498:	bltz	a4,4201440c <pq_slipstream::mlkem::encrypt+0x42c>
4201449c:	add	a4,a6,a2
420144a0:	lh	a0,-2(a4)
420144a4:	add	a0,a0,s1
420144a6:	add	s0,a0,s3
420144aa:	slli	s1,s0,0x10
420144ae:	bgez	s1,42014422 <pq_slipstream::mlkem::encrypt+0x442>
420144b2:	j	42014424 <pq_slipstream::mlkem::encrypt+0x444>
420144b4:	add	a5,s0,s1
420144b8:	add	s1,a5,s3
420144bc:	slli	a0,s1,0x10
420144c0:	bltz	a0,4201447a <pq_slipstream::mlkem::encrypt+0x49a>
420144c4:	lh	a0,0(a4)
420144c8:	add	a5,s1,a0
420144cc:	add	s1,a5,s3
420144d0:	slli	a0,s1,0x10
420144d4:	bltz	a0,4201433e <pq_slipstream::mlkem::encrypt+0x35e>
420144d8:	mv	a5,s1
420144da:	j	4201433e <pq_slipstream::mlkem::encrypt+0x35e>
420144dc:	addi	a0,sp,1028
420144e0:	addi	s1,sp,1028
420144e4:	auipc	ra,0xffffe
420144e8:	jalr	844(ra) # 42012830 <pq_slipstream::mlkem::inverse_ntt>
420144ec:	addi	a0,sp,1028
420144f0:	li	a2,32
420144f4:	li	a3,4
420144f6:	li	a4,2
420144f8:	mv	a1,s5
420144fa:	auipc	ra,0x0
420144fe:	jalr	252(ra) # 420145f6 <pq_slipstream::mlkem::add_noise>
42014502:	li	a0,0
42014504:	li	a1,1665
42014508:	li	a2,256
4201450c:	j	4201451a <pq_slipstream::mlkem::encrypt+0x53a>
4201450e:	addi	a0,a0,1
42014510:	sh	a3,0(s1)
42014514:	addi	s1,s1,2
42014516:	beq	a0,a2,42014548 <pq_slipstream::mlkem::encrypt+0x568>
4201451a:	srli	a3,a0,0x3
4201451e:	add	a3,a3,s9
42014520:	lbu	a3,0(a3)
42014524:	andi	a4,a0,7
42014528:	lh	a5,0(s1)
4201452c:	srl	a3,a3,a4
42014530:	andi	a3,a3,1
42014532:	mul	a3,a3,a1
42014536:	add	a3,a3,a5
42014538:	add	a4,a3,s3
4201453c:	slli	a5,a4,0x10
42014540:	bltz	a5,4201450e <pq_slipstream::mlkem::encrypt+0x52e>
42014544:	mv	a3,a4
42014546:	j	4201450e <pq_slipstream::mlkem::encrypt+0x52e>
42014548:	li	a2,640
4201454c:	addi	a3,sp,1028
42014550:	li	a4,4
42014552:	addi	s2,sp,1028
42014556:	mv	a0,s4
42014558:	mv	a1,s8
4201455a:	auipc	ra,0xffff7
4201455e:	jalr	1706(ra) # 4200bc04 <<pq_slipstream::mlkem::CipherSink>::encode>
42014562:	addi	a0,sp,4
42014564:	li	a2,512
42014568:	li	a1,0
4201456a:	auipc	ra,0xfdfec
4201456e:	jalr	-534(ra) # 40000354 <memset>
42014572:	li	s3,256
42014576:	addi	a0,sp,4
42014578:	sw	a0,1540(sp)
4201457c:	sw	s3,1544(sp)
42014580:	addi	s0,sp,1540
42014584:	li	a2,512
42014588:	addi	s1,sp,516
4201458a:	mv	a0,s1
4201458c:	li	a1,0
4201458e:	auipc	ra,0xfdfec
42014592:	jalr	-570(ra) # 40000354 <memset>
42014596:	sw	s1,1540(sp)
4201459a:	sw	s3,1544(sp)
4201459e:	addi	a0,sp,1028
420145a2:	li	a2,512
420145a6:	li	a1,0
420145a8:	auipc	ra,0xfdfec
420145ac:	jalr	-596(ra) # 40000354 <memset>
420145b0:	sw	s2,1540(sp)
420145b4:	sw	s3,1544(sp)
420145b8:	addi	a0,sp,1540
420145bc:	lw	ra,1596(sp)
420145c0:	lw	s0,1592(sp)
420145c4:	lw	s1,1588(sp)
420145c8:	lw	s2,1584(sp)
420145cc:	lw	s3,1580(sp)
420145d0:	lw	s4,1576(sp)
420145d4:	lw	s5,1572(sp)
420145d8:	lw	s6,1568(sp)
420145dc:	lw	s7,1564(sp)
420145e0:	lw	s8,1560(sp)
420145e4:	lw	s9,1556(sp)
420145e8:	lw	s10,1552(sp)
420145ec:	lw	s11,1548(sp)
420145f0:	addi	sp,sp,1600
420145f4:	ret

42015ab4 <pq_slipstream::primitives::aead::aead_open>:
42015ab4:	addi	sp,sp,-144
42015ab6:	sw	ra,140(sp)
42015ab8:	sw	s0,136(sp)
42015aba:	sw	s1,132(sp)
42015abc:	sw	s2,128(sp)
42015abe:	sw	s3,124(sp)
42015ac0:	sw	s4,120(sp)
42015ac2:	sw	s5,116(sp)
42015ac4:	sw	s6,112(sp)
42015ac6:	sw	s7,108(sp)
42015ac8:	sw	s8,104(sp)
42015aca:	sw	s9,100(sp)
42015acc:	sw	s10,96(sp)
42015ace:	sw	s11,92(sp)
42015ad0:	mv	s4,a6
42015ad2:	mv	s5,a5
42015ad4:	mv	s8,a4
42015ad6:	mv	a4,a3
42015ad8:	mv	a3,a2
42015ada:	mv	s2,a1
42015adc:	mv	s3,a0
42015ade:	addi	a0,sp,4
42015ae0:	mv	a1,s3
42015ae2:	mv	a2,s2
42015ae4:	mv	a5,s8
42015ae6:	mv	a6,s5
42015ae8:	auipc	ra,0x0
42015aec:	jalr	-1288(ra) # 420155e0 <pq_slipstream::primitives::aead::tag>
42015af0:	lbu	a0,4(sp)
42015af4:	lbu	a6,5(sp)
42015af8:	lbu	a7,6(sp)
42015afc:	lbu	t0,7(sp)
42015b00:	lbu	a4,0(s4)
42015b04:	lbu	t1,1(s4)
42015b08:	lbu	t3,2(s4)
42015b0c:	lbu	t2,3(s4)
42015b10:	lbu	t5,8(sp)
42015b14:	lbu	t4,9(sp)
42015b18:	lbu	s7,10(sp)
42015b1c:	lbu	s10,11(sp)
42015b20:	lbu	s0,4(s4)
42015b24:	lbu	s1,5(s4)
42015b28:	lbu	a2,6(s4)
42015b2c:	lbu	a1,7(s4)
42015b30:	xor	t6,a4,a0
42015b34:	lbu	a4,12(sp)
42015b38:	lbu	s6,13(sp)
42015b3c:	lbu	s9,14(sp)
42015b40:	lbu	s11,15(sp)
42015b44:	xor	a6,t1,a6
42015b48:	xor	a7,t3,a7
42015b4c:	xor	t0,t2,t0
42015b50:	xor	t1,s0,t5
42015b54:	lbu	s0,8(s4)
42015b58:	lbu	a0,9(s4)
42015b5c:	lbu	a5,10(s4)
42015b60:	lbu	a3,11(s4)
42015b64:	xor	t3,s1,t4
42015b68:	xor	t2,a2,s7
42015b6c:	xor	t4,a1,s10
42015b70:	xor	t5,s0,a4
42015b74:	lbu	s7,16(sp)
42015b78:	lbu	a2,17(sp)
42015b7c:	lbu	s1,18(sp)
42015b80:	lbu	a1,19(sp)
42015b84:	xor	s10,a0,s6
42015b88:	xor	s6,a5,s9
42015b8c:	xor	a3,a3,s11
42015b90:	lbu	a4,12(s4)
42015b94:	lbu	a5,13(s4)
42015b98:	lbu	s0,14(s4)
42015b9c:	lbu	a0,15(s4)
42015ba0:	xor	a4,a4,s7
42015ba4:	xor	a2,a2,a5
42015ba6:	xor	s0,s0,s1
42015ba8:	xor	s4,a0,a1
42015bac:	or	a1,a6,t6
42015bb0:	or	a5,t0,a7
42015bb4:	or	s1,t3,t1
42015bb8:	or	a0,t5,t4
42015bbc:	or	a3,a3,a4
42015bbe:	or	a1,a1,a5
42015bc0:	or	a4,t2,s1
42015bc4:	or	a0,s10,a0
42015bc8:	or	a2,a2,a3
42015bca:	or	a1,a1,a4
42015bcc:	or	a0,s6,a0
42015bd0:	or	a2,a2,s0
42015bd2:	or	a0,a0,a1
42015bd4:	or	a1,s4,a2
42015bd8:	or	a0,a0,a1
42015bda:	sb	a0,3(sp)
42015bde:	addi	a0,sp,3
42015be2:	lbu	a0,3(sp)
42015be6:	beqz	a0,42015c0a <pq_slipstream::primitives::aead::aead_open+0x156>
42015be8:	li	s4,1
42015bea:	mv	a0,s4
42015bec:	lw	ra,140(sp)
42015bee:	lw	s0,136(sp)
42015bf0:	lw	s1,132(sp)
42015bf2:	lw	s2,128(sp)
42015bf4:	lw	s3,124(sp)
42015bf6:	lw	s4,120(sp)
42015bf8:	lw	s5,116(sp)
42015bfa:	lw	s6,112(sp)
42015bfc:	lw	s7,108(sp)
42015bfe:	lw	s8,104(sp)
42015c00:	lw	s9,100(sp)
42015c02:	lw	s10,96(sp)
42015c04:	lw	s11,92(sp)
42015c06:	addi	sp,sp,144
42015c08:	ret
42015c0a:	li	s4,255
42015c0e:	beqz	s5,42015bea <pq_slipstream::primitives::aead::aead_open+0x136>
42015c12:	li	s7,0
42015c14:	addi	s6,sp,20
42015c18:	j	42015c20 <pq_slipstream::primitives::aead::aead_open+0x16c>
42015c1a:	mv	s8,s9
42015c1c:	beqz	s5,42015bea <pq_slipstream::primitives::aead::aead_open+0x136>
42015c20:	li	s0,64
42015c24:	mv	s1,s5
42015c26:	bltu	s5,s0,42015c2e <pq_slipstream::primitives::aead::aead_open+0x17a>
42015c2a:	li	s1,64
42015c2e:	add	s9,s8,s1
42015c32:	sub	s5,s5,s1
42015c36:	addi	s7,s7,1
42015c38:	mv	a0,s6
42015c3a:	mv	a1,s3
42015c3c:	mv	a2,s7
42015c3e:	mv	a3,s2
42015c40:	auipc	ra,0xfffff
42015c44:	jalr	914(ra) # 42014fd2 <pq_slipstream::primitives::aead::chacha_block>
42015c48:	sw	zero,84(sp)
42015c4a:	sw	zero,88(sp)
42015c4c:	mv	a0,s6
42015c4e:	beqz	s0,42015c1a <pq_slipstream::primitives::aead::aead_open+0x166>
42015c50:	lbu	a1,0(a0)
42015c54:	lbu	a2,0(s8)
42015c58:	addi	s1,s1,-1
42015c5a:	xor	a1,a1,a2
42015c5c:	sb	a1,0(s8)
42015c60:	addi	s8,s8,1
42015c62:	addi	a0,a0,1
42015c64:	addi	s0,s0,-1
42015c66:	bnez	s1,42015c4e <pq_slipstream::primitives::aead::aead_open+0x19a>
42015c68:	j	42015c1a <pq_slipstream::primitives::aead::aead_open+0x166>

