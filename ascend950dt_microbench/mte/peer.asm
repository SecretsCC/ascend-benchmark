
peer.o:	file format elf64-hiipu

Disassembly of section .text:

0000000000000000 <testPeer$local>:
       0:				02004880	MOV		X0, PARA_BASE
       4:				07c10000	MOVK 		X0, #0, #3
       8:				08c00000	DC_PRELOADI	[X0], #0
       c:				073afea0	MOVI 		X29, #65184
      10:				077b000f	MOVK 		X29, #15, #1
      14:				029e3880	MOV		X15, SYS_VA_BASE
      18:				02224880	MOV		X17, PARA_BASE
      1c:				003bd781	ADD.s64 	X29, X29, X15
      20:				021f0880	MOV		X15, COREID
      24:				07207fff	MOVI 		X16, #32767
      28:				026202b4	SHRI.u64 	X17, #52
      2c:				00def80a	AND.b64  	X15, X15, X16
      30:				08231002	ADDI 	X17, X17, #2
      34:				02e2020e	SHLI.b64 	X17, #14
      38:				081ef001	ADDI 	X15, X15, #1
      3c:				003af884	MADD.s64 	X29, X15, X17
      40:				083dd788	ADDI 	X30, X29, #1928
      44:				02004880	MOV		X0, PARA_BASE
      48:				07c10000	MOVK 		X0, #0, #3
      4c:				0cc20000	LDP.b64 	X1, X0, [X0], #0
      50:				02043880	MOV		X2, CTRL
      54:				07060006	MOVI 		X3, #6
      58:				02c43400	SBITSET0.b64  	X2, X3
      5c:				07060007	MOVI 		X3, #7
      60:				02c43400	SBITSET0.b64  	X2, X3
      64:				07060008	MOVI 		X3, #8
      68:				02c43400	SBITSET0.b64  	X2, X3
      6c:				02062900	MOV		CTRL, X2
      70:				02043880	MOV		X2, CTRL
      74:				07060038	MOVI 		X3, #56
      78:				02c43400	SBITSET0.b64  	X2, X3
      7c:				02062900	MOV		CTRL, X2
      80:				07060000	MOVI 		X3, #0
      84:				02043880	MOV		X2, CTRL
      88:				07c70001	MOVK 		X3, #1, #3
      8c:				00c4218a	AND.b64  	X2, X2, X3
      90:				07060008	MOVI 		X3, #8
      94:				07c71000	MOVK 		X3, #4096, #3
      98:				00c4218b	OR.b64  	X2, X2, X3
      9c:				02062900	MOV		CTRL, X2
      a0:				07040001	MOVI 		X2, #1
      a4:				02042080	NEG.s64 	X2, X2
      a8:				15c20033	MOVEMASK 	MASK[1], X2 <testPeer$local+0x1>
      ac:				15c20013	MOVEMASK 	MASK[0], X2 <testPeer$local>
      b0:				07040001	MOVI 		X2, #1
      b4:				07450020	MOVK 		X2, #32, #1
      b8:				02e02900	MOV		LOOP_SIZE_UBTOOUT, X2
      bc:				02d22900	MOV		LOOP_SIZE_OUTTOUB, X2
      c0:				07040024	MOVI 		X2, #36
      c4:				02b42900	MOV		ST_ATOMIC_CFG, X2
      c8:				07040010	MOVI 		X2, #16
      cc:				07850040	MOVK 		X2, #64, #2
      d0:				07060000	MOVI 		X3, #0
      d4:				7486110c	MOV_OUT_TO_UB_ALIGN_V2.b8	[X3], [X1], X2, X3
      d8:				40a2128c	SET_FLAG.MTE2.MTE3  	X3 <testPeer$local+0x4>
      dc:				40c2128c	WAIT_FLAG.MTE2.MTE3  	X3 <testPeer$local+0x4>
      e0:				74c0310c	MOV_UB_TO_OUT_ALIGN_V2	[X0], [X3], X2, X3
      e4:				41c00000	DSB 		#0 <testPeer$local>
      e8:				40300000	DCI
      ec:				41600000	END

00000000000000f0 <bench$local>:
      f0:				02004880	MOV		X0, PARA_BASE
      f4:				07c10000	MOVK 		X0, #0, #3
      f8:				08c00000	DC_PRELOADI	[X0], #0
      fc:				073afe80	MOVI 		X29, #65152
     100:				077b000f	MOVK 		X29, #15, #1
     104:				029e3880	MOV		X15, SYS_VA_BASE
     108:				02224880	MOV		X17, PARA_BASE
     10c:				003bd781	ADD.s64 	X29, X29, X15
     110:				021f0880	MOV		X15, COREID
     114:				07207fff	MOVI 		X16, #32767
     118:				026202b4	SHRI.u64 	X17, #52
     11c:				00def80a	AND.b64  	X15, X15, X16
     120:				08231002	ADDI 	X17, X17, #2
     124:				02e2020e	SHLI.b64 	X17, #14
     128:				081ef001	ADDI 	X15, X15, #1
     12c:				003af884	MADD.s64 	X29, X15, X17
     130:				083dd788	ADDI 	X30, X29, #1928
     134:				02044880	MOV		X2, PARA_BASE
     138:				07c50000	MOVK 		X2, #0, #3
     13c:				1c822010	LD_IO.b32 		X1, [X2], #16, #0
     140:				0cca2300	LDP.b64 	X5, X6, [X2], #0
     144:				0c862438	LDP.b32 	X3, X8, [X2], #28
     148:				0c882028	LDP.b32 	X4, X0, [X2], #20
     14c:				02043880	MOV		X2, CTRL
     150:				070e0006	MOVI 		X7, #6
     154:				02c47400	SBITSET0.b64  	X2, X7
     158:				070e0007	MOVI 		X7, #7
     15c:				02c47400	SBITSET0.b64  	X2, X7
     160:				070e0008	MOVI 		X7, #8
     164:				02c47400	SBITSET0.b64  	X2, X7
     168:				02062900	MOV		CTRL, X2
     16c:				02043880	MOV		X2, CTRL
     170:				070e0038	MOVI 		X7, #56
     174:				02c47400	SBITSET0.b64  	X2, X7
     178:				02062900	MOV		CTRL, X2
     17c:				070e0000	MOVI 		X7, #0
     180:				02043880	MOV		X2, CTRL
     184:				07cf0001	MOVK 		X7, #1, #3
     188:				00c4238a	AND.b64  	X2, X2, X7
     18c:				070e0008	MOVI 		X7, #8
     190:				07cf1000	MOVK 		X7, #4096, #3
     194:				00c4238b	OR.b64  	X2, X2, X7
     198:				02062900	MOV		CTRL, X2
     19c:				07040001	MOVI 		X2, #1
     1a0:				02042080	NEG.s64 	X2, X2
     1a4:				15c20033	MOVEMASK 	MASK[1], X2 <testPeer$local+0x1>
     1a8:				15c20013	MOVEMASK 	MASK[0], X2 <testPeer$local>
     1ac:				07040001	MOVI 		X2, #1
     1b0:				07450020	MOVK 		X2, #32, #1
     1b4:				02e02900	MOV		LOOP_SIZE_UBTOOUT, X2
     1b8:				02d22900	MOV		LOOP_SIZE_OUTTOUB, X2
     1bc:				07040024	MOVI 		X2, #36
     1c0:				02b42900	MOV		ST_ATOMIC_CFG, X2
     1c4:				02041880	MOV		X2, BLOCKID
     1c8:				028ff880	MOV		X7, SUBBLOCKDIM
     1cc:				00047103	MUL.s64 	X2, X7, X2
     1d0:				02ce0880	MOV		X7, SUBBLOCKID
     1d4:				000e2381	ADD.s64 	X7, X2, X7
     1d8:				07140002	MOVI 		X10, #2
     1dc:				00047083	MUL.s64 	X2, X7, X1
     1e0:				02922a00	ZEROEXT.u32 	X9, X2
     1e4:				00045481	ADD.s64 	X2, X5, X9
     1e8:				000a6481	ADD.s64 	X5, X6, X9
     1ec:				02923980	SIGNEXT.s32 	X9, X3
     1f0:				0000952e	CMP.LT.s64	X9, X10
     1f4:				40200002	JUMPCI 		#508 <bench$local+0x10c>
     1f8:				40000009	JUMPI 		#540 <bench$local+0x12c>
     1fc:				07140000	MOVI 		X10, #0
     200:				0000953e	CMP.GT.s64	X9, X10
     204:				4020000e	JUMPCI 		#572 <bench$local+0x14c>
     208:				0000350e	CMP.EQ.s64	X3, X10
     20c:				402000c3	JUMPCI 		#1304 <bench$local+0x428>
     210:				41c00000	DSB 		#0 <testPeer$local>
     214:				40300000	DCI
     218:				41600000	END
     21c:				07100003	MOVI 		X8, #3
     220:				0000942e	CMP.LT.s64	X9, X8
     224:				40200019	JUMPCI 		#648 <bench$local+0x198>
     228:				02923980	SIGNEXT.s32 	X9, X3
     22c:				07100005	MOVI 		X8, #5
     230:				0000942e	CMP.LT.s64	X9, X8
     234:				40200002	JUMPCI 		#572 <bench$local+0x14c>
     238:				4000006e	JUMPI 		#1008 <bench$local+0x300>
     23c:				0710ffff	MOVI 		X8, #65535
     240:				0751001f	MOVK 		X8, #31, #1
     244:				00d0140a	AND.b64  	X8, X1, X8
     248:				02d00219	SHLI.b64 	X8, #25
     24c:				07120004	MOVI 		X9, #4
     250:				02d09440	SBITSET1.b64  	X8, X9
     254:				07120000	MOVI 		X9, #0
     258:				74925424	MOV_OUT_TO_UB_ALIGN_V2.b8	[X9], [X5], X8, X9
     25c:				40a212a4	SET_FLAG.MTE2.MTE3  	X9 <testPeer$local+0x4>
     260:				40c212a4	WAIT_FLAG.MTE2.MTE3  	X9 <testPeer$local+0x4>
     264:				02923980	SIGNEXT.s32 	X9, X3
     268:				07140003	MOVI 		X10, #3
     26c:				0000952e	CMP.LT.s64	X9, X10
     270:				40200002	JUMPCI 		#632 <bench$local+0x188>
     274:				4000002f	JUMPI 		#816 <bench$local+0x240>
     278:				07120002	MOVI 		X9, #2
     27c:				0000348e	CMP.EQ.s64	X3, X9
     280:				40200002	JUMPCI 		#648 <bench$local+0x198>
     284:				4000008c	JUMPI 		#1204 <bench$local+0x3c4>
     288:				07100000	MOVI 		X8, #0
     28c:				0000041e	CMP.NE.s64	X0, X8
     290:				40200002	JUMPCI 		#664 <bench$local+0x1a8>
     294:				4000004b	JUMPI 		#960 <bench$local+0x2d0>
     298:				0712ffff	MOVI 		X9, #65535
     29c:				0753001f	MOVK 		X9, #31, #1
     2a0:				00d2148a	AND.b64  	X9, X1, X9
     2a4:				02d20219	SHLI.b64 	X9, #25
     2a8:				07140004	MOVI 		X10, #4
     2ac:				02d2a440	SBITSET1.b64  	X9, X10
     2b0:				00144083	MUL.s64 	X10, X4, X1
     2b4:				07160000	MOVI 		X11, #0
     2b8:				02180800	MOV 		X12, X0
     2bc:				029aba00	ZEROEXT.u32 	X13, X11
     2c0:				001a2681	ADD.s64 	X13, X2, X13
     2c4:				7490d4a0	MOV_OUT_TO_UB_ALIGN_V2.b8	[X8], [X13], X9, X8
     2c8:				40a212a0	SET_FLAG.MTE2.MTE3  	X8 <testPeer$local+0x4>
     2cc:				0898c001	SUBI 	X12, X12, #1
     2d0:				40c212a0	WAIT_FLAG.MTE2.MTE3  	X8 <testPeer$local+0x4>
     2d4:				0016b501	ADD.s64 	X11, X11, X10
     2d8:				0000c41e	CMP.NE.s64	X12, X8
     2dc:				40a21620	SET_FLAG.MTE3.MTE2  	X8 <testPeer$local+0x5>
     2e0:				40c21620	WAIT_FLAG.MTE3.MTE2  	X8 <testPeer$local+0x5>
     2e4:				4020fff6	JUMPCI 		#700 <bench$local+0x1cc>
     2e8:				0710ffe0	MOVI 		X8, #65504
     2ec:				02ce0205	SHLI.b64 	X7, #5
     2f0:				0751ffff	MOVK 		X8, #65535, #1
     2f4:				00ce740a	AND.b64  	X7, X7, X8
     2f8:				000c6381	ADD.s64 	X6, X6, X7
     2fc:				070e0010	MOVI 		X7, #16
     300:				074f4000	MOVK 		X7, #16384, #1
     304:				07100000	MOVI 		X8, #0
     308:				74cc83a0	MOV_UB_TO_OUT_ALIGN_V2	[X6], [X8], X7, X8
     30c:				028c3980	SIGNEXT.s32 	X6, X3
     310:				070e0004	MOVI 		X7, #4
     314:				000063ae	CMP.LT.s64	X6, X7
     318:				40200002	JUMPCI 		#800 <bench$local+0x230>
     31c:				40000038	JUMPI 		#1020 <bench$local+0x30c>
     320:				070c0003	MOVI 		X6, #3
     324:				0000331e	CMP.NE.s64	X3, X6
     328:				4020ffba	JUMPCI 		#528 <bench$local+0x120>
     32c:				40000005	JUMPI 		#832 <bench$local+0x250>
     330:				070c0004	MOVI 		X6, #4
     334:				0000932e	CMP.LT.s64	X9, X6
     338:				40200002	JUMPCI 		#832 <bench$local+0x250>
     33c:				40000034	JUMPI 		#1036 <bench$local+0x31c>
     340:				070c0000	MOVI 		X6, #0
     344:				0000030e	CMP.EQ.s64	X0, X6
     348:				4020ffb2	JUMPCI 		#528 <bench$local+0x120>
     34c:				070effff	MOVI 		X7, #65535
     350:				074f001f	MOVK 		X7, #31, #1
     354:				00ce138a	AND.b64  	X7, X1, X7
     358:				02ce0219	SHLI.b64 	X7, #25
     35c:				07100004	MOVI 		X8, #4
     360:				02ce8440	SBITSET1.b64  	X7, X8
     364:				00104083	MUL.s64 	X8, X4, X1
     368:				07120000	MOVI 		X9, #0
     36c:				02140800	MOV 		X10, X0
     370:				02969a00	ZEROEXT.u32 	X11, X9
     374:				00162581	ADD.s64 	X11, X2, X11
     378:				74d66398	MOV_UB_TO_OUT_ALIGN_V2	[X11], [X6], X7, X6
     37c:				40a21618	SET_FLAG.MTE3.MTE2  	X6 <testPeer$local+0x5>
     380:				0894a001	SUBI 	X10, X10, #1
     384:				40c21618	WAIT_FLAG.MTE3.MTE2  	X6 <testPeer$local+0x5>
     388:				00129401	ADD.s64 	X9, X9, X8
     38c:				0000a31e	CMP.NE.s64	X10, X6
     390:				40a21298	SET_FLAG.MTE2.MTE3  	X6 <testPeer$local+0x4>
     394:				40c21298	WAIT_FLAG.MTE2.MTE3  	X6 <testPeer$local+0x4>
     398:				4020fff6	JUMPCI 		#880 <bench$local+0x280>
     39c:				028e3980	SIGNEXT.s32 	X7, X3
     3a0:				070c0005	MOVI 		X6, #5
     3a4:				0000732e	CMP.LT.s64	X7, X6
     3a8:				40200002	JUMPCI 		#944 <bench$local+0x2c0>
     3ac:				4000008e	JUMPI 		#1508 <bench$local+0x4f4>
     3b0:				070c0004	MOVI 		X6, #4
     3b4:				0000331e	CMP.NE.s64	X3, X6
     3b8:				4020ff96	JUMPCI 		#528 <bench$local+0x120>
     3bc:				40000014	JUMPI 		#1036 <bench$local+0x31c>
     3c0:				0700ffe0	MOVI 		X0, #65504
     3c4:				02ce0205	SHLI.b64 	X7, #5
     3c8:				0741ffff	MOVK 		X0, #65535, #1
     3cc:				00c0700a	AND.b64  	X0, X7, X0
     3d0:				07020010	MOVI 		X1, #16
     3d4:				00006001	ADD.s64 	X0, X6, X0
     3d8:				07434000	MOVK 		X1, #16384, #1
     3dc:				07040000	MOVI 		X2, #0
     3e0:				74c02088	MOV_UB_TO_OUT_ALIGN_V2	[X0], [X2], X1, X2
     3e4:				41c00000	DSB 		#0 <testPeer$local>
     3e8:				40300000	DCI
     3ec:				41600000	END
     3f0:				0000340e	CMP.EQ.s64	X3, X8
     3f4:				4020007f	JUMPCI 		#1520 <bench$local+0x500>
     3f8:				4000ff86	JUMPI 		#528 <bench$local+0x120>
     3fc:				070e0005	MOVI 		X7, #5
     400:				000063ae	CMP.LT.s64	X6, X7
     404:				40200002	JUMPCI 		#1036 <bench$local+0x31c>
     408:				40000074	JUMPI 		#1496 <bench$local+0x4e8>
     40c:				070c0000	MOVI 		X6, #0
     410:				0000031e	CMP.NE.s64	X0, X6
     414:				40200002	JUMPCI 		#1052 <bench$local+0x32c>
     418:				40000034	JUMPI 		#1256 <bench$local+0x3f8>
     41c:				070effff	MOVI 		X7, #65535
     420:				074f001f	MOVK 		X7, #31, #1
     424:				00ce138a	AND.b64  	X7, X1, X7
     428:				02ce0219	SHLI.b64 	X7, #25
     42c:				07100004	MOVI 		X8, #4
     430:				02ce8440	SBITSET1.b64  	X7, X8
     434:				00024083	MUL.s64 	X1, X4, X1
     438:				07080010	MOVI 		X4, #16
     43c:				07100000	MOVI 		X8, #0
     440:				07494000	MOVK 		X4, #16384, #1
     444:				07510001	MOVK 		X8, #1, #1
     448:				07120000	MOVI 		X9, #0
     44c:				02140800	MOV 		X10, X0
     450:				02969a00	ZEROEXT.u32 	X11, X9
     454:				00162581	ADD.s64 	X11, X2, X11
     458:				74d66398	MOV_UB_TO_OUT_ALIGN_V2	[X11], [X6], X7, X6
     45c:				40a21618	SET_FLAG.MTE3.MTE2  	X6 <testPeer$local+0x5>
     460:				40c21618	WAIT_FLAG.MTE3.MTE2  	X6 <testPeer$local+0x5>
     464:				0894a001	SUBI 	X10, X10, #1
     468:				7490b218	MOV_OUT_TO_UB_ALIGN_V2.b8	[X8], [X11], X4, X6
     46c:				00129081	ADD.s64 	X9, X9, X1
     470:				0000a31e	CMP.NE.s64	X10, X6
     474:				40a21298	SET_FLAG.MTE2.MTE3  	X6 <testPeer$local+0x4>
     478:				40c21298	WAIT_FLAG.MTE2.MTE3  	X6 <testPeer$local+0x4>
     47c:				4020fff5	JUMPCI 		#1104 <bench$local+0x360>
     480:				07020000	MOVI 		X1, #0
     484:				07430080	MOVK 		X1, #128, #1
     488:				00025081	ADD.s64 	X1, X5, X1
     48c:				070a0005	MOVI 		X5, #5
     490:				07080010	MOVI 		X4, #16
     494:				0000328e	CMP.EQ.s64	X3, X5
     498:				07060000	MOVI 		X3, #0
     49c:				07040000	MOVI 		X2, #0
     4a0:				07494000	MOVK 		X4, #16384, #1
     4a4:				07470001	MOVK 		X3, #1, #1
     4a8:				74c23208	MOV_UB_TO_OUT_ALIGN_V2	[X1], [X3], X4, X2
     4ac:				40200054	JUMPCI 		#1532 <bench$local+0x50c>
     4b0:				4000ff58	JUMPI 		#528 <bench$local+0x120>
     4b4:				07060000	MOVI 		X3, #0
     4b8:				0000018e	CMP.EQ.s64	X0, X3
     4bc:				4020ff55	JUMPCI 		#528 <bench$local+0x120>
     4c0:				00024083	MUL.s64 	X1, X4, X1
     4c4:				07080000	MOVI 		X4, #0
     4c8:				028a4a00	ZEROEXT.u32 	X5, X4
     4cc:				08800001	SUBI 	X0, X0, #1
     4d0:				000a2281	ADD.s64 	X5, X2, X5
     4d4:				00084081	ADD.s64 	X4, X4, X1
     4d8:				0000018e	CMP.EQ.s64	X0, X3
     4dc:				74ca340c	MOV_UB_TO_OUT_ALIGN_V2	[X5], [X3], X8, X3
     4e0:				4020ff4c	JUMPCI 		#528 <bench$local+0x120>
     4e4:				4000fff9	JUMPI 		#1224 <bench$local+0x3d8>
     4e8:				07000000	MOVI 		X0, #0
     4ec:				07410080	MOVK 		X0, #128, #1
     4f0:				07040010	MOVI 		X2, #16
     4f4:				07060000	MOVI 		X3, #0
     4f8:				00005001	ADD.s64 	X0, X5, X0
     4fc:				07020000	MOVI 		X1, #0
     500:				07454000	MOVK 		X2, #16384, #1
     504:				07470001	MOVK 		X3, #1, #1
     508:				74c03104	MOV_UB_TO_OUT_ALIGN_V2	[X0], [X3], X2, X1
     50c:				41c00000	DSB 		#0 <testPeer$local>
     510:				40300000	DCI
     514:				41600000	END
     518:				07060000	MOVI 		X3, #0
     51c:				0000018e	CMP.EQ.s64	X0, X3
     520:				4020001c	JUMPCI 		#1424 <bench$local+0x4a0>
     524:				070affff	MOVI 		X5, #65535
     528:				074b001f	MOVK 		X5, #31, #1
     52c:				00ca128a	AND.b64  	X5, X1, X5
     530:				02ca0219	SHLI.b64 	X5, #25
     534:				07120004	MOVI 		X9, #4
     538:				00084083	MUL.s64 	X4, X4, X1
     53c:				02ca9440	SBITSET1.b64  	X5, X9
     540:				07120000	MOVI 		X9, #0
     544:				07140000	MOVI 		X10, #0
     548:				02160800	MOV 		X11, X0
     54c:				40000007	JUMPI 		#1384 <bench$local+0x478>
     550:				0896b001	SUBI 	X11, X11, #1
     554:				0014a201	ADD.s64 	X10, X10, X4
     558:				08129001	ADDI 	X9, X9, #1
     55c:				0000b19e	CMP.NE.s64	X11, X3
     560:				40200002	JUMPCI 		#1384 <bench$local+0x478>
     564:				4000000b	JUMPI 		#1424 <bench$local+0x4a0>
     568:				00d8940a	AND.b64  	X12, X9, X8
     56c:				001ac083	MUL.s64 	X13, X12, X1
     570:				029caa00	ZEROEXT.u32 	X14, X10
     574:				029ada00	ZEROEXT.u32 	X13, X13
     578:				001c2701	ADD.s64 	X14, X2, X14
     57c:				0000c41e	CMP.NE.s64	X12, X8
     580:				749ae28c	MOV_OUT_TO_UB_ALIGN_V2.b8	[X13], [X14], X5, X3
     584:				4020fff3	JUMPCI 		#1360 <bench$local+0x460>
     588:				40e01000	BAR.MTE2 <testPeer$local+0x4>
     58c:				4000fff1	JUMPI 		#1360 <bench$local+0x460>
     590:				08800001	SUBI 	X0, X0, #1
     594:				0706ffe0	MOVI 		X3, #65504
     598:				00c0040a	AND.b64  	X0, X0, X8
     59c:				02ce0205	SHLI.b64 	X7, #5
     5a0:				0747ffff	MOVK 		X3, #65535, #1
     5a4:				00000083	MUL.s64 	X0, X0, X1
     5a8:				07040000	MOVI 		X2, #0
     5ac:				00c6718a	AND.b64  	X3, X7, X3
     5b0:				00026181	ADD.s64 	X1, X6, X3
     5b4:				07060010	MOVI 		X3, #16
     5b8:				40a21288	SET_FLAG.MTE2.MTE3  	X2 <testPeer$local+0x4>
     5bc:				02800a00	ZEROEXT.u32 	X0, X0
     5c0:				07474000	MOVK 		X3, #16384, #1
     5c4:				40c21288	WAIT_FLAG.MTE2.MTE3  	X2 <testPeer$local+0x4>
     5c8:				74c20188	MOV_UB_TO_OUT_ALIGN_V2	[X1], [X0], X3, X2
     5cc:				41c00000	DSB 		#0 <testPeer$local>
     5d0:				40300000	DCI
     5d4:				41600000	END
     5d8:				0000338e	CMP.EQ.s64	X3, X7
     5dc:				40200005	JUMPCI 		#1520 <bench$local+0x500>
     5e0:				4000ff0c	JUMPI 		#528 <bench$local+0x120>
     5e4:				0000330e	CMP.EQ.s64	X3, X6
     5e8:				40200002	JUMPCI 		#1520 <bench$local+0x500>
     5ec:				4000ff09	JUMPI 		#528 <bench$local+0x120>
     5f0:				07020000	MOVI 		X1, #0
     5f4:				0000008e	CMP.EQ.s64	X0, X1
     5f8:				4020ff06	JUMPCI 		#528 <bench$local+0x120>
     5fc:				07020000	MOVI 		X1, #0
     600:				08800001	SUBI 	X0, X0, #1
     604:				40a21604	SET_FLAG.MTE3.MTE2  	X1 <testPeer$local+0x5>
     608:				02840a00	ZEROEXT.u32 	X2, X0
     60c:				40c21604	WAIT_FLAG.MTE3.MTE2  	X1 <testPeer$local+0x5>
     610:				0000209e	CMP.NE.s64	X2, X1
     614:				40a21284	SET_FLAG.MTE2.MTE3  	X1 <testPeer$local+0x4>
     618:				40c21284	WAIT_FLAG.MTE2.MTE3  	X1 <testPeer$local+0x4>
     61c:				4020fff9	JUMPCI 		#1536 <bench$local+0x510>
     620:				4000fefc	JUMPI 		#528 <bench$local+0x120>
     624:				41400000	NOP
