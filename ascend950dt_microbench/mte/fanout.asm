
fanout.o:	file format elf64-hiipu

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
     134:				02004880	MOV		X0, PARA_BASE
     138:				07c10000	MOVK 		X0, #0, #3
     13c:				08080020	ADDI 	X4, X0, #32
     140:				0c824200	LDP.b32 	X1, X4, [X4], #0
     144:				0cca0190	LDP.b64 	X5, X3, [X0], #8
     148:				1cd20000	LD_IO.b64 		X9, [X0], #0, #0
     14c:				0810002c	ADDI 	X8, X0, #44
     150:				0c848400	LDP.b32 	X2, X8, [X8], #0
     154:				1ccc0018	LD_IO.b64 		X6, [X0], #24, #0
     158:				1c800028	LD_IO.b32 		X0, [X0], #40, #0
     15c:				020e3880	MOV		X7, CTRL
     160:				07140006	MOVI 		X10, #6
     164:				02cea400	SBITSET0.b64  	X7, X10
     168:				07140007	MOVI 		X10, #7
     16c:				02cea400	SBITSET0.b64  	X7, X10
     170:				07140008	MOVI 		X10, #8
     174:				02cea400	SBITSET0.b64  	X7, X10
     178:				02067900	MOV		CTRL, X7
     17c:				020e3880	MOV		X7, CTRL
     180:				07140038	MOVI 		X10, #56
     184:				02cea400	SBITSET0.b64  	X7, X10
     188:				02067900	MOV		CTRL, X7
     18c:				07140000	MOVI 		X10, #0
     190:				020e3880	MOV		X7, CTRL
     194:				07d50001	MOVK 		X10, #1, #3
     198:				00ce750a	AND.b64  	X7, X7, X10
     19c:				07140008	MOVI 		X10, #8
     1a0:				07d51000	MOVK 		X10, #4096, #3
     1a4:				00ce750b	OR.b64  	X7, X7, X10
     1a8:				02067900	MOV		CTRL, X7
     1ac:				070e0001	MOVI 		X7, #1
     1b0:				020e7080	NEG.s64 	X7, X7
     1b4:				15c70033	MOVEMASK 	MASK[1], X7 <testPeer$local+0x1>
     1b8:				15c70013	MOVEMASK 	MASK[0], X7 <testPeer$local>
     1bc:				070e0001	MOVI 		X7, #1
     1c0:				074f0020	MOVK 		X7, #32, #1
     1c4:				02e07900	MOV		LOOP_SIZE_UBTOOUT, X7
     1c8:				02d27900	MOV		LOOP_SIZE_OUTTOUB, X7
     1cc:				070e0024	MOVI 		X7, #36
     1d0:				02b47900	MOV		ST_ATOMIC_CFG, X7
     1d4:				020e1880	MOV		X7, BLOCKID
     1d8:				0295f880	MOV		X10, SUBBLOCKDIM
     1dc:				000ea383	MUL.s64 	X7, X10, X7
     1e0:				02d40880	MOV		X10, SUBBLOCKID
     1e4:				000e7501	ADD.s64 	X7, X7, X10
     1e8:				02947a00	ZEROEXT.u32 	X10, X7
     1ec:				02164800	MOV 		X11, X4
     1f0:				02d60201	SHLI.b64 	X11, #1
     1f4:				0296ba00	ZEROEXT.u32 	X11, X11
     1f8:				0040b53e	CMP.GT.u64	X11, X10
     1fc:				0056a206	REM.u64 	X11, X10, X4
     200:				00c65189	SEL.b64  	X3, X5, X3
     204:				0040a22e	CMP.LT.u64	X10, X4
     208:				000ab083	MUL.s64 	X5, X11, X1
     20c:				00c69189	SEL.b64  	X3, X9, X3
     210:				00127083	MUL.s64 	X9, X7, X1
     214:				028a5a00	ZEROEXT.u32 	X5, X5
     218:				00063281	ADD.s64 	X3, X3, X5
     21c:				028a9a00	ZEROEXT.u32 	X5, X9
     220:				02922980	SIGNEXT.s32 	X9, X2
     224:				07140002	MOVI 		X10, #2
     228:				000a6281	ADD.s64 	X5, X6, X5
     22c:				0000952e	CMP.LT.s64	X9, X10
     230:				40200002	JUMPCI 		#568 <bench$local+0x148>
     234:				40000009	JUMPI 		#600 <bench$local+0x168>
     238:				07140000	MOVI 		X10, #0
     23c:				0000953e	CMP.GT.s64	X9, X10
     240:				4020000e	JUMPCI 		#632 <bench$local+0x188>
     244:				0000250e	CMP.EQ.s64	X2, X10
     248:				402000c3	JUMPCI 		#1364 <bench$local+0x464>
     24c:				41c00000	DSB 		#0 <testPeer$local>
     250:				40300000	DCI
     254:				41600000	END
     258:				07100003	MOVI 		X8, #3
     25c:				0000942e	CMP.LT.s64	X9, X8
     260:				40200019	JUMPCI 		#708 <bench$local+0x1d4>
     264:				02922980	SIGNEXT.s32 	X9, X2
     268:				07100005	MOVI 		X8, #5
     26c:				0000942e	CMP.LT.s64	X9, X8
     270:				40200002	JUMPCI 		#632 <bench$local+0x188>
     274:				4000006e	JUMPI 		#1068 <bench$local+0x33c>
     278:				0710ffff	MOVI 		X8, #65535
     27c:				0751001f	MOVK 		X8, #31, #1
     280:				00d0140a	AND.b64  	X8, X1, X8
     284:				02d00219	SHLI.b64 	X8, #25
     288:				07120004	MOVI 		X9, #4
     28c:				02d09440	SBITSET1.b64  	X8, X9
     290:				07120000	MOVI 		X9, #0
     294:				74925424	MOV_OUT_TO_UB_ALIGN_V2.b8	[X9], [X5], X8, X9
     298:				40a212a4	SET_FLAG.MTE2.MTE3  	X9 <testPeer$local+0x4>
     29c:				40c212a4	WAIT_FLAG.MTE2.MTE3  	X9 <testPeer$local+0x4>
     2a0:				02922980	SIGNEXT.s32 	X9, X2
     2a4:				07140003	MOVI 		X10, #3
     2a8:				0000952e	CMP.LT.s64	X9, X10
     2ac:				40200002	JUMPCI 		#692 <bench$local+0x1c4>
     2b0:				4000002f	JUMPI 		#876 <bench$local+0x27c>
     2b4:				07120002	MOVI 		X9, #2
     2b8:				0000248e	CMP.EQ.s64	X2, X9
     2bc:				40200002	JUMPCI 		#708 <bench$local+0x1d4>
     2c0:				4000008c	JUMPI 		#1264 <bench$local+0x400>
     2c4:				07100000	MOVI 		X8, #0
     2c8:				0000041e	CMP.NE.s64	X0, X8
     2cc:				40200002	JUMPCI 		#724 <bench$local+0x1e4>
     2d0:				4000004b	JUMPI 		#1020 <bench$local+0x30c>
     2d4:				0712ffff	MOVI 		X9, #65535
     2d8:				0753001f	MOVK 		X9, #31, #1
     2dc:				00d2148a	AND.b64  	X9, X1, X9
     2e0:				02d20219	SHLI.b64 	X9, #25
     2e4:				07140004	MOVI 		X10, #4
     2e8:				02d2a440	SBITSET1.b64  	X9, X10
     2ec:				00144083	MUL.s64 	X10, X4, X1
     2f0:				07160000	MOVI 		X11, #0
     2f4:				02180800	MOV 		X12, X0
     2f8:				029aba00	ZEROEXT.u32 	X13, X11
     2fc:				001a3681	ADD.s64 	X13, X3, X13
     300:				7490d4a0	MOV_OUT_TO_UB_ALIGN_V2.b8	[X8], [X13], X9, X8
     304:				40a212a0	SET_FLAG.MTE2.MTE3  	X8 <testPeer$local+0x4>
     308:				0898c001	SUBI 	X12, X12, #1
     30c:				40c212a0	WAIT_FLAG.MTE2.MTE3  	X8 <testPeer$local+0x4>
     310:				0016b501	ADD.s64 	X11, X11, X10
     314:				0000c41e	CMP.NE.s64	X12, X8
     318:				40a21620	SET_FLAG.MTE3.MTE2  	X8 <testPeer$local+0x5>
     31c:				40c21620	WAIT_FLAG.MTE3.MTE2  	X8 <testPeer$local+0x5>
     320:				4020fff6	JUMPCI 		#760 <bench$local+0x208>
     324:				0710ffe0	MOVI 		X8, #65504
     328:				02ce0205	SHLI.b64 	X7, #5
     32c:				0751ffff	MOVK 		X8, #65535, #1
     330:				00ce740a	AND.b64  	X7, X7, X8
     334:				000c6381	ADD.s64 	X6, X6, X7
     338:				070e0010	MOVI 		X7, #16
     33c:				074f4000	MOVK 		X7, #16384, #1
     340:				07100000	MOVI 		X8, #0
     344:				74cc83a0	MOV_UB_TO_OUT_ALIGN_V2	[X6], [X8], X7, X8
     348:				028c2980	SIGNEXT.s32 	X6, X2
     34c:				070e0004	MOVI 		X7, #4
     350:				000063ae	CMP.LT.s64	X6, X7
     354:				40200002	JUMPCI 		#860 <bench$local+0x26c>
     358:				40000038	JUMPI 		#1080 <bench$local+0x348>
     35c:				070c0003	MOVI 		X6, #3
     360:				0000231e	CMP.NE.s64	X2, X6
     364:				4020ffba	JUMPCI 		#588 <bench$local+0x15c>
     368:				40000005	JUMPI 		#892 <bench$local+0x28c>
     36c:				070c0004	MOVI 		X6, #4
     370:				0000932e	CMP.LT.s64	X9, X6
     374:				40200002	JUMPCI 		#892 <bench$local+0x28c>
     378:				40000034	JUMPI 		#1096 <bench$local+0x358>
     37c:				070c0000	MOVI 		X6, #0
     380:				0000030e	CMP.EQ.s64	X0, X6
     384:				4020ffb2	JUMPCI 		#588 <bench$local+0x15c>
     388:				070effff	MOVI 		X7, #65535
     38c:				074f001f	MOVK 		X7, #31, #1
     390:				00ce138a	AND.b64  	X7, X1, X7
     394:				02ce0219	SHLI.b64 	X7, #25
     398:				07100004	MOVI 		X8, #4
     39c:				02ce8440	SBITSET1.b64  	X7, X8
     3a0:				00104083	MUL.s64 	X8, X4, X1
     3a4:				07120000	MOVI 		X9, #0
     3a8:				02140800	MOV 		X10, X0
     3ac:				02969a00	ZEROEXT.u32 	X11, X9
     3b0:				00163581	ADD.s64 	X11, X3, X11
     3b4:				74d66398	MOV_UB_TO_OUT_ALIGN_V2	[X11], [X6], X7, X6
     3b8:				40a21618	SET_FLAG.MTE3.MTE2  	X6 <testPeer$local+0x5>
     3bc:				0894a001	SUBI 	X10, X10, #1
     3c0:				40c21618	WAIT_FLAG.MTE3.MTE2  	X6 <testPeer$local+0x5>
     3c4:				00129401	ADD.s64 	X9, X9, X8
     3c8:				0000a31e	CMP.NE.s64	X10, X6
     3cc:				40a21298	SET_FLAG.MTE2.MTE3  	X6 <testPeer$local+0x4>
     3d0:				40c21298	WAIT_FLAG.MTE2.MTE3  	X6 <testPeer$local+0x4>
     3d4:				4020fff6	JUMPCI 		#940 <bench$local+0x2bc>
     3d8:				028e2980	SIGNEXT.s32 	X7, X2
     3dc:				070c0005	MOVI 		X6, #5
     3e0:				0000732e	CMP.LT.s64	X7, X6
     3e4:				40200002	JUMPCI 		#1004 <bench$local+0x2fc>
     3e8:				4000008e	JUMPI 		#1568 <bench$local+0x530>
     3ec:				070c0004	MOVI 		X6, #4
     3f0:				0000231e	CMP.NE.s64	X2, X6
     3f4:				4020ff96	JUMPCI 		#588 <bench$local+0x15c>
     3f8:				40000014	JUMPI 		#1096 <bench$local+0x358>
     3fc:				0700ffe0	MOVI 		X0, #65504
     400:				02ce0205	SHLI.b64 	X7, #5
     404:				0741ffff	MOVK 		X0, #65535, #1
     408:				00c0700a	AND.b64  	X0, X7, X0
     40c:				07020010	MOVI 		X1, #16
     410:				00006001	ADD.s64 	X0, X6, X0
     414:				07434000	MOVK 		X1, #16384, #1
     418:				07040000	MOVI 		X2, #0
     41c:				74c02088	MOV_UB_TO_OUT_ALIGN_V2	[X0], [X2], X1, X2
     420:				41c00000	DSB 		#0 <testPeer$local>
     424:				40300000	DCI
     428:				41600000	END
     42c:				0000240e	CMP.EQ.s64	X2, X8
     430:				4020007f	JUMPCI 		#1580 <bench$local+0x53c>
     434:				4000ff86	JUMPI 		#588 <bench$local+0x15c>
     438:				070e0005	MOVI 		X7, #5
     43c:				000063ae	CMP.LT.s64	X6, X7
     440:				40200002	JUMPCI 		#1096 <bench$local+0x358>
     444:				40000074	JUMPI 		#1556 <bench$local+0x524>
     448:				070c0000	MOVI 		X6, #0
     44c:				0000031e	CMP.NE.s64	X0, X6
     450:				40200002	JUMPCI 		#1112 <bench$local+0x368>
     454:				40000034	JUMPI 		#1316 <bench$local+0x434>
     458:				070effff	MOVI 		X7, #65535
     45c:				074f001f	MOVK 		X7, #31, #1
     460:				00ce138a	AND.b64  	X7, X1, X7
     464:				02ce0219	SHLI.b64 	X7, #25
     468:				07100004	MOVI 		X8, #4
     46c:				02ce8440	SBITSET1.b64  	X7, X8
     470:				00024083	MUL.s64 	X1, X4, X1
     474:				07080010	MOVI 		X4, #16
     478:				07100000	MOVI 		X8, #0
     47c:				07494000	MOVK 		X4, #16384, #1
     480:				07510001	MOVK 		X8, #1, #1
     484:				07120000	MOVI 		X9, #0
     488:				02140800	MOV 		X10, X0
     48c:				02969a00	ZEROEXT.u32 	X11, X9
     490:				00163581	ADD.s64 	X11, X3, X11
     494:				74d66398	MOV_UB_TO_OUT_ALIGN_V2	[X11], [X6], X7, X6
     498:				40a21618	SET_FLAG.MTE3.MTE2  	X6 <testPeer$local+0x5>
     49c:				40c21618	WAIT_FLAG.MTE3.MTE2  	X6 <testPeer$local+0x5>
     4a0:				0894a001	SUBI 	X10, X10, #1
     4a4:				7490b218	MOV_OUT_TO_UB_ALIGN_V2.b8	[X8], [X11], X4, X6
     4a8:				00129081	ADD.s64 	X9, X9, X1
     4ac:				0000a31e	CMP.NE.s64	X10, X6
     4b0:				40a21298	SET_FLAG.MTE2.MTE3  	X6 <testPeer$local+0x4>
     4b4:				40c21298	WAIT_FLAG.MTE2.MTE3  	X6 <testPeer$local+0x4>
     4b8:				4020fff5	JUMPCI 		#1164 <bench$local+0x39c>
     4bc:				07020000	MOVI 		X1, #0
     4c0:				07430080	MOVK 		X1, #128, #1
     4c4:				00025081	ADD.s64 	X1, X5, X1
     4c8:				070a0005	MOVI 		X5, #5
     4cc:				07080010	MOVI 		X4, #16
     4d0:				0000228e	CMP.EQ.s64	X2, X5
     4d4:				07040000	MOVI 		X2, #0
     4d8:				07060000	MOVI 		X3, #0
     4dc:				07494000	MOVK 		X4, #16384, #1
     4e0:				07450001	MOVK 		X2, #1, #1
     4e4:				74c2220c	MOV_UB_TO_OUT_ALIGN_V2	[X1], [X2], X4, X3
     4e8:				40200054	JUMPCI 		#1592 <bench$local+0x548>
     4ec:				4000ff58	JUMPI 		#588 <bench$local+0x15c>
     4f0:				07040000	MOVI 		X2, #0
     4f4:				0000010e	CMP.EQ.s64	X0, X2
     4f8:				4020ff55	JUMPCI 		#588 <bench$local+0x15c>
     4fc:				00024083	MUL.s64 	X1, X4, X1
     500:				07080000	MOVI 		X4, #0
     504:				028a4a00	ZEROEXT.u32 	X5, X4
     508:				08800001	SUBI 	X0, X0, #1
     50c:				000a3281	ADD.s64 	X5, X3, X5
     510:				00084081	ADD.s64 	X4, X4, X1
     514:				0000010e	CMP.EQ.s64	X0, X2
     518:				74ca2408	MOV_UB_TO_OUT_ALIGN_V2	[X5], [X2], X8, X2
     51c:				4020ff4c	JUMPCI 		#588 <bench$local+0x15c>
     520:				4000fff9	JUMPI 		#1284 <bench$local+0x414>
     524:				07000000	MOVI 		X0, #0
     528:				07410080	MOVK 		X0, #128, #1
     52c:				07040010	MOVI 		X2, #16
     530:				07060000	MOVI 		X3, #0
     534:				00005001	ADD.s64 	X0, X5, X0
     538:				07020000	MOVI 		X1, #0
     53c:				07454000	MOVK 		X2, #16384, #1
     540:				07470001	MOVK 		X3, #1, #1
     544:				74c03104	MOV_UB_TO_OUT_ALIGN_V2	[X0], [X3], X2, X1
     548:				41c00000	DSB 		#0 <testPeer$local>
     54c:				40300000	DCI
     550:				41600000	END
     554:				07040000	MOVI 		X2, #0
     558:				0000010e	CMP.EQ.s64	X0, X2
     55c:				4020001c	JUMPCI 		#1484 <bench$local+0x4dc>
     560:				070affff	MOVI 		X5, #65535
     564:				074b001f	MOVK 		X5, #31, #1
     568:				00ca128a	AND.b64  	X5, X1, X5
     56c:				02ca0219	SHLI.b64 	X5, #25
     570:				07120004	MOVI 		X9, #4
     574:				00084083	MUL.s64 	X4, X4, X1
     578:				02ca9440	SBITSET1.b64  	X5, X9
     57c:				07120000	MOVI 		X9, #0
     580:				07140000	MOVI 		X10, #0
     584:				02160800	MOV 		X11, X0
     588:				40000007	JUMPI 		#1444 <bench$local+0x4b4>
     58c:				0896b001	SUBI 	X11, X11, #1
     590:				0014a201	ADD.s64 	X10, X10, X4
     594:				08129001	ADDI 	X9, X9, #1
     598:				0000b11e	CMP.NE.s64	X11, X2
     59c:				40200002	JUMPCI 		#1444 <bench$local+0x4b4>
     5a0:				4000000b	JUMPI 		#1484 <bench$local+0x4dc>
     5a4:				00d8940a	AND.b64  	X12, X9, X8
     5a8:				001ac083	MUL.s64 	X13, X12, X1
     5ac:				029caa00	ZEROEXT.u32 	X14, X10
     5b0:				029ada00	ZEROEXT.u32 	X13, X13
     5b4:				001c3701	ADD.s64 	X14, X3, X14
     5b8:				0000c41e	CMP.NE.s64	X12, X8
     5bc:				749ae288	MOV_OUT_TO_UB_ALIGN_V2.b8	[X13], [X14], X5, X2
     5c0:				4020fff3	JUMPCI 		#1420 <bench$local+0x49c>
     5c4:				40e01000	BAR.MTE2 <testPeer$local+0x4>
     5c8:				4000fff1	JUMPI 		#1420 <bench$local+0x49c>
     5cc:				08800001	SUBI 	X0, X0, #1
     5d0:				0706ffe0	MOVI 		X3, #65504
     5d4:				00c0040a	AND.b64  	X0, X0, X8
     5d8:				02ce0205	SHLI.b64 	X7, #5
     5dc:				0747ffff	MOVK 		X3, #65535, #1
     5e0:				00000083	MUL.s64 	X0, X0, X1
     5e4:				07040000	MOVI 		X2, #0
     5e8:				00c6718a	AND.b64  	X3, X7, X3
     5ec:				00026181	ADD.s64 	X1, X6, X3
     5f0:				07060010	MOVI 		X3, #16
     5f4:				40a21288	SET_FLAG.MTE2.MTE3  	X2 <testPeer$local+0x4>
     5f8:				02800a00	ZEROEXT.u32 	X0, X0
     5fc:				07474000	MOVK 		X3, #16384, #1
     600:				40c21288	WAIT_FLAG.MTE2.MTE3  	X2 <testPeer$local+0x4>
     604:				74c20188	MOV_UB_TO_OUT_ALIGN_V2	[X1], [X0], X3, X2
     608:				41c00000	DSB 		#0 <testPeer$local>
     60c:				40300000	DCI
     610:				41600000	END
     614:				0000238e	CMP.EQ.s64	X2, X7
     618:				40200005	JUMPCI 		#1580 <bench$local+0x53c>
     61c:				4000ff0c	JUMPI 		#588 <bench$local+0x15c>
     620:				0000230e	CMP.EQ.s64	X2, X6
     624:				40200002	JUMPCI 		#1580 <bench$local+0x53c>
     628:				4000ff09	JUMPI 		#588 <bench$local+0x15c>
     62c:				07020000	MOVI 		X1, #0
     630:				0000008e	CMP.EQ.s64	X0, X1
     634:				4020ff06	JUMPCI 		#588 <bench$local+0x15c>
     638:				07020000	MOVI 		X1, #0
     63c:				08800001	SUBI 	X0, X0, #1
     640:				40a21604	SET_FLAG.MTE3.MTE2  	X1 <testPeer$local+0x5>
     644:				02840a00	ZEROEXT.u32 	X2, X0
     648:				40c21604	WAIT_FLAG.MTE3.MTE2  	X1 <testPeer$local+0x5>
     64c:				0000209e	CMP.NE.s64	X2, X1
     650:				40a21284	SET_FLAG.MTE2.MTE3  	X1 <testPeer$local+0x4>
     654:				40c21284	WAIT_FLAG.MTE2.MTE3  	X1 <testPeer$local+0x4>
     658:				4020fff9	JUMPCI 		#1596 <bench$local+0x54c>
     65c:				4000fefc	JUMPI 		#588 <bench$local+0x15c>
     660:				41400000	NOP
     664:				41400000	NOP
