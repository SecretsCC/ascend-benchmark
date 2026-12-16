
vector_ops.o:	file format elf64-hiipu

Disassembly of section .text:

0000000000000000 <micro$local>:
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
      40:				083dd780	ADDI 	X30, X29, #1920
      44:				02024880	MOV		X1, PARA_BASE
      48:				07c30000	MOVK 		X1, #0, #3
      4c:				0c8a1020	LDP.b32 	X5, X0, [X1], #16
      50:				1c881018	LD_IO.b32 		X4, [X1], #24, #0
      54:				0ccc1080	LDP.b64 	X6, X1, [X1], #0
      58:				02043880	MOV		X2, CTRL
      5c:				07060006	MOVI 		X3, #6
      60:				02c43400	SBITSET0.b64  	X2, X3
      64:				07060007	MOVI 		X3, #7
      68:				02c43400	SBITSET0.b64  	X2, X3
      6c:				07060008	MOVI 		X3, #8
      70:				02c43400	SBITSET0.b64  	X2, X3
      74:				02062900	MOV		CTRL, X2
      78:				02043880	MOV		X2, CTRL
      7c:				07060038	MOVI 		X3, #56
      80:				02c43400	SBITSET0.b64  	X2, X3
      84:				02062900	MOV		CTRL, X2
      88:				07060000	MOVI 		X3, #0
      8c:				02043880	MOV		X2, CTRL
      90:				07c70001	MOVK 		X3, #1, #3
      94:				00c4218a	AND.b64  	X2, X2, X3
      98:				07060008	MOVI 		X3, #8
      9c:				07c71000	MOVK 		X3, #4096, #3
      a0:				00c4218b	OR.b64  	X2, X2, X3
      a4:				02062900	MOV		CTRL, X2
      a8:				07040001	MOVI 		X2, #1
      ac:				02042080	NEG.s64 	X2, X2
      b0:				15c20033	MOVEMASK 	MASK[1], X2 <micro$local+0x1>
      b4:				15c20013	MOVEMASK 	MASK[0], X2 <micro$local>
      b8:				07040001	MOVI 		X2, #1
      bc:				07450020	MOVK 		X2, #32, #1
      c0:				02e02900	MOV		LOOP_SIZE_UBTOOUT, X2
      c4:				02d22900	MOV		LOOP_SIZE_OUTTOUB, X2
      c8:				07040024	MOVI 		X2, #36
      cc:				02b42900	MOV		ST_ATOMIC_CFG, X2
      d0:				07040001	MOVI 		X2, #1
      d4:				07c5f000	MOVK 		X2, #61440, #3
      d8:				070e0000	MOVI 		X7, #0
      dc:				02042080	NEG.s64 	X2, X2
      e0:				07cff000	MOVK 		X7, #61440, #3
      e4:				07121200	MOVI 		X9, #4608
      e8:				07d30012	MOVK 		X9, #18, #3
      ec:				00d0610a	AND.b64  	X8, X6, X2
      f0:				00cc638a	AND.b64  	X6, X6, X7
      f4:				070e0010	MOVI 		X7, #16
      f8:				078f0024	MOVK 		X7, #36, #2
      fc:				07cf0400	MOVK 		X7, #1024, #3
     100:				0285f880	MOV		X2, SUBBLOCKDIM
     104:				00cc638b	OR.b64  	X6, X6, X7
     108:				070e0000	MOVI 		X7, #0
     10c:				02c60880	MOV		X3, SUBBLOCKID
     110:				748e8326	MOV_OUT_TO_UB_ALIGN_V2.b32	[X7], [X8], X6, X9
     114:				07100001	MOVI 		X8, #1
     118:				000c040f	CMPN.EQ.s64	X6, X0, X8
     11c:				0012538f	CMPN.EQ.s64	X9, X5, X7
     120:				00cc930a	AND.b64  	X6, X9, X6
     124:				0000641e	CMP.NE.s64	X6, X8
     128:				40a2109c	SET_FLAG.MTE2.V  	X7 <micro$local+0x4>
     12c:				15c72000	WAIT_FLAG_V.MTE2 	X7 <micro$local+0x4>
     130:				40200014	JUMPCI 		#384 <micro$local+0x180>
     134:				02124800	MOV 		X9, X4
     138:				07100000	MOVI 		X8, #0
     13c:				02d20210	SHLI.b64 	X9, #16
     140:				07912000	MOVK 		X8, #8192, #2
     144:				02127c0f	INSERT 		X9, X7, #0, #15
     148:				02107c1f	INSERT 		X8, X7, #0, #31
     14c:				02d20220	SHLI.b64 	X9, #32
     150:				070e000e	MOVI 		X7, #14
     154:				02127c1f	INSERT 		X9, X7, #0, #31
     158:				43128420	PUSH_PB 	X9, X8, X8, X8
     15c:				020e0880	MOV		X7, PC
     160:				07100c5e	MOVI 		X8, #3166
     164:				41400000	NOP
     168:				41400000	NOP
     16c:				02d00202	SHLI.b64 	X8, #2
     170:				00108381	ADD.s64 	X8, X8, X7
     174:			15e001a515480000	VF 		X8, #13
     17c:				4000001d	JUMPI 		#496 <micro$local+0x1f0>
     180:				07100002	MOVI 		X8, #2
     184:				0000539e	CMP.NE.s64	X5, X7
     188:				402004fb	JUMPCI 		#5492 <micro$local+0x1574>
     18c:				0000041e	CMP.NE.s64	X0, X8
     190:				402004f9	JUMPCI 		#5492 <micro$local+0x1574>
     194:				07100000	MOVI 		X8, #0
     198:				070e2000	MOVI 		X7, #8192
     19c:				07912100	MOVK 		X8, #8448, #2
     1a0:				02144800	MOV 		X10, X4
     1a4:				02107c1f	INSERT 		X8, X7, #0, #31
     1a8:				070e0000	MOVI 		X7, #0
     1ac:				07120000	MOVI 		X9, #0
     1b0:				02d40210	SHLI.b64 	X10, #16
     1b4:				07930100	MOVK 		X9, #256, #2
     1b8:				02147c0f	INSERT 		X10, X7, #0, #15
     1bc:				02127c1f	INSERT 		X9, X7, #0, #31
     1c0:				02d40220	SHLI.b64 	X10, #32
     1c4:				070e003e	MOVI 		X7, #62
     1c8:				02147c1f	INSERT 		X10, X7, #0, #31
     1cc:				43149420	PUSH_PB 	X10, X9, X8, X8
     1d0:				020e0880	MOV		X7, PC
     1d4:				07100c2a	MOVI 		X8, #3114
     1d8:				41400000	NOP
     1dc:				41400000	NOP
     1e0:				02d00202	SHLI.b64 	X8, #2
     1e4:				00108381	ADD.s64 	X8, X8, X7
     1e8:			15e002e515480000	VF 		X8, #23
     1f0:				070e0001	MOVI 		X7, #1
     1f4:				00cc638c	XOR.b64  	X6, X6, X7
     1f8:				07100000	MOVI 		X8, #0
     1fc:				070e0000	MOVI 		X7, #0
     200:				07160000	MOVI 		X11, #0
     204:				07120004	MOVI 		X9, #4
     208:				0014548f	CMPN.EQ.s64	X10, X5, X9
     20c:				07120000	MOVI 		X9, #0
     210:				0000648e	CMP.EQ.s64	X6, X9
     214:				4020001a	JUMPCI 		#636 <micro$local+0x27c>
     218:				0000a48e	CMP.EQ.s64	X10, X9
     21c:				40200018	JUMPCI 		#636 <micro$local+0x27c>
     220:				07180000	MOVI 		X12, #0
     224:				07122000	MOVI 		X9, #8192
     228:				07992100	MOVK 		X12, #8448, #2
     22c:				021c4800	MOV 		X14, X4
     230:				02189c1f	INSERT 		X12, X9, #0, #31
     234:				07120000	MOVI 		X9, #0
     238:				071a0000	MOVI 		X13, #0
     23c:				02dc0210	SHLI.b64 	X14, #16
     240:				079b0100	MOVK 		X13, #256, #2
     244:				021c9c0f	INSERT 		X14, X9, #0, #15
     248:				021a9c1f	INSERT 		X13, X9, #0, #31
     24c:				02dc0220	SHLI.b64 	X14, #32
     250:				0712003e	MOVI 		X9, #62
     254:				021c9c1f	INSERT 		X14, X9, #0, #31
     258:				431cd630	PUSH_PB 	X14, X13, X12, X12
     25c:				02120880	MOV		X9, PC
     260:				07180e20	MOVI 		X12, #3616
     264:				41400000	NOP
     268:				41400000	NOP
     26c:				02d80202	SHLI.b64 	X12, #2
     270:				0018c481	ADD.s64 	X12, X12, X9
     274:			15e002e5154c0000	VF 		X12, #23
     27c:				00d8750a	AND.b64  	X12, X7, X10
     280:				07120001	MOVI 		X9, #1
     284:				0000c49e	CMP.NE.s64	X12, X9
     288:				40200070	JUMPCI 		#1096 <micro$local+0x448>
     28c:				071a0000	MOVI 		X13, #0
     290:				07182000	MOVI 		X12, #8192
     294:				079b2100	MOVK 		X13, #8448, #2
     298:				071c0000	MOVI 		X14, #0
     29c:				021acc1f	INSERT 		X13, X12, #0, #31
     2a0:				07180200	MOVI 		X12, #512
     2a4:				079d0300	MOVK 		X14, #768, #2
     2a8:				02204800	MOV 		X16, X4
     2ac:				021ccc1f	INSERT 		X14, X12, #0, #31
     2b0:				07180000	MOVI 		X12, #0
     2b4:				071e0000	MOVI 		X15, #0
     2b8:				02e00210	SHLI.b64 	X16, #16
     2bc:				079f0100	MOVK 		X15, #256, #2
     2c0:				0220cc0f	INSERT 		X16, X12, #0, #15
     2c4:				021ecc1f	INSERT 		X15, X12, #0, #31
     2c8:				02e00220	SHLI.b64 	X16, #32
     2cc:				071803fe	MOVI 		X12, #1022
     2d0:				0220cc1f	INSERT 		X16, X12, #0, #31
     2d4:				4320f734	PUSH_PB 	X16, X15, X14, X13
     2d8:				071a0000	MOVI 		X13, #0
     2dc:				07182200	MOVI 		X12, #8704
     2e0:				079b2300	MOVK 		X13, #8960, #2
     2e4:				021acc1f	INSERT 		X13, X12, #0, #31
     2e8:				431ad6b4	PUSH_PB 	X13, X13, X13, X13
     2ec:				02180880	MOV		X12, PC
     2f0:				071a0e13	MOVI 		X13, #3603
     2f4:				41400000	NOP
     2f8:				41400000	NOP
     2fc:				02da0202	SHLI.b64 	X13, #2
     300:				001ad601	ADD.s64 	X13, X13, X12
     304:			15e00565154d0000	VF 		X13, #43
     30c:				00d8850a	AND.b64  	X12, X8, X10
     310:				0000c49e	CMP.NE.s64	X12, X9
     314:				40200002	JUMPCI 		#796 <micro$local+0x31c>
     318:				4000004f	JUMPI 		#1108 <micro$local+0x454>
     31c:				00d4b50a	AND.b64  	X10, X11, X10
     320:				07120001	MOVI 		X9, #1
     324:				0000a49e	CMP.NE.s64	X10, X9
     328:				40200082	JUMPCI 		#1328 <micro$local+0x530>
     32c:				07160000	MOVI 		X11, #0
     330:				07140400	MOVI 		X10, #1024
     334:				07970500	MOVK 		X11, #1280, #2
     338:				07180000	MOVI 		X12, #0
     33c:				0216ac1f	INSERT 		X11, X10, #0, #31
     340:				07140200	MOVI 		X10, #512
     344:				07990300	MOVK 		X12, #768, #2
     348:				071a0000	MOVI 		X13, #0
     34c:				021c4800	MOV 		X14, X4
     350:				0218ac1f	INSERT 		X12, X10, #0, #31
     354:				07140000	MOVI 		X10, #0
     358:				079b0100	MOVK 		X13, #256, #2
     35c:				02dc0210	SHLI.b64 	X14, #16
     360:				021aac1f	INSERT 		X13, X10, #0, #31
     364:				021cac0f	INSERT 		X14, X10, #0, #15
     368:				0714fffe	MOVI 		X10, #65534
     36c:				02dc0220	SHLI.b64 	X14, #32
     370:				075503ff	MOVK 		X10, #1023, #1
     374:				021cac1f	INSERT 		X14, X10, #0, #31
     378:				431cd62c	PUSH_PB 	X14, X13, X12, X11
     37c:				07160000	MOVI 		X11, #0
     380:				07142000	MOVI 		X10, #8192
     384:				07972100	MOVK 		X11, #8448, #2
     388:				07180000	MOVI 		X12, #0
     38c:				0216ac1f	INSERT 		X11, X10, #0, #31
     390:				07140a00	MOVI 		X10, #2560
     394:				07990b00	MOVK 		X12, #2816, #2
     398:				071a0000	MOVI 		X13, #0
     39c:				0218ac1f	INSERT 		X12, X10, #0, #31
     3a0:				07140800	MOVI 		X10, #2048
     3a4:				079b0900	MOVK 		X13, #2304, #2
     3a8:				071c0000	MOVI 		X14, #0
     3ac:				021aac1f	INSERT 		X13, X10, #0, #31
     3b0:				07140600	MOVI 		X10, #1536
     3b4:				079d0700	MOVK 		X14, #1792, #2
     3b8:				021cac1f	INSERT 		X14, X10, #0, #31
     3bc:				431cd62c	PUSH_PB 	X14, X13, X12, X11
     3c0:				07160000	MOVI 		X11, #0
     3c4:				07142800	MOVI 		X10, #10240
     3c8:				07972900	MOVK 		X11, #10496, #2
     3cc:				07180000	MOVI 		X12, #0
     3d0:				0216ac1f	INSERT 		X11, X10, #0, #31
     3d4:				07142600	MOVI 		X10, #9728
     3d8:				07992700	MOVK 		X12, #9984, #2
     3dc:				071a0000	MOVI 		X13, #0
     3e0:				0218ac1f	INSERT 		X12, X10, #0, #31
     3e4:				07142400	MOVI 		X10, #9216
     3e8:				079b2500	MOVK 		X13, #9472, #2
     3ec:				071c0000	MOVI 		X14, #0
     3f0:				021aac1f	INSERT 		X13, X10, #0, #31
     3f4:				07142200	MOVI 		X10, #8704
     3f8:				079d2300	MOVK 		X14, #8960, #2
     3fc:				021cac1f	INSERT 		X14, X10, #0, #31
     400:				431cd62c	PUSH_PB 	X14, X13, X12, X11
     404:				07160000	MOVI 		X11, #0
     408:				07142a00	MOVI 		X10, #10752
     40c:				07972b00	MOVK 		X11, #11008, #2
     410:				0216ac1f	INSERT 		X11, X10, #0, #31
     414:				4316b5ac	PUSH_PB 	X11, X11, X11, X11
     418:				02140880	MOV		X10, PC
     41c:				07161040	MOVI 		X11, #4160
     420:				41400000	NOP
     424:				41400000	NOP
     428:				02d60202	SHLI.b64 	X11, #2
     42c:				0016b501	ADD.s64 	X11, X11, X10
     430:			15e00f65154b0000	VF 		X11, #123
     438:				07140006	MOVI 		X10, #6
     43c:				0000551e	CMP.NE.s64	X5, X10
     440:				4020013d	JUMPCI 		#2356 <micro$local+0x934>
     444:				40000126	JUMPI 		#2268 <micro$local+0x8dc>
     448:				00d8850a	AND.b64  	X12, X8, X10
     44c:				0000c49e	CMP.NE.s64	X12, X9
     450:				4020ffb3	JUMPCI 		#796 <micro$local+0x31c>
     454:				07180000	MOVI 		X12, #0
     458:				07120400	MOVI 		X9, #1024
     45c:				07990500	MOVK 		X12, #1280, #2
     460:				071a0000	MOVI 		X13, #0
     464:				02189c1f	INSERT 		X12, X9, #0, #31
     468:				07120200	MOVI 		X9, #512
     46c:				079b0300	MOVK 		X13, #768, #2
     470:				071c0000	MOVI 		X14, #0
     474:				021e4800	MOV 		X15, X4
     478:				021a9c1f	INSERT 		X13, X9, #0, #31
     47c:				07120000	MOVI 		X9, #0
     480:				079d0100	MOVK 		X14, #256, #2
     484:				02de0210	SHLI.b64 	X15, #16
     488:				021c9c1f	INSERT 		X14, X9, #0, #31
     48c:				021e9c0f	INSERT 		X15, X9, #0, #15
     490:				0712fffe	MOVI 		X9, #65534
     494:				02de0220	SHLI.b64 	X15, #32
     498:				07530003	MOVK 		X9, #3, #1
     49c:				021e9c1f	INSERT 		X15, X9, #0, #31
     4a0:				431ee6b0	PUSH_PB 	X15, X14, X13, X12
     4a4:				07180000	MOVI 		X12, #0
     4a8:				07122400	MOVI 		X9, #9216
     4ac:				07992500	MOVK 		X12, #9472, #2
     4b0:				071a0000	MOVI 		X13, #0
     4b4:				02189c1f	INSERT 		X12, X9, #0, #31
     4b8:				07122200	MOVI 		X9, #8704
     4bc:				079b2300	MOVK 		X13, #8960, #2
     4c0:				071c0000	MOVI 		X14, #0
     4c4:				021a9c1f	INSERT 		X13, X9, #0, #31
     4c8:				07122000	MOVI 		X9, #8192
     4cc:				079d2100	MOVK 		X14, #8448, #2
     4d0:				071e0000	MOVI 		X15, #0
     4d4:				021c9c1f	INSERT 		X14, X9, #0, #31
     4d8:				07120600	MOVI 		X9, #1536
     4dc:				079f0700	MOVK 		X15, #1792, #2
     4e0:				021e9c1f	INSERT 		X15, X9, #0, #31
     4e4:				431ee6b0	PUSH_PB 	X15, X14, X13, X12
     4e8:				07180000	MOVI 		X12, #0
     4ec:				07122600	MOVI 		X9, #9728
     4f0:				07992700	MOVK 		X12, #9984, #2
     4f4:				02189c1f	INSERT 		X12, X9, #0, #31
     4f8:				4318c630	PUSH_PB 	X12, X12, X12, X12
     4fc:				02120880	MOV		X9, PC
     500:				07180dba	MOVI 		X12, #3514
     504:				41400000	NOP
     508:				41400000	NOP
     50c:				02d80202	SHLI.b64 	X12, #2
     510:				0018c481	ADD.s64 	X12, X12, X9
     514:			15e00a65154c0000	VF 		X12, #83
     51c:				00d4b50a	AND.b64  	X10, X11, X10
     520:				07120001	MOVI 		X9, #1
     524:				0000a49e	CMP.NE.s64	X10, X9
     528:				40200002	JUMPCI 		#1328 <micro$local+0x530>
     52c:				4000ff80	JUMPI 		#812 <micro$local+0x32c>
     530:				07140005	MOVI 		X10, #5
     534:				0012550f	CMPN.EQ.s64	X9, X5, X10
     538:				0000551e	CMP.NE.s64	X5, X10
     53c:				40200018	JUMPCI 		#1436 <micro$local+0x59c>
     540:				07140001	MOVI 		X10, #1
     544:				0000051e	CMP.NE.s64	X0, X10
     548:				40200015	JUMPCI 		#1436 <micro$local+0x59c>
     54c:				02184800	MOV 		X12, X4
     550:				07140000	MOVI 		X10, #0
     554:				02d80210	SHLI.b64 	X12, #16
     558:				07121000	MOVI 		X9, #4096
     55c:				0218ac0f	INSERT 		X12, X10, #0, #15
     560:				02149c1f	INSERT 		X10, X9, #0, #31
     564:				02d80220	SHLI.b64 	X12, #32
     568:				0712001e	MOVI 		X9, #30
     56c:				02189c1f	INSERT 		X12, X9, #0, #31
     570:				07122000	MOVI 		X9, #8192
     574:				4318a4a4	PUSH_PB 	X12, X10, X9, X9
     578:				02120880	MOV		X9, PC
     57c:				07140dee	MOVI 		X10, #3566
     580:				41400000	NOP
     584:				41400000	NOP
     588:				02d40202	SHLI.b64 	X10, #2
     58c:				0014a481	ADD.s64 	X10, X10, X9
     590:			15e002c5154a0000	VF 		X10, #22
     598:				07120001	MOVI 		X9, #1
     59c:				00d8648a	AND.b64  	X12, X6, X9
     5a0:				07140001	MOVI 		X10, #1
     5a4:				0000c51e	CMP.NE.s64	X12, X10
     5a8:				4020005b	JUMPCI 		#1812 <micro$local+0x714>
     5ac:				071a0000	MOVI 		X13, #0
     5b0:				021e4800	MOV 		X15, X4
     5b4:				07180100	MOVI 		X12, #256
     5b8:				079b2000	MOVK 		X13, #8192, #2
     5bc:				071c0000	MOVI 		X14, #0
     5c0:				02de0210	SHLI.b64 	X15, #16
     5c4:				021acc1f	INSERT 		X13, X12, #0, #31
     5c8:				07181000	MOVI 		X12, #4096
     5cc:				021eec0f	INSERT 		X15, X14, #0, #15
     5d0:				021ccc1f	INSERT 		X14, X12, #0, #31
     5d4:				02de0220	SHLI.b64 	X15, #32
     5d8:				0718007e	MOVI 		X12, #126
     5dc:				021ecc1f	INSERT 		X15, X12, #0, #31
     5e0:				07182100	MOVI 		X12, #8448
     5e4:				431ee6b0	PUSH_PB 	X15, X14, X13, X12
     5e8:				02180880	MOV		X12, PC
     5ec:				071a0de8	MOVI 		X13, #3560
     5f0:				41400000	NOP
     5f4:				41400000	NOP
     5f8:				02da0202	SHLI.b64 	X13, #2
     5fc:				001ad601	ADD.s64 	X13, X13, X12
     600:			15e00505154d0000	VF 		X13, #40
     608:				00d8748a	AND.b64  	X12, X7, X9
     60c:				0000c51e	CMP.NE.s64	X12, X10
     610:				40200002	JUMPCI 		#1560 <micro$local+0x618>
     614:				40000043	JUMPI 		#1824 <micro$local+0x720>
     618:				00d8848a	AND.b64  	X12, X8, X9
     61c:				07140001	MOVI 		X10, #1
     620:				0000c51e	CMP.NE.s64	X12, X10
     624:				40200064	JUMPCI 		#1972 <micro$local+0x7b4>
     628:				071a0000	MOVI 		X13, #0
     62c:				07180300	MOVI 		X12, #768
     630:				079b0400	MOVK 		X13, #1024, #2
     634:				071c0000	MOVI 		X14, #0
     638:				021acc1f	INSERT 		X13, X12, #0, #31
     63c:				07180100	MOVI 		X12, #256
     640:				079d0200	MOVK 		X14, #512, #2
     644:				02204800	MOV 		X16, X4
     648:				021ccc1f	INSERT 		X14, X12, #0, #31
     64c:				07181000	MOVI 		X12, #4096
     650:				071e0000	MOVI 		X15, #0
     654:				02e00210	SHLI.b64 	X16, #16
     658:				0220fc0f	INSERT 		X16, X15, #0, #15
     65c:				021ecc1f	INSERT 		X15, X12, #0, #31
     660:				0718fffe	MOVI 		X12, #65534
     664:				02e00220	SHLI.b64 	X16, #32
     668:				07590007	MOVK 		X12, #7, #1
     66c:				0220cc1f	INSERT 		X16, X12, #0, #31
     670:				4320f734	PUSH_PB 	X16, X15, X14, X13
     674:				071a0000	MOVI 		X13, #0
     678:				07182300	MOVI 		X12, #8960
     67c:				079b2400	MOVK 		X13, #9216, #2
     680:				071c0000	MOVI 		X14, #0
     684:				021acc1f	INSERT 		X13, X12, #0, #31
     688:				07182100	MOVI 		X12, #8448
     68c:				079d2200	MOVK 		X14, #8704, #2
     690:				071e0000	MOVI 		X15, #0
     694:				021ccc1f	INSERT 		X14, X12, #0, #31
     698:				07180700	MOVI 		X12, #1792
     69c:				079f2000	MOVK 		X15, #8192, #2
     6a0:				07200000	MOVI 		X16, #0
     6a4:				021ecc1f	INSERT 		X15, X12, #0, #31
     6a8:				07180500	MOVI 		X12, #1280
     6ac:				07a10600	MOVK 		X16, #1536, #2
     6b0:				0220cc1f	INSERT 		X16, X12, #0, #31
     6b4:				4320f734	PUSH_PB 	X16, X15, X14, X13
     6b8:				071a0000	MOVI 		X13, #0
     6bc:				07182500	MOVI 		X12, #9472
     6c0:				079b2600	MOVK 		X13, #9728, #2
     6c4:				021acc1f	INSERT 		X13, X12, #0, #31
     6c8:				07182700	MOVI 		X12, #9984
     6cc:				431ac630	PUSH_PB 	X13, X12, X12, X12
     6d0:				02180880	MOV		X12, PC
     6d4:				071a0e22	MOVI 		X13, #3618
     6d8:				41400000	NOP
     6dc:				41400000	NOP
     6e0:				02da0202	SHLI.b64 	X13, #2
     6e4:				001ad601	ADD.s64 	X13, X13, X12
     6e8:			15e01285154d0000	VF 		X13, #148
     6f0:				00d2b48a	AND.b64  	X9, X11, X9
     6f4:				0000951e	CMP.NE.s64	X9, X10
     6f8:				40200002	JUMPCI 		#1792 <micro$local+0x700>
     6fc:				40000031	JUMPI 		#1984 <micro$local+0x7c0>
     700:				0212b800	MOV 		X9, X11
     704:				07140006	MOVI 		X10, #6
     708:				0000551e	CMP.NE.s64	X5, X10
     70c:				4020008a	JUMPCI 		#2356 <micro$local+0x934>
     710:				40000073	JUMPI 		#2268 <micro$local+0x8dc>
     714:				00d8748a	AND.b64  	X12, X7, X9
     718:				0000c51e	CMP.NE.s64	X12, X10
     71c:				4020ffbf	JUMPCI 		#1560 <micro$local+0x618>
     720:				07180000	MOVI 		X12, #0
     724:				07140300	MOVI 		X10, #768
     728:				07992000	MOVK 		X12, #8192, #2
     72c:				071a0000	MOVI 		X13, #0
     730:				021e4800	MOV 		X15, X4
     734:				0218ac1f	INSERT 		X12, X10, #0, #31
     738:				07140100	MOVI 		X10, #256
     73c:				079b0200	MOVK 		X13, #512, #2
     740:				071c0000	MOVI 		X14, #0
     744:				02de0210	SHLI.b64 	X15, #16
     748:				021aac1f	INSERT 		X13, X10, #0, #31
     74c:				07141000	MOVI 		X10, #4096
     750:				021eec0f	INSERT 		X15, X14, #0, #15
     754:				021cac1f	INSERT 		X14, X10, #0, #31
     758:				02de0220	SHLI.b64 	X15, #32
     75c:				071407fe	MOVI 		X10, #2046
     760:				021eac1f	INSERT 		X15, X10, #0, #31
     764:				431ee6b0	PUSH_PB 	X15, X14, X13, X12
     768:				07180000	MOVI 		X12, #0
     76c:				07142100	MOVI 		X10, #8448
     770:				07992200	MOVK 		X12, #8704, #2
     774:				0218ac1f	INSERT 		X12, X10, #0, #31
     778:				07142300	MOVI 		X10, #8960
     77c:				4318a528	PUSH_PB 	X12, X10, X10, X10
     780:				02140880	MOV		X10, PC
     784:				07180daa	MOVI 		X12, #3498
     788:				41400000	NOP
     78c:				41400000	NOP
     790:				02d80202	SHLI.b64 	X12, #2
     794:				0018c501	ADD.s64 	X12, X12, X10
     798:			15e00985154c0000	VF 		X12, #76
     7a0:				00d8848a	AND.b64  	X12, X8, X9
     7a4:				07140001	MOVI 		X10, #1
     7a8:				0000c51e	CMP.NE.s64	X12, X10
     7ac:				40200002	JUMPCI 		#1972 <micro$local+0x7b4>
     7b0:				4000ff9e	JUMPI 		#1576 <micro$local+0x628>
     7b4:				00d2b48a	AND.b64  	X9, X11, X9
     7b8:				0000951e	CMP.NE.s64	X9, X10
     7bc:				4020ffd1	JUMPCI 		#1792 <micro$local+0x700>
     7c0:				07140000	MOVI 		X10, #0
     7c4:				07120300	MOVI 		X9, #768
     7c8:				07950400	MOVK 		X10, #1024, #2
     7cc:				07160000	MOVI 		X11, #0
     7d0:				02149c1f	INSERT 		X10, X9, #0, #31
     7d4:				07120100	MOVI 		X9, #256
     7d8:				07970200	MOVK 		X11, #512, #2
     7dc:				021a4800	MOV 		X13, X4
     7e0:				02169c1f	INSERT 		X11, X9, #0, #31
     7e4:				07121000	MOVI 		X9, #4096
     7e8:				07180000	MOVI 		X12, #0
     7ec:				02da0210	SHLI.b64 	X13, #16
     7f0:				021acc0f	INSERT 		X13, X12, #0, #15
     7f4:				02189c1f	INSERT 		X12, X9, #0, #31
     7f8:				0712fffe	MOVI 		X9, #65534
     7fc:				02da0220	SHLI.b64 	X13, #32
     800:				075307ff	MOVK 		X9, #2047, #1
     804:				021a9c1f	INSERT 		X13, X9, #0, #31
     808:				431ac5a8	PUSH_PB 	X13, X12, X11, X10
     80c:				07140000	MOVI 		X10, #0
     810:				07120b00	MOVI 		X9, #2816
     814:				07952000	MOVK 		X10, #8192, #2
     818:				07160000	MOVI 		X11, #0
     81c:				02149c1f	INSERT 		X10, X9, #0, #31
     820:				07120900	MOVI 		X9, #2304
     824:				07970a00	MOVK 		X11, #2560, #2
     828:				07180000	MOVI 		X12, #0
     82c:				02169c1f	INSERT 		X11, X9, #0, #31
     830:				07120700	MOVI 		X9, #1792
     834:				07990800	MOVK 		X12, #2048, #2
     838:				071a0000	MOVI 		X13, #0
     83c:				02189c1f	INSERT 		X12, X9, #0, #31
     840:				07120500	MOVI 		X9, #1280
     844:				079b0600	MOVK 		X13, #1536, #2
     848:				021a9c1f	INSERT 		X13, X9, #0, #31
     84c:				431ac5a8	PUSH_PB 	X13, X12, X11, X10
     850:				07140000	MOVI 		X10, #0
     854:				07122700	MOVI 		X9, #9984
     858:				07952800	MOVK 		X10, #10240, #2
     85c:				07160000	MOVI 		X11, #0
     860:				02149c1f	INSERT 		X10, X9, #0, #31
     864:				07122500	MOVI 		X9, #9472
     868:				07972600	MOVK 		X11, #9728, #2
     86c:				07180000	MOVI 		X12, #0
     870:				02169c1f	INSERT 		X11, X9, #0, #31
     874:				07122300	MOVI 		X9, #8960
     878:				07992400	MOVK 		X12, #9216, #2
     87c:				071a0000	MOVI 		X13, #0
     880:				02189c1f	INSERT 		X12, X9, #0, #31
     884:				07122100	MOVI 		X9, #8448
     888:				079b2200	MOVK 		X13, #8704, #2
     88c:				021a9c1f	INSERT 		X13, X9, #0, #31
     890:				431ac5a8	PUSH_PB 	X13, X12, X11, X10
     894:				07140000	MOVI 		X10, #0
     898:				07122900	MOVI 		X9, #10496
     89c:				07952a00	MOVK 		X10, #10752, #2
     8a0:				02149c1f	INSERT 		X10, X9, #0, #31
     8a4:				07122b00	MOVI 		X9, #11008
     8a8:				431494a4	PUSH_PB 	X10, X9, X9, X9
     8ac:				02120880	MOV		X9, PC
     8b0:				07140e3f	MOVI 		X10, #3647
     8b4:				41400000	NOP
     8b8:				41400000	NOP
     8bc:				02d40202	SHLI.b64 	X10, #2
     8c0:				0014a481	ADD.s64 	X10, X10, X9
     8c4:			15e01b85154a0000	VF 		X10, #220
     8cc:				07120001	MOVI 		X9, #1
     8d0:				07140006	MOVI 		X10, #6
     8d4:				0000551e	CMP.NE.s64	X5, X10
     8d8:				40200017	JUMPCI 		#2356 <micro$local+0x934>
     8dc:				07160001	MOVI 		X11, #1
     8e0:				0000059e	CMP.NE.s64	X0, X11
     8e4:				40200014	JUMPCI 		#2356 <micro$local+0x934>
     8e8:				021a4800	MOV 		X13, X4
     8ec:				07180000	MOVI 		X12, #0
     8f0:				02da0210	SHLI.b64 	X13, #16
     8f4:				07161100	MOVI 		X11, #4352
     8f8:				021acc0f	INSERT 		X13, X12, #0, #15
     8fc:				0218bc1f	INSERT 		X12, X11, #0, #31
     900:				02da0220	SHLI.b64 	X13, #32
     904:				0716001e	MOVI 		X11, #30
     908:				021abc1f	INSERT 		X13, X11, #0, #31
     90c:				07162000	MOVI 		X11, #8192
     910:				431ac5ac	PUSH_PB 	X13, X12, X11, X11
     914:				02160880	MOV		X11, PC
     918:				07180f7c	MOVI 		X12, #3964
     91c:				41400000	NOP
     920:				41400000	NOP
     924:				02d80202	SHLI.b64 	X12, #2
     928:				0018c581	ADD.s64 	X12, X12, X11
     92c:			15e001c5154c0000	VF 		X12, #14
     934:				0016551f	CMPN.NE.s64	X11, X5, X10
     938:				07140001	MOVI 		X10, #1
     93c:				00d8650c	XOR.b64  	X12, X6, X10
     940:				00d6b60b	OR.b64  	X11, X11, X12
     944:				0216b900	MOV		CONDITION_FLAG, X11
     948:				40200018	JUMPCI 		#2472 <micro$local+0x9a8>
     94c:				07180000	MOVI 		X12, #0
     950:				021c4800	MOV 		X14, X4
     954:				07160100	MOVI 		X11, #256
     958:				07992000	MOVK 		X12, #8192, #2
     95c:				071a0000	MOVI 		X13, #0
     960:				02dc0210	SHLI.b64 	X14, #16
     964:				0218bc1f	INSERT 		X12, X11, #0, #31
     968:				07161100	MOVI 		X11, #4352
     96c:				021cdc0f	INSERT 		X14, X13, #0, #15
     970:				021abc1f	INSERT 		X13, X11, #0, #31
     974:				02dc0220	SHLI.b64 	X14, #32
     978:				0716007e	MOVI 		X11, #126
     97c:				021cbc1f	INSERT 		X14, X11, #0, #31
     980:				07162100	MOVI 		X11, #8448
     984:				431cd62c	PUSH_PB 	X14, X13, X12, X11
     988:				02160880	MOV		X11, PC
     98c:				07180f6d	MOVI 		X12, #3949
     990:				41400000	NOP
     994:				41400000	NOP
     998:				02d80202	SHLI.b64 	X12, #2
     99c:				0018c581	ADD.s64 	X12, X12, X11
     9a0:			15e00305154c0000	VF 		X12, #24
     9a8:				07160006	MOVI 		X11, #6
     9ac:				0016559f	CMPN.NE.s64	X11, X5, X11
     9b0:				00d4750c	XOR.b64  	X10, X7, X10
     9b4:				00d4b50b	OR.b64  	X10, X11, X10
     9b8:				0216a900	MOV		CONDITION_FLAG, X10
     9bc:				40200021	JUMPCI 		#2624 <micro$local+0xa40>
     9c0:				07180000	MOVI 		X12, #0
     9c4:				07140300	MOVI 		X10, #768
     9c8:				07992000	MOVK 		X12, #8192, #2
     9cc:				071a0000	MOVI 		X13, #0
     9d0:				021e4800	MOV 		X15, X4
     9d4:				0218ac1f	INSERT 		X12, X10, #0, #31
     9d8:				07140100	MOVI 		X10, #256
     9dc:				079b0200	MOVK 		X13, #512, #2
     9e0:				071c0000	MOVI 		X14, #0
     9e4:				02de0210	SHLI.b64 	X15, #16
     9e8:				021aac1f	INSERT 		X13, X10, #0, #31
     9ec:				07141100	MOVI 		X10, #4352
     9f0:				021eec0f	INSERT 		X15, X14, #0, #15
     9f4:				021cac1f	INSERT 		X14, X10, #0, #31
     9f8:				02de0220	SHLI.b64 	X15, #32
     9fc:				071407fe	MOVI 		X10, #2046
     a00:				021eac1f	INSERT 		X15, X10, #0, #31
     a04:				431ee6b0	PUSH_PB 	X15, X14, X13, X12
     a08:				07180000	MOVI 		X12, #0
     a0c:				07142100	MOVI 		X10, #8448
     a10:				07992200	MOVK 		X12, #8704, #2
     a14:				0218ac1f	INSERT 		X12, X10, #0, #31
     a18:				07142300	MOVI 		X10, #8960
     a1c:				4318a528	PUSH_PB 	X12, X10, X10, X10
     a20:				02140880	MOV		X10, PC
     a24:				07180f5f	MOVI 		X12, #3935
     a28:				41400000	NOP
     a2c:				41400000	NOP
     a30:				02d80202	SHLI.b64 	X12, #2
     a34:				0018c501	ADD.s64 	X12, X12, X10
     a38:			15e00585154c0000	VF 		X12, #44
     a40:				07140001	MOVI 		X10, #1
     a44:				00d8850c	XOR.b64  	X12, X8, X10
     a48:				00d6b60b	OR.b64  	X11, X11, X12
     a4c:				0216b900	MOV		CONDITION_FLAG, X11
     a50:				40200033	JUMPCI 		#2844 <micro$local+0xb1c>
     a54:				07180000	MOVI 		X12, #0
     a58:				07160300	MOVI 		X11, #768
     a5c:				07990400	MOVK 		X12, #1024, #2
     a60:				071a0000	MOVI 		X13, #0
     a64:				0218bc1f	INSERT 		X12, X11, #0, #31
     a68:				07160100	MOVI 		X11, #256
     a6c:				079b0200	MOVK 		X13, #512, #2
     a70:				021e4800	MOV 		X15, X4
     a74:				021abc1f	INSERT 		X13, X11, #0, #31
     a78:				07161100	MOVI 		X11, #4352
     a7c:				071c0000	MOVI 		X14, #0
     a80:				02de0210	SHLI.b64 	X15, #16
     a84:				021eec0f	INSERT 		X15, X14, #0, #15
     a88:				021cbc1f	INSERT 		X14, X11, #0, #31
     a8c:				0716fffe	MOVI 		X11, #65534
     a90:				02de0220	SHLI.b64 	X15, #32
     a94:				07570007	MOVK 		X11, #7, #1
     a98:				021ebc1f	INSERT 		X15, X11, #0, #31
     a9c:				431ee6b0	PUSH_PB 	X15, X14, X13, X12
     aa0:				07180000	MOVI 		X12, #0
     aa4:				07162300	MOVI 		X11, #8960
     aa8:				07992400	MOVK 		X12, #9216, #2
     aac:				071a0000	MOVI 		X13, #0
     ab0:				0218bc1f	INSERT 		X12, X11, #0, #31
     ab4:				07162100	MOVI 		X11, #8448
     ab8:				079b2200	MOVK 		X13, #8704, #2
     abc:				071c0000	MOVI 		X14, #0
     ac0:				021abc1f	INSERT 		X13, X11, #0, #31
     ac4:				07160700	MOVI 		X11, #1792
     ac8:				079d2000	MOVK 		X14, #8192, #2
     acc:				071e0000	MOVI 		X15, #0
     ad0:				021cbc1f	INSERT 		X14, X11, #0, #31
     ad4:				07160500	MOVI 		X11, #1280
     ad8:				079f0600	MOVK 		X15, #1536, #2
     adc:				021ebc1f	INSERT 		X15, X11, #0, #31
     ae0:				431ee6b0	PUSH_PB 	X15, X14, X13, X12
     ae4:				07180000	MOVI 		X12, #0
     ae8:				07162500	MOVI 		X11, #9472
     aec:				07992600	MOVK 		X12, #9728, #2
     af0:				0218bc1f	INSERT 		X12, X11, #0, #31
     af4:				07162700	MOVI 		X11, #9984
     af8:				4318b5ac	PUSH_PB 	X12, X11, X11, X11
     afc:				02160880	MOV		X11, PC
     b00:				07180f54	MOVI 		X12, #3924
     b04:				41400000	NOP
     b08:				41400000	NOP
     b0c:				02d80202	SHLI.b64 	X12, #2
     b10:				0018c581	ADD.s64 	X12, X12, X11
     b14:			15e00a85154c0000	VF 		X12, #84
     b1c:				07160006	MOVI 		X11, #6
     b20:				0016559f	CMPN.NE.s64	X11, X5, X11
     b24:				00d4950c	XOR.b64  	X10, X9, X10
     b28:				00d4b50b	OR.b64  	X10, X11, X10
     b2c:				0216a900	MOV		CONDITION_FLAG, X10
     b30:				40200044	JUMPCI 		#3136 <micro$local+0xc40>
     b34:				070c0000	MOVI 		X6, #0
     b38:				070a0300	MOVI 		X5, #768
     b3c:				078d0400	MOVK 		X6, #1024, #2
     b40:				070e0000	MOVI 		X7, #0
     b44:				020c5c1f	INSERT 		X6, X5, #0, #31
     b48:				070a0100	MOVI 		X5, #256
     b4c:				078f0200	MOVK 		X7, #512, #2
     b50:				020e5c1f	INSERT 		X7, X5, #0, #31
     b54:				070a1100	MOVI 		X5, #4352
     b58:				07100000	MOVI 		X8, #0
     b5c:				02c80210	SHLI.b64 	X4, #16
     b60:				02088c0f	INSERT 		X4, X8, #0, #15
     b64:				02105c1f	INSERT 		X8, X5, #0, #31
     b68:				070afffe	MOVI 		X5, #65534
     b6c:				02c80220	SHLI.b64 	X4, #32
     b70:				074b07ff	MOVK 		X5, #2047, #1
     b74:				02085c1f	INSERT 		X4, X5, #0, #31
     b78:				070a0000	MOVI 		X5, #0
     b7c:				43088398	PUSH_PB 	X4, X8, X7, X6
     b80:				07080b00	MOVI 		X4, #2816
     b84:				078b2000	MOVK 		X5, #8192, #2
     b88:				070c0000	MOVI 		X6, #0
     b8c:				020a4c1f	INSERT 		X5, X4, #0, #31
     b90:				07080900	MOVI 		X4, #2304
     b94:				078d0a00	MOVK 		X6, #2560, #2
     b98:				070e0000	MOVI 		X7, #0
     b9c:				020c4c1f	INSERT 		X6, X4, #0, #31
     ba0:				07080700	MOVI 		X4, #1792
     ba4:				078f0800	MOVK 		X7, #2048, #2
     ba8:				07100000	MOVI 		X8, #0
     bac:				020e4c1f	INSERT 		X7, X4, #0, #31
     bb0:				07080500	MOVI 		X4, #1280
     bb4:				07910600	MOVK 		X8, #1536, #2
     bb8:				02104c1f	INSERT 		X8, X4, #0, #31
     bbc:				43107314	PUSH_PB 	X8, X7, X6, X5
     bc0:				070a0000	MOVI 		X5, #0
     bc4:				07082700	MOVI 		X4, #9984
     bc8:				078b2800	MOVK 		X5, #10240, #2
     bcc:				070c0000	MOVI 		X6, #0
     bd0:				020a4c1f	INSERT 		X5, X4, #0, #31
     bd4:				07082500	MOVI 		X4, #9472
     bd8:				078d2600	MOVK 		X6, #9728, #2
     bdc:				070e0000	MOVI 		X7, #0
     be0:				020c4c1f	INSERT 		X6, X4, #0, #31
     be4:				07082300	MOVI 		X4, #8960
     be8:				078f2400	MOVK 		X7, #9216, #2
     bec:				07100000	MOVI 		X8, #0
     bf0:				020e4c1f	INSERT 		X7, X4, #0, #31
     bf4:				07082100	MOVI 		X4, #8448
     bf8:				07912200	MOVK 		X8, #8704, #2
     bfc:				02104c1f	INSERT 		X8, X4, #0, #31
     c00:				43107314	PUSH_PB 	X8, X7, X6, X5
     c04:				070a0000	MOVI 		X5, #0
     c08:				07082900	MOVI 		X4, #10496
     c0c:				078b2a00	MOVK 		X5, #10752, #2
     c10:				020a4c1f	INSERT 		X5, X4, #0, #31
     c14:				07082b00	MOVI 		X4, #11008
     c18:				430a4210	PUSH_PB 	X5, X4, X4, X4
     c1c:				02080880	MOV		X4, PC
     c20:				070a1621	MOVI 		X5, #5665
     c24:				41400000	NOP
     c28:				41400000	NOP
     c2c:				02ca0202	SHLI.b64 	X5, #2
     c30:				000a5201	ADD.s64 	X5, X5, X4
     c34:			15e00f8515450000	VF 		X5, #124
     c3c:				400002e6	JUMPI 		#6100 <micro$local+0x17d4>
     c40:				07160007	MOVI 		X11, #7
     c44:				0014558f	CMPN.EQ.s64	X10, X5, X11
     c48:				0000559e	CMP.NE.s64	X5, X11
     c4c:				40200018	JUMPCI 		#3244 <micro$local+0xcac>
     c50:				07160001	MOVI 		X11, #1
     c54:				0000059e	CMP.NE.s64	X0, X11
     c58:				40200015	JUMPCI 		#3244 <micro$local+0xcac>
     c5c:				02184800	MOV 		X12, X4
     c60:				07140000	MOVI 		X10, #0
     c64:				07160000	MOVI 		X11, #0
     c68:				02d80210	SHLI.b64 	X12, #16
     c6c:				07972000	MOVK 		X11, #8192, #2
     c70:				0218ac0f	INSERT 		X12, X10, #0, #15
     c74:				0216ac1f	INSERT 		X11, X10, #0, #31
     c78:				02d80220	SHLI.b64 	X12, #32
     c7c:				0714000e	MOVI 		X10, #14
     c80:				0218ac1f	INSERT 		X12, X10, #0, #31
     c84:				4318b5ac	PUSH_PB 	X12, X11, X11, X11
     c88:				02140880	MOV		X10, PC
     c8c:				07160f45	MOVI 		X11, #3909
     c90:				41400000	NOP
     c94:				41400000	NOP
     c98:				02d60202	SHLI.b64 	X11, #2
     c9c:				0016b501	ADD.s64 	X11, X11, X10
     ca0:			15e002a5154b0000	VF 		X11, #21
     ca8:				07140001	MOVI 		X10, #1
     cac:				00d8650a	AND.b64  	X12, X6, X10
     cb0:				07160001	MOVI 		X11, #1
     cb4:				0000c59e	CMP.NE.s64	X12, X11
     cb8:				4020005b	JUMPCI 		#3620 <micro$local+0xe24>
     cbc:				071a0000	MOVI 		X13, #0
     cc0:				07182000	MOVI 		X12, #8192
     cc4:				079b2100	MOVK 		X13, #8448, #2
     cc8:				021e4800	MOV 		X15, X4
     ccc:				021acc1f	INSERT 		X13, X12, #0, #31
     cd0:				07180000	MOVI 		X12, #0
     cd4:				071c0000	MOVI 		X14, #0
     cd8:				02de0210	SHLI.b64 	X15, #16
     cdc:				079d0100	MOVK 		X14, #256, #2
     ce0:				021ecc0f	INSERT 		X15, X12, #0, #15
     ce4:				021ccc1f	INSERT 		X14, X12, #0, #31
     ce8:				02de0220	SHLI.b64 	X15, #32
     cec:				0718003e	MOVI 		X12, #62
     cf0:				021ecc1f	INSERT 		X15, X12, #0, #31
     cf4:				431ee6b4	PUSH_PB 	X15, X14, X13, X13
     cf8:				02180880	MOV		X12, PC
     cfc:				071a0f3e	MOVI 		X13, #3902
     d00:				41400000	NOP
     d04:				41400000	NOP
     d08:				02da0202	SHLI.b64 	X13, #2
     d0c:				001ad601	ADD.s64 	X13, X13, X12
     d10:			15e004e5154d0000	VF 		X13, #39
     d18:				00d8750a	AND.b64  	X12, X7, X10
     d1c:				0000c59e	CMP.NE.s64	X12, X11
     d20:				40200002	JUMPCI 		#3368 <micro$local+0xd28>
     d24:				40000043	JUMPI 		#3632 <micro$local+0xe30>
     d28:				00d8850a	AND.b64  	X12, X8, X10
     d2c:				07160001	MOVI 		X11, #1
     d30:				0000c59e	CMP.NE.s64	X12, X11
     d34:				40200064	JUMPCI 		#3780 <micro$local+0xec4>
     d38:				071a0000	MOVI 		X13, #0
     d3c:				07180400	MOVI 		X12, #1024
     d40:				079b0500	MOVK 		X13, #1280, #2
     d44:				071c0000	MOVI 		X14, #0
     d48:				021acc1f	INSERT 		X13, X12, #0, #31
     d4c:				07180200	MOVI 		X12, #512
     d50:				079d0300	MOVK 		X14, #768, #2
     d54:				071e0000	MOVI 		X15, #0
     d58:				02204800	MOV 		X16, X4
     d5c:				021ccc1f	INSERT 		X14, X12, #0, #31
     d60:				07180000	MOVI 		X12, #0
     d64:				079f0100	MOVK 		X15, #256, #2
     d68:				02e00210	SHLI.b64 	X16, #16
     d6c:				021ecc1f	INSERT 		X15, X12, #0, #31
     d70:				0220cc0f	INSERT 		X16, X12, #0, #15
     d74:				0718fffe	MOVI 		X12, #65534
     d78:				02e00220	SHLI.b64 	X16, #32
     d7c:				07590003	MOVK 		X12, #3, #1
     d80:				0220cc1f	INSERT 		X16, X12, #0, #31
     d84:				4320f734	PUSH_PB 	X16, X15, X14, X13
     d88:				071a0000	MOVI 		X13, #0
     d8c:				07182400	MOVI 		X12, #9216
     d90:				079b2500	MOVK 		X13, #9472, #2
     d94:				071c0000	MOVI 		X14, #0
     d98:				021acc1f	INSERT 		X13, X12, #0, #31
     d9c:				07182200	MOVI 		X12, #8704
     da0:				079d2300	MOVK 		X14, #8960, #2
     da4:				071e0000	MOVI 		X15, #0
     da8:				021ccc1f	INSERT 		X14, X12, #0, #31
     dac:				07182000	MOVI 		X12, #8192
     db0:				079f2100	MOVK 		X15, #8448, #2
     db4:				07200000	MOVI 		X16, #0
     db8:				021ecc1f	INSERT 		X15, X12, #0, #31
     dbc:				07180600	MOVI 		X12, #1536
     dc0:				07a10700	MOVK 		X16, #1792, #2
     dc4:				0220cc1f	INSERT 		X16, X12, #0, #31
     dc8:				4320f734	PUSH_PB 	X16, X15, X14, X13
     dcc:				071a0000	MOVI 		X13, #0
     dd0:				07182600	MOVI 		X12, #9728
     dd4:				079b2700	MOVK 		X13, #9984, #2
     dd8:				021acc1f	INSERT 		X13, X12, #0, #31
     ddc:				431ad6b4	PUSH_PB 	X13, X13, X13, X13
     de0:				02180880	MOV		X12, PC
     de4:				071a0f76	MOVI 		X13, #3958
     de8:				41400000	NOP
     dec:				41400000	NOP
     df0:				02da0202	SHLI.b64 	X13, #2
     df4:				001ad601	ADD.s64 	X13, X13, X12
     df8:			15e01265154d0000	VF 		X13, #147
     e00:				00d4950a	AND.b64  	X10, X9, X10
     e04:				0000a59e	CMP.NE.s64	X10, X11
     e08:				40200002	JUMPCI 		#3600 <micro$local+0xe10>
     e0c:				40000031	JUMPI 		#3792 <micro$local+0xed0>
     e10:				07160008	MOVI 		X11, #8
     e14:				0014558f	CMPN.EQ.s64	X10, X5, X11
     e18:				0000559e	CMP.NE.s64	X5, X11
     e1c:				4020008f	JUMPCI 		#4184 <micro$local+0x1058>
     e20:				40000073	JUMPI 		#4076 <micro$local+0xfec>
     e24:				00d8750a	AND.b64  	X12, X7, X10
     e28:				0000c59e	CMP.NE.s64	X12, X11
     e2c:				4020ffbf	JUMPCI 		#3368 <micro$local+0xd28>
     e30:				07180000	MOVI 		X12, #0
     e34:				07162000	MOVI 		X11, #8192
     e38:				07992100	MOVK 		X12, #8448, #2
     e3c:				071a0000	MOVI 		X13, #0
     e40:				0218bc1f	INSERT 		X12, X11, #0, #31
     e44:				07160200	MOVI 		X11, #512
     e48:				079b0300	MOVK 		X13, #768, #2
     e4c:				021e4800	MOV 		X15, X4
     e50:				021abc1f	INSERT 		X13, X11, #0, #31
     e54:				07160000	MOVI 		X11, #0
     e58:				071c0000	MOVI 		X14, #0
     e5c:				02de0210	SHLI.b64 	X15, #16
     e60:				079d0100	MOVK 		X14, #256, #2
     e64:				021ebc0f	INSERT 		X15, X11, #0, #15
     e68:				021cbc1f	INSERT 		X14, X11, #0, #31
     e6c:				02de0220	SHLI.b64 	X15, #32
     e70:				071603fe	MOVI 		X11, #1022
     e74:				021ebc1f	INSERT 		X15, X11, #0, #31
     e78:				431ee6b0	PUSH_PB 	X15, X14, X13, X12
     e7c:				07180000	MOVI 		X12, #0
     e80:				07162200	MOVI 		X11, #8704
     e84:				07992300	MOVK 		X12, #8960, #2
     e88:				0218bc1f	INSERT 		X12, X11, #0, #31
     e8c:				4318c630	PUSH_PB 	X12, X12, X12, X12
     e90:				02160880	MOV		X11, PC
     e94:				07180eff	MOVI 		X12, #3839
     e98:				41400000	NOP
     e9c:				41400000	NOP
     ea0:				02d80202	SHLI.b64 	X12, #2
     ea4:				0018c581	ADD.s64 	X12, X12, X11
     ea8:			15e00965154c0000	VF 		X12, #75
     eb0:				00d8850a	AND.b64  	X12, X8, X10
     eb4:				07160001	MOVI 		X11, #1
     eb8:				0000c59e	CMP.NE.s64	X12, X11
     ebc:				40200002	JUMPCI 		#3780 <micro$local+0xec4>
     ec0:				4000ff9e	JUMPI 		#3384 <micro$local+0xd38>
     ec4:				00d4950a	AND.b64  	X10, X9, X10
     ec8:				0000a59e	CMP.NE.s64	X10, X11
     ecc:				4020ffd1	JUMPCI 		#3600 <micro$local+0xe10>
     ed0:				07160000	MOVI 		X11, #0
     ed4:				07140400	MOVI 		X10, #1024
     ed8:				07970500	MOVK 		X11, #1280, #2
     edc:				07180000	MOVI 		X12, #0
     ee0:				0216ac1f	INSERT 		X11, X10, #0, #31
     ee4:				07140200	MOVI 		X10, #512
     ee8:				07990300	MOVK 		X12, #768, #2
     eec:				071a0000	MOVI 		X13, #0
     ef0:				021c4800	MOV 		X14, X4
     ef4:				0218ac1f	INSERT 		X12, X10, #0, #31
     ef8:				07140000	MOVI 		X10, #0
     efc:				079b0100	MOVK 		X13, #256, #2
     f00:				02dc0210	SHLI.b64 	X14, #16
     f04:				021aac1f	INSERT 		X13, X10, #0, #31
     f08:				021cac0f	INSERT 		X14, X10, #0, #15
     f0c:				0714fffe	MOVI 		X10, #65534
     f10:				02dc0220	SHLI.b64 	X14, #32
     f14:				075503ff	MOVK 		X10, #1023, #1
     f18:				021cac1f	INSERT 		X14, X10, #0, #31
     f1c:				431cd62c	PUSH_PB 	X14, X13, X12, X11
     f20:				07160000	MOVI 		X11, #0
     f24:				07142000	MOVI 		X10, #8192
     f28:				07972100	MOVK 		X11, #8448, #2
     f2c:				07180000	MOVI 		X12, #0
     f30:				0216ac1f	INSERT 		X11, X10, #0, #31
     f34:				07140a00	MOVI 		X10, #2560
     f38:				07990b00	MOVK 		X12, #2816, #2
     f3c:				071a0000	MOVI 		X13, #0
     f40:				0218ac1f	INSERT 		X12, X10, #0, #31
     f44:				07140800	MOVI 		X10, #2048
     f48:				079b0900	MOVK 		X13, #2304, #2
     f4c:				071c0000	MOVI 		X14, #0
     f50:				021aac1f	INSERT 		X13, X10, #0, #31
     f54:				07140600	MOVI 		X10, #1536
     f58:				079d0700	MOVK 		X14, #1792, #2
     f5c:				021cac1f	INSERT 		X14, X10, #0, #31
     f60:				431cd62c	PUSH_PB 	X14, X13, X12, X11
     f64:				07160000	MOVI 		X11, #0
     f68:				07142800	MOVI 		X10, #10240
     f6c:				07972900	MOVK 		X11, #10496, #2
     f70:				07180000	MOVI 		X12, #0
     f74:				0216ac1f	INSERT 		X11, X10, #0, #31
     f78:				07142600	MOVI 		X10, #9728
     f7c:				07992700	MOVK 		X12, #9984, #2
     f80:				071a0000	MOVI 		X13, #0
     f84:				0218ac1f	INSERT 		X12, X10, #0, #31
     f88:				07142400	MOVI 		X10, #9216
     f8c:				079b2500	MOVK 		X13, #9472, #2
     f90:				071c0000	MOVI 		X14, #0
     f94:				021aac1f	INSERT 		X13, X10, #0, #31
     f98:				07142200	MOVI 		X10, #8704
     f9c:				079d2300	MOVK 		X14, #8960, #2
     fa0:				021cac1f	INSERT 		X14, X10, #0, #31
     fa4:				431cd62c	PUSH_PB 	X14, X13, X12, X11
     fa8:				07160000	MOVI 		X11, #0
     fac:				07142a00	MOVI 		X10, #10752
     fb0:				07972b00	MOVK 		X11, #11008, #2
     fb4:				0216ac1f	INSERT 		X11, X10, #0, #31
     fb8:				4316b5ac	PUSH_PB 	X11, X11, X11, X11
     fbc:				02140880	MOV		X10, PC
     fc0:				07160f92	MOVI 		X11, #3986
     fc4:				41400000	NOP
     fc8:				41400000	NOP
     fcc:				02d60202	SHLI.b64 	X11, #2
     fd0:				0016b501	ADD.s64 	X11, X11, X10
     fd4:			15e01b65154b0000	VF 		X11, #219
     fdc:				07160008	MOVI 		X11, #8
     fe0:				0014558f	CMPN.EQ.s64	X10, X5, X11
     fe4:				0000559e	CMP.NE.s64	X5, X11
     fe8:				4020001c	JUMPCI 		#4184 <micro$local+0x1058>
     fec:				07160001	MOVI 		X11, #1
     ff0:				0000059e	CMP.NE.s64	X0, X11
     ff4:				40200019	JUMPCI 		#4184 <micro$local+0x1058>
     ff8:				07140000	MOVI 		X10, #0
     ffc:				07160000	MOVI 		X11, #0
    1000:				021a4800	MOV 		X13, X4
    1004:				0755bf80	MOVK 		X10, #49024, #1
    1008:				07972000	MOVK 		X11, #8192, #2
    100c:				07180000	MOVI 		X12, #0
    1010:				02da0210	SHLI.b64 	X13, #16
    1014:				0216ac1f	INSERT 		X11, X10, #0, #31
    1018:				07141000	MOVI 		X10, #4096
    101c:				021acc0f	INSERT 		X13, X12, #0, #15
    1020:				0218ac1f	INSERT 		X12, X10, #0, #31
    1024:				02da0220	SHLI.b64 	X13, #32
    1028:				0714003e	MOVI 		X10, #62
    102c:				021aac1f	INSERT 		X13, X10, #0, #31
    1030:				431ac5ac	PUSH_PB 	X13, X12, X11, X11
    1034:				02140880	MOV		X10, PC
    1038:				0716104f	MOVI 		X11, #4175
    103c:				41400000	NOP
    1040:				41400000	NOP
    1044:				02d60202	SHLI.b64 	X11, #2
    1048:				0016b501	ADD.s64 	X11, X11, X10
    104c:			15e004c5154b0000	VF 		X11, #38
    1054:				07140001	MOVI 		X10, #1
    1058:				00d8650a	AND.b64  	X12, X6, X10
    105c:				07160001	MOVI 		X11, #1
    1060:				0000c59e	CMP.NE.s64	X12, X11
    1064:				402000d0	JUMPCI 		#5028 <micro$local+0x13a4>
    1068:				071a0000	MOVI 		X13, #0
    106c:				07182000	MOVI 		X12, #8192
    1070:				079b2100	MOVK 		X13, #8448, #2
    1074:				071c0000	MOVI 		X14, #0
    1078:				02204800	MOV 		X16, X4
    107c:				021acc1f	INSERT 		X13, X12, #0, #31
    1080:				07180100	MOVI 		X12, #256
    1084:				07ddbf80	MOVK 		X14, #49024, #3
    1088:				071e0000	MOVI 		X15, #0
    108c:				02e00210	SHLI.b64 	X16, #16
    1090:				021ccc1f	INSERT 		X14, X12, #0, #31
    1094:				07181000	MOVI 		X12, #4096
    1098:				0220fc0f	INSERT 		X16, X15, #0, #15
    109c:				021ecc1f	INSERT 		X15, X12, #0, #31
    10a0:				02e00220	SHLI.b64 	X16, #32
    10a4:				071800fe	MOVI 		X12, #254
    10a8:				0220cc1f	INSERT 		X16, X12, #0, #31
    10ac:				4320f734	PUSH_PB 	X16, X15, X14, X13
    10b0:				02180880	MOV		X12, PC
    10b4:				071a1056	MOVI 		X13, #4182
    10b8:				41400000	NOP
    10bc:				41400000	NOP
    10c0:				02da0202	SHLI.b64 	X13, #2
    10c4:				001ad601	ADD.s64 	X13, X13, X12
    10c8:			15e00905154d0000	VF 		X13, #72
    10d0:				00d8750a	AND.b64  	X12, X7, X10
    10d4:				0000c59e	CMP.NE.s64	X12, X11
    10d8:				40200002	JUMPCI 		#4320 <micro$local+0x10e0>
    10dc:				400000b5	JUMPI 		#5040 <micro$local+0x13b0>
    10e0:				00d8850a	AND.b64  	X12, X8, X10
    10e4:				07160001	MOVI 		X11, #1
    10e8:				0000c59e	CMP.NE.s64	X12, X11
    10ec:				402000d9	JUMPCI 		#5200 <micro$local+0x1450>
    10f0:				071a0000	MOVI 		X13, #0
    10f4:				07180300	MOVI 		X12, #768
    10f8:				079b0400	MOVK 		X13, #1024, #2
    10fc:				071c0000	MOVI 		X14, #0
    1100:				021acc1f	INSERT 		X13, X12, #0, #31
    1104:				07180100	MOVI 		X12, #256
    1108:				079d0200	MOVK 		X14, #512, #2
    110c:				02204800	MOV 		X16, X4
    1110:				021ccc1f	INSERT 		X14, X12, #0, #31
    1114:				07181000	MOVI 		X12, #4096
    1118:				071e0000	MOVI 		X15, #0
    111c:				02e00210	SHLI.b64 	X16, #16
    1120:				0220fc0f	INSERT 		X16, X15, #0, #15
    1124:				021ecc1f	INSERT 		X15, X12, #0, #31
    1128:				0718fffe	MOVI 		X12, #65534
    112c:				02e00220	SHLI.b64 	X16, #32
    1130:				0759000f	MOVK 		X12, #15, #1
    1134:				0220cc1f	INSERT 		X16, X12, #0, #31
    1138:				4320f734	PUSH_PB 	X16, X15, X14, X13
    113c:				071a0000	MOVI 		X13, #0
    1140:				07182200	MOVI 		X12, #8704
    1144:				079b2300	MOVK 		X13, #8960, #2
    1148:				071c0000	MOVI 		X14, #0
    114c:				021acc1f	INSERT 		X13, X12, #0, #31
    1150:				07182000	MOVI 		X12, #8192
    1154:				079d2100	MOVK 		X14, #8448, #2
    1158:				071e0000	MOVI 		X15, #0
    115c:				021ccc1f	INSERT 		X14, X12, #0, #31
    1160:				07180700	MOVI 		X12, #1792
    1164:				07dfbf80	MOVK 		X15, #49024, #3
    1168:				07200000	MOVI 		X16, #0
    116c:				021ecc1f	INSERT 		X15, X12, #0, #31
    1170:				07180500	MOVI 		X12, #1280
    1174:				07a10600	MOVK 		X16, #1536, #2
    1178:				0220cc1f	INSERT 		X16, X12, #0, #31
    117c:				4320f734	PUSH_PB 	X16, X15, X14, X13
    1180:				071a0000	MOVI 		X13, #0
    1184:				07182600	MOVI 		X12, #9728
    1188:				079b2700	MOVK 		X13, #9984, #2
    118c:				071c0000	MOVI 		X14, #0
    1190:				021acc1f	INSERT 		X13, X12, #0, #31
    1194:				07182400	MOVI 		X12, #9216
    1198:				079d2500	MOVK 		X14, #9472, #2
    119c:				021ccc1f	INSERT 		X14, X12, #0, #31
    11a0:				431cd6b4	PUSH_PB 	X14, X13, X13, X13
    11a4:				02180880	MOV		X12, PC
    11a8:				071a10ed	MOVI 		X13, #4333
    11ac:				41400000	NOP
    11b0:				41400000	NOP
    11b4:				02da0202	SHLI.b64 	X13, #2
    11b8:				001ad601	ADD.s64 	X13, X13, X12
    11bc:			15e02285154d0000	VF 		X13, #276
    11c4:				00d4950a	AND.b64  	X10, X9, X10
    11c8:				0000a59e	CMP.NE.s64	X10, X11
    11cc:				40200002	JUMPCI 		#4564 <micro$local+0x11d4>
    11d0:				400000a3	JUMPI 		#5212 <micro$local+0x145c>
    11d4:				07160009	MOVI 		X11, #9
    11d8:				0014558f	CMPN.EQ.s64	X10, X5, X11
    11dc:				0000559e	CMP.NE.s64	X5, X11
    11e0:				40200018	JUMPCI 		#4672 <micro$local+0x1240>
    11e4:				070a0001	MOVI 		X5, #1
    11e8:				0000029e	CMP.NE.s64	X0, X5
    11ec:				40200015	JUMPCI 		#4672 <micro$local+0x1240>
    11f0:				02164800	MOV 		X11, X4
    11f4:				07140000	MOVI 		X10, #0
    11f8:				02d60210	SHLI.b64 	X11, #16
    11fc:				070a1000	MOVI 		X5, #4096
    1200:				0216ac0f	INSERT 		X11, X10, #0, #15
    1204:				02145c1f	INSERT 		X10, X5, #0, #31
    1208:				02d60220	SHLI.b64 	X11, #32
    120c:				070a001e	MOVI 		X5, #30
    1210:				02165c1f	INSERT 		X11, X5, #0, #31
    1214:				070a2000	MOVI 		X5, #8192
    1218:				4316a294	PUSH_PB 	X11, X10, X5, X5
    121c:				020a0880	MOV		X5, PC
    1220:				071411e3	MOVI 		X10, #4579
    1224:				41400000	NOP
    1228:				41400000	NOP
    122c:				02d40202	SHLI.b64 	X10, #2
    1230:				0014a281	ADD.s64 	X10, X10, X5
    1234:			15e001c5154a0000	VF 		X10, #14
    123c:				07140001	MOVI 		X10, #1
    1240:				00cc650a	AND.b64  	X6, X6, X10
    1244:				070a0001	MOVI 		X5, #1
    1248:				0000629e	CMP.NE.s64	X6, X5
    124c:				402000f5	JUMPCI 		#5664 <micro$local+0x1620>
    1250:				07160000	MOVI 		X11, #0
    1254:				021a4800	MOV 		X13, X4
    1258:				070c0100	MOVI 		X6, #256
    125c:				07972000	MOVK 		X11, #8192, #2
    1260:				07180000	MOVI 		X12, #0
    1264:				02da0210	SHLI.b64 	X13, #16
    1268:				02166c1f	INSERT 		X11, X6, #0, #31
    126c:				070c1000	MOVI 		X6, #4096
    1270:				021acc0f	INSERT 		X13, X12, #0, #15
    1274:				02186c1f	INSERT 		X12, X6, #0, #31
    1278:				02da0220	SHLI.b64 	X13, #32
    127c:				070c007e	MOVI 		X6, #126
    1280:				021a6c1f	INSERT 		X13, X6, #0, #31
    1284:				070c2100	MOVI 		X6, #8448
    1288:				431ac598	PUSH_PB 	X13, X12, X11, X6
    128c:				020c0880	MOV		X6, PC
    1290:				071611d5	MOVI 		X11, #4565
    1294:				41400000	NOP
    1298:				41400000	NOP
    129c:				02d60202	SHLI.b64 	X11, #2
    12a0:				0016b301	ADD.s64 	X11, X11, X6
    12a4:			15e00305154b0000	VF 		X11, #24
    12ac:				00cc750a	AND.b64  	X6, X7, X10
    12b0:				0000629e	CMP.NE.s64	X6, X5
    12b4:				40200002	JUMPCI 		#4796 <micro$local+0x12bc>
    12b8:				400000dd	JUMPI 		#5676 <micro$local+0x162c>
    12bc:				00cc850a	AND.b64  	X6, X8, X10
    12c0:				070a0001	MOVI 		X5, #1
    12c4:				0000629e	CMP.NE.s64	X6, X5
    12c8:				402000fe	JUMPCI 		#5824 <micro$local+0x16c0>
    12cc:				070e0000	MOVI 		X7, #0
    12d0:				070c0300	MOVI 		X6, #768
    12d4:				078f0400	MOVK 		X7, #1024, #2
    12d8:				07100000	MOVI 		X8, #0
    12dc:				020e6c1f	INSERT 		X7, X6, #0, #31
    12e0:				070c0100	MOVI 		X6, #256
    12e4:				07910200	MOVK 		X8, #512, #2
    12e8:				02184800	MOV 		X12, X4
    12ec:				02106c1f	INSERT 		X8, X6, #0, #31
    12f0:				070c1000	MOVI 		X6, #4096
    12f4:				07160000	MOVI 		X11, #0
    12f8:				02d80210	SHLI.b64 	X12, #16
    12fc:				0218bc0f	INSERT 		X12, X11, #0, #15
    1300:				02166c1f	INSERT 		X11, X6, #0, #31
    1304:				070cfffe	MOVI 		X6, #65534
    1308:				02d80220	SHLI.b64 	X12, #32
    130c:				074d0007	MOVK 		X6, #7, #1
    1310:				02186c1f	INSERT 		X12, X6, #0, #31
    1314:				4318b41c	PUSH_PB 	X12, X11, X8, X7
    1318:				070e0000	MOVI 		X7, #0
    131c:				070c2300	MOVI 		X6, #8960
    1320:				078f2400	MOVK 		X7, #9216, #2
    1324:				07100000	MOVI 		X8, #0
    1328:				020e6c1f	INSERT 		X7, X6, #0, #31
    132c:				070c2100	MOVI 		X6, #8448
    1330:				07912200	MOVK 		X8, #8704, #2
    1334:				07160000	MOVI 		X11, #0
    1338:				02106c1f	INSERT 		X8, X6, #0, #31
    133c:				070c0700	MOVI 		X6, #1792
    1340:				07972000	MOVK 		X11, #8192, #2
    1344:				07180000	MOVI 		X12, #0
    1348:				02166c1f	INSERT 		X11, X6, #0, #31
    134c:				070c0500	MOVI 		X6, #1280
    1350:				07990600	MOVK 		X12, #1536, #2
    1354:				02186c1f	INSERT 		X12, X6, #0, #31
    1358:				4318b41c	PUSH_PB 	X12, X11, X8, X7
    135c:				070e0000	MOVI 		X7, #0
    1360:				070c2500	MOVI 		X6, #9472
    1364:				078f2600	MOVK 		X7, #9728, #2
    1368:				020e6c1f	INSERT 		X7, X6, #0, #31
    136c:				070c2700	MOVI 		X6, #9984
    1370:				430e6318	PUSH_PB 	X7, X6, X6, X6
    1374:				020c0880	MOV		X6, PC
    1378:				070e11df	MOVI 		X7, #4575
    137c:				41400000	NOP
    1380:				41400000	NOP
    1384:				02ce0202	SHLI.b64 	X7, #2
    1388:				000e7301	ADD.s64 	X7, X7, X6
    138c:			15e00a8515470000	VF 		X7, #84
    1394:				00cc950a	AND.b64  	X6, X9, X10
    1398:				0000629e	CMP.NE.s64	X6, X5
    139c:				4020010e	JUMPCI 		#6100 <micro$local+0x17d4>
    13a0:				400000cb	JUMPI 		#5836 <micro$local+0x16cc>
    13a4:				00d8750a	AND.b64  	X12, X7, X10
    13a8:				0000c59e	CMP.NE.s64	X12, X11
    13ac:				4020ff4d	JUMPCI 		#4320 <micro$local+0x10e0>
    13b0:				07180000	MOVI 		X12, #0
    13b4:				07160300	MOVI 		X11, #768
    13b8:				07d9bf80	MOVK 		X12, #49024, #3
    13bc:				071a0000	MOVI 		X13, #0
    13c0:				021e4800	MOV 		X15, X4
    13c4:				0218bc1f	INSERT 		X12, X11, #0, #31
    13c8:				07160100	MOVI 		X11, #256
    13cc:				079b0200	MOVK 		X13, #512, #2
    13d0:				071c0000	MOVI 		X14, #0
    13d4:				02de0210	SHLI.b64 	X15, #16
    13d8:				021abc1f	INSERT 		X13, X11, #0, #31
    13dc:				07161000	MOVI 		X11, #4096
    13e0:				021eec0f	INSERT 		X15, X14, #0, #15
    13e4:				021cbc1f	INSERT 		X14, X11, #0, #31
    13e8:				02de0220	SHLI.b64 	X15, #32
    13ec:				07160ffe	MOVI 		X11, #4094
    13f0:				021ebc1f	INSERT 		X15, X11, #0, #31
    13f4:				431ee6b0	PUSH_PB 	X15, X14, X13, X12
    13f8:				07180000	MOVI 		X12, #0
    13fc:				07162200	MOVI 		X11, #8704
    1400:				07992300	MOVK 		X12, #8960, #2
    1404:				071a0000	MOVI 		X13, #0
    1408:				0218bc1f	INSERT 		X12, X11, #0, #31
    140c:				07162000	MOVI 		X11, #8192
    1410:				079b2100	MOVK 		X13, #8448, #2
    1414:				021abc1f	INSERT 		X13, X11, #0, #31
    1418:				431ac630	PUSH_PB 	X13, X12, X12, X12
    141c:				02160880	MOV		X11, PC
    1420:				07180fc3	MOVI 		X12, #4035
    1424:				41400000	NOP
    1428:				41400000	NOP
    142c:				02d80202	SHLI.b64 	X12, #2
    1430:				0018c581	ADD.s64 	X12, X12, X11
    1434:			15e01185154c0000	VF 		X12, #140
    143c:				00d8850a	AND.b64  	X12, X8, X10
    1440:				07160001	MOVI 		X11, #1
    1444:				0000c59e	CMP.NE.s64	X12, X11
    1448:				40200002	JUMPCI 		#5200 <micro$local+0x1450>
    144c:				4000ff29	JUMPI 		#4336 <micro$local+0x10f0>
    1450:				00d4950a	AND.b64  	X10, X9, X10
    1454:				0000a59e	CMP.NE.s64	X10, X11
    1458:				4020ff5f	JUMPCI 		#4564 <micro$local+0x11d4>
    145c:				070c0000	MOVI 		X6, #0
    1460:				070a0300	MOVI 		X5, #768
    1464:				078d0400	MOVK 		X6, #1024, #2
    1468:				070e0000	MOVI 		X7, #0
    146c:				020c5c1f	INSERT 		X6, X5, #0, #31
    1470:				070a0100	MOVI 		X5, #256
    1474:				078f0200	MOVK 		X7, #512, #2
    1478:				020e5c1f	INSERT 		X7, X5, #0, #31
    147c:				070a1000	MOVI 		X5, #4096
    1480:				07100000	MOVI 		X8, #0
    1484:				02c80210	SHLI.b64 	X4, #16
    1488:				02088c0f	INSERT 		X4, X8, #0, #15
    148c:				02105c1f	INSERT 		X8, X5, #0, #31
    1490:				070afffe	MOVI 		X5, #65534
    1494:				02c80220	SHLI.b64 	X4, #32
    1498:				074b0fff	MOVK 		X5, #4095, #1
    149c:				02085c1f	INSERT 		X4, X5, #0, #31
    14a0:				070a0000	MOVI 		X5, #0
    14a4:				43088398	PUSH_PB 	X4, X8, X7, X6
    14a8:				07080b00	MOVI 		X4, #2816
    14ac:				07cbbf80	MOVK 		X5, #49024, #3
    14b0:				070c0000	MOVI 		X6, #0
    14b4:				020a4c1f	INSERT 		X5, X4, #0, #31
    14b8:				07080900	MOVI 		X4, #2304
    14bc:				078d0a00	MOVK 		X6, #2560, #2
    14c0:				070e0000	MOVI 		X7, #0
    14c4:				020c4c1f	INSERT 		X6, X4, #0, #31
    14c8:				07080700	MOVI 		X4, #1792
    14cc:				078f0800	MOVK 		X7, #2048, #2
    14d0:				07100000	MOVI 		X8, #0
    14d4:				020e4c1f	INSERT 		X7, X4, #0, #31
    14d8:				07080500	MOVI 		X4, #1280
    14dc:				07910600	MOVK 		X8, #1536, #2
    14e0:				02104c1f	INSERT 		X8, X4, #0, #31
    14e4:				43107314	PUSH_PB 	X8, X7, X6, X5
    14e8:				070a0000	MOVI 		X5, #0
    14ec:				07082600	MOVI 		X4, #9728
    14f0:				078b2700	MOVK 		X5, #9984, #2
    14f4:				070c0000	MOVI 		X6, #0
    14f8:				020a4c1f	INSERT 		X5, X4, #0, #31
    14fc:				07082400	MOVI 		X4, #9216
    1500:				078d2500	MOVK 		X6, #9472, #2
    1504:				070e0000	MOVI 		X7, #0
    1508:				020c4c1f	INSERT 		X6, X4, #0, #31
    150c:				07082200	MOVI 		X4, #8704
    1510:				078f2300	MOVK 		X7, #8960, #2
    1514:				07100000	MOVI 		X8, #0
    1518:				020e4c1f	INSERT 		X7, X4, #0, #31
    151c:				07082000	MOVI 		X4, #8192
    1520:				07912100	MOVK 		X8, #8448, #2
    1524:				02104c1f	INSERT 		X8, X4, #0, #31
    1528:				43107314	PUSH_PB 	X8, X7, X6, X5
    152c:				070a0000	MOVI 		X5, #0
    1530:				07082a00	MOVI 		X4, #10752
    1534:				078b2b00	MOVK 		X5, #11008, #2
    1538:				070c0000	MOVI 		X6, #0
    153c:				020a4c1f	INSERT 		X5, X4, #0, #31
    1540:				07082800	MOVI 		X4, #10240
    1544:				078d2900	MOVK 		X6, #10496, #2
    1548:				020c4c1f	INSERT 		X6, X4, #0, #31
    154c:				430c5294	PUSH_PB 	X6, X5, X5, X5
    1550:				02080880	MOV		X4, PC
    1554:				070a1238	MOVI 		X5, #4664
    1558:				41400000	NOP
    155c:				41400000	NOP
    1560:				02ca0202	SHLI.b64 	X5, #2
    1564:				000a5201	ADD.s64 	X5, X5, X4
    1568:			15e0338515450000	VF 		X5, #412
    1570:				40000099	JUMPI 		#6100 <micro$local+0x17d4>
    1574:				000c040f	CMPN.EQ.s64	X6, X0, X8
    1578:				07100000	MOVI 		X8, #0
    157c:				0000541e	CMP.NE.s64	X5, X8
    1580:				070e0004	MOVI 		X7, #4
    1584:				0210b880	MOV		X8, CONDITION_FLAG
    1588:				03d1e878	ST_IO.b64 		X8, [X30], #-1928, #0
    158c:				402000b4	JUMPCI 		#6236 <micro$local+0x185c>
    1590:				0000039e	CMP.NE.s64	X0, X7
    1594:				402000b2	JUMPCI 		#6236 <micro$local+0x185c>
    1598:				07120000	MOVI 		X9, #0
    159c:				070e2000	MOVI 		X7, #8192
    15a0:				07932100	MOVK 		X9, #8448, #2
    15a4:				07140000	MOVI 		X10, #0
    15a8:				02164800	MOV 		X11, X4
    15ac:				02127c1f	INSERT 		X9, X7, #0, #31
    15b0:				070e0200	MOVI 		X7, #512
    15b4:				07950300	MOVK 		X10, #768, #2
    15b8:				07100000	MOVI 		X8, #0
    15bc:				02d60210	SHLI.b64 	X11, #16
    15c0:				02147c1f	INSERT 		X10, X7, #0, #31
    15c4:				070e0000	MOVI 		X7, #0
    15c8:				02168c0f	INSERT 		X11, X8, #0, #15
    15cc:				078f0100	MOVK 		X7, #256, #2
    15d0:				02d60220	SHLI.b64 	X11, #32
    15d4:				071803fe	MOVI 		X12, #1022
    15d8:				020e8c1f	INSERT 		X7, X8, #0, #31
    15dc:				0216cc1f	INSERT 		X11, X12, #0, #31
    15e0:				43167524	PUSH_PB 	X11, X7, X10, X9
    15e4:				07120000	MOVI 		X9, #0
    15e8:				070e2200	MOVI 		X7, #8704
    15ec:				07932300	MOVK 		X9, #8960, #2
    15f0:				02127c1f	INSERT 		X9, X7, #0, #31
    15f4:				431294a4	PUSH_PB 	X9, X9, X9, X9
    15f8:				020e0880	MOV		X7, PC
    15fc:				071206f5	MOVI 		X9, #1781
    1600:				41400000	NOP
    1604:				41400000	NOP
    1608:				02d20202	SHLI.b64 	X9, #2
    160c:				00129381	ADD.s64 	X9, X9, X7
    1610:			15e0056515490000	VF 		X9, #43
    1618:				070e0001	MOVI 		X7, #1
    161c:				4000faf9	JUMPI 		#512 <micro$local+0x200>
    1620:				00cc750a	AND.b64  	X6, X7, X10
    1624:				0000629e	CMP.NE.s64	X6, X5
    1628:				4020ff25	JUMPCI 		#4796 <micro$local+0x12bc>
    162c:				070c0000	MOVI 		X6, #0
    1630:				070a0300	MOVI 		X5, #768
    1634:				078d2000	MOVK 		X6, #8192, #2
    1638:				070e0000	MOVI 		X7, #0
    163c:				02184800	MOV 		X12, X4
    1640:				020c5c1f	INSERT 		X6, X5, #0, #31
    1644:				070a0100	MOVI 		X5, #256
    1648:				078f0200	MOVK 		X7, #512, #2
    164c:				07160000	MOVI 		X11, #0
    1650:				02d80210	SHLI.b64 	X12, #16
    1654:				020e5c1f	INSERT 		X7, X5, #0, #31
    1658:				070a1000	MOVI 		X5, #4096
    165c:				0218bc0f	INSERT 		X12, X11, #0, #15
    1660:				02165c1f	INSERT 		X11, X5, #0, #31
    1664:				02d80220	SHLI.b64 	X12, #32
    1668:				070a07fe	MOVI 		X5, #2046
    166c:				02185c1f	INSERT 		X12, X5, #0, #31
    1670:				4318b398	PUSH_PB 	X12, X11, X7, X6
    1674:				070c0000	MOVI 		X6, #0
    1678:				070a2100	MOVI 		X5, #8448
    167c:				078d2200	MOVK 		X6, #8704, #2
    1680:				020c5c1f	INSERT 		X6, X5, #0, #31
    1684:				070a2300	MOVI 		X5, #8960
    1688:				430c5294	PUSH_PB 	X6, X5, X5, X5
    168c:				020a0880	MOV		X5, PC
    1690:				070c10ed	MOVI 		X6, #4333
    1694:				41400000	NOP
    1698:				41400000	NOP
    169c:				02cc0202	SHLI.b64 	X6, #2
    16a0:				000c6281	ADD.s64 	X6, X6, X5
    16a4:			15e0058515460000	VF 		X6, #44
    16ac:				00cc850a	AND.b64  	X6, X8, X10
    16b0:				070a0001	MOVI 		X5, #1
    16b4:				0000629e	CMP.NE.s64	X6, X5
    16b8:				40200002	JUMPCI 		#5824 <micro$local+0x16c0>
    16bc:				4000ff04	JUMPI 		#4812 <micro$local+0x12cc>
    16c0:				00cc950a	AND.b64  	X6, X9, X10
    16c4:				0000629e	CMP.NE.s64	X6, X5
    16c8:				40200043	JUMPCI 		#6100 <micro$local+0x17d4>
    16cc:				070c0000	MOVI 		X6, #0
    16d0:				070a0300	MOVI 		X5, #768
    16d4:				078d0400	MOVK 		X6, #1024, #2
    16d8:				070e0000	MOVI 		X7, #0
    16dc:				020c5c1f	INSERT 		X6, X5, #0, #31
    16e0:				070a0100	MOVI 		X5, #256
    16e4:				078f0200	MOVK 		X7, #512, #2
    16e8:				020e5c1f	INSERT 		X7, X5, #0, #31
    16ec:				070a1000	MOVI 		X5, #4096
    16f0:				07100000	MOVI 		X8, #0
    16f4:				02c80210	SHLI.b64 	X4, #16
    16f8:				02088c0f	INSERT 		X4, X8, #0, #15
    16fc:				02105c1f	INSERT 		X8, X5, #0, #31
    1700:				070afffe	MOVI 		X5, #65534
    1704:				02c80220	SHLI.b64 	X4, #32
    1708:				074b07ff	MOVK 		X5, #2047, #1
    170c:				02085c1f	INSERT 		X4, X5, #0, #31
    1710:				070a0000	MOVI 		X5, #0
    1714:				43088398	PUSH_PB 	X4, X8, X7, X6
    1718:				07080b00	MOVI 		X4, #2816
    171c:				078b2000	MOVK 		X5, #8192, #2
    1720:				070c0000	MOVI 		X6, #0
    1724:				020a4c1f	INSERT 		X5, X4, #0, #31
    1728:				07080900	MOVI 		X4, #2304
    172c:				078d0a00	MOVK 		X6, #2560, #2
    1730:				070e0000	MOVI 		X7, #0
    1734:				020c4c1f	INSERT 		X6, X4, #0, #31
    1738:				07080700	MOVI 		X4, #1792
    173c:				078f0800	MOVK 		X7, #2048, #2
    1740:				07100000	MOVI 		X8, #0
    1744:				020e4c1f	INSERT 		X7, X4, #0, #31
    1748:				07080500	MOVI 		X4, #1280
    174c:				07910600	MOVK 		X8, #1536, #2
    1750:				02104c1f	INSERT 		X8, X4, #0, #31
    1754:				43107314	PUSH_PB 	X8, X7, X6, X5
    1758:				070a0000	MOVI 		X5, #0
    175c:				07082700	MOVI 		X4, #9984
    1760:				078b2800	MOVK 		X5, #10240, #2
    1764:				070c0000	MOVI 		X6, #0
    1768:				020a4c1f	INSERT 		X5, X4, #0, #31
    176c:				07082500	MOVI 		X4, #9472
    1770:				078d2600	MOVK 		X6, #9728, #2
    1774:				070e0000	MOVI 		X7, #0
    1778:				020c4c1f	INSERT 		X6, X4, #0, #31
    177c:				07082300	MOVI 		X4, #8960
    1780:				078f2400	MOVK 		X7, #9216, #2
    1784:				07100000	MOVI 		X8, #0
    1788:				020e4c1f	INSERT 		X7, X4, #0, #31
    178c:				07082100	MOVI 		X4, #8448
    1790:				07912200	MOVK 		X8, #8704, #2
    1794:				02104c1f	INSERT 		X8, X4, #0, #31
    1798:				43107314	PUSH_PB 	X8, X7, X6, X5
    179c:				070a0000	MOVI 		X5, #0
    17a0:				07082900	MOVI 		X4, #10496
    17a4:				078b2a00	MOVK 		X5, #10752, #2
    17a8:				020a4c1f	INSERT 		X5, X4, #0, #31
    17ac:				07082b00	MOVI 		X4, #11008
    17b0:				430a4210	PUSH_PB 	X5, X4, X4, X4
    17b4:				02080880	MOV		X4, PC
    17b8:				070a1123	MOVI 		X5, #4387
    17bc:				41400000	NOP
    17c0:				41400000	NOP
    17c4:				02ca0202	SHLI.b64 	X5, #2
    17c8:				000a5201	ADD.s64 	X5, X5, X4
    17cc:			15e00f8515450000	VF 		X5, #124
    17d4:				02081880	MOV		X4, BLOCKID
    17d8:				02884980	SIGNEXT.s32 	X4, X4
    17dc:				00044103	MUL.s64 	X2, X4, X2
    17e0:				02c00208	SHLI.b64 	X0, #8
    17e4:				00042181	ADD.s64 	X2, X2, X3
    17e8:				07061200	MOVI 		X3, #4608
    17ec:				00042183	MUL.s64 	X2, X2, X3
    17f0:				07060000	MOVI 		X3, #0
    17f4:				00021101	ADD.s64 	X1, X1, X2
    17f8:				07040001	MOVI 		X2, #1
    17fc:				15c3a800	SET_FLAG_V.MTE3 	X3 <micro$local+0x5>
    1800:				07c5f000	MOVK 		X2, #61440, #3
    1804:				40c2068c	WAIT_FLAG.V.MTE3  	X3 <micro$local+0x1>
    1808:				07060000	MOVI 		X3, #0
    180c:				02042080	NEG.s64 	X2, X2
    1810:				07c7f000	MOVK 		X3, #61440, #3
    1814:				00c4110a	AND.b64  	X2, X1, X2
    1818:				00c2118a	AND.b64  	X1, X1, X3
    181c:				0706ff00	MOVI 		X3, #65280
    1820:				0747001f	MOVK 		X3, #31, #1
    1824:				00c0018a	AND.b64  	X0, X0, X3
    1828:				02060800	MOV 		X3, X0
    182c:				02c60219	SHLI.b64 	X3, #25
    1830:				00c2118b	OR.b64  	X1, X1, X3
    1834:				07060004	MOVI 		X3, #4
    1838:				02c23440	SBITSET1.b64  	X1, X3
    183c:				07060001	MOVI 		X3, #1
    1840:				07870100	MOVK 		X3, #256, #2
    1844:				00000183	MUL.s64 	X0, X0, X3
    1848:				07062000	MOVI 		X3, #8192
    184c:				74c43080	MOV_UB_TO_OUT_ALIGN_V2	[X2], [X3], X1, X0
    1850:				41c00000	DSB 		#0 <micro$local>
    1854:				40300000	DCI
    1858:				41600000	END
    185c:				1cd3e878	LD_IO.b64 		X9, [X30], #-1928, #0
    1860:				000e038f	CMPN.EQ.s64	X7, X0, X7
    1864:				07100008	MOVI 		X8, #8
    1868:				02169900	MOV		CONDITION_FLAG, X9
    186c:				40200037	JUMPCI 		#6472 <micro$local+0x1948>
    1870:				0000041e	CMP.NE.s64	X0, X8
    1874:				40200035	JUMPCI 		#6472 <micro$local+0x1948>
    1878:				07120000	MOVI 		X9, #0
    187c:				07100400	MOVI 		X8, #1024
    1880:				07930500	MOVK 		X9, #1280, #2
    1884:				07140000	MOVI 		X10, #0
    1888:				02184800	MOV 		X12, X4
    188c:				02128c1f	INSERT 		X9, X8, #0, #31
    1890:				07100200	MOVI 		X8, #512
    1894:				07950300	MOVK 		X10, #768, #2
    1898:				07160000	MOVI 		X11, #0
    189c:				02d80210	SHLI.b64 	X12, #16
    18a0:				02148c1f	INSERT 		X10, X8, #0, #31
    18a4:				07100000	MOVI 		X8, #0
    18a8:				0218bc0f	INSERT 		X12, X11, #0, #15
    18ac:				071afffe	MOVI 		X13, #65534
    18b0:				07910100	MOVK 		X8, #256, #2
    18b4:				02d80220	SHLI.b64 	X12, #32
    18b8:				075b0003	MOVK 		X13, #3, #1
    18bc:				0210bc1f	INSERT 		X8, X11, #0, #31
    18c0:				0218dc1f	INSERT 		X12, X13, #0, #31
    18c4:				43188524	PUSH_PB 	X12, X8, X10, X9
    18c8:				07120000	MOVI 		X9, #0
    18cc:				07102400	MOVI 		X8, #9216
    18d0:				07932500	MOVK 		X9, #9472, #2
    18d4:				07140000	MOVI 		X10, #0
    18d8:				02128c1f	INSERT 		X9, X8, #0, #31
    18dc:				07102200	MOVI 		X8, #8704
    18e0:				07952300	MOVK 		X10, #8960, #2
    18e4:				07180000	MOVI 		X12, #0
    18e8:				02148c1f	INSERT 		X10, X8, #0, #31
    18ec:				07102000	MOVI 		X8, #8192
    18f0:				07992100	MOVK 		X12, #8448, #2
    18f4:				071a0000	MOVI 		X13, #0
    18f8:				02188c1f	INSERT 		X12, X8, #0, #31
    18fc:				07100600	MOVI 		X8, #1536
    1900:				079b0700	MOVK 		X13, #1792, #2
    1904:				021a8c1f	INSERT 		X13, X8, #0, #31
    1908:				431ac524	PUSH_PB 	X13, X12, X10, X9
    190c:				07120000	MOVI 		X9, #0
    1910:				07102600	MOVI 		X8, #9728
    1914:				07932700	MOVK 		X9, #9984, #2
    1918:				02128c1f	INSERT 		X9, X8, #0, #31
    191c:				431294a4	PUSH_PB 	X9, X9, X9, X9
    1920:				02100880	MOV		X8, PC
    1924:				071205d8	MOVI 		X9, #1496
    1928:				41400000	NOP
    192c:				41400000	NOP
    1930:				02d20202	SHLI.b64 	X9, #2
    1934:				00129401	ADD.s64 	X9, X9, X8
    1938:			15e00a6515490000	VF 		X9, #83
    1940:				07100001	MOVI 		X8, #1
    1944:				4000fa30	JUMPI 		#516 <micro$local+0x204>
    1948:				07120000	MOVI 		X9, #0
    194c:				0010040f	CMPN.EQ.s64	X8, X0, X8
    1950:				0714000c	MOVI 		X10, #12
    1954:				0000549e	CMP.NE.s64	X5, X9
    1958:				40200048	JUMPCI 		#6776 <micro$local+0x1a78>
    195c:				0000051e	CMP.NE.s64	X0, X10
    1960:				40200046	JUMPCI 		#6776 <micro$local+0x1a78>
    1964:				07140000	MOVI 		X10, #0
    1968:				07120400	MOVI 		X9, #1024
    196c:				07950500	MOVK 		X10, #1280, #2
    1970:				07160000	MOVI 		X11, #0
    1974:				02149c1f	INSERT 		X10, X9, #0, #31
    1978:				07120200	MOVI 		X9, #512
    197c:				07970300	MOVK 		X11, #768, #2
    1980:				07180000	MOVI 		X12, #0
    1984:				021a4800	MOV 		X13, X4
    1988:				02169c1f	INSERT 		X11, X9, #0, #31
    198c:				07120000	MOVI 		X9, #0
    1990:				07990100	MOVK 		X12, #256, #2
    1994:				02da0210	SHLI.b64 	X13, #16
    1998:				02189c1f	INSERT 		X12, X9, #0, #31
    199c:				021a9c0f	INSERT 		X13, X9, #0, #15
    19a0:				0712fffe	MOVI 		X9, #65534
    19a4:				02da0220	SHLI.b64 	X13, #32
    19a8:				075303ff	MOVK 		X9, #1023, #1
    19ac:				021a9c1f	INSERT 		X13, X9, #0, #31
    19b0:				431ac5a8	PUSH_PB 	X13, X12, X11, X10
    19b4:				07140000	MOVI 		X10, #0
    19b8:				07122000	MOVI 		X9, #8192
    19bc:				07952100	MOVK 		X10, #8448, #2
    19c0:				07160000	MOVI 		X11, #0
    19c4:				02149c1f	INSERT 		X10, X9, #0, #31
    19c8:				07120a00	MOVI 		X9, #2560
    19cc:				07970b00	MOVK 		X11, #2816, #2
    19d0:				07180000	MOVI 		X12, #0
    19d4:				02169c1f	INSERT 		X11, X9, #0, #31
    19d8:				07120800	MOVI 		X9, #2048
    19dc:				07990900	MOVK 		X12, #2304, #2
    19e0:				071a0000	MOVI 		X13, #0
    19e4:				02189c1f	INSERT 		X12, X9, #0, #31
    19e8:				07120600	MOVI 		X9, #1536
    19ec:				079b0700	MOVK 		X13, #1792, #2
    19f0:				021a9c1f	INSERT 		X13, X9, #0, #31
    19f4:				431ac5a8	PUSH_PB 	X13, X12, X11, X10
    19f8:				07140000	MOVI 		X10, #0
    19fc:				07122800	MOVI 		X9, #10240
    1a00:				07952900	MOVK 		X10, #10496, #2
    1a04:				07160000	MOVI 		X11, #0
    1a08:				02149c1f	INSERT 		X10, X9, #0, #31
    1a0c:				07122600	MOVI 		X9, #9728
    1a10:				07972700	MOVK 		X11, #9984, #2
    1a14:				07180000	MOVI 		X12, #0
    1a18:				02169c1f	INSERT 		X11, X9, #0, #31
    1a1c:				07122400	MOVI 		X9, #9216
    1a20:				07992500	MOVK 		X12, #9472, #2
    1a24:				071a0000	MOVI 		X13, #0
    1a28:				02189c1f	INSERT 		X12, X9, #0, #31
    1a2c:				07122200	MOVI 		X9, #8704
    1a30:				079b2300	MOVK 		X13, #8960, #2
    1a34:				021a9c1f	INSERT 		X13, X9, #0, #31
    1a38:				431ac5a8	PUSH_PB 	X13, X12, X11, X10
    1a3c:				07140000	MOVI 		X10, #0
    1a40:				07122a00	MOVI 		X9, #10752
    1a44:				07952b00	MOVK 		X10, #11008, #2
    1a48:				02149c1f	INSERT 		X10, X9, #0, #31
    1a4c:				4314a528	PUSH_PB 	X10, X10, X10, X10
    1a50:				02120880	MOV		X9, PC
    1a54:				07140511	MOVI 		X10, #1297
    1a58:				41400000	NOP
    1a5c:				41400000	NOP
    1a60:				02d40202	SHLI.b64 	X10, #2
    1a64:				0014a481	ADD.s64 	X10, X10, X9
    1a68:			15e00f65154a0000	VF 		X10, #123
    1a70:				07160001	MOVI 		X11, #1
    1a74:				4000f9e4	JUMPI 		#516 <micro$local+0x204>
    1a78:				07180001	MOVI 		X12, #1
    1a7c:				02124800	MOV 		X9, X4
    1a80:				0016560f	CMPN.EQ.s64	X11, X5, X12
    1a84:				02d20210	SHLI.b64 	X9, #16
    1a88:				0000561e	CMP.NE.s64	X5, X12
    1a8c:				40200016	JUMPCI 		#6884 <micro$local+0x1ae4>
    1a90:				0000061e	CMP.NE.s64	X0, X12
    1a94:				40200014	JUMPCI 		#6884 <micro$local+0x1ae4>
    1a98:				07180000	MOVI 		X12, #0
    1a9c:				021a9800	MOV 		X13, X9
    1aa0:				07161000	MOVI 		X11, #4096
    1aa4:				021acc0f	INSERT 		X13, X12, #0, #15
    1aa8:				0218bc1f	INSERT 		X12, X11, #0, #31
    1aac:				02da0220	SHLI.b64 	X13, #32
    1ab0:				0716001e	MOVI 		X11, #30
    1ab4:				021abc1f	INSERT 		X13, X11, #0, #31
    1ab8:				07162000	MOVI 		X11, #8192
    1abc:				431ac5ac	PUSH_PB 	X13, X12, X11, X11
    1ac0:				02160880	MOV		X11, PC
    1ac4:				0718029f	MOVI 		X12, #671
    1ac8:				41400000	NOP
    1acc:				41400000	NOP
    1ad0:				02d80202	SHLI.b64 	X12, #2
    1ad4:				0018c581	ADD.s64 	X12, X12, X11
    1ad8:			15e001c5154c0000	VF 		X12, #14
    1ae0:				07160001	MOVI 		X11, #1
    1ae4:				07180002	MOVI 		X12, #2
    1ae8:				0000061e	CMP.NE.s64	X0, X12
    1aec:				40200019	JUMPCI 		#6992 <micro$local+0x1b50>
    1af0:				07180000	MOVI 		X12, #0
    1af4:				0000b60e	CMP.EQ.s64	X11, X12
    1af8:				40200016	JUMPCI 		#6992 <micro$local+0x1b50>
    1afc:				071c0000	MOVI 		X14, #0
    1b00:				071a0100	MOVI 		X13, #256
    1b04:				079d2000	MOVK 		X14, #8192, #2
    1b08:				021e9800	MOV 		X15, X9
    1b0c:				021cdc1f	INSERT 		X14, X13, #0, #31
    1b10:				071a1000	MOVI 		X13, #4096
    1b14:				021ecc0f	INSERT 		X15, X12, #0, #15
    1b18:				0218dc1f	INSERT 		X12, X13, #0, #31
    1b1c:				02de0220	SHLI.b64 	X15, #32
    1b20:				071a007e	MOVI 		X13, #126
    1b24:				021edc1f	INSERT 		X15, X13, #0, #31
    1b28:				071a2100	MOVI 		X13, #8448
    1b2c:				431ec734	PUSH_PB 	X15, X12, X14, X13
    1b30:				02180880	MOV		X12, PC
    1b34:				071a0291	MOVI 		X13, #657
    1b38:				41400000	NOP
    1b3c:				41400000	NOP
    1b40:				02da0202	SHLI.b64 	X13, #2
    1b44:				001ad601	ADD.s64 	X13, X13, X12
    1b48:			15e00305154d0000	VF 		X13, #24
    1b50:				07180004	MOVI 		X12, #4
    1b54:				001a061f	CMPN.NE.s64	X13, X0, X12
    1b58:				07180001	MOVI 		X12, #1
    1b5c:				00d8b60c	XOR.b64  	X12, X11, X12
    1b60:				00dad60b	OR.b64  	X13, X13, X12
    1b64:				0216d900	MOV		CONDITION_FLAG, X13
    1b68:				40200020	JUMPCI 		#7144 <micro$local+0x1be8>
    1b6c:				071c0000	MOVI 		X14, #0
    1b70:				071a0300	MOVI 		X13, #768
    1b74:				079d2000	MOVK 		X14, #8192, #2
    1b78:				071e0000	MOVI 		X15, #0
    1b7c:				021cdc1f	INSERT 		X14, X13, #0, #31
    1b80:				071a0100	MOVI 		X13, #256
    1b84:				079f0200	MOVK 		X15, #512, #2
    1b88:				07200000	MOVI 		X16, #0
    1b8c:				02229800	MOV 		X17, X9
    1b90:				021edc1f	INSERT 		X15, X13, #0, #31
    1b94:				071a1000	MOVI 		X13, #4096
    1b98:				02230c0f	INSERT 		X17, X16, #0, #15
    1b9c:				0220dc1f	INSERT 		X16, X13, #0, #31
    1ba0:				02e20220	SHLI.b64 	X17, #32
    1ba4:				071a07fe	MOVI 		X13, #2046
    1ba8:				0222dc1f	INSERT 		X17, X13, #0, #31
    1bac:				432307b8	PUSH_PB 	X17, X16, X15, X14
    1bb0:				071c0000	MOVI 		X14, #0
    1bb4:				071a2100	MOVI 		X13, #8448
    1bb8:				079d2200	MOVK 		X14, #8704, #2
    1bbc:				021cdc1f	INSERT 		X14, X13, #0, #31
    1bc0:				071a2300	MOVI 		X13, #8960
    1bc4:				431cd6b4	PUSH_PB 	X14, X13, X13, X13
    1bc8:				021a0880	MOV		X13, PC
    1bcc:				071c0283	MOVI 		X14, #643
    1bd0:				41400000	NOP
    1bd4:				41400000	NOP
    1bd8:				02dc0202	SHLI.b64 	X14, #2
    1bdc:				001ce681	ADD.s64 	X14, X14, X13
    1be0:			15e00585154e0000	VF 		X14, #44
    1be8:				071a0008	MOVI 		X13, #8
    1bec:				001a069f	CMPN.NE.s64	X13, X0, X13
    1bf0:				00d8d60b	OR.b64  	X12, X13, X12
    1bf4:				0216c900	MOV		CONDITION_FLAG, X12
    1bf8:				40200032	JUMPCI 		#7360 <micro$local+0x1cc0>
    1bfc:				071a0000	MOVI 		X13, #0
    1c00:				07180300	MOVI 		X12, #768
    1c04:				079b0400	MOVK 		X13, #1024, #2
    1c08:				071c0000	MOVI 		X14, #0
    1c0c:				021acc1f	INSERT 		X13, X12, #0, #31
    1c10:				07180100	MOVI 		X12, #256
    1c14:				079d0200	MOVK 		X14, #512, #2
    1c18:				021ccc1f	INSERT 		X14, X12, #0, #31
    1c1c:				07181000	MOVI 		X12, #4096
    1c20:				071e0000	MOVI 		X15, #0
    1c24:				02209800	MOV 		X16, X9
    1c28:				0220fc0f	INSERT 		X16, X15, #0, #15
    1c2c:				021ecc1f	INSERT 		X15, X12, #0, #31
    1c30:				0718fffe	MOVI 		X12, #65534
    1c34:				02e00220	SHLI.b64 	X16, #32
    1c38:				07590007	MOVK 		X12, #7, #1
    1c3c:				0220cc1f	INSERT 		X16, X12, #0, #31
    1c40:				4320f734	PUSH_PB 	X16, X15, X14, X13
    1c44:				071a0000	MOVI 		X13, #0
    1c48:				07182300	MOVI 		X12, #8960
    1c4c:				079b2400	MOVK 		X13, #9216, #2
    1c50:				071c0000	MOVI 		X14, #0
    1c54:				021acc1f	INSERT 		X13, X12, #0, #31
    1c58:				07182100	MOVI 		X12, #8448
    1c5c:				079d2200	MOVK 		X14, #8704, #2
    1c60:				071e0000	MOVI 		X15, #0
    1c64:				021ccc1f	INSERT 		X14, X12, #0, #31
    1c68:				07180700	MOVI 		X12, #1792
    1c6c:				079f2000	MOVK 		X15, #8192, #2
    1c70:				07200000	MOVI 		X16, #0
    1c74:				021ecc1f	INSERT 		X15, X12, #0, #31
    1c78:				07180500	MOVI 		X12, #1280
    1c7c:				07a10600	MOVK 		X16, #1536, #2
    1c80:				0220cc1f	INSERT 		X16, X12, #0, #31
    1c84:				4320f734	PUSH_PB 	X16, X15, X14, X13
    1c88:				071a0000	MOVI 		X13, #0
    1c8c:				07182500	MOVI 		X12, #9472
    1c90:				079b2600	MOVK 		X13, #9728, #2
    1c94:				021acc1f	INSERT 		X13, X12, #0, #31
    1c98:				07182700	MOVI 		X12, #9984
    1c9c:				431ac630	PUSH_PB 	X13, X12, X12, X12
    1ca0:				02180880	MOV		X12, PC
    1ca4:				071a0279	MOVI 		X13, #633
    1ca8:				41400000	NOP
    1cac:				41400000	NOP
    1cb0:				02da0202	SHLI.b64 	X13, #2
    1cb4:				001ad601	ADD.s64 	X13, X13, X12
    1cb8:			15e00a85154d0000	VF 		X13, #84
    1cc0:				0718000c	MOVI 		X12, #12
    1cc4:				071a0001	MOVI 		X13, #1
    1cc8:				0018061f	CMPN.NE.s64	X12, X0, X12
    1ccc:				00d6b68c	XOR.b64  	X11, X11, X13
    1cd0:				00d6c58b	OR.b64  	X11, X12, X11
    1cd4:				0216b900	MOV		CONDITION_FLAG, X11
    1cd8:				40200043	JUMPCI 		#7652 <micro$local+0x1de4>
    1cdc:				07180000	MOVI 		X12, #0
    1ce0:				07160300	MOVI 		X11, #768
    1ce4:				07990400	MOVK 		X12, #1024, #2
    1ce8:				071a0000	MOVI 		X13, #0
    1cec:				0218bc1f	INSERT 		X12, X11, #0, #31
    1cf0:				07160100	MOVI 		X11, #256
    1cf4:				079b0200	MOVK 		X13, #512, #2
    1cf8:				021abc1f	INSERT 		X13, X11, #0, #31
    1cfc:				07161000	MOVI 		X11, #4096
    1d00:				071c0000	MOVI 		X14, #0
    1d04:				021e9800	MOV 		X15, X9
    1d08:				021eec0f	INSERT 		X15, X14, #0, #15
    1d0c:				021cbc1f	INSERT 		X14, X11, #0, #31
    1d10:				0716fffe	MOVI 		X11, #65534
    1d14:				02de0220	SHLI.b64 	X15, #32
    1d18:				075707ff	MOVK 		X11, #2047, #1
    1d1c:				021ebc1f	INSERT 		X15, X11, #0, #31
    1d20:				431ee6b0	PUSH_PB 	X15, X14, X13, X12
    1d24:				07180000	MOVI 		X12, #0
    1d28:				07160b00	MOVI 		X11, #2816
    1d2c:				07992000	MOVK 		X12, #8192, #2
    1d30:				071a0000	MOVI 		X13, #0
    1d34:				0218bc1f	INSERT 		X12, X11, #0, #31
    1d38:				07160900	MOVI 		X11, #2304
    1d3c:				079b0a00	MOVK 		X13, #2560, #2
    1d40:				071c0000	MOVI 		X14, #0
    1d44:				021abc1f	INSERT 		X13, X11, #0, #31
    1d48:				07160700	MOVI 		X11, #1792
    1d4c:				079d0800	MOVK 		X14, #2048, #2
    1d50:				071e0000	MOVI 		X15, #0
    1d54:				021cbc1f	INSERT 		X14, X11, #0, #31
    1d58:				07160500	MOVI 		X11, #1280
    1d5c:				079f0600	MOVK 		X15, #1536, #2
    1d60:				021ebc1f	INSERT 		X15, X11, #0, #31
    1d64:				431ee6b0	PUSH_PB 	X15, X14, X13, X12
    1d68:				07180000	MOVI 		X12, #0
    1d6c:				07162700	MOVI 		X11, #9984
    1d70:				07992800	MOVK 		X12, #10240, #2
    1d74:				071a0000	MOVI 		X13, #0
    1d78:				0218bc1f	INSERT 		X12, X11, #0, #31
    1d7c:				07162500	MOVI 		X11, #9472
    1d80:				079b2600	MOVK 		X13, #9728, #2
    1d84:				071c0000	MOVI 		X14, #0
    1d88:				021abc1f	INSERT 		X13, X11, #0, #31
    1d8c:				07162300	MOVI 		X11, #8960
    1d90:				079d2400	MOVK 		X14, #9216, #2
    1d94:				071e0000	MOVI 		X15, #0
    1d98:				021cbc1f	INSERT 		X14, X11, #0, #31
    1d9c:				07162100	MOVI 		X11, #8448
    1da0:				079f2200	MOVK 		X15, #8704, #2
    1da4:				021ebc1f	INSERT 		X15, X11, #0, #31
    1da8:				431ee6b0	PUSH_PB 	X15, X14, X13, X12
    1dac:				07180000	MOVI 		X12, #0
    1db0:				07162900	MOVI 		X11, #10496
    1db4:				07992a00	MOVK 		X12, #10752, #2
    1db8:				0218bc1f	INSERT 		X12, X11, #0, #31
    1dbc:				07162b00	MOVI 		X11, #11008
    1dc0:				4318b5ac	PUSH_PB 	X12, X11, X11, X11
    1dc4:				02160880	MOV		X11, PC
    1dc8:				07180284	MOVI 		X12, #644
    1dcc:				41400000	NOP
    1dd0:				41400000	NOP
    1dd4:				02d80202	SHLI.b64 	X12, #2
    1dd8:				0018c581	ADD.s64 	X12, X12, X11
    1ddc:			15e00f85154c0000	VF 		X12, #124
    1de4:				07160002	MOVI 		X11, #2
    1de8:				0018558f	CMPN.EQ.s64	X12, X5, X11
    1dec:				0000559e	CMP.NE.s64	X5, X11
    1df0:				40200017	JUMPCI 		#7756 <micro$local+0x1e4c>
    1df4:				071a0001	MOVI 		X13, #1
    1df8:				0000069e	CMP.NE.s64	X0, X13
    1dfc:				40200014	JUMPCI 		#7756 <micro$local+0x1e4c>
    1e00:				07180000	MOVI 		X12, #0
    1e04:				071a0000	MOVI 		X13, #0
    1e08:				021c9800	MOV 		X14, X9
    1e0c:				079b2000	MOVK 		X13, #8192, #2
    1e10:				021ccc0f	INSERT 		X14, X12, #0, #15
    1e14:				021acc1f	INSERT 		X13, X12, #0, #31
    1e18:				02dc0220	SHLI.b64 	X14, #32
    1e1c:				0718000e	MOVI 		X12, #14
    1e20:				021ccc1f	INSERT 		X14, X12, #0, #31
    1e24:				431cd6b4	PUSH_PB 	X14, X13, X13, X13
    1e28:				02180880	MOV		X12, PC
    1e2c:				071a02e7	MOVI 		X13, #743
    1e30:				41400000	NOP
    1e34:				41400000	NOP
    1e38:				02da0202	SHLI.b64 	X13, #2
    1e3c:				001ad601	ADD.s64 	X13, X13, X12
    1e40:			15e001a5154d0000	VF 		X13, #13
    1e48:				07180001	MOVI 		X12, #1
    1e4c:				0000059e	CMP.NE.s64	X0, X11
    1e50:				40200019	JUMPCI 		#7860 <micro$local+0x1eb4>
    1e54:				07160000	MOVI 		X11, #0
    1e58:				0000c58e	CMP.EQ.s64	X12, X11
    1e5c:				40200016	JUMPCI 		#7860 <micro$local+0x1eb4>
    1e60:				071c0000	MOVI 		X14, #0
    1e64:				071a2000	MOVI 		X13, #8192
    1e68:				079d2100	MOVK 		X14, #8448, #2
    1e6c:				021cdc1f	INSERT 		X14, X13, #0, #31
    1e70:				071a0000	MOVI 		X13, #0
    1e74:				021e9800	MOV 		X15, X9
    1e78:				079b0100	MOVK 		X13, #256, #2
    1e7c:				021ebc0f	INSERT 		X15, X11, #0, #15
    1e80:				021abc1f	INSERT 		X13, X11, #0, #31
    1e84:				02de0220	SHLI.b64 	X15, #32
    1e88:				0716003e	MOVI 		X11, #62
    1e8c:				021ebc1f	INSERT 		X15, X11, #0, #31
    1e90:				431ed738	PUSH_PB 	X15, X13, X14, X14
    1e94:				02160880	MOV		X11, PC
    1e98:				071a02d9	MOVI 		X13, #729
    1e9c:				41400000	NOP
    1ea0:				41400000	NOP
    1ea4:				02da0202	SHLI.b64 	X13, #2
    1ea8:				001ad581	ADD.s64 	X13, X13, X11
    1eac:			15e002e5154d0000	VF 		X13, #23
    1eb4:				07160004	MOVI 		X11, #4
    1eb8:				001a059f	CMPN.NE.s64	X13, X0, X11
    1ebc:				07160001	MOVI 		X11, #1
    1ec0:				00d6c58c	XOR.b64  	X11, X12, X11
    1ec4:				00dad58b	OR.b64  	X13, X13, X11
    1ec8:				0216d900	MOV		CONDITION_FLAG, X13
    1ecc:				40200020	JUMPCI 		#8012 <micro$local+0x1f4c>
    1ed0:				071c0000	MOVI 		X14, #0
    1ed4:				071a2000	MOVI 		X13, #8192
    1ed8:				079d2100	MOVK 		X14, #8448, #2
    1edc:				071e0000	MOVI 		X15, #0
    1ee0:				021cdc1f	INSERT 		X14, X13, #0, #31
    1ee4:				071a0200	MOVI 		X13, #512
    1ee8:				079f0300	MOVK 		X15, #768, #2
    1eec:				021edc1f	INSERT 		X15, X13, #0, #31
    1ef0:				071a0000	MOVI 		X13, #0
    1ef4:				07200000	MOVI 		X16, #0
    1ef8:				02229800	MOV 		X17, X9
    1efc:				07a10100	MOVK 		X16, #256, #2
    1f00:				0222dc0f	INSERT 		X17, X13, #0, #15
    1f04:				0220dc1f	INSERT 		X16, X13, #0, #31
    1f08:				02e20220	SHLI.b64 	X17, #32
    1f0c:				071a03fe	MOVI 		X13, #1022
    1f10:				0222dc1f	INSERT 		X17, X13, #0, #31
    1f14:				432307b8	PUSH_PB 	X17, X16, X15, X14
    1f18:				071c0000	MOVI 		X14, #0
    1f1c:				071a2200	MOVI 		X13, #8704
    1f20:				079d2300	MOVK 		X14, #8960, #2
    1f24:				021cdc1f	INSERT 		X14, X13, #0, #31
    1f28:				431ce738	PUSH_PB 	X14, X14, X14, X14
    1f2c:				021a0880	MOV		X13, PC
    1f30:				071c02ca	MOVI 		X14, #714
    1f34:				41400000	NOP
    1f38:				41400000	NOP
    1f3c:				02dc0202	SHLI.b64 	X14, #2
    1f40:				001ce681	ADD.s64 	X14, X14, X13
    1f44:			15e00565154e0000	VF 		X14, #43
    1f4c:				071a0008	MOVI 		X13, #8
    1f50:				001a069f	CMPN.NE.s64	X13, X0, X13
    1f54:				00d6d58b	OR.b64  	X11, X13, X11
    1f58:				0216b900	MOV		CONDITION_FLAG, X11
    1f5c:				40200032	JUMPCI 		#8228 <micro$local+0x2024>
    1f60:				071a0000	MOVI 		X13, #0
    1f64:				07160400	MOVI 		X11, #1024
    1f68:				079b0500	MOVK 		X13, #1280, #2
    1f6c:				071c0000	MOVI 		X14, #0
    1f70:				021abc1f	INSERT 		X13, X11, #0, #31
    1f74:				07160200	MOVI 		X11, #512
    1f78:				079d0300	MOVK 		X14, #768, #2
    1f7c:				071e0000	MOVI 		X15, #0
    1f80:				021cbc1f	INSERT 		X14, X11, #0, #31
    1f84:				07160000	MOVI 		X11, #0
    1f88:				079f0100	MOVK 		X15, #256, #2
    1f8c:				02209800	MOV 		X16, X9
    1f90:				021ebc1f	INSERT 		X15, X11, #0, #31
    1f94:				0220bc0f	INSERT 		X16, X11, #0, #15
    1f98:				0716fffe	MOVI 		X11, #65534
    1f9c:				02e00220	SHLI.b64 	X16, #32
    1fa0:				07570003	MOVK 		X11, #3, #1
    1fa4:				0220bc1f	INSERT 		X16, X11, #0, #31
    1fa8:				4320f734	PUSH_PB 	X16, X15, X14, X13
    1fac:				071a0000	MOVI 		X13, #0
    1fb0:				07162400	MOVI 		X11, #9216
    1fb4:				079b2500	MOVK 		X13, #9472, #2
    1fb8:				071c0000	MOVI 		X14, #0
    1fbc:				021abc1f	INSERT 		X13, X11, #0, #31
    1fc0:				07162200	MOVI 		X11, #8704
    1fc4:				079d2300	MOVK 		X14, #8960, #2
    1fc8:				071e0000	MOVI 		X15, #0
    1fcc:				021cbc1f	INSERT 		X14, X11, #0, #31
    1fd0:				07162000	MOVI 		X11, #8192
    1fd4:				079f2100	MOVK 		X15, #8448, #2
    1fd8:				07200000	MOVI 		X16, #0
    1fdc:				021ebc1f	INSERT 		X15, X11, #0, #31
    1fe0:				07160600	MOVI 		X11, #1536
    1fe4:				07a10700	MOVK 		X16, #1792, #2
    1fe8:				0220bc1f	INSERT 		X16, X11, #0, #31
    1fec:				4320f734	PUSH_PB 	X16, X15, X14, X13
    1ff0:				071a0000	MOVI 		X13, #0
    1ff4:				07162600	MOVI 		X11, #9728
    1ff8:				079b2700	MOVK 		X13, #9984, #2
    1ffc:				021abc1f	INSERT 		X13, X11, #0, #31
    2000:				431ad6b4	PUSH_PB 	X13, X13, X13, X13
    2004:				02160880	MOV		X11, PC
    2008:				071a02bf	MOVI 		X13, #703
    200c:				41400000	NOP
    2010:				41400000	NOP
    2014:				02da0202	SHLI.b64 	X13, #2
    2018:				001ad581	ADD.s64 	X13, X13, X11
    201c:			15e00a65154d0000	VF 		X13, #83
    2024:				0716000c	MOVI 		X11, #12
    2028:				001a059f	CMPN.NE.s64	X13, X0, X11
    202c:				07160001	MOVI 		X11, #1
    2030:				00d8c58c	XOR.b64  	X12, X12, X11
    2034:				00d8d60b	OR.b64  	X12, X13, X12
    2038:				0216c900	MOV		CONDITION_FLAG, X12
    203c:				40200047	JUMPCI 		#8536 <micro$local+0x2158>
    2040:				07180000	MOVI 		X12, #0
    2044:				07140400	MOVI 		X10, #1024
    2048:				07990500	MOVK 		X12, #1280, #2
    204c:				071a0000	MOVI 		X13, #0
    2050:				0218ac1f	INSERT 		X12, X10, #0, #31
    2054:				07140200	MOVI 		X10, #512
    2058:				079b0300	MOVK 		X13, #768, #2
    205c:				071c0000	MOVI 		X14, #0
    2060:				021aac1f	INSERT 		X13, X10, #0, #31
    2064:				07140000	MOVI 		X10, #0
    2068:				079d0100	MOVK 		X14, #256, #2
    206c:				021cac1f	INSERT 		X14, X10, #0, #31
    2070:				0212ac0f	INSERT 		X9, X10, #0, #15
    2074:				0714fffe	MOVI 		X10, #65534
    2078:				02d20220	SHLI.b64 	X9, #32
    207c:				075503ff	MOVK 		X10, #1023, #1
    2080:				0212ac1f	INSERT 		X9, X10, #0, #31
    2084:				07140000	MOVI 		X10, #0
    2088:				4312e6b0	PUSH_PB 	X9, X14, X13, X12
    208c:				07122000	MOVI 		X9, #8192
    2090:				07952100	MOVK 		X10, #8448, #2
    2094:				07180000	MOVI 		X12, #0
    2098:				02149c1f	INSERT 		X10, X9, #0, #31
    209c:				07120a00	MOVI 		X9, #2560
    20a0:				07990b00	MOVK 		X12, #2816, #2
    20a4:				071a0000	MOVI 		X13, #0
    20a8:				02189c1f	INSERT 		X12, X9, #0, #31
    20ac:				07120800	MOVI 		X9, #2048
    20b0:				079b0900	MOVK 		X13, #2304, #2
    20b4:				071c0000	MOVI 		X14, #0
    20b8:				021a9c1f	INSERT 		X13, X9, #0, #31
    20bc:				07120600	MOVI 		X9, #1536
    20c0:				079d0700	MOVK 		X14, #1792, #2
    20c4:				021c9c1f	INSERT 		X14, X9, #0, #31
    20c8:				431cd628	PUSH_PB 	X14, X13, X12, X10
    20cc:				07140000	MOVI 		X10, #0
    20d0:				07122800	MOVI 		X9, #10240
    20d4:				07952900	MOVK 		X10, #10496, #2
    20d8:				07180000	MOVI 		X12, #0
    20dc:				02149c1f	INSERT 		X10, X9, #0, #31
    20e0:				07122600	MOVI 		X9, #9728
    20e4:				07992700	MOVK 		X12, #9984, #2
    20e8:				071a0000	MOVI 		X13, #0
    20ec:				02189c1f	INSERT 		X12, X9, #0, #31
    20f0:				07122400	MOVI 		X9, #9216
    20f4:				079b2500	MOVK 		X13, #9472, #2
    20f8:				071c0000	MOVI 		X14, #0
    20fc:				021a9c1f	INSERT 		X13, X9, #0, #31
    2100:				07122200	MOVI 		X9, #8704
    2104:				079d2300	MOVK 		X14, #8960, #2
    2108:				021c9c1f	INSERT 		X14, X9, #0, #31
    210c:				431cd628	PUSH_PB 	X14, X13, X12, X10
    2110:				07140000	MOVI 		X10, #0
    2114:				07122a00	MOVI 		X9, #10752
    2118:				07952b00	MOVK 		X10, #11008, #2
    211c:				02149c1f	INSERT 		X10, X9, #0, #31
    2120:				4314a528	PUSH_PB 	X10, X10, X10, X10
    2124:				02120880	MOV		X9, PC
    2128:				071402e1	MOVI 		X10, #737
    212c:				41400000	NOP
    2130:				41400000	NOP
    2134:				02d40202	SHLI.b64 	X10, #2
    2138:				0014a481	ADD.s64 	X10, X10, X9
    213c:			15e00f65154a0000	VF 		X10, #123
    2144:				07140005	MOVI 		X10, #5
    2148:				0012550f	CMPN.EQ.s64	X9, X5, X10
    214c:				0000551e	CMP.NE.s64	X5, X10
    2150:				4020f913	JUMPCI 		#1436 <micro$local+0x59c>
    2154:				4000f8fb	JUMPI 		#1344 <micro$local+0x540>
    2158:				07160003	MOVI 		X11, #3
    215c:				0018558f	CMPN.EQ.s64	X12, X5, X11
    2160:				0000559e	CMP.NE.s64	X5, X11
    2164:				40200017	JUMPCI 		#8640 <micro$local+0x21c0>
    2168:				07160001	MOVI 		X11, #1
    216c:				0000059e	CMP.NE.s64	X0, X11
    2170:				40200014	JUMPCI 		#8640 <micro$local+0x21c0>
    2174:				07180000	MOVI 		X12, #0
    2178:				021a9800	MOV 		X13, X9
    217c:				07161000	MOVI 		X11, #4096
    2180:				021acc0f	INSERT 		X13, X12, #0, #15
    2184:				0218bc1f	INSERT 		X12, X11, #0, #31
    2188:				02da0220	SHLI.b64 	X13, #32
    218c:				0716001e	MOVI 		X11, #30
    2190:				021abc1f	INSERT 		X13, X11, #0, #31
    2194:				07162000	MOVI 		X11, #8192
    2198:				431ac5ac	PUSH_PB 	X13, X12, X11, X11
    219c:				02160880	MOV		X11, PC
    21a0:				071802ac	MOVI 		X12, #684
    21a4:				41400000	NOP
    21a8:				41400000	NOP
    21ac:				02d80202	SHLI.b64 	X12, #2
    21b0:				0018c581	ADD.s64 	X12, X12, X11
    21b4:			15e002e5154c0000	VF 		X12, #23
    21bc:				07180001	MOVI 		X12, #1
    21c0:				07160002	MOVI 		X11, #2
    21c4:				0000059e	CMP.NE.s64	X0, X11
    21c8:				4020001b	JUMPCI 		#8756 <micro$local+0x2234>
    21cc:				07160000	MOVI 		X11, #0
    21d0:				0000c58e	CMP.EQ.s64	X12, X11
    21d4:				40200018	JUMPCI 		#8756 <micro$local+0x2234>
    21d8:				07180000	MOVI 		X12, #0
    21dc:				070c0100	MOVI 		X6, #256
    21e0:				07992000	MOVK 		X12, #8192, #2
    21e4:				021a9800	MOV 		X13, X9
    21e8:				02186c1f	INSERT 		X12, X6, #0, #31
    21ec:				070c1000	MOVI 		X6, #4096
    21f0:				021abc0f	INSERT 		X13, X11, #0, #15
    21f4:				02166c1f	INSERT 		X11, X6, #0, #31
    21f8:				02da0220	SHLI.b64 	X13, #32
    21fc:				070c007e	MOVI 		X6, #126
    2200:				021a6c1f	INSERT 		X13, X6, #0, #31
    2204:				070c2100	MOVI 		X6, #8448
    2208:				431ab618	PUSH_PB 	X13, X11, X12, X6
    220c:				020c0880	MOV		X6, PC
    2210:				0716043f	MOVI 		X11, #1087
    2214:				41400000	NOP
    2218:				41400000	NOP
    221c:				02d60202	SHLI.b64 	X11, #2
    2220:				0016b301	ADD.s64 	X11, X11, X6
    2224:			15e00525154b0000	VF 		X11, #41
    222c:				07180001	MOVI 		X12, #1
    2230:				070c0001	MOVI 		X6, #1
    2234:				07160004	MOVI 		X11, #4
    2238:				0000059e	CMP.NE.s64	X0, X11
    223c:				40200024	JUMPCI 		#8908 <micro$local+0x22cc>
    2240:				07160000	MOVI 		X11, #0
    2244:				0000c58e	CMP.EQ.s64	X12, X11
    2248:				40200021	JUMPCI 		#8908 <micro$local+0x22cc>
    224c:				07180000	MOVI 		X12, #0
    2250:				070e0300	MOVI 		X7, #768
    2254:				07992000	MOVK 		X12, #8192, #2
    2258:				071a0000	MOVI 		X13, #0
    225c:				02187c1f	INSERT 		X12, X7, #0, #31
    2260:				070e0100	MOVI 		X7, #256
    2264:				079b0200	MOVK 		X13, #512, #2
    2268:				021c9800	MOV 		X14, X9
    226c:				021a7c1f	INSERT 		X13, X7, #0, #31
    2270:				070e1000	MOVI 		X7, #4096
    2274:				021cbc0f	INSERT 		X14, X11, #0, #15
    2278:				02167c1f	INSERT 		X11, X7, #0, #31
    227c:				02dc0220	SHLI.b64 	X14, #32
    2280:				070e07fe	MOVI 		X7, #2046
    2284:				021c7c1f	INSERT 		X14, X7, #0, #31
    2288:				431cb6b0	PUSH_PB 	X14, X11, X13, X12
    228c:				07160000	MOVI 		X11, #0
    2290:				070e2100	MOVI 		X7, #8448
    2294:				07972200	MOVK 		X11, #8704, #2
    2298:				02167c1f	INSERT 		X11, X7, #0, #31
    229c:				070e2300	MOVI 		X7, #8960
    22a0:				4316739c	PUSH_PB 	X11, X7, X7, X7
    22a4:				020e0880	MOV		X7, PC
    22a8:				07160442	MOVI 		X11, #1090
    22ac:				41400000	NOP
    22b0:				41400000	NOP
    22b4:				02d60202	SHLI.b64 	X11, #2
    22b8:				0016b381	ADD.s64 	X11, X11, X7
    22bc:			15e009a5154b0000	VF 		X11, #77
    22c4:				070e0001	MOVI 		X7, #1
    22c8:				07180001	MOVI 		X12, #1
    22cc:				07160008	MOVI 		X11, #8
    22d0:				0000059e	CMP.NE.s64	X0, X11
    22d4:				40200036	JUMPCI 		#9132 <micro$local+0x23ac>
    22d8:				07160000	MOVI 		X11, #0
    22dc:				0000c58e	CMP.EQ.s64	X12, X11
    22e0:				40200033	JUMPCI 		#9132 <micro$local+0x23ac>
    22e4:				07180000	MOVI 		X12, #0
    22e8:				07100300	MOVI 		X8, #768
    22ec:				07990400	MOVK 		X12, #1024, #2
    22f0:				071a0000	MOVI 		X13, #0
    22f4:				02188c1f	INSERT 		X12, X8, #0, #31
    22f8:				07100100	MOVI 		X8, #256
    22fc:				079b0200	MOVK 		X13, #512, #2
    2300:				021a8c1f	INSERT 		X13, X8, #0, #31
    2304:				07101000	MOVI 		X8, #4096
    2308:				021c9800	MOV 		X14, X9
    230c:				021cbc0f	INSERT 		X14, X11, #0, #15
    2310:				02168c1f	INSERT 		X11, X8, #0, #31
    2314:				0710fffe	MOVI 		X8, #65534
    2318:				02dc0220	SHLI.b64 	X14, #32
    231c:				07510007	MOVK 		X8, #7, #1
    2320:				021c8c1f	INSERT 		X14, X8, #0, #31
    2324:				431cb6b0	PUSH_PB 	X14, X11, X13, X12
    2328:				07160000	MOVI 		X11, #0
    232c:				07102300	MOVI 		X8, #8960
    2330:				07972400	MOVK 		X11, #9216, #2
    2334:				07180000	MOVI 		X12, #0
    2338:				02168c1f	INSERT 		X11, X8, #0, #31
    233c:				07102100	MOVI 		X8, #8448
    2340:				07992200	MOVK 		X12, #8704, #2
    2344:				071a0000	MOVI 		X13, #0
    2348:				02188c1f	INSERT 		X12, X8, #0, #31
    234c:				07100700	MOVI 		X8, #1792
    2350:				079b2000	MOVK 		X13, #8192, #2
    2354:				071c0000	MOVI 		X14, #0
    2358:				021a8c1f	INSERT 		X13, X8, #0, #31
    235c:				07100500	MOVI 		X8, #1280
    2360:				079d0600	MOVK 		X14, #1536, #2
    2364:				021c8c1f	INSERT 		X14, X8, #0, #31
    2368:				431cd62c	PUSH_PB 	X14, X13, X12, X11
    236c:				07160000	MOVI 		X11, #0
    2370:				07102500	MOVI 		X8, #9472
    2374:				07972600	MOVK 		X11, #9728, #2
    2378:				02168c1f	INSERT 		X11, X8, #0, #31
    237c:				07102700	MOVI 		X8, #9984
    2380:				43168420	PUSH_PB 	X11, X8, X8, X8
    2384:				02100880	MOV		X8, PC
    2388:				07160457	MOVI 		X11, #1111
    238c:				41400000	NOP
    2390:				41400000	NOP
    2394:				02d60202	SHLI.b64 	X11, #2
    2398:				0016b401	ADD.s64 	X11, X11, X8
    239c:			15e012a5154b0000	VF 		X11, #149
    23a4:				07180001	MOVI 		X12, #1
    23a8:				07100001	MOVI 		X8, #1
    23ac:				0016050f	CMPN.EQ.s64	X11, X0, X10
    23b0:				0714000c	MOVI 		X10, #12
    23b4:				0000051e	CMP.NE.s64	X0, X10
    23b8:				40200046	JUMPCI 		#9424 <micro$local+0x24d0>
    23bc:				07140000	MOVI 		X10, #0
    23c0:				0000c50e	CMP.EQ.s64	X12, X10
    23c4:				40200043	JUMPCI 		#9424 <micro$local+0x24d0>
    23c8:				07180000	MOVI 		X12, #0
    23cc:				07160300	MOVI 		X11, #768
    23d0:				07990400	MOVK 		X12, #1024, #2
    23d4:				071a0000	MOVI 		X13, #0
    23d8:				0218bc1f	INSERT 		X12, X11, #0, #31
    23dc:				07160100	MOVI 		X11, #256
    23e0:				079b0200	MOVK 		X13, #512, #2
    23e4:				021abc1f	INSERT 		X13, X11, #0, #31
    23e8:				07161000	MOVI 		X11, #4096
    23ec:				021c9800	MOV 		X14, X9
    23f0:				021cac0f	INSERT 		X14, X10, #0, #15
    23f4:				0214bc1f	INSERT 		X10, X11, #0, #31
    23f8:				0716fffe	MOVI 		X11, #65534
    23fc:				02dc0220	SHLI.b64 	X14, #32
    2400:				075707ff	MOVK 		X11, #2047, #1
    2404:				021cbc1f	INSERT 		X14, X11, #0, #31
    2408:				07160000	MOVI 		X11, #0
    240c:				431ca6b0	PUSH_PB 	X14, X10, X13, X12
    2410:				07140b00	MOVI 		X10, #2816
    2414:				07972000	MOVK 		X11, #8192, #2
    2418:				07180000	MOVI 		X12, #0
    241c:				0216ac1f	INSERT 		X11, X10, #0, #31
    2420:				07140900	MOVI 		X10, #2304
    2424:				07990a00	MOVK 		X12, #2560, #2
    2428:				071a0000	MOVI 		X13, #0
    242c:				0218ac1f	INSERT 		X12, X10, #0, #31
    2430:				07140700	MOVI 		X10, #1792
    2434:				079b0800	MOVK 		X13, #2048, #2
    2438:				071c0000	MOVI 		X14, #0
    243c:				021aac1f	INSERT 		X13, X10, #0, #31
    2440:				07140500	MOVI 		X10, #1280
    2444:				079d0600	MOVK 		X14, #1536, #2
    2448:				021cac1f	INSERT 		X14, X10, #0, #31
    244c:				431cd62c	PUSH_PB 	X14, X13, X12, X11
    2450:				07160000	MOVI 		X11, #0
    2454:				07142700	MOVI 		X10, #9984
    2458:				07972800	MOVK 		X11, #10240, #2
    245c:				07180000	MOVI 		X12, #0
    2460:				0216ac1f	INSERT 		X11, X10, #0, #31
    2464:				07142500	MOVI 		X10, #9472
    2468:				07992600	MOVK 		X12, #9728, #2
    246c:				071a0000	MOVI 		X13, #0
    2470:				0218ac1f	INSERT 		X12, X10, #0, #31
    2474:				07142300	MOVI 		X10, #8960
    2478:				079b2400	MOVK 		X13, #9216, #2
    247c:				071c0000	MOVI 		X14, #0
    2480:				021aac1f	INSERT 		X13, X10, #0, #31
    2484:				07142100	MOVI 		X10, #8448
    2488:				079d2200	MOVK 		X14, #8704, #2
    248c:				021cac1f	INSERT 		X14, X10, #0, #31
    2490:				431cd62c	PUSH_PB 	X14, X13, X12, X11
    2494:				07160000	MOVI 		X11, #0
    2498:				07142900	MOVI 		X10, #10496
    249c:				07972a00	MOVK 		X11, #10752, #2
    24a0:				0216ac1f	INSERT 		X11, X10, #0, #31
    24a4:				07142b00	MOVI 		X10, #11008
    24a8:				4316a528	PUSH_PB 	X11, X10, X10, X10
    24ac:				02140880	MOV		X10, PC
    24b0:				071604a2	MOVI 		X11, #1186
    24b4:				41400000	NOP
    24b8:				41400000	NOP
    24bc:				02d60202	SHLI.b64 	X11, #2
    24c0:				0016b501	ADD.s64 	X11, X11, X10
    24c4:			15e01ba5154b0000	VF 		X11, #221
    24cc:				07160001	MOVI 		X11, #1
    24d0:				07140004	MOVI 		X10, #4
    24d4:				0018550f	CMPN.EQ.s64	X12, X5, X10
    24d8:				0000551e	CMP.NE.s64	X5, X10
    24dc:				40200016	JUMPCI 		#9524 <micro$local+0x2534>
    24e0:				07140001	MOVI 		X10, #1
    24e4:				0000051e	CMP.NE.s64	X0, X10
    24e8:				40200013	JUMPCI 		#9524 <micro$local+0x2534>
    24ec:				07180000	MOVI 		X12, #0
    24f0:				071a0000	MOVI 		X13, #0
    24f4:				079b2000	MOVK 		X13, #8192, #2
    24f8:				0212cc0f	INSERT 		X9, X12, #0, #15
    24fc:				021acc1f	INSERT 		X13, X12, #0, #31
    2500:				02d20220	SHLI.b64 	X9, #32
    2504:				0718000e	MOVI 		X12, #14
    2508:				0212cc1f	INSERT 		X9, X12, #0, #31
    250c:				4312d6b4	PUSH_PB 	X9, X13, X13, X13
    2510:				02120880	MOV		X9, PC
    2514:				07180566	MOVI 		X12, #1382
    2518:				41400000	NOP
    251c:				41400000	NOP
    2520:				02d80202	SHLI.b64 	X12, #2
    2524:				0018c481	ADD.s64 	X12, X12, X9
    2528:			15e001a5154c0000	VF 		X12, #13
    2530:				4000f737	JUMPI 		#524 <micro$local+0x20c>
    2534:				0214c800	MOV 		X10, X12
    2538:				4000f735	JUMPI 		#524 <micro$local+0x20c>

000000000000253c <_ZL6chainsILi1ELi1EEvPU3AS6fS1_t.vector.thread>:
    253c:				82040155	PSET.b32 	P1, #0
    2540:				00100018	VLDI 	V0, [S4], #0, #0, #0
    2544:				02180018	VLDI 	V1, [S6], #0, #0, #0
    2548:				c180231e	VLOOPV2_V310 	S3, #8, #1, #1
    254c:				820427db	VDIV.f32 	V1, V0, V1, P1
    2550:				820427db	VDIV.f32 	V1, V0, V1, P1
    2554:				820427db	VDIV.f32 	V1, V0, V1, P1
    2558:				820427db	VDIV.f32 	V1, V0, V1, P1
    255c:				820427db	VDIV.f32 	V1, V0, V1, P1
    2560:				820427db	VDIV.f32 	V1, V0, V1, P1
    2564:				820427db	VDIV.f32 	V1, V0, V1, P1
    2568:				820427db	VDIV.f32 	V1, V0, V1, P1
    256c:				4220010a	VSTI 	V1, [S8], #0, #2, P1, #0
    2570:				c0000017	SEND

0000000000002574 <_ZL6chainsILi2ELi1EEvPU3AS6fS1_t.vector.thread>:
    2574:				82040155	PSET.b32 	P1, #0
    2578:				00100018	VLDI 	V0, [S4], #0, #0, #0
    257c:				04180018	VLDI 	V2, [S6], #0, #0, #0
    2580:				02200018	VLDI 	V1, [S8], #0, #0, #0
    2584:				c180431e	VLOOPV2_V310 	S3, #16, #1, #1
    2588:				840447db	VDIV.f32 	V2, V0, V2, P1
    258c:				820427db	VDIV.f32 	V1, V0, V1, P1
    2590:				840447db	VDIV.f32 	V2, V0, V2, P1
    2594:				820427db	VDIV.f32 	V1, V0, V1, P1
    2598:				840447db	VDIV.f32 	V2, V0, V2, P1
    259c:				820427db	VDIV.f32 	V1, V0, V1, P1
    25a0:				840447db	VDIV.f32 	V2, V0, V2, P1
    25a4:				820427db	VDIV.f32 	V1, V0, V1, P1
    25a8:				840447db	VDIV.f32 	V2, V0, V2, P1
    25ac:				820427db	VDIV.f32 	V1, V0, V1, P1
    25b0:				840447db	VDIV.f32 	V2, V0, V2, P1
    25b4:				820427db	VDIV.f32 	V1, V0, V1, P1
    25b8:				840447db	VDIV.f32 	V2, V0, V2, P1
    25bc:				820427db	VDIV.f32 	V1, V0, V1, P1
    25c0:				840447db	VDIV.f32 	V2, V0, V2, P1
    25c4:				820427db	VDIV.f32 	V1, V0, V1, P1
    25c8:				4428010a	VSTI 	V2, [S10], #0, #2, P1, #0
    25cc:				4230010a	VSTI 	V1, [S12], #0, #2, P1, #0
    25d0:				c0000017	SEND

00000000000025d4 <_ZL6chainsILi4ELi1EEvPU3AS6fS1_t.vector.thread>:
    25d4:				82040155	PSET.b32 	P1, #0
    25d8:				00100018	VLDI 	V0, [S4], #0, #0, #0
    25dc:				08180018	VLDI 	V4, [S6], #0, #0, #0
    25e0:				06200018	VLDI 	V3, [S8], #0, #0, #0
    25e4:				04280018	VLDI 	V2, [S10], #0, #0, #0
    25e8:				02300018	VLDI 	V1, [S12], #0, #0, #0
    25ec:				c180831e	VLOOPV2_V310 	S3, #32, #1, #1
    25f0:				880487db	VDIV.f32 	V4, V0, V4, P1
    25f4:				860467db	VDIV.f32 	V3, V0, V3, P1
    25f8:				840447db	VDIV.f32 	V2, V0, V2, P1
    25fc:				820427db	VDIV.f32 	V1, V0, V1, P1
    2600:				880487db	VDIV.f32 	V4, V0, V4, P1
    2604:				860467db	VDIV.f32 	V3, V0, V3, P1
    2608:				840447db	VDIV.f32 	V2, V0, V2, P1
    260c:				820427db	VDIV.f32 	V1, V0, V1, P1
    2610:				880487db	VDIV.f32 	V4, V0, V4, P1
    2614:				860467db	VDIV.f32 	V3, V0, V3, P1
    2618:				840447db	VDIV.f32 	V2, V0, V2, P1
    261c:				820427db	VDIV.f32 	V1, V0, V1, P1
    2620:				880487db	VDIV.f32 	V4, V0, V4, P1
    2624:				860467db	VDIV.f32 	V3, V0, V3, P1
    2628:				840447db	VDIV.f32 	V2, V0, V2, P1
    262c:				820427db	VDIV.f32 	V1, V0, V1, P1
    2630:				880487db	VDIV.f32 	V4, V0, V4, P1
    2634:				860467db	VDIV.f32 	V3, V0, V3, P1
    2638:				840447db	VDIV.f32 	V2, V0, V2, P1
    263c:				820427db	VDIV.f32 	V1, V0, V1, P1
    2640:				880487db	VDIV.f32 	V4, V0, V4, P1
    2644:				860467db	VDIV.f32 	V3, V0, V3, P1
    2648:				840447db	VDIV.f32 	V2, V0, V2, P1
    264c:				820427db	VDIV.f32 	V1, V0, V1, P1
    2650:				880487db	VDIV.f32 	V4, V0, V4, P1
    2654:				860467db	VDIV.f32 	V3, V0, V3, P1
    2658:				840447db	VDIV.f32 	V2, V0, V2, P1
    265c:				820427db	VDIV.f32 	V1, V0, V1, P1
    2660:				880487db	VDIV.f32 	V4, V0, V4, P1
    2664:				860467db	VDIV.f32 	V3, V0, V3, P1
    2668:				840447db	VDIV.f32 	V2, V0, V2, P1
    266c:				820427db	VDIV.f32 	V1, V0, V1, P1
    2670:				4838010a	VSTI 	V4, [S14], #0, #2, P1, #0
    2674:				4640010a	VSTI 	V3, [S16], #0, #2, P1, #0
    2678:				4448010a	VSTI 	V2, [S18], #0, #2, P1, #0
    267c:				4250010a	VSTI 	V1, [S20], #0, #2, P1, #0
    2680:				c0000017	SEND

0000000000002684 <_ZL6chainsILi8ELi1EEvPU3AS6fS1_t.vector.thread>:
    2684:				82040155	PSET.b32 	P1, #0
    2688:				00100018	VLDI 	V0, [S4], #0, #0, #0
    268c:				10180018	VLDI 	V8, [S6], #0, #0, #0
    2690:				0e200018	VLDI 	V7, [S8], #0, #0, #0
    2694:				0c280018	VLDI 	V6, [S10], #0, #0, #0
    2698:				0a300018	VLDI 	V5, [S12], #0, #0, #0
    269c:				08380018	VLDI 	V4, [S14], #0, #0, #0
    26a0:				06400018	VLDI 	V3, [S16], #0, #0, #0
    26a4:				04480018	VLDI 	V2, [S18], #0, #0, #0
    26a8:				02500018	VLDI 	V1, [S20], #0, #0, #0
    26ac:				c181031e	VLOOPV2_V310 	S3, #64, #1, #1
    26b0:				900507db	VDIV.f32 	V8, V0, V8, P1
    26b4:				8e04e7db	VDIV.f32 	V7, V0, V7, P1
    26b8:				8c04c7db	VDIV.f32 	V6, V0, V6, P1
    26bc:				8a04a7db	VDIV.f32 	V5, V0, V5, P1
    26c0:				880487db	VDIV.f32 	V4, V0, V4, P1
    26c4:				860467db	VDIV.f32 	V3, V0, V3, P1
    26c8:				840447db	VDIV.f32 	V2, V0, V2, P1
    26cc:				820427db	VDIV.f32 	V1, V0, V1, P1
    26d0:				900507db	VDIV.f32 	V8, V0, V8, P1
    26d4:				8e04e7db	VDIV.f32 	V7, V0, V7, P1
    26d8:				8c04c7db	VDIV.f32 	V6, V0, V6, P1
    26dc:				8a04a7db	VDIV.f32 	V5, V0, V5, P1
    26e0:				880487db	VDIV.f32 	V4, V0, V4, P1
    26e4:				860467db	VDIV.f32 	V3, V0, V3, P1
    26e8:				840447db	VDIV.f32 	V2, V0, V2, P1
    26ec:				820427db	VDIV.f32 	V1, V0, V1, P1
    26f0:				900507db	VDIV.f32 	V8, V0, V8, P1
    26f4:				8e04e7db	VDIV.f32 	V7, V0, V7, P1
    26f8:				8c04c7db	VDIV.f32 	V6, V0, V6, P1
    26fc:				8a04a7db	VDIV.f32 	V5, V0, V5, P1
    2700:				880487db	VDIV.f32 	V4, V0, V4, P1
    2704:				860467db	VDIV.f32 	V3, V0, V3, P1
    2708:				840447db	VDIV.f32 	V2, V0, V2, P1
    270c:				820427db	VDIV.f32 	V1, V0, V1, P1
    2710:				900507db	VDIV.f32 	V8, V0, V8, P1
    2714:				8e04e7db	VDIV.f32 	V7, V0, V7, P1
    2718:				8c04c7db	VDIV.f32 	V6, V0, V6, P1
    271c:				8a04a7db	VDIV.f32 	V5, V0, V5, P1
    2720:				880487db	VDIV.f32 	V4, V0, V4, P1
    2724:				860467db	VDIV.f32 	V3, V0, V3, P1
    2728:				840447db	VDIV.f32 	V2, V0, V2, P1
    272c:				820427db	VDIV.f32 	V1, V0, V1, P1
    2730:				900507db	VDIV.f32 	V8, V0, V8, P1
    2734:				8e04e7db	VDIV.f32 	V7, V0, V7, P1
    2738:				8c04c7db	VDIV.f32 	V6, V0, V6, P1
    273c:				8a04a7db	VDIV.f32 	V5, V0, V5, P1
    2740:				880487db	VDIV.f32 	V4, V0, V4, P1
    2744:				860467db	VDIV.f32 	V3, V0, V3, P1
    2748:				840447db	VDIV.f32 	V2, V0, V2, P1
    274c:				820427db	VDIV.f32 	V1, V0, V1, P1
    2750:				900507db	VDIV.f32 	V8, V0, V8, P1
    2754:				8e04e7db	VDIV.f32 	V7, V0, V7, P1
    2758:				8c04c7db	VDIV.f32 	V6, V0, V6, P1
    275c:				8a04a7db	VDIV.f32 	V5, V0, V5, P1
    2760:				880487db	VDIV.f32 	V4, V0, V4, P1
    2764:				860467db	VDIV.f32 	V3, V0, V3, P1
    2768:				840447db	VDIV.f32 	V2, V0, V2, P1
    276c:				820427db	VDIV.f32 	V1, V0, V1, P1
    2770:				900507db	VDIV.f32 	V8, V0, V8, P1
    2774:				8e04e7db	VDIV.f32 	V7, V0, V7, P1
    2778:				8c04c7db	VDIV.f32 	V6, V0, V6, P1
    277c:				8a04a7db	VDIV.f32 	V5, V0, V5, P1
    2780:				880487db	VDIV.f32 	V4, V0, V4, P1
    2784:				860467db	VDIV.f32 	V3, V0, V3, P1
    2788:				840447db	VDIV.f32 	V2, V0, V2, P1
    278c:				820427db	VDIV.f32 	V1, V0, V1, P1
    2790:				900507db	VDIV.f32 	V8, V0, V8, P1
    2794:				8e04e7db	VDIV.f32 	V7, V0, V7, P1
    2798:				8c04c7db	VDIV.f32 	V6, V0, V6, P1
    279c:				8a04a7db	VDIV.f32 	V5, V0, V5, P1
    27a0:				880487db	VDIV.f32 	V4, V0, V4, P1
    27a4:				860467db	VDIV.f32 	V3, V0, V3, P1
    27a8:				840447db	VDIV.f32 	V2, V0, V2, P1
    27ac:				820427db	VDIV.f32 	V1, V0, V1, P1
    27b0:				5058010a	VSTI 	V8, [S22], #0, #2, P1, #0
    27b4:				4e60010a	VSTI 	V7, [S24], #0, #2, P1, #0
    27b8:				4c68010a	VSTI 	V6, [S26], #0, #2, P1, #0
    27bc:				4a70010a	VSTI 	V5, [S28], #0, #2, P1, #0
    27c0:				4878010a	VSTI 	V4, [S30], #0, #2, P1, #0
    27c4:				4680010a	VSTI 	V3, [S32], #0, #2, P1, #0
    27c8:				4488010a	VSTI 	V2, [S34], #0, #2, P1, #0
    27cc:				4290010a	VSTI 	V1, [S36], #0, #2, P1, #0
    27d0:				c0000017	SEND

00000000000027d4 <_ZL6chainsILi12ELi1EEvPU3AS6fS1_t.vector.thread>:
    27d4:				82040155	PSET.b32 	P1, #0
    27d8:				00100018	VLDI 	V0, [S4], #0, #0, #0
    27dc:				18180018	VLDI 	V12, [S6], #0, #0, #0
    27e0:				16200018	VLDI 	V11, [S8], #0, #0, #0
    27e4:				14280018	VLDI 	V10, [S10], #0, #0, #0
    27e8:				12300018	VLDI 	V9, [S12], #0, #0, #0
    27ec:				10380018	VLDI 	V8, [S14], #0, #0, #0
    27f0:				0e400018	VLDI 	V7, [S16], #0, #0, #0
    27f4:				0c480018	VLDI 	V6, [S18], #0, #0, #0
    27f8:				0a500018	VLDI 	V5, [S20], #0, #0, #0
    27fc:				08580018	VLDI 	V4, [S22], #0, #0, #0
    2800:				06600018	VLDI 	V3, [S24], #0, #0, #0
    2804:				04680018	VLDI 	V2, [S26], #0, #0, #0
    2808:				02700018	VLDI 	V1, [S28], #0, #0, #0
    280c:				c181831e	VLOOPV2_V310 	S3, #96, #1, #1
    2810:				980587db	VDIV.f32 	V12, V0, V12, P1
    2814:				960567db	VDIV.f32 	V11, V0, V11, P1
    2818:				940547db	VDIV.f32 	V10, V0, V10, P1
    281c:				920527db	VDIV.f32 	V9, V0, V9, P1
    2820:				900507db	VDIV.f32 	V8, V0, V8, P1
    2824:				8e04e7db	VDIV.f32 	V7, V0, V7, P1
    2828:				8c04c7db	VDIV.f32 	V6, V0, V6, P1
    282c:				8a04a7db	VDIV.f32 	V5, V0, V5, P1
    2830:				880487db	VDIV.f32 	V4, V0, V4, P1
    2834:				860467db	VDIV.f32 	V3, V0, V3, P1
    2838:				840447db	VDIV.f32 	V2, V0, V2, P1
    283c:				820427db	VDIV.f32 	V1, V0, V1, P1
    2840:				980587db	VDIV.f32 	V12, V0, V12, P1
    2844:				960567db	VDIV.f32 	V11, V0, V11, P1
    2848:				940547db	VDIV.f32 	V10, V0, V10, P1
    284c:				920527db	VDIV.f32 	V9, V0, V9, P1
    2850:				900507db	VDIV.f32 	V8, V0, V8, P1
    2854:				8e04e7db	VDIV.f32 	V7, V0, V7, P1
    2858:				8c04c7db	VDIV.f32 	V6, V0, V6, P1
    285c:				8a04a7db	VDIV.f32 	V5, V0, V5, P1
    2860:				880487db	VDIV.f32 	V4, V0, V4, P1
    2864:				860467db	VDIV.f32 	V3, V0, V3, P1
    2868:				840447db	VDIV.f32 	V2, V0, V2, P1
    286c:				820427db	VDIV.f32 	V1, V0, V1, P1
    2870:				980587db	VDIV.f32 	V12, V0, V12, P1
    2874:				960567db	VDIV.f32 	V11, V0, V11, P1
    2878:				940547db	VDIV.f32 	V10, V0, V10, P1
    287c:				920527db	VDIV.f32 	V9, V0, V9, P1
    2880:				900507db	VDIV.f32 	V8, V0, V8, P1
    2884:				8e04e7db	VDIV.f32 	V7, V0, V7, P1
    2888:				8c04c7db	VDIV.f32 	V6, V0, V6, P1
    288c:				8a04a7db	VDIV.f32 	V5, V0, V5, P1
    2890:				880487db	VDIV.f32 	V4, V0, V4, P1
    2894:				860467db	VDIV.f32 	V3, V0, V3, P1
    2898:				840447db	VDIV.f32 	V2, V0, V2, P1
    289c:				820427db	VDIV.f32 	V1, V0, V1, P1
    28a0:				980587db	VDIV.f32 	V12, V0, V12, P1
    28a4:				960567db	VDIV.f32 	V11, V0, V11, P1
    28a8:				940547db	VDIV.f32 	V10, V0, V10, P1
    28ac:				920527db	VDIV.f32 	V9, V0, V9, P1
    28b0:				900507db	VDIV.f32 	V8, V0, V8, P1
    28b4:				8e04e7db	VDIV.f32 	V7, V0, V7, P1
    28b8:				8c04c7db	VDIV.f32 	V6, V0, V6, P1
    28bc:				8a04a7db	VDIV.f32 	V5, V0, V5, P1
    28c0:				880487db	VDIV.f32 	V4, V0, V4, P1
    28c4:				860467db	VDIV.f32 	V3, V0, V3, P1
    28c8:				840447db	VDIV.f32 	V2, V0, V2, P1
    28cc:				820427db	VDIV.f32 	V1, V0, V1, P1
    28d0:				980587db	VDIV.f32 	V12, V0, V12, P1
    28d4:				960567db	VDIV.f32 	V11, V0, V11, P1
    28d8:				940547db	VDIV.f32 	V10, V0, V10, P1
    28dc:				920527db	VDIV.f32 	V9, V0, V9, P1
    28e0:				900507db	VDIV.f32 	V8, V0, V8, P1
    28e4:				8e04e7db	VDIV.f32 	V7, V0, V7, P1
    28e8:				8c04c7db	VDIV.f32 	V6, V0, V6, P1
    28ec:				8a04a7db	VDIV.f32 	V5, V0, V5, P1
    28f0:				880487db	VDIV.f32 	V4, V0, V4, P1
    28f4:				860467db	VDIV.f32 	V3, V0, V3, P1
    28f8:				840447db	VDIV.f32 	V2, V0, V2, P1
    28fc:				820427db	VDIV.f32 	V1, V0, V1, P1
    2900:				980587db	VDIV.f32 	V12, V0, V12, P1
    2904:				960567db	VDIV.f32 	V11, V0, V11, P1
    2908:				940547db	VDIV.f32 	V10, V0, V10, P1
    290c:				920527db	VDIV.f32 	V9, V0, V9, P1
    2910:				900507db	VDIV.f32 	V8, V0, V8, P1
    2914:				8e04e7db	VDIV.f32 	V7, V0, V7, P1
    2918:				8c04c7db	VDIV.f32 	V6, V0, V6, P1
    291c:				8a04a7db	VDIV.f32 	V5, V0, V5, P1
    2920:				880487db	VDIV.f32 	V4, V0, V4, P1
    2924:				860467db	VDIV.f32 	V3, V0, V3, P1
    2928:				840447db	VDIV.f32 	V2, V0, V2, P1
    292c:				820427db	VDIV.f32 	V1, V0, V1, P1
    2930:				980587db	VDIV.f32 	V12, V0, V12, P1
    2934:				960567db	VDIV.f32 	V11, V0, V11, P1
    2938:				940547db	VDIV.f32 	V10, V0, V10, P1
    293c:				920527db	VDIV.f32 	V9, V0, V9, P1
    2940:				900507db	VDIV.f32 	V8, V0, V8, P1
    2944:				8e04e7db	VDIV.f32 	V7, V0, V7, P1
    2948:				8c04c7db	VDIV.f32 	V6, V0, V6, P1
    294c:				8a04a7db	VDIV.f32 	V5, V0, V5, P1
    2950:				880487db	VDIV.f32 	V4, V0, V4, P1
    2954:				860467db	VDIV.f32 	V3, V0, V3, P1
    2958:				840447db	VDIV.f32 	V2, V0, V2, P1
    295c:				820427db	VDIV.f32 	V1, V0, V1, P1
    2960:				980587db	VDIV.f32 	V12, V0, V12, P1
    2964:				960567db	VDIV.f32 	V11, V0, V11, P1
    2968:				940547db	VDIV.f32 	V10, V0, V10, P1
    296c:				920527db	VDIV.f32 	V9, V0, V9, P1
    2970:				900507db	VDIV.f32 	V8, V0, V8, P1
    2974:				8e04e7db	VDIV.f32 	V7, V0, V7, P1
    2978:				8c04c7db	VDIV.f32 	V6, V0, V6, P1
    297c:				8a04a7db	VDIV.f32 	V5, V0, V5, P1
    2980:				880487db	VDIV.f32 	V4, V0, V4, P1
    2984:				860467db	VDIV.f32 	V3, V0, V3, P1
    2988:				840447db	VDIV.f32 	V2, V0, V2, P1
    298c:				820427db	VDIV.f32 	V1, V0, V1, P1
    2990:				5878010a	VSTI 	V12, [S30], #0, #2, P1, #0
    2994:				5680010a	VSTI 	V11, [S32], #0, #2, P1, #0
    2998:				5488010a	VSTI 	V10, [S34], #0, #2, P1, #0
    299c:				5290010a	VSTI 	V9, [S36], #0, #2, P1, #0
    29a0:				5098010a	VSTI 	V8, [S38], #0, #2, P1, #0
    29a4:				4ea0010a	VSTI 	V7, [S40], #0, #2, P1, #0
    29a8:				4ca8010a	VSTI 	V6, [S42], #0, #2, P1, #0
    29ac:				4ab0010a	VSTI 	V5, [S44], #0, #2, P1, #0
    29b0:				48b8010a	VSTI 	V4, [S46], #0, #2, P1, #0
    29b4:				46c0010a	VSTI 	V3, [S48], #0, #2, P1, #0
    29b8:				44c8010a	VSTI 	V2, [S50], #0, #2, P1, #0
    29bc:				42d0010a	VSTI 	V1, [S52], #0, #2, P1, #0
    29c0:				c0000017	SEND

00000000000029c4 <_ZL6chainsILi1ELi2EEvPU3AS6fS1_t.vector.thread>:
    29c4:				82040155	PSET.b32 	P1, #0
    29c8:				00100018	VLDI 	V0, [S4], #0, #0, #0
    29cc:				c180231e	VLOOPV2_V310 	S3, #8, #1, #1
    29d0:				800007da	VSQRT.f32 	V0, V0, P1
    29d4:				800007da	VSQRT.f32 	V0, V0, P1
    29d8:				800007da	VSQRT.f32 	V0, V0, P1
    29dc:				800007da	VSQRT.f32 	V0, V0, P1
    29e0:				800007da	VSQRT.f32 	V0, V0, P1
    29e4:				800007da	VSQRT.f32 	V0, V0, P1
    29e8:				800007da	VSQRT.f32 	V0, V0, P1
    29ec:				800007da	VSQRT.f32 	V0, V0, P1
    29f0:				4018010a	VSTI 	V0, [S6], #0, #2, P1, #0
    29f4:				c0000017	SEND

00000000000029f8 <_ZL6chainsILi2ELi2EEvPU3AS6fS1_t.vector.thread>:
    29f8:				82040155	PSET.b32 	P1, #0
    29fc:				02100018	VLDI 	V1, [S4], #0, #0, #0
    2a00:				00180018	VLDI 	V0, [S6], #0, #0, #0
    2a04:				c180431e	VLOOPV2_V310 	S3, #16, #1, #1
    2a08:				821007da	VSQRT.f32 	V1, V1, P1
    2a0c:				800007da	VSQRT.f32 	V0, V0, P1
    2a10:				821007da	VSQRT.f32 	V1, V1, P1
    2a14:				800007da	VSQRT.f32 	V0, V0, P1
    2a18:				821007da	VSQRT.f32 	V1, V1, P1
    2a1c:				800007da	VSQRT.f32 	V0, V0, P1
    2a20:				821007da	VSQRT.f32 	V1, V1, P1
    2a24:				800007da	VSQRT.f32 	V0, V0, P1
    2a28:				821007da	VSQRT.f32 	V1, V1, P1
    2a2c:				800007da	VSQRT.f32 	V0, V0, P1
    2a30:				821007da	VSQRT.f32 	V1, V1, P1
    2a34:				800007da	VSQRT.f32 	V0, V0, P1
    2a38:				821007da	VSQRT.f32 	V1, V1, P1
    2a3c:				800007da	VSQRT.f32 	V0, V0, P1
    2a40:				821007da	VSQRT.f32 	V1, V1, P1
    2a44:				800007da	VSQRT.f32 	V0, V0, P1
    2a48:				4220010a	VSTI 	V1, [S8], #0, #2, P1, #0
    2a4c:				4028010a	VSTI 	V0, [S10], #0, #2, P1, #0
    2a50:				c0000017	SEND

0000000000002a54 <_ZL6chainsILi4ELi2EEvPU3AS6fS1_t.vector.thread>:
    2a54:				82040155	PSET.b32 	P1, #0
    2a58:				06100018	VLDI 	V3, [S4], #0, #0, #0
    2a5c:				04180018	VLDI 	V2, [S6], #0, #0, #0
    2a60:				02200018	VLDI 	V1, [S8], #0, #0, #0
    2a64:				00280018	VLDI 	V0, [S10], #0, #0, #0
    2a68:				c180831e	VLOOPV2_V310 	S3, #32, #1, #1
    2a6c:				863007da	VSQRT.f32 	V3, V3, P1
    2a70:				842007da	VSQRT.f32 	V2, V2, P1
    2a74:				821007da	VSQRT.f32 	V1, V1, P1
    2a78:				800007da	VSQRT.f32 	V0, V0, P1
    2a7c:				863007da	VSQRT.f32 	V3, V3, P1
    2a80:				842007da	VSQRT.f32 	V2, V2, P1
    2a84:				821007da	VSQRT.f32 	V1, V1, P1
    2a88:				800007da	VSQRT.f32 	V0, V0, P1
    2a8c:				863007da	VSQRT.f32 	V3, V3, P1
    2a90:				842007da	VSQRT.f32 	V2, V2, P1
    2a94:				821007da	VSQRT.f32 	V1, V1, P1
    2a98:				800007da	VSQRT.f32 	V0, V0, P1
    2a9c:				863007da	VSQRT.f32 	V3, V3, P1
    2aa0:				842007da	VSQRT.f32 	V2, V2, P1
    2aa4:				821007da	VSQRT.f32 	V1, V1, P1
    2aa8:				800007da	VSQRT.f32 	V0, V0, P1
    2aac:				863007da	VSQRT.f32 	V3, V3, P1
    2ab0:				842007da	VSQRT.f32 	V2, V2, P1
    2ab4:				821007da	VSQRT.f32 	V1, V1, P1
    2ab8:				800007da	VSQRT.f32 	V0, V0, P1
    2abc:				863007da	VSQRT.f32 	V3, V3, P1
    2ac0:				842007da	VSQRT.f32 	V2, V2, P1
    2ac4:				821007da	VSQRT.f32 	V1, V1, P1
    2ac8:				800007da	VSQRT.f32 	V0, V0, P1
    2acc:				863007da	VSQRT.f32 	V3, V3, P1
    2ad0:				842007da	VSQRT.f32 	V2, V2, P1
    2ad4:				821007da	VSQRT.f32 	V1, V1, P1
    2ad8:				800007da	VSQRT.f32 	V0, V0, P1
    2adc:				863007da	VSQRT.f32 	V3, V3, P1
    2ae0:				842007da	VSQRT.f32 	V2, V2, P1
    2ae4:				821007da	VSQRT.f32 	V1, V1, P1
    2ae8:				800007da	VSQRT.f32 	V0, V0, P1
    2aec:				4630010a	VSTI 	V3, [S12], #0, #2, P1, #0
    2af0:				4438010a	VSTI 	V2, [S14], #0, #2, P1, #0
    2af4:				4240010a	VSTI 	V1, [S16], #0, #2, P1, #0
    2af8:				4048010a	VSTI 	V0, [S18], #0, #2, P1, #0
    2afc:				c0000017	SEND

0000000000002b00 <_ZL6chainsILi8ELi2EEvPU3AS6fS1_t.vector.thread>:
    2b00:				82040155	PSET.b32 	P1, #0
    2b04:				0e100018	VLDI 	V7, [S4], #0, #0, #0
    2b08:				0c180018	VLDI 	V6, [S6], #0, #0, #0
    2b0c:				0a200018	VLDI 	V5, [S8], #0, #0, #0
    2b10:				08280018	VLDI 	V4, [S10], #0, #0, #0
    2b14:				06300018	VLDI 	V3, [S12], #0, #0, #0
    2b18:				04380018	VLDI 	V2, [S14], #0, #0, #0
    2b1c:				02400018	VLDI 	V1, [S16], #0, #0, #0
    2b20:				00480018	VLDI 	V0, [S18], #0, #0, #0
    2b24:				c181031e	VLOOPV2_V310 	S3, #64, #1, #1
    2b28:				8e7007da	VSQRT.f32 	V7, V7, P1
    2b2c:				8c6007da	VSQRT.f32 	V6, V6, P1
    2b30:				8a5007da	VSQRT.f32 	V5, V5, P1
    2b34:				884007da	VSQRT.f32 	V4, V4, P1
    2b38:				863007da	VSQRT.f32 	V3, V3, P1
    2b3c:				842007da	VSQRT.f32 	V2, V2, P1
    2b40:				821007da	VSQRT.f32 	V1, V1, P1
    2b44:				800007da	VSQRT.f32 	V0, V0, P1
    2b48:				8e7007da	VSQRT.f32 	V7, V7, P1
    2b4c:				8c6007da	VSQRT.f32 	V6, V6, P1
    2b50:				8a5007da	VSQRT.f32 	V5, V5, P1
    2b54:				884007da	VSQRT.f32 	V4, V4, P1
    2b58:				863007da	VSQRT.f32 	V3, V3, P1
    2b5c:				842007da	VSQRT.f32 	V2, V2, P1
    2b60:				821007da	VSQRT.f32 	V1, V1, P1
    2b64:				800007da	VSQRT.f32 	V0, V0, P1
    2b68:				8e7007da	VSQRT.f32 	V7, V7, P1
    2b6c:				8c6007da	VSQRT.f32 	V6, V6, P1
    2b70:				8a5007da	VSQRT.f32 	V5, V5, P1
    2b74:				884007da	VSQRT.f32 	V4, V4, P1
    2b78:				863007da	VSQRT.f32 	V3, V3, P1
    2b7c:				842007da	VSQRT.f32 	V2, V2, P1
    2b80:				821007da	VSQRT.f32 	V1, V1, P1
    2b84:				800007da	VSQRT.f32 	V0, V0, P1
    2b88:				8e7007da	VSQRT.f32 	V7, V7, P1
    2b8c:				8c6007da	VSQRT.f32 	V6, V6, P1
    2b90:				8a5007da	VSQRT.f32 	V5, V5, P1
    2b94:				884007da	VSQRT.f32 	V4, V4, P1
    2b98:				863007da	VSQRT.f32 	V3, V3, P1
    2b9c:				842007da	VSQRT.f32 	V2, V2, P1
    2ba0:				821007da	VSQRT.f32 	V1, V1, P1
    2ba4:				800007da	VSQRT.f32 	V0, V0, P1
    2ba8:				8e7007da	VSQRT.f32 	V7, V7, P1
    2bac:				8c6007da	VSQRT.f32 	V6, V6, P1
    2bb0:				8a5007da	VSQRT.f32 	V5, V5, P1
    2bb4:				884007da	VSQRT.f32 	V4, V4, P1
    2bb8:				863007da	VSQRT.f32 	V3, V3, P1
    2bbc:				842007da	VSQRT.f32 	V2, V2, P1
    2bc0:				821007da	VSQRT.f32 	V1, V1, P1
    2bc4:				800007da	VSQRT.f32 	V0, V0, P1
    2bc8:				8e7007da	VSQRT.f32 	V7, V7, P1
    2bcc:				8c6007da	VSQRT.f32 	V6, V6, P1
    2bd0:				8a5007da	VSQRT.f32 	V5, V5, P1
    2bd4:				884007da	VSQRT.f32 	V4, V4, P1
    2bd8:				863007da	VSQRT.f32 	V3, V3, P1
    2bdc:				842007da	VSQRT.f32 	V2, V2, P1
    2be0:				821007da	VSQRT.f32 	V1, V1, P1
    2be4:				800007da	VSQRT.f32 	V0, V0, P1
    2be8:				8e7007da	VSQRT.f32 	V7, V7, P1
    2bec:				8c6007da	VSQRT.f32 	V6, V6, P1
    2bf0:				8a5007da	VSQRT.f32 	V5, V5, P1
    2bf4:				884007da	VSQRT.f32 	V4, V4, P1
    2bf8:				863007da	VSQRT.f32 	V3, V3, P1
    2bfc:				842007da	VSQRT.f32 	V2, V2, P1
    2c00:				821007da	VSQRT.f32 	V1, V1, P1
    2c04:				800007da	VSQRT.f32 	V0, V0, P1
    2c08:				8e7007da	VSQRT.f32 	V7, V7, P1
    2c0c:				8c6007da	VSQRT.f32 	V6, V6, P1
    2c10:				8a5007da	VSQRT.f32 	V5, V5, P1
    2c14:				884007da	VSQRT.f32 	V4, V4, P1
    2c18:				863007da	VSQRT.f32 	V3, V3, P1
    2c1c:				842007da	VSQRT.f32 	V2, V2, P1
    2c20:				821007da	VSQRT.f32 	V1, V1, P1
    2c24:				800007da	VSQRT.f32 	V0, V0, P1
    2c28:				4e50010a	VSTI 	V7, [S20], #0, #2, P1, #0
    2c2c:				4c58010a	VSTI 	V6, [S22], #0, #2, P1, #0
    2c30:				4a60010a	VSTI 	V5, [S24], #0, #2, P1, #0
    2c34:				4868010a	VSTI 	V4, [S26], #0, #2, P1, #0
    2c38:				4670010a	VSTI 	V3, [S28], #0, #2, P1, #0
    2c3c:				4478010a	VSTI 	V2, [S30], #0, #2, P1, #0
    2c40:				4280010a	VSTI 	V1, [S32], #0, #2, P1, #0
    2c44:				4088010a	VSTI 	V0, [S34], #0, #2, P1, #0
    2c48:				c0000017	SEND

0000000000002c4c <_ZL6chainsILi1ELi3EEvPU3AS6fS1_t.vector.thread>:
    2c4c:				82040155	PSET.b32 	P1, #0
    2c50:				00100018	VLDI 	V0, [S4], #0, #0, #0
    2c54:				02180018	VLDI 	V1, [S6], #0, #0, #0
    2c58:				80080780	VADD.f32 	V0, V0, V0, P1
    2c5c:				c180431e	VLOOPV2_V310 	S3, #16, #1, #1
    2c60:				821407da	VEXP.f32 	V1, V1, P1
    2c64:				82180781	VSUB.f32 	V1, V1, V0, P1
    2c68:				821407da	VEXP.f32 	V1, V1, P1
    2c6c:				82180781	VSUB.f32 	V1, V1, V0, P1
    2c70:				821407da	VEXP.f32 	V1, V1, P1
    2c74:				82180781	VSUB.f32 	V1, V1, V0, P1
    2c78:				821407da	VEXP.f32 	V1, V1, P1
    2c7c:				82180781	VSUB.f32 	V1, V1, V0, P1
    2c80:				821407da	VEXP.f32 	V1, V1, P1
    2c84:				82180781	VSUB.f32 	V1, V1, V0, P1
    2c88:				821407da	VEXP.f32 	V1, V1, P1
    2c8c:				82180781	VSUB.f32 	V1, V1, V0, P1
    2c90:				821407da	VEXP.f32 	V1, V1, P1
    2c94:				82180781	VSUB.f32 	V1, V1, V0, P1
    2c98:				821407da	VEXP.f32 	V1, V1, P1
    2c9c:				82180781	VSUB.f32 	V1, V1, V0, P1
    2ca0:				4220010a	VSTI 	V1, [S8], #0, #2, P1, #0
    2ca4:				c0000017	SEND

0000000000002ca8 <_ZL6chainsILi12ELi2EEvPU3AS6fS1_t.vector.thread>:
    2ca8:				82040155	PSET.b32 	P1, #0
    2cac:				16100018	VLDI 	V11, [S4], #0, #0, #0
    2cb0:				14180018	VLDI 	V10, [S6], #0, #0, #0
    2cb4:				12200018	VLDI 	V9, [S8], #0, #0, #0
    2cb8:				10280018	VLDI 	V8, [S10], #0, #0, #0
    2cbc:				0e300018	VLDI 	V7, [S12], #0, #0, #0
    2cc0:				0c380018	VLDI 	V6, [S14], #0, #0, #0
    2cc4:				0a400018	VLDI 	V5, [S16], #0, #0, #0
    2cc8:				08480018	VLDI 	V4, [S18], #0, #0, #0
    2ccc:				06500018	VLDI 	V3, [S20], #0, #0, #0
    2cd0:				04580018	VLDI 	V2, [S22], #0, #0, #0
    2cd4:				02600018	VLDI 	V1, [S24], #0, #0, #0
    2cd8:				00680018	VLDI 	V0, [S26], #0, #0, #0
    2cdc:				c181831e	VLOOPV2_V310 	S3, #96, #1, #1
    2ce0:				96b007da	VSQRT.f32 	V11, V11, P1
    2ce4:				94a007da	VSQRT.f32 	V10, V10, P1
    2ce8:				929007da	VSQRT.f32 	V9, V9, P1
    2cec:				908007da	VSQRT.f32 	V8, V8, P1
    2cf0:				8e7007da	VSQRT.f32 	V7, V7, P1
    2cf4:				8c6007da	VSQRT.f32 	V6, V6, P1
    2cf8:				8a5007da	VSQRT.f32 	V5, V5, P1
    2cfc:				884007da	VSQRT.f32 	V4, V4, P1
    2d00:				863007da	VSQRT.f32 	V3, V3, P1
    2d04:				842007da	VSQRT.f32 	V2, V2, P1
    2d08:				821007da	VSQRT.f32 	V1, V1, P1
    2d0c:				800007da	VSQRT.f32 	V0, V0, P1
    2d10:				96b007da	VSQRT.f32 	V11, V11, P1
    2d14:				94a007da	VSQRT.f32 	V10, V10, P1
    2d18:				929007da	VSQRT.f32 	V9, V9, P1
    2d1c:				908007da	VSQRT.f32 	V8, V8, P1
    2d20:				8e7007da	VSQRT.f32 	V7, V7, P1
    2d24:				8c6007da	VSQRT.f32 	V6, V6, P1
    2d28:				8a5007da	VSQRT.f32 	V5, V5, P1
    2d2c:				884007da	VSQRT.f32 	V4, V4, P1
    2d30:				863007da	VSQRT.f32 	V3, V3, P1
    2d34:				842007da	VSQRT.f32 	V2, V2, P1
    2d38:				821007da	VSQRT.f32 	V1, V1, P1
    2d3c:				800007da	VSQRT.f32 	V0, V0, P1
    2d40:				96b007da	VSQRT.f32 	V11, V11, P1
    2d44:				94a007da	VSQRT.f32 	V10, V10, P1
    2d48:				929007da	VSQRT.f32 	V9, V9, P1
    2d4c:				908007da	VSQRT.f32 	V8, V8, P1
    2d50:				8e7007da	VSQRT.f32 	V7, V7, P1
    2d54:				8c6007da	VSQRT.f32 	V6, V6, P1
    2d58:				8a5007da	VSQRT.f32 	V5, V5, P1
    2d5c:				884007da	VSQRT.f32 	V4, V4, P1
    2d60:				863007da	VSQRT.f32 	V3, V3, P1
    2d64:				842007da	VSQRT.f32 	V2, V2, P1
    2d68:				821007da	VSQRT.f32 	V1, V1, P1
    2d6c:				800007da	VSQRT.f32 	V0, V0, P1
    2d70:				96b007da	VSQRT.f32 	V11, V11, P1
    2d74:				94a007da	VSQRT.f32 	V10, V10, P1
    2d78:				929007da	VSQRT.f32 	V9, V9, P1
    2d7c:				908007da	VSQRT.f32 	V8, V8, P1
    2d80:				8e7007da	VSQRT.f32 	V7, V7, P1
    2d84:				8c6007da	VSQRT.f32 	V6, V6, P1
    2d88:				8a5007da	VSQRT.f32 	V5, V5, P1
    2d8c:				884007da	VSQRT.f32 	V4, V4, P1
    2d90:				863007da	VSQRT.f32 	V3, V3, P1
    2d94:				842007da	VSQRT.f32 	V2, V2, P1
    2d98:				821007da	VSQRT.f32 	V1, V1, P1
    2d9c:				800007da	VSQRT.f32 	V0, V0, P1
    2da0:				96b007da	VSQRT.f32 	V11, V11, P1
    2da4:				94a007da	VSQRT.f32 	V10, V10, P1
    2da8:				929007da	VSQRT.f32 	V9, V9, P1
    2dac:				908007da	VSQRT.f32 	V8, V8, P1
    2db0:				8e7007da	VSQRT.f32 	V7, V7, P1
    2db4:				8c6007da	VSQRT.f32 	V6, V6, P1
    2db8:				8a5007da	VSQRT.f32 	V5, V5, P1
    2dbc:				884007da	VSQRT.f32 	V4, V4, P1
    2dc0:				863007da	VSQRT.f32 	V3, V3, P1
    2dc4:				842007da	VSQRT.f32 	V2, V2, P1
    2dc8:				821007da	VSQRT.f32 	V1, V1, P1
    2dcc:				800007da	VSQRT.f32 	V0, V0, P1
    2dd0:				96b007da	VSQRT.f32 	V11, V11, P1
    2dd4:				94a007da	VSQRT.f32 	V10, V10, P1
    2dd8:				929007da	VSQRT.f32 	V9, V9, P1
    2ddc:				908007da	VSQRT.f32 	V8, V8, P1
    2de0:				8e7007da	VSQRT.f32 	V7, V7, P1
    2de4:				8c6007da	VSQRT.f32 	V6, V6, P1
    2de8:				8a5007da	VSQRT.f32 	V5, V5, P1
    2dec:				884007da	VSQRT.f32 	V4, V4, P1
    2df0:				863007da	VSQRT.f32 	V3, V3, P1
    2df4:				842007da	VSQRT.f32 	V2, V2, P1
    2df8:				821007da	VSQRT.f32 	V1, V1, P1
    2dfc:				800007da	VSQRT.f32 	V0, V0, P1
    2e00:				96b007da	VSQRT.f32 	V11, V11, P1
    2e04:				94a007da	VSQRT.f32 	V10, V10, P1
    2e08:				929007da	VSQRT.f32 	V9, V9, P1
    2e0c:				908007da	VSQRT.f32 	V8, V8, P1
    2e10:				8e7007da	VSQRT.f32 	V7, V7, P1
    2e14:				8c6007da	VSQRT.f32 	V6, V6, P1
    2e18:				8a5007da	VSQRT.f32 	V5, V5, P1
    2e1c:				884007da	VSQRT.f32 	V4, V4, P1
    2e20:				863007da	VSQRT.f32 	V3, V3, P1
    2e24:				842007da	VSQRT.f32 	V2, V2, P1
    2e28:				821007da	VSQRT.f32 	V1, V1, P1
    2e2c:				800007da	VSQRT.f32 	V0, V0, P1
    2e30:				96b007da	VSQRT.f32 	V11, V11, P1
    2e34:				94a007da	VSQRT.f32 	V10, V10, P1
    2e38:				929007da	VSQRT.f32 	V9, V9, P1
    2e3c:				908007da	VSQRT.f32 	V8, V8, P1
    2e40:				8e7007da	VSQRT.f32 	V7, V7, P1
    2e44:				8c6007da	VSQRT.f32 	V6, V6, P1
    2e48:				8a5007da	VSQRT.f32 	V5, V5, P1
    2e4c:				884007da	VSQRT.f32 	V4, V4, P1
    2e50:				863007da	VSQRT.f32 	V3, V3, P1
    2e54:				842007da	VSQRT.f32 	V2, V2, P1
    2e58:				821007da	VSQRT.f32 	V1, V1, P1
    2e5c:				800007da	VSQRT.f32 	V0, V0, P1
    2e60:				5670010a	VSTI 	V11, [S28], #0, #2, P1, #0
    2e64:				5478010a	VSTI 	V10, [S30], #0, #2, P1, #0
    2e68:				5280010a	VSTI 	V9, [S32], #0, #2, P1, #0
    2e6c:				5088010a	VSTI 	V8, [S34], #0, #2, P1, #0
    2e70:				4e90010a	VSTI 	V7, [S36], #0, #2, P1, #0
    2e74:				4c98010a	VSTI 	V6, [S38], #0, #2, P1, #0
    2e78:				4aa0010a	VSTI 	V5, [S40], #0, #2, P1, #0
    2e7c:				48a8010a	VSTI 	V4, [S42], #0, #2, P1, #0
    2e80:				46b0010a	VSTI 	V3, [S44], #0, #2, P1, #0
    2e84:				44b8010a	VSTI 	V2, [S46], #0, #2, P1, #0
    2e88:				42c0010a	VSTI 	V1, [S48], #0, #2, P1, #0
    2e8c:				40c8010a	VSTI 	V0, [S50], #0, #2, P1, #0
    2e90:				c0000017	SEND

0000000000002e94 <_ZL6chainsILi12ELi0EEvPU3AS6fS1_t.vector.thread>:
    2e94:				82040155	PSET.b32 	P1, #0
    2e98:				16100018	VLDI 	V11, [S4], #0, #0, #0
    2e9c:				14180018	VLDI 	V10, [S6], #0, #0, #0
    2ea0:				12200018	VLDI 	V9, [S8], #0, #0, #0
    2ea4:				10280018	VLDI 	V8, [S10], #0, #0, #0
    2ea8:				0e300018	VLDI 	V7, [S12], #0, #0, #0
    2eac:				0c380018	VLDI 	V6, [S14], #0, #0, #0
    2eb0:				0a400018	VLDI 	V5, [S16], #0, #0, #0
    2eb4:				08480018	VLDI 	V4, [S18], #0, #0, #0
    2eb8:				06500018	VLDI 	V3, [S20], #0, #0, #0
    2ebc:				04580018	VLDI 	V2, [S22], #0, #0, #0
    2ec0:				02600018	VLDI 	V1, [S24], #0, #0, #0
    2ec4:				00680018	VLDI 	V0, [S26], #0, #0, #0
    2ec8:				c181831e	VLOOPV2_V310 	S3, #96, #1, #1
    2ecc:				96b007dc	VABS.f32 	V11, V11, P1
    2ed0:				94a007dc	VABS.f32 	V10, V10, P1
    2ed4:				929007dc	VABS.f32 	V9, V9, P1
    2ed8:				908007dc	VABS.f32 	V8, V8, P1
    2edc:				8e7007dc	VABS.f32 	V7, V7, P1
    2ee0:				8c6007dc	VABS.f32 	V6, V6, P1
    2ee4:				8a5007dc	VABS.f32 	V5, V5, P1
    2ee8:				884007dc	VABS.f32 	V4, V4, P1
    2eec:				863007dc	VABS.f32 	V3, V3, P1
    2ef0:				842007dc	VABS.f32 	V2, V2, P1
    2ef4:				821007dc	VABS.f32 	V1, V1, P1
    2ef8:				800007dc	VABS.f32 	V0, V0, P1
    2efc:				96b007dc	VABS.f32 	V11, V11, P1
    2f00:				94a007dc	VABS.f32 	V10, V10, P1
    2f04:				929007dc	VABS.f32 	V9, V9, P1
    2f08:				908007dc	VABS.f32 	V8, V8, P1
    2f0c:				8e7007dc	VABS.f32 	V7, V7, P1
    2f10:				8c6007dc	VABS.f32 	V6, V6, P1
    2f14:				8a5007dc	VABS.f32 	V5, V5, P1
    2f18:				884007dc	VABS.f32 	V4, V4, P1
    2f1c:				863007dc	VABS.f32 	V3, V3, P1
    2f20:				842007dc	VABS.f32 	V2, V2, P1
    2f24:				821007dc	VABS.f32 	V1, V1, P1
    2f28:				800007dc	VABS.f32 	V0, V0, P1
    2f2c:				96b007dc	VABS.f32 	V11, V11, P1
    2f30:				94a007dc	VABS.f32 	V10, V10, P1
    2f34:				929007dc	VABS.f32 	V9, V9, P1
    2f38:				908007dc	VABS.f32 	V8, V8, P1
    2f3c:				8e7007dc	VABS.f32 	V7, V7, P1
    2f40:				8c6007dc	VABS.f32 	V6, V6, P1
    2f44:				8a5007dc	VABS.f32 	V5, V5, P1
    2f48:				884007dc	VABS.f32 	V4, V4, P1
    2f4c:				863007dc	VABS.f32 	V3, V3, P1
    2f50:				842007dc	VABS.f32 	V2, V2, P1
    2f54:				821007dc	VABS.f32 	V1, V1, P1
    2f58:				800007dc	VABS.f32 	V0, V0, P1
    2f5c:				96b007dc	VABS.f32 	V11, V11, P1
    2f60:				94a007dc	VABS.f32 	V10, V10, P1
    2f64:				929007dc	VABS.f32 	V9, V9, P1
    2f68:				908007dc	VABS.f32 	V8, V8, P1
    2f6c:				8e7007dc	VABS.f32 	V7, V7, P1
    2f70:				8c6007dc	VABS.f32 	V6, V6, P1
    2f74:				8a5007dc	VABS.f32 	V5, V5, P1
    2f78:				884007dc	VABS.f32 	V4, V4, P1
    2f7c:				863007dc	VABS.f32 	V3, V3, P1
    2f80:				842007dc	VABS.f32 	V2, V2, P1
    2f84:				821007dc	VABS.f32 	V1, V1, P1
    2f88:				800007dc	VABS.f32 	V0, V0, P1
    2f8c:				96b007dc	VABS.f32 	V11, V11, P1
    2f90:				94a007dc	VABS.f32 	V10, V10, P1
    2f94:				929007dc	VABS.f32 	V9, V9, P1
    2f98:				908007dc	VABS.f32 	V8, V8, P1
    2f9c:				8e7007dc	VABS.f32 	V7, V7, P1
    2fa0:				8c6007dc	VABS.f32 	V6, V6, P1
    2fa4:				8a5007dc	VABS.f32 	V5, V5, P1
    2fa8:				884007dc	VABS.f32 	V4, V4, P1
    2fac:				863007dc	VABS.f32 	V3, V3, P1
    2fb0:				842007dc	VABS.f32 	V2, V2, P1
    2fb4:				821007dc	VABS.f32 	V1, V1, P1
    2fb8:				800007dc	VABS.f32 	V0, V0, P1
    2fbc:				96b007dc	VABS.f32 	V11, V11, P1
    2fc0:				94a007dc	VABS.f32 	V10, V10, P1
    2fc4:				929007dc	VABS.f32 	V9, V9, P1
    2fc8:				908007dc	VABS.f32 	V8, V8, P1
    2fcc:				8e7007dc	VABS.f32 	V7, V7, P1
    2fd0:				8c6007dc	VABS.f32 	V6, V6, P1
    2fd4:				8a5007dc	VABS.f32 	V5, V5, P1
    2fd8:				884007dc	VABS.f32 	V4, V4, P1
    2fdc:				863007dc	VABS.f32 	V3, V3, P1
    2fe0:				842007dc	VABS.f32 	V2, V2, P1
    2fe4:				821007dc	VABS.f32 	V1, V1, P1
    2fe8:				800007dc	VABS.f32 	V0, V0, P1
    2fec:				96b007dc	VABS.f32 	V11, V11, P1
    2ff0:				94a007dc	VABS.f32 	V10, V10, P1
    2ff4:				929007dc	VABS.f32 	V9, V9, P1
    2ff8:				908007dc	VABS.f32 	V8, V8, P1
    2ffc:				8e7007dc	VABS.f32 	V7, V7, P1
    3000:				8c6007dc	VABS.f32 	V6, V6, P1
    3004:				8a5007dc	VABS.f32 	V5, V5, P1
    3008:				884007dc	VABS.f32 	V4, V4, P1
    300c:				863007dc	VABS.f32 	V3, V3, P1
    3010:				842007dc	VABS.f32 	V2, V2, P1
    3014:				821007dc	VABS.f32 	V1, V1, P1
    3018:				800007dc	VABS.f32 	V0, V0, P1
    301c:				96b007dc	VABS.f32 	V11, V11, P1
    3020:				94a007dc	VABS.f32 	V10, V10, P1
    3024:				929007dc	VABS.f32 	V9, V9, P1
    3028:				908007dc	VABS.f32 	V8, V8, P1
    302c:				8e7007dc	VABS.f32 	V7, V7, P1
    3030:				8c6007dc	VABS.f32 	V6, V6, P1
    3034:				8a5007dc	VABS.f32 	V5, V5, P1
    3038:				884007dc	VABS.f32 	V4, V4, P1
    303c:				863007dc	VABS.f32 	V3, V3, P1
    3040:				842007dc	VABS.f32 	V2, V2, P1
    3044:				821007dc	VABS.f32 	V1, V1, P1
    3048:				800007dc	VABS.f32 	V0, V0, P1
    304c:				5670010a	VSTI 	V11, [S28], #0, #2, P1, #0
    3050:				5478010a	VSTI 	V10, [S30], #0, #2, P1, #0
    3054:				5280010a	VSTI 	V9, [S32], #0, #2, P1, #0
    3058:				5088010a	VSTI 	V8, [S34], #0, #2, P1, #0
    305c:				4e90010a	VSTI 	V7, [S36], #0, #2, P1, #0
    3060:				4c98010a	VSTI 	V6, [S38], #0, #2, P1, #0
    3064:				4aa0010a	VSTI 	V5, [S40], #0, #2, P1, #0
    3068:				48a8010a	VSTI 	V4, [S42], #0, #2, P1, #0
    306c:				46b0010a	VSTI 	V3, [S44], #0, #2, P1, #0
    3070:				44b8010a	VSTI 	V2, [S46], #0, #2, P1, #0
    3074:				42c0010a	VSTI 	V1, [S48], #0, #2, P1, #0
    3078:				40c8010a	VSTI 	V0, [S50], #0, #2, P1, #0
    307c:				c0000017	SEND

0000000000003080 <_ZL6chainsILi8ELi0EEvPU3AS6fS1_t.vector.thread>:
    3080:				82040155	PSET.b32 	P1, #0
    3084:				0e100018	VLDI 	V7, [S4], #0, #0, #0
    3088:				0c180018	VLDI 	V6, [S6], #0, #0, #0
    308c:				0a200018	VLDI 	V5, [S8], #0, #0, #0
    3090:				08280018	VLDI 	V4, [S10], #0, #0, #0
    3094:				06300018	VLDI 	V3, [S12], #0, #0, #0
    3098:				04380018	VLDI 	V2, [S14], #0, #0, #0
    309c:				02400018	VLDI 	V1, [S16], #0, #0, #0
    30a0:				00480018	VLDI 	V0, [S18], #0, #0, #0
    30a4:				c181031e	VLOOPV2_V310 	S3, #64, #1, #1
    30a8:				8e7007dc	VABS.f32 	V7, V7, P1
    30ac:				8c6007dc	VABS.f32 	V6, V6, P1
    30b0:				8a5007dc	VABS.f32 	V5, V5, P1
    30b4:				884007dc	VABS.f32 	V4, V4, P1
    30b8:				863007dc	VABS.f32 	V3, V3, P1
    30bc:				842007dc	VABS.f32 	V2, V2, P1
    30c0:				821007dc	VABS.f32 	V1, V1, P1
    30c4:				800007dc	VABS.f32 	V0, V0, P1
    30c8:				8e7007dc	VABS.f32 	V7, V7, P1
    30cc:				8c6007dc	VABS.f32 	V6, V6, P1
    30d0:				8a5007dc	VABS.f32 	V5, V5, P1
    30d4:				884007dc	VABS.f32 	V4, V4, P1
    30d8:				863007dc	VABS.f32 	V3, V3, P1
    30dc:				842007dc	VABS.f32 	V2, V2, P1
    30e0:				821007dc	VABS.f32 	V1, V1, P1
    30e4:				800007dc	VABS.f32 	V0, V0, P1
    30e8:				8e7007dc	VABS.f32 	V7, V7, P1
    30ec:				8c6007dc	VABS.f32 	V6, V6, P1
    30f0:				8a5007dc	VABS.f32 	V5, V5, P1
    30f4:				884007dc	VABS.f32 	V4, V4, P1
    30f8:				863007dc	VABS.f32 	V3, V3, P1
    30fc:				842007dc	VABS.f32 	V2, V2, P1
    3100:				821007dc	VABS.f32 	V1, V1, P1
    3104:				800007dc	VABS.f32 	V0, V0, P1
    3108:				8e7007dc	VABS.f32 	V7, V7, P1
    310c:				8c6007dc	VABS.f32 	V6, V6, P1
    3110:				8a5007dc	VABS.f32 	V5, V5, P1
    3114:				884007dc	VABS.f32 	V4, V4, P1
    3118:				863007dc	VABS.f32 	V3, V3, P1
    311c:				842007dc	VABS.f32 	V2, V2, P1
    3120:				821007dc	VABS.f32 	V1, V1, P1
    3124:				800007dc	VABS.f32 	V0, V0, P1
    3128:				8e7007dc	VABS.f32 	V7, V7, P1
    312c:				8c6007dc	VABS.f32 	V6, V6, P1
    3130:				8a5007dc	VABS.f32 	V5, V5, P1
    3134:				884007dc	VABS.f32 	V4, V4, P1
    3138:				863007dc	VABS.f32 	V3, V3, P1
    313c:				842007dc	VABS.f32 	V2, V2, P1
    3140:				821007dc	VABS.f32 	V1, V1, P1
    3144:				800007dc	VABS.f32 	V0, V0, P1
    3148:				8e7007dc	VABS.f32 	V7, V7, P1
    314c:				8c6007dc	VABS.f32 	V6, V6, P1
    3150:				8a5007dc	VABS.f32 	V5, V5, P1
    3154:				884007dc	VABS.f32 	V4, V4, P1
    3158:				863007dc	VABS.f32 	V3, V3, P1
    315c:				842007dc	VABS.f32 	V2, V2, P1
    3160:				821007dc	VABS.f32 	V1, V1, P1
    3164:				800007dc	VABS.f32 	V0, V0, P1
    3168:				8e7007dc	VABS.f32 	V7, V7, P1
    316c:				8c6007dc	VABS.f32 	V6, V6, P1
    3170:				8a5007dc	VABS.f32 	V5, V5, P1
    3174:				884007dc	VABS.f32 	V4, V4, P1
    3178:				863007dc	VABS.f32 	V3, V3, P1
    317c:				842007dc	VABS.f32 	V2, V2, P1
    3180:				821007dc	VABS.f32 	V1, V1, P1
    3184:				800007dc	VABS.f32 	V0, V0, P1
    3188:				8e7007dc	VABS.f32 	V7, V7, P1
    318c:				8c6007dc	VABS.f32 	V6, V6, P1
    3190:				8a5007dc	VABS.f32 	V5, V5, P1
    3194:				884007dc	VABS.f32 	V4, V4, P1
    3198:				863007dc	VABS.f32 	V3, V3, P1
    319c:				842007dc	VABS.f32 	V2, V2, P1
    31a0:				821007dc	VABS.f32 	V1, V1, P1
    31a4:				800007dc	VABS.f32 	V0, V0, P1
    31a8:				4e50010a	VSTI 	V7, [S20], #0, #2, P1, #0
    31ac:				4c58010a	VSTI 	V6, [S22], #0, #2, P1, #0
    31b0:				4a60010a	VSTI 	V5, [S24], #0, #2, P1, #0
    31b4:				4868010a	VSTI 	V4, [S26], #0, #2, P1, #0
    31b8:				4670010a	VSTI 	V3, [S28], #0, #2, P1, #0
    31bc:				4478010a	VSTI 	V2, [S30], #0, #2, P1, #0
    31c0:				4280010a	VSTI 	V1, [S32], #0, #2, P1, #0
    31c4:				4088010a	VSTI 	V0, [S34], #0, #2, P1, #0
    31c8:				c0000017	SEND

00000000000031cc <_ZL6chainsILi4ELi0EEvPU3AS6fS1_t.vector.thread>:
    31cc:				82040155	PSET.b32 	P1, #0
    31d0:				06100018	VLDI 	V3, [S4], #0, #0, #0
    31d4:				04180018	VLDI 	V2, [S6], #0, #0, #0
    31d8:				02200018	VLDI 	V1, [S8], #0, #0, #0
    31dc:				00280018	VLDI 	V0, [S10], #0, #0, #0
    31e0:				c180831e	VLOOPV2_V310 	S3, #32, #1, #1
    31e4:				863007dc	VABS.f32 	V3, V3, P1
    31e8:				842007dc	VABS.f32 	V2, V2, P1
    31ec:				821007dc	VABS.f32 	V1, V1, P1
    31f0:				800007dc	VABS.f32 	V0, V0, P1
    31f4:				863007dc	VABS.f32 	V3, V3, P1
    31f8:				842007dc	VABS.f32 	V2, V2, P1
    31fc:				821007dc	VABS.f32 	V1, V1, P1
    3200:				800007dc	VABS.f32 	V0, V0, P1
    3204:				863007dc	VABS.f32 	V3, V3, P1
    3208:				842007dc	VABS.f32 	V2, V2, P1
    320c:				821007dc	VABS.f32 	V1, V1, P1
    3210:				800007dc	VABS.f32 	V0, V0, P1
    3214:				863007dc	VABS.f32 	V3, V3, P1
    3218:				842007dc	VABS.f32 	V2, V2, P1
    321c:				821007dc	VABS.f32 	V1, V1, P1
    3220:				800007dc	VABS.f32 	V0, V0, P1
    3224:				863007dc	VABS.f32 	V3, V3, P1
    3228:				842007dc	VABS.f32 	V2, V2, P1
    322c:				821007dc	VABS.f32 	V1, V1, P1
    3230:				800007dc	VABS.f32 	V0, V0, P1
    3234:				863007dc	VABS.f32 	V3, V3, P1
    3238:				842007dc	VABS.f32 	V2, V2, P1
    323c:				821007dc	VABS.f32 	V1, V1, P1
    3240:				800007dc	VABS.f32 	V0, V0, P1
    3244:				863007dc	VABS.f32 	V3, V3, P1
    3248:				842007dc	VABS.f32 	V2, V2, P1
    324c:				821007dc	VABS.f32 	V1, V1, P1
    3250:				800007dc	VABS.f32 	V0, V0, P1
    3254:				863007dc	VABS.f32 	V3, V3, P1
    3258:				842007dc	VABS.f32 	V2, V2, P1
    325c:				821007dc	VABS.f32 	V1, V1, P1
    3260:				800007dc	VABS.f32 	V0, V0, P1
    3264:				4630010a	VSTI 	V3, [S12], #0, #2, P1, #0
    3268:				4438010a	VSTI 	V2, [S14], #0, #2, P1, #0
    326c:				4240010a	VSTI 	V1, [S16], #0, #2, P1, #0
    3270:				4048010a	VSTI 	V0, [S18], #0, #2, P1, #0
    3274:				c0000017	SEND

0000000000003278 <_ZL6chainsILi2ELi0EEvPU3AS6fS1_t.vector.thread>:
    3278:				82040155	PSET.b32 	P1, #0
    327c:				02100018	VLDI 	V1, [S4], #0, #0, #0
    3280:				00180018	VLDI 	V0, [S6], #0, #0, #0
    3284:				c180431e	VLOOPV2_V310 	S3, #16, #1, #1
    3288:				821007dc	VABS.f32 	V1, V1, P1
    328c:				800007dc	VABS.f32 	V0, V0, P1
    3290:				821007dc	VABS.f32 	V1, V1, P1
    3294:				800007dc	VABS.f32 	V0, V0, P1
    3298:				821007dc	VABS.f32 	V1, V1, P1
    329c:				800007dc	VABS.f32 	V0, V0, P1
    32a0:				821007dc	VABS.f32 	V1, V1, P1
    32a4:				800007dc	VABS.f32 	V0, V0, P1
    32a8:				821007dc	VABS.f32 	V1, V1, P1
    32ac:				800007dc	VABS.f32 	V0, V0, P1
    32b0:				821007dc	VABS.f32 	V1, V1, P1
    32b4:				800007dc	VABS.f32 	V0, V0, P1
    32b8:				821007dc	VABS.f32 	V1, V1, P1
    32bc:				800007dc	VABS.f32 	V0, V0, P1
    32c0:				821007dc	VABS.f32 	V1, V1, P1
    32c4:				800007dc	VABS.f32 	V0, V0, P1
    32c8:				4220010a	VSTI 	V1, [S8], #0, #2, P1, #0
    32cc:				4028010a	VSTI 	V0, [S10], #0, #2, P1, #0
    32d0:				c0000017	SEND

00000000000032d4 <_ZL6chainsILi1ELi0EEvPU3AS6fS1_t.vector.thread>:
    32d4:				82040155	PSET.b32 	P1, #0
    32d8:				00100018	VLDI 	V0, [S4], #0, #0, #0
    32dc:				c180231e	VLOOPV2_V310 	S3, #8, #1, #1
    32e0:				800007dc	VABS.f32 	V0, V0, P1
    32e4:				800007dc	VABS.f32 	V0, V0, P1
    32e8:				800007dc	VABS.f32 	V0, V0, P1
    32ec:				800007dc	VABS.f32 	V0, V0, P1
    32f0:				800007dc	VABS.f32 	V0, V0, P1
    32f4:				800007dc	VABS.f32 	V0, V0, P1
    32f8:				800007dc	VABS.f32 	V0, V0, P1
    32fc:				800007dc	VABS.f32 	V0, V0, P1
    3300:				4018010a	VSTI 	V0, [S6], #0, #2, P1, #0
    3304:				c0000017	SEND

0000000000003308 <_ZL6chainsILi2ELi3EEvPU3AS6fS1_t.vector.thread>:
    3308:				82040155	PSET.b32 	P1, #0
    330c:				00100018	VLDI 	V0, [S4], #0, #0, #0
    3310:				04180018	VLDI 	V2, [S6], #0, #0, #0
    3314:				02200018	VLDI 	V1, [S8], #0, #0, #0
    3318:				80080780	VADD.f32 	V0, V0, V0, P1
    331c:				c180831e	VLOOPV2_V310 	S3, #32, #1, #1
    3320:				842407da	VEXP.f32 	V2, V2, P1
    3324:				821407da	VEXP.f32 	V1, V1, P1
    3328:				84280781	VSUB.f32 	V2, V2, V0, P1
    332c:				82180781	VSUB.f32 	V1, V1, V0, P1
    3330:				842407da	VEXP.f32 	V2, V2, P1
    3334:				821407da	VEXP.f32 	V1, V1, P1
    3338:				84280781	VSUB.f32 	V2, V2, V0, P1
    333c:				82180781	VSUB.f32 	V1, V1, V0, P1
    3340:				842407da	VEXP.f32 	V2, V2, P1
    3344:				821407da	VEXP.f32 	V1, V1, P1
    3348:				84280781	VSUB.f32 	V2, V2, V0, P1
    334c:				82180781	VSUB.f32 	V1, V1, V0, P1
    3350:				842407da	VEXP.f32 	V2, V2, P1
    3354:				821407da	VEXP.f32 	V1, V1, P1
    3358:				84280781	VSUB.f32 	V2, V2, V0, P1
    335c:				82180781	VSUB.f32 	V1, V1, V0, P1
    3360:				842407da	VEXP.f32 	V2, V2, P1
    3364:				821407da	VEXP.f32 	V1, V1, P1
    3368:				84280781	VSUB.f32 	V2, V2, V0, P1
    336c:				82180781	VSUB.f32 	V1, V1, V0, P1
    3370:				842407da	VEXP.f32 	V2, V2, P1
    3374:				821407da	VEXP.f32 	V1, V1, P1
    3378:				84280781	VSUB.f32 	V2, V2, V0, P1
    337c:				82180781	VSUB.f32 	V1, V1, V0, P1
    3380:				842407da	VEXP.f32 	V2, V2, P1
    3384:				821407da	VEXP.f32 	V1, V1, P1
    3388:				84280781	VSUB.f32 	V2, V2, V0, P1
    338c:				82180781	VSUB.f32 	V1, V1, V0, P1
    3390:				842407da	VEXP.f32 	V2, V2, P1
    3394:				821407da	VEXP.f32 	V1, V1, P1
    3398:				84280781	VSUB.f32 	V2, V2, V0, P1
    339c:				82180781	VSUB.f32 	V1, V1, V0, P1
    33a0:				4428010a	VSTI 	V2, [S10], #0, #2, P1, #0
    33a4:				4230010a	VSTI 	V1, [S12], #0, #2, P1, #0
    33a8:				c0000017	SEND

00000000000033ac <_ZL6chainsILi4ELi3EEvPU3AS6fS1_t.vector.thread>:
    33ac:				82040155	PSET.b32 	P1, #0
    33b0:				00100018	VLDI 	V0, [S4], #0, #0, #0
    33b4:				08180018	VLDI 	V4, [S6], #0, #0, #0
    33b8:				06200018	VLDI 	V3, [S8], #0, #0, #0
    33bc:				04280018	VLDI 	V2, [S10], #0, #0, #0
    33c0:				80080780	VADD.f32 	V0, V0, V0, P1
    33c4:				02300018	VLDI 	V1, [S12], #0, #0, #0
    33c8:				c181031e	VLOOPV2_V310 	S3, #64, #1, #1
    33cc:				884407da	VEXP.f32 	V4, V4, P1
    33d0:				863407da	VEXP.f32 	V3, V3, P1
    33d4:				842407da	VEXP.f32 	V2, V2, P1
    33d8:				821407da	VEXP.f32 	V1, V1, P1
    33dc:				88480781	VSUB.f32 	V4, V4, V0, P1
    33e0:				86380781	VSUB.f32 	V3, V3, V0, P1
    33e4:				84280781	VSUB.f32 	V2, V2, V0, P1
    33e8:				82180781	VSUB.f32 	V1, V1, V0, P1
    33ec:				884407da	VEXP.f32 	V4, V4, P1
    33f0:				863407da	VEXP.f32 	V3, V3, P1
    33f4:				842407da	VEXP.f32 	V2, V2, P1
    33f8:				821407da	VEXP.f32 	V1, V1, P1
    33fc:				88480781	VSUB.f32 	V4, V4, V0, P1
    3400:				86380781	VSUB.f32 	V3, V3, V0, P1
    3404:				84280781	VSUB.f32 	V2, V2, V0, P1
    3408:				82180781	VSUB.f32 	V1, V1, V0, P1
    340c:				884407da	VEXP.f32 	V4, V4, P1
    3410:				863407da	VEXP.f32 	V3, V3, P1
    3414:				842407da	VEXP.f32 	V2, V2, P1
    3418:				821407da	VEXP.f32 	V1, V1, P1
    341c:				88480781	VSUB.f32 	V4, V4, V0, P1
    3420:				86380781	VSUB.f32 	V3, V3, V0, P1
    3424:				84280781	VSUB.f32 	V2, V2, V0, P1
    3428:				82180781	VSUB.f32 	V1, V1, V0, P1
    342c:				884407da	VEXP.f32 	V4, V4, P1
    3430:				863407da	VEXP.f32 	V3, V3, P1
    3434:				842407da	VEXP.f32 	V2, V2, P1
    3438:				821407da	VEXP.f32 	V1, V1, P1
    343c:				88480781	VSUB.f32 	V4, V4, V0, P1
    3440:				86380781	VSUB.f32 	V3, V3, V0, P1
    3444:				84280781	VSUB.f32 	V2, V2, V0, P1
    3448:				82180781	VSUB.f32 	V1, V1, V0, P1
    344c:				884407da	VEXP.f32 	V4, V4, P1
    3450:				863407da	VEXP.f32 	V3, V3, P1
    3454:				842407da	VEXP.f32 	V2, V2, P1
    3458:				821407da	VEXP.f32 	V1, V1, P1
    345c:				88480781	VSUB.f32 	V4, V4, V0, P1
    3460:				86380781	VSUB.f32 	V3, V3, V0, P1
    3464:				84280781	VSUB.f32 	V2, V2, V0, P1
    3468:				82180781	VSUB.f32 	V1, V1, V0, P1
    346c:				884407da	VEXP.f32 	V4, V4, P1
    3470:				863407da	VEXP.f32 	V3, V3, P1
    3474:				842407da	VEXP.f32 	V2, V2, P1
    3478:				821407da	VEXP.f32 	V1, V1, P1
    347c:				88480781	VSUB.f32 	V4, V4, V0, P1
    3480:				86380781	VSUB.f32 	V3, V3, V0, P1
    3484:				84280781	VSUB.f32 	V2, V2, V0, P1
    3488:				82180781	VSUB.f32 	V1, V1, V0, P1
    348c:				884407da	VEXP.f32 	V4, V4, P1
    3490:				863407da	VEXP.f32 	V3, V3, P1
    3494:				842407da	VEXP.f32 	V2, V2, P1
    3498:				821407da	VEXP.f32 	V1, V1, P1
    349c:				88480781	VSUB.f32 	V4, V4, V0, P1
    34a0:				86380781	VSUB.f32 	V3, V3, V0, P1
    34a4:				84280781	VSUB.f32 	V2, V2, V0, P1
    34a8:				82180781	VSUB.f32 	V1, V1, V0, P1
    34ac:				884407da	VEXP.f32 	V4, V4, P1
    34b0:				863407da	VEXP.f32 	V3, V3, P1
    34b4:				842407da	VEXP.f32 	V2, V2, P1
    34b8:				821407da	VEXP.f32 	V1, V1, P1
    34bc:				88480781	VSUB.f32 	V4, V4, V0, P1
    34c0:				86380781	VSUB.f32 	V3, V3, V0, P1
    34c4:				84280781	VSUB.f32 	V2, V2, V0, P1
    34c8:				82180781	VSUB.f32 	V1, V1, V0, P1
    34cc:				4838010a	VSTI 	V4, [S14], #0, #2, P1, #0
    34d0:				4640010a	VSTI 	V3, [S16], #0, #2, P1, #0
    34d4:				4448010a	VSTI 	V2, [S18], #0, #2, P1, #0
    34d8:				4250010a	VSTI 	V1, [S20], #0, #2, P1, #0
    34dc:				c0000017	SEND

00000000000034e0 <_ZL6chainsILi8ELi3EEvPU3AS6fS1_t.vector.thread>:
    34e0:				82040155	PSET.b32 	P1, #0
    34e4:				00100018	VLDI 	V0, [S4], #0, #0, #0
    34e8:				10180018	VLDI 	V8, [S6], #0, #0, #0
    34ec:				0e200018	VLDI 	V7, [S8], #0, #0, #0
    34f0:				0c280018	VLDI 	V6, [S10], #0, #0, #0
    34f4:				80080780	VADD.f32 	V0, V0, V0, P1
    34f8:				0a300018	VLDI 	V5, [S12], #0, #0, #0
    34fc:				08380018	VLDI 	V4, [S14], #0, #0, #0
    3500:				06400018	VLDI 	V3, [S16], #0, #0, #0
    3504:				04480018	VLDI 	V2, [S18], #0, #0, #0
    3508:				02500018	VLDI 	V1, [S20], #0, #0, #0
    350c:				c182031e	VLOOPV2_V310 	S3, #128, #1, #1
    3510:				908407da	VEXP.f32 	V8, V8, P1
    3514:				8e7407da	VEXP.f32 	V7, V7, P1
    3518:				8c6407da	VEXP.f32 	V6, V6, P1
    351c:				8a5407da	VEXP.f32 	V5, V5, P1
    3520:				884407da	VEXP.f32 	V4, V4, P1
    3524:				863407da	VEXP.f32 	V3, V3, P1
    3528:				90880781	VSUB.f32 	V8, V8, V0, P1
    352c:				842407da	VEXP.f32 	V2, V2, P1
    3530:				821407da	VEXP.f32 	V1, V1, P1
    3534:				8e780781	VSUB.f32 	V7, V7, V0, P1
    3538:				8c680781	VSUB.f32 	V6, V6, V0, P1
    353c:				8a580781	VSUB.f32 	V5, V5, V0, P1
    3540:				88480781	VSUB.f32 	V4, V4, V0, P1
    3544:				86380781	VSUB.f32 	V3, V3, V0, P1
    3548:				84280781	VSUB.f32 	V2, V2, V0, P1
    354c:				82180781	VSUB.f32 	V1, V1, V0, P1
    3550:				908407da	VEXP.f32 	V8, V8, P1
    3554:				8e7407da	VEXP.f32 	V7, V7, P1
    3558:				8c6407da	VEXP.f32 	V6, V6, P1
    355c:				8a5407da	VEXP.f32 	V5, V5, P1
    3560:				884407da	VEXP.f32 	V4, V4, P1
    3564:				863407da	VEXP.f32 	V3, V3, P1
    3568:				842407da	VEXP.f32 	V2, V2, P1
    356c:				821407da	VEXP.f32 	V1, V1, P1
    3570:				90880781	VSUB.f32 	V8, V8, V0, P1
    3574:				8e780781	VSUB.f32 	V7, V7, V0, P1
    3578:				8c680781	VSUB.f32 	V6, V6, V0, P1
    357c:				8a580781	VSUB.f32 	V5, V5, V0, P1
    3580:				88480781	VSUB.f32 	V4, V4, V0, P1
    3584:				86380781	VSUB.f32 	V3, V3, V0, P1
    3588:				84280781	VSUB.f32 	V2, V2, V0, P1
    358c:				82180781	VSUB.f32 	V1, V1, V0, P1
    3590:				908407da	VEXP.f32 	V8, V8, P1
    3594:				8e7407da	VEXP.f32 	V7, V7, P1
    3598:				8c6407da	VEXP.f32 	V6, V6, P1
    359c:				8a5407da	VEXP.f32 	V5, V5, P1
    35a0:				884407da	VEXP.f32 	V4, V4, P1
    35a4:				863407da	VEXP.f32 	V3, V3, P1
    35a8:				842407da	VEXP.f32 	V2, V2, P1
    35ac:				821407da	VEXP.f32 	V1, V1, P1
    35b0:				90880781	VSUB.f32 	V8, V8, V0, P1
    35b4:				8e780781	VSUB.f32 	V7, V7, V0, P1
    35b8:				8c680781	VSUB.f32 	V6, V6, V0, P1
    35bc:				8a580781	VSUB.f32 	V5, V5, V0, P1
    35c0:				88480781	VSUB.f32 	V4, V4, V0, P1
    35c4:				86380781	VSUB.f32 	V3, V3, V0, P1
    35c8:				84280781	VSUB.f32 	V2, V2, V0, P1
    35cc:				82180781	VSUB.f32 	V1, V1, V0, P1
    35d0:				908407da	VEXP.f32 	V8, V8, P1
    35d4:				8e7407da	VEXP.f32 	V7, V7, P1
    35d8:				8c6407da	VEXP.f32 	V6, V6, P1
    35dc:				8a5407da	VEXP.f32 	V5, V5, P1
    35e0:				884407da	VEXP.f32 	V4, V4, P1
    35e4:				863407da	VEXP.f32 	V3, V3, P1
    35e8:				842407da	VEXP.f32 	V2, V2, P1
    35ec:				821407da	VEXP.f32 	V1, V1, P1
    35f0:				90880781	VSUB.f32 	V8, V8, V0, P1
    35f4:				8e780781	VSUB.f32 	V7, V7, V0, P1
    35f8:				8c680781	VSUB.f32 	V6, V6, V0, P1
    35fc:				8a580781	VSUB.f32 	V5, V5, V0, P1
    3600:				88480781	VSUB.f32 	V4, V4, V0, P1
    3604:				86380781	VSUB.f32 	V3, V3, V0, P1
    3608:				84280781	VSUB.f32 	V2, V2, V0, P1
    360c:				82180781	VSUB.f32 	V1, V1, V0, P1
    3610:				908407da	VEXP.f32 	V8, V8, P1
    3614:				8e7407da	VEXP.f32 	V7, V7, P1
    3618:				8c6407da	VEXP.f32 	V6, V6, P1
    361c:				8a5407da	VEXP.f32 	V5, V5, P1
    3620:				884407da	VEXP.f32 	V4, V4, P1
    3624:				863407da	VEXP.f32 	V3, V3, P1
    3628:				842407da	VEXP.f32 	V2, V2, P1
    362c:				821407da	VEXP.f32 	V1, V1, P1
    3630:				90880781	VSUB.f32 	V8, V8, V0, P1
    3634:				8e780781	VSUB.f32 	V7, V7, V0, P1
    3638:				8c680781	VSUB.f32 	V6, V6, V0, P1
    363c:				8a580781	VSUB.f32 	V5, V5, V0, P1
    3640:				88480781	VSUB.f32 	V4, V4, V0, P1
    3644:				86380781	VSUB.f32 	V3, V3, V0, P1
    3648:				84280781	VSUB.f32 	V2, V2, V0, P1
    364c:				82180781	VSUB.f32 	V1, V1, V0, P1
    3650:				908407da	VEXP.f32 	V8, V8, P1
    3654:				8e7407da	VEXP.f32 	V7, V7, P1
    3658:				8c6407da	VEXP.f32 	V6, V6, P1
    365c:				8a5407da	VEXP.f32 	V5, V5, P1
    3660:				884407da	VEXP.f32 	V4, V4, P1
    3664:				863407da	VEXP.f32 	V3, V3, P1
    3668:				842407da	VEXP.f32 	V2, V2, P1
    366c:				821407da	VEXP.f32 	V1, V1, P1
    3670:				90880781	VSUB.f32 	V8, V8, V0, P1
    3674:				8e780781	VSUB.f32 	V7, V7, V0, P1
    3678:				8c680781	VSUB.f32 	V6, V6, V0, P1
    367c:				8a580781	VSUB.f32 	V5, V5, V0, P1
    3680:				88480781	VSUB.f32 	V4, V4, V0, P1
    3684:				86380781	VSUB.f32 	V3, V3, V0, P1
    3688:				84280781	VSUB.f32 	V2, V2, V0, P1
    368c:				82180781	VSUB.f32 	V1, V1, V0, P1
    3690:				908407da	VEXP.f32 	V8, V8, P1
    3694:				8e7407da	VEXP.f32 	V7, V7, P1
    3698:				8c6407da	VEXP.f32 	V6, V6, P1
    369c:				8a5407da	VEXP.f32 	V5, V5, P1
    36a0:				884407da	VEXP.f32 	V4, V4, P1
    36a4:				863407da	VEXP.f32 	V3, V3, P1
    36a8:				842407da	VEXP.f32 	V2, V2, P1
    36ac:				821407da	VEXP.f32 	V1, V1, P1
    36b0:				90880781	VSUB.f32 	V8, V8, V0, P1
    36b4:				8e780781	VSUB.f32 	V7, V7, V0, P1
    36b8:				8c680781	VSUB.f32 	V6, V6, V0, P1
    36bc:				8a580781	VSUB.f32 	V5, V5, V0, P1
    36c0:				88480781	VSUB.f32 	V4, V4, V0, P1
    36c4:				86380781	VSUB.f32 	V3, V3, V0, P1
    36c8:				84280781	VSUB.f32 	V2, V2, V0, P1
    36cc:				82180781	VSUB.f32 	V1, V1, V0, P1
    36d0:				908407da	VEXP.f32 	V8, V8, P1
    36d4:				8e7407da	VEXP.f32 	V7, V7, P1
    36d8:				8c6407da	VEXP.f32 	V6, V6, P1
    36dc:				8a5407da	VEXP.f32 	V5, V5, P1
    36e0:				884407da	VEXP.f32 	V4, V4, P1
    36e4:				863407da	VEXP.f32 	V3, V3, P1
    36e8:				842407da	VEXP.f32 	V2, V2, P1
    36ec:				821407da	VEXP.f32 	V1, V1, P1
    36f0:				90880781	VSUB.f32 	V8, V8, V0, P1
    36f4:				8e780781	VSUB.f32 	V7, V7, V0, P1
    36f8:				8c680781	VSUB.f32 	V6, V6, V0, P1
    36fc:				8a580781	VSUB.f32 	V5, V5, V0, P1
    3700:				88480781	VSUB.f32 	V4, V4, V0, P1
    3704:				86380781	VSUB.f32 	V3, V3, V0, P1
    3708:				84280781	VSUB.f32 	V2, V2, V0, P1
    370c:				82180781	VSUB.f32 	V1, V1, V0, P1
    3710:				5058010a	VSTI 	V8, [S22], #0, #2, P1, #0
    3714:				4e60010a	VSTI 	V7, [S24], #0, #2, P1, #0
    3718:				4c68010a	VSTI 	V6, [S26], #0, #2, P1, #0
    371c:				4a70010a	VSTI 	V5, [S28], #0, #2, P1, #0
    3720:				4878010a	VSTI 	V4, [S30], #0, #2, P1, #0
    3724:				4680010a	VSTI 	V3, [S32], #0, #2, P1, #0
    3728:				4488010a	VSTI 	V2, [S34], #0, #2, P1, #0
    372c:				4290010a	VSTI 	V1, [S36], #0, #2, P1, #0
    3730:				c0000017	SEND

0000000000003734 <_ZL6chainsILi12ELi3EEvPU3AS6fS1_t.vector.thread>:
    3734:				82040155	PSET.b32 	P1, #0
    3738:				00100018	VLDI 	V0, [S4], #0, #0, #0
    373c:				18180018	VLDI 	V12, [S6], #0, #0, #0
    3740:				16200018	VLDI 	V11, [S8], #0, #0, #0
    3744:				14280018	VLDI 	V10, [S10], #0, #0, #0
    3748:				80080780	VADD.f32 	V0, V0, V0, P1
    374c:				12300018	VLDI 	V9, [S12], #0, #0, #0
    3750:				10380018	VLDI 	V8, [S14], #0, #0, #0
    3754:				0e400018	VLDI 	V7, [S16], #0, #0, #0
    3758:				0c480018	VLDI 	V6, [S18], #0, #0, #0
    375c:				0a500018	VLDI 	V5, [S20], #0, #0, #0
    3760:				08580018	VLDI 	V4, [S22], #0, #0, #0
    3764:				06600018	VLDI 	V3, [S24], #0, #0, #0
    3768:				04680018	VLDI 	V2, [S26], #0, #0, #0
    376c:				02700018	VLDI 	V1, [S28], #0, #0, #0
    3770:				c183031e	VLOOPV2_V310 	S3, #192, #1, #1
    3774:				98c407da	VEXP.f32 	V12, V12, P1
    3778:				96b407da	VEXP.f32 	V11, V11, P1
    377c:				94a407da	VEXP.f32 	V10, V10, P1
    3780:				929407da	VEXP.f32 	V9, V9, P1
    3784:				908407da	VEXP.f32 	V8, V8, P1
    3788:				8e7407da	VEXP.f32 	V7, V7, P1
    378c:				98c80781	VSUB.f32 	V12, V12, V0, P1
    3790:				8c6407da	VEXP.f32 	V6, V6, P1
    3794:				8a5407da	VEXP.f32 	V5, V5, P1
    3798:				884407da	VEXP.f32 	V4, V4, P1
    379c:				863407da	VEXP.f32 	V3, V3, P1
    37a0:				842407da	VEXP.f32 	V2, V2, P1
    37a4:				821407da	VEXP.f32 	V1, V1, P1
    37a8:				96b80781	VSUB.f32 	V11, V11, V0, P1
    37ac:				94a80781	VSUB.f32 	V10, V10, V0, P1
    37b0:				92980781	VSUB.f32 	V9, V9, V0, P1
    37b4:				90880781	VSUB.f32 	V8, V8, V0, P1
    37b8:				8e780781	VSUB.f32 	V7, V7, V0, P1
    37bc:				8c680781	VSUB.f32 	V6, V6, V0, P1
    37c0:				8a580781	VSUB.f32 	V5, V5, V0, P1
    37c4:				88480781	VSUB.f32 	V4, V4, V0, P1
    37c8:				86380781	VSUB.f32 	V3, V3, V0, P1
    37cc:				84280781	VSUB.f32 	V2, V2, V0, P1
    37d0:				82180781	VSUB.f32 	V1, V1, V0, P1
    37d4:				98c407da	VEXP.f32 	V12, V12, P1
    37d8:				96b407da	VEXP.f32 	V11, V11, P1
    37dc:				94a407da	VEXP.f32 	V10, V10, P1
    37e0:				98c80781	VSUB.f32 	V12, V12, V0, P1
    37e4:				929407da	VEXP.f32 	V9, V9, P1
    37e8:				908407da	VEXP.f32 	V8, V8, P1
    37ec:				8e7407da	VEXP.f32 	V7, V7, P1
    37f0:				8c6407da	VEXP.f32 	V6, V6, P1
    37f4:				8a5407da	VEXP.f32 	V5, V5, P1
    37f8:				884407da	VEXP.f32 	V4, V4, P1
    37fc:				863407da	VEXP.f32 	V3, V3, P1
    3800:				842407da	VEXP.f32 	V2, V2, P1
    3804:				821407da	VEXP.f32 	V1, V1, P1
    3808:				96b80781	VSUB.f32 	V11, V11, V0, P1
    380c:				94a80781	VSUB.f32 	V10, V10, V0, P1
    3810:				92980781	VSUB.f32 	V9, V9, V0, P1
    3814:				90880781	VSUB.f32 	V8, V8, V0, P1
    3818:				8e780781	VSUB.f32 	V7, V7, V0, P1
    381c:				8c680781	VSUB.f32 	V6, V6, V0, P1
    3820:				8a580781	VSUB.f32 	V5, V5, V0, P1
    3824:				88480781	VSUB.f32 	V4, V4, V0, P1
    3828:				86380781	VSUB.f32 	V3, V3, V0, P1
    382c:				84280781	VSUB.f32 	V2, V2, V0, P1
    3830:				82180781	VSUB.f32 	V1, V1, V0, P1
    3834:				98c407da	VEXP.f32 	V12, V12, P1
    3838:				96b407da	VEXP.f32 	V11, V11, P1
    383c:				94a407da	VEXP.f32 	V10, V10, P1
    3840:				929407da	VEXP.f32 	V9, V9, P1
    3844:				908407da	VEXP.f32 	V8, V8, P1
    3848:				8e7407da	VEXP.f32 	V7, V7, P1
    384c:				8c6407da	VEXP.f32 	V6, V6, P1
    3850:				98c80781	VSUB.f32 	V12, V12, V0, P1
    3854:				8a5407da	VEXP.f32 	V5, V5, P1
    3858:				884407da	VEXP.f32 	V4, V4, P1
    385c:				863407da	VEXP.f32 	V3, V3, P1
    3860:				842407da	VEXP.f32 	V2, V2, P1
    3864:				821407da	VEXP.f32 	V1, V1, P1
    3868:				96b80781	VSUB.f32 	V11, V11, V0, P1
    386c:				94a80781	VSUB.f32 	V10, V10, V0, P1
    3870:				92980781	VSUB.f32 	V9, V9, V0, P1
    3874:				90880781	VSUB.f32 	V8, V8, V0, P1
    3878:				8e780781	VSUB.f32 	V7, V7, V0, P1
    387c:				8c680781	VSUB.f32 	V6, V6, V0, P1
    3880:				8a580781	VSUB.f32 	V5, V5, V0, P1
    3884:				88480781	VSUB.f32 	V4, V4, V0, P1
    3888:				86380781	VSUB.f32 	V3, V3, V0, P1
    388c:				84280781	VSUB.f32 	V2, V2, V0, P1
    3890:				82180781	VSUB.f32 	V1, V1, V0, P1
    3894:				98c407da	VEXP.f32 	V12, V12, P1
    3898:				96b407da	VEXP.f32 	V11, V11, P1
    389c:				94a407da	VEXP.f32 	V10, V10, P1
    38a0:				929407da	VEXP.f32 	V9, V9, P1
    38a4:				98c80781	VSUB.f32 	V12, V12, V0, P1
    38a8:				908407da	VEXP.f32 	V8, V8, P1
    38ac:				8e7407da	VEXP.f32 	V7, V7, P1
    38b0:				8c6407da	VEXP.f32 	V6, V6, P1
    38b4:				8a5407da	VEXP.f32 	V5, V5, P1
    38b8:				884407da	VEXP.f32 	V4, V4, P1
    38bc:				863407da	VEXP.f32 	V3, V3, P1
    38c0:				842407da	VEXP.f32 	V2, V2, P1
    38c4:				821407da	VEXP.f32 	V1, V1, P1
    38c8:				96b80781	VSUB.f32 	V11, V11, V0, P1
    38cc:				94a80781	VSUB.f32 	V10, V10, V0, P1
    38d0:				92980781	VSUB.f32 	V9, V9, V0, P1
    38d4:				90880781	VSUB.f32 	V8, V8, V0, P1
    38d8:				8e780781	VSUB.f32 	V7, V7, V0, P1
    38dc:				8c680781	VSUB.f32 	V6, V6, V0, P1
    38e0:				8a580781	VSUB.f32 	V5, V5, V0, P1
    38e4:				88480781	VSUB.f32 	V4, V4, V0, P1
    38e8:				86380781	VSUB.f32 	V3, V3, V0, P1
    38ec:				84280781	VSUB.f32 	V2, V2, V0, P1
    38f0:				82180781	VSUB.f32 	V1, V1, V0, P1
    38f4:				98c407da	VEXP.f32 	V12, V12, P1
    38f8:				96b407da	VEXP.f32 	V11, V11, P1
    38fc:				94a407da	VEXP.f32 	V10, V10, P1
    3900:				929407da	VEXP.f32 	V9, V9, P1
    3904:				908407da	VEXP.f32 	V8, V8, P1
    3908:				98c80781	VSUB.f32 	V12, V12, V0, P1
    390c:				8e7407da	VEXP.f32 	V7, V7, P1
    3910:				8c6407da	VEXP.f32 	V6, V6, P1
    3914:				8a5407da	VEXP.f32 	V5, V5, P1
    3918:				884407da	VEXP.f32 	V4, V4, P1
    391c:				863407da	VEXP.f32 	V3, V3, P1
    3920:				842407da	VEXP.f32 	V2, V2, P1
    3924:				821407da	VEXP.f32 	V1, V1, P1
    3928:				96b80781	VSUB.f32 	V11, V11, V0, P1
    392c:				94a80781	VSUB.f32 	V10, V10, V0, P1
    3930:				92980781	VSUB.f32 	V9, V9, V0, P1
    3934:				90880781	VSUB.f32 	V8, V8, V0, P1
    3938:				8e780781	VSUB.f32 	V7, V7, V0, P1
    393c:				8c680781	VSUB.f32 	V6, V6, V0, P1
    3940:				8a580781	VSUB.f32 	V5, V5, V0, P1
    3944:				88480781	VSUB.f32 	V4, V4, V0, P1
    3948:				86380781	VSUB.f32 	V3, V3, V0, P1
    394c:				84280781	VSUB.f32 	V2, V2, V0, P1
    3950:				82180781	VSUB.f32 	V1, V1, V0, P1
    3954:				98c407da	VEXP.f32 	V12, V12, P1
    3958:				96b407da	VEXP.f32 	V11, V11, P1
    395c:				94a407da	VEXP.f32 	V10, V10, P1
    3960:				929407da	VEXP.f32 	V9, V9, P1
    3964:				908407da	VEXP.f32 	V8, V8, P1
    3968:				8e7407da	VEXP.f32 	V7, V7, P1
    396c:				98c80781	VSUB.f32 	V12, V12, V0, P1
    3970:				8c6407da	VEXP.f32 	V6, V6, P1
    3974:				8a5407da	VEXP.f32 	V5, V5, P1
    3978:				884407da	VEXP.f32 	V4, V4, P1
    397c:				863407da	VEXP.f32 	V3, V3, P1
    3980:				842407da	VEXP.f32 	V2, V2, P1
    3984:				821407da	VEXP.f32 	V1, V1, P1
    3988:				96b80781	VSUB.f32 	V11, V11, V0, P1
    398c:				94a80781	VSUB.f32 	V10, V10, V0, P1
    3990:				92980781	VSUB.f32 	V9, V9, V0, P1
    3994:				90880781	VSUB.f32 	V8, V8, V0, P1
    3998:				8e780781	VSUB.f32 	V7, V7, V0, P1
    399c:				8c680781	VSUB.f32 	V6, V6, V0, P1
    39a0:				8a580781	VSUB.f32 	V5, V5, V0, P1
    39a4:				88480781	VSUB.f32 	V4, V4, V0, P1
    39a8:				86380781	VSUB.f32 	V3, V3, V0, P1
    39ac:				84280781	VSUB.f32 	V2, V2, V0, P1
    39b0:				82180781	VSUB.f32 	V1, V1, V0, P1
    39b4:				98c407da	VEXP.f32 	V12, V12, P1
    39b8:				96b407da	VEXP.f32 	V11, V11, P1
    39bc:				94a407da	VEXP.f32 	V10, V10, P1
    39c0:				929407da	VEXP.f32 	V9, V9, P1
    39c4:				908407da	VEXP.f32 	V8, V8, P1
    39c8:				8e7407da	VEXP.f32 	V7, V7, P1
    39cc:				8c6407da	VEXP.f32 	V6, V6, P1
    39d0:				98c80781	VSUB.f32 	V12, V12, V0, P1
    39d4:				8a5407da	VEXP.f32 	V5, V5, P1
    39d8:				884407da	VEXP.f32 	V4, V4, P1
    39dc:				863407da	VEXP.f32 	V3, V3, P1
    39e0:				842407da	VEXP.f32 	V2, V2, P1
    39e4:				821407da	VEXP.f32 	V1, V1, P1
    39e8:				96b80781	VSUB.f32 	V11, V11, V0, P1
    39ec:				94a80781	VSUB.f32 	V10, V10, V0, P1
    39f0:				92980781	VSUB.f32 	V9, V9, V0, P1
    39f4:				90880781	VSUB.f32 	V8, V8, V0, P1
    39f8:				8e780781	VSUB.f32 	V7, V7, V0, P1
    39fc:				8c680781	VSUB.f32 	V6, V6, V0, P1
    3a00:				8a580781	VSUB.f32 	V5, V5, V0, P1
    3a04:				88480781	VSUB.f32 	V4, V4, V0, P1
    3a08:				86380781	VSUB.f32 	V3, V3, V0, P1
    3a0c:				84280781	VSUB.f32 	V2, V2, V0, P1
    3a10:				82180781	VSUB.f32 	V1, V1, V0, P1
    3a14:				98c407da	VEXP.f32 	V12, V12, P1
    3a18:				96b407da	VEXP.f32 	V11, V11, P1
    3a1c:				94a407da	VEXP.f32 	V10, V10, P1
    3a20:				929407da	VEXP.f32 	V9, V9, P1
    3a24:				908407da	VEXP.f32 	V8, V8, P1
    3a28:				8e7407da	VEXP.f32 	V7, V7, P1
    3a2c:				8c6407da	VEXP.f32 	V6, V6, P1
    3a30:				8a5407da	VEXP.f32 	V5, V5, P1
    3a34:				98c80781	VSUB.f32 	V12, V12, V0, P1
    3a38:				884407da	VEXP.f32 	V4, V4, P1
    3a3c:				863407da	VEXP.f32 	V3, V3, P1
    3a40:				842407da	VEXP.f32 	V2, V2, P1
    3a44:				821407da	VEXP.f32 	V1, V1, P1
    3a48:				96b80781	VSUB.f32 	V11, V11, V0, P1
    3a4c:				94a80781	VSUB.f32 	V10, V10, V0, P1
    3a50:				92980781	VSUB.f32 	V9, V9, V0, P1
    3a54:				90880781	VSUB.f32 	V8, V8, V0, P1
    3a58:				8e780781	VSUB.f32 	V7, V7, V0, P1
    3a5c:				8c680781	VSUB.f32 	V6, V6, V0, P1
    3a60:				8a580781	VSUB.f32 	V5, V5, V0, P1
    3a64:				88480781	VSUB.f32 	V4, V4, V0, P1
    3a68:				86380781	VSUB.f32 	V3, V3, V0, P1
    3a6c:				84280781	VSUB.f32 	V2, V2, V0, P1
    3a70:				82180781	VSUB.f32 	V1, V1, V0, P1
    3a74:				5878010a	VSTI 	V12, [S30], #0, #2, P1, #0
    3a78:				5680010a	VSTI 	V11, [S32], #0, #2, P1, #0
    3a7c:				5488010a	VSTI 	V10, [S34], #0, #2, P1, #0
    3a80:				5290010a	VSTI 	V9, [S36], #0, #2, P1, #0
    3a84:				5098010a	VSTI 	V8, [S38], #0, #2, P1, #0
    3a88:				4ea0010a	VSTI 	V7, [S40], #0, #2, P1, #0
    3a8c:				4ca8010a	VSTI 	V6, [S42], #0, #2, P1, #0
    3a90:				4ab0010a	VSTI 	V5, [S44], #0, #2, P1, #0
    3a94:				48b8010a	VSTI 	V4, [S46], #0, #2, P1, #0
    3a98:				46c0010a	VSTI 	V3, [S48], #0, #2, P1, #0
    3a9c:				44c8010a	VSTI 	V2, [S50], #0, #2, P1, #0
    3aa0:				42d0010a	VSTI 	V1, [S52], #0, #2, P1, #0
    3aa4:				c0000017	SEND

0000000000003aa8 <_ZL6chainsILi1ELi4EEvPU3AS6fS1_t.vector.thread>:
    3aa8:				82040155	PSET.b32 	P1, #0
    3aac:				00100018	VLDI 	V0, [S4], #0, #0, #0
    3ab0:				c180231e	VLOOPV2_V310 	S3, #8, #1, #1
    3ab4:				800007f3	VCMAX.f32 	V0, V0, P1
    3ab8:				800007f3	VCMAX.f32 	V0, V0, P1
    3abc:				800007f3	VCMAX.f32 	V0, V0, P1
    3ac0:				800007f3	VCMAX.f32 	V0, V0, P1
    3ac4:				800007f3	VCMAX.f32 	V0, V0, P1
    3ac8:				800007f3	VCMAX.f32 	V0, V0, P1
    3acc:				800007f3	VCMAX.f32 	V0, V0, P1
    3ad0:				800007f3	VCMAX.f32 	V0, V0, P1
    3ad4:				4018010a	VSTI 	V0, [S6], #0, #2, P1, #0
    3ad8:				c0000017	SEND

0000000000003adc <_ZL6chainsILi2ELi4EEvPU3AS6fS1_t.vector.thread>:
    3adc:				82040155	PSET.b32 	P1, #0
    3ae0:				02100018	VLDI 	V1, [S4], #0, #0, #0
    3ae4:				00180018	VLDI 	V0, [S6], #0, #0, #0
    3ae8:				c180431e	VLOOPV2_V310 	S3, #16, #1, #1
    3aec:				821007f3	VCMAX.f32 	V1, V1, P1
    3af0:				800007f3	VCMAX.f32 	V0, V0, P1
    3af4:				821007f3	VCMAX.f32 	V1, V1, P1
    3af8:				800007f3	VCMAX.f32 	V0, V0, P1
    3afc:				821007f3	VCMAX.f32 	V1, V1, P1
    3b00:				800007f3	VCMAX.f32 	V0, V0, P1
    3b04:				821007f3	VCMAX.f32 	V1, V1, P1
    3b08:				800007f3	VCMAX.f32 	V0, V0, P1
    3b0c:				821007f3	VCMAX.f32 	V1, V1, P1
    3b10:				800007f3	VCMAX.f32 	V0, V0, P1
    3b14:				821007f3	VCMAX.f32 	V1, V1, P1
    3b18:				800007f3	VCMAX.f32 	V0, V0, P1
    3b1c:				821007f3	VCMAX.f32 	V1, V1, P1
    3b20:				800007f3	VCMAX.f32 	V0, V0, P1
    3b24:				821007f3	VCMAX.f32 	V1, V1, P1
    3b28:				800007f3	VCMAX.f32 	V0, V0, P1
    3b2c:				4220010a	VSTI 	V1, [S8], #0, #2, P1, #0
    3b30:				4028010a	VSTI 	V0, [S10], #0, #2, P1, #0
    3b34:				c0000017	SEND

0000000000003b38 <_ZL6chainsILi4ELi4EEvPU3AS6fS1_t.vector.thread>:
    3b38:				82040155	PSET.b32 	P1, #0
    3b3c:				06100018	VLDI 	V3, [S4], #0, #0, #0
    3b40:				04180018	VLDI 	V2, [S6], #0, #0, #0
    3b44:				02200018	VLDI 	V1, [S8], #0, #0, #0
    3b48:				00280018	VLDI 	V0, [S10], #0, #0, #0
    3b4c:				c180831e	VLOOPV2_V310 	S3, #32, #1, #1
    3b50:				863007f3	VCMAX.f32 	V3, V3, P1
    3b54:				842007f3	VCMAX.f32 	V2, V2, P1
    3b58:				821007f3	VCMAX.f32 	V1, V1, P1
    3b5c:				800007f3	VCMAX.f32 	V0, V0, P1
    3b60:				863007f3	VCMAX.f32 	V3, V3, P1
    3b64:				842007f3	VCMAX.f32 	V2, V2, P1
    3b68:				821007f3	VCMAX.f32 	V1, V1, P1
    3b6c:				800007f3	VCMAX.f32 	V0, V0, P1
    3b70:				863007f3	VCMAX.f32 	V3, V3, P1
    3b74:				842007f3	VCMAX.f32 	V2, V2, P1
    3b78:				821007f3	VCMAX.f32 	V1, V1, P1
    3b7c:				800007f3	VCMAX.f32 	V0, V0, P1
    3b80:				863007f3	VCMAX.f32 	V3, V3, P1
    3b84:				842007f3	VCMAX.f32 	V2, V2, P1
    3b88:				821007f3	VCMAX.f32 	V1, V1, P1
    3b8c:				800007f3	VCMAX.f32 	V0, V0, P1
    3b90:				863007f3	VCMAX.f32 	V3, V3, P1
    3b94:				842007f3	VCMAX.f32 	V2, V2, P1
    3b98:				821007f3	VCMAX.f32 	V1, V1, P1
    3b9c:				800007f3	VCMAX.f32 	V0, V0, P1
    3ba0:				863007f3	VCMAX.f32 	V3, V3, P1
    3ba4:				842007f3	VCMAX.f32 	V2, V2, P1
    3ba8:				821007f3	VCMAX.f32 	V1, V1, P1
    3bac:				800007f3	VCMAX.f32 	V0, V0, P1
    3bb0:				863007f3	VCMAX.f32 	V3, V3, P1
    3bb4:				842007f3	VCMAX.f32 	V2, V2, P1
    3bb8:				821007f3	VCMAX.f32 	V1, V1, P1
    3bbc:				800007f3	VCMAX.f32 	V0, V0, P1
    3bc0:				863007f3	VCMAX.f32 	V3, V3, P1
    3bc4:				842007f3	VCMAX.f32 	V2, V2, P1
    3bc8:				821007f3	VCMAX.f32 	V1, V1, P1
    3bcc:				800007f3	VCMAX.f32 	V0, V0, P1
    3bd0:				4630010a	VSTI 	V3, [S12], #0, #2, P1, #0
    3bd4:				4438010a	VSTI 	V2, [S14], #0, #2, P1, #0
    3bd8:				4240010a	VSTI 	V1, [S16], #0, #2, P1, #0
    3bdc:				4048010a	VSTI 	V0, [S18], #0, #2, P1, #0
    3be0:				c0000017	SEND

0000000000003be4 <_ZL6chainsILi8ELi4EEvPU3AS6fS1_t.vector.thread>:
    3be4:				82040155	PSET.b32 	P1, #0
    3be8:				0e100018	VLDI 	V7, [S4], #0, #0, #0
    3bec:				0c180018	VLDI 	V6, [S6], #0, #0, #0
    3bf0:				0a200018	VLDI 	V5, [S8], #0, #0, #0
    3bf4:				08280018	VLDI 	V4, [S10], #0, #0, #0
    3bf8:				06300018	VLDI 	V3, [S12], #0, #0, #0
    3bfc:				04380018	VLDI 	V2, [S14], #0, #0, #0
    3c00:				02400018	VLDI 	V1, [S16], #0, #0, #0
    3c04:				00480018	VLDI 	V0, [S18], #0, #0, #0
    3c08:				c181031e	VLOOPV2_V310 	S3, #64, #1, #1
    3c0c:				8e7007f3	VCMAX.f32 	V7, V7, P1
    3c10:				8c6007f3	VCMAX.f32 	V6, V6, P1
    3c14:				8a5007f3	VCMAX.f32 	V5, V5, P1
    3c18:				884007f3	VCMAX.f32 	V4, V4, P1
    3c1c:				863007f3	VCMAX.f32 	V3, V3, P1
    3c20:				842007f3	VCMAX.f32 	V2, V2, P1
    3c24:				821007f3	VCMAX.f32 	V1, V1, P1
    3c28:				800007f3	VCMAX.f32 	V0, V0, P1
    3c2c:				8e7007f3	VCMAX.f32 	V7, V7, P1
    3c30:				8c6007f3	VCMAX.f32 	V6, V6, P1
    3c34:				8a5007f3	VCMAX.f32 	V5, V5, P1
    3c38:				884007f3	VCMAX.f32 	V4, V4, P1
    3c3c:				863007f3	VCMAX.f32 	V3, V3, P1
    3c40:				842007f3	VCMAX.f32 	V2, V2, P1
    3c44:				821007f3	VCMAX.f32 	V1, V1, P1
    3c48:				800007f3	VCMAX.f32 	V0, V0, P1
    3c4c:				8e7007f3	VCMAX.f32 	V7, V7, P1
    3c50:				8c6007f3	VCMAX.f32 	V6, V6, P1
    3c54:				8a5007f3	VCMAX.f32 	V5, V5, P1
    3c58:				884007f3	VCMAX.f32 	V4, V4, P1
    3c5c:				863007f3	VCMAX.f32 	V3, V3, P1
    3c60:				842007f3	VCMAX.f32 	V2, V2, P1
    3c64:				821007f3	VCMAX.f32 	V1, V1, P1
    3c68:				800007f3	VCMAX.f32 	V0, V0, P1
    3c6c:				8e7007f3	VCMAX.f32 	V7, V7, P1
    3c70:				8c6007f3	VCMAX.f32 	V6, V6, P1
    3c74:				8a5007f3	VCMAX.f32 	V5, V5, P1
    3c78:				884007f3	VCMAX.f32 	V4, V4, P1
    3c7c:				863007f3	VCMAX.f32 	V3, V3, P1
    3c80:				842007f3	VCMAX.f32 	V2, V2, P1
    3c84:				821007f3	VCMAX.f32 	V1, V1, P1
    3c88:				800007f3	VCMAX.f32 	V0, V0, P1
    3c8c:				8e7007f3	VCMAX.f32 	V7, V7, P1
    3c90:				8c6007f3	VCMAX.f32 	V6, V6, P1
    3c94:				8a5007f3	VCMAX.f32 	V5, V5, P1
    3c98:				884007f3	VCMAX.f32 	V4, V4, P1
    3c9c:				863007f3	VCMAX.f32 	V3, V3, P1
    3ca0:				842007f3	VCMAX.f32 	V2, V2, P1
    3ca4:				821007f3	VCMAX.f32 	V1, V1, P1
    3ca8:				800007f3	VCMAX.f32 	V0, V0, P1
    3cac:				8e7007f3	VCMAX.f32 	V7, V7, P1
    3cb0:				8c6007f3	VCMAX.f32 	V6, V6, P1
    3cb4:				8a5007f3	VCMAX.f32 	V5, V5, P1
    3cb8:				884007f3	VCMAX.f32 	V4, V4, P1
    3cbc:				863007f3	VCMAX.f32 	V3, V3, P1
    3cc0:				842007f3	VCMAX.f32 	V2, V2, P1
    3cc4:				821007f3	VCMAX.f32 	V1, V1, P1
    3cc8:				800007f3	VCMAX.f32 	V0, V0, P1
    3ccc:				8e7007f3	VCMAX.f32 	V7, V7, P1
    3cd0:				8c6007f3	VCMAX.f32 	V6, V6, P1
    3cd4:				8a5007f3	VCMAX.f32 	V5, V5, P1
    3cd8:				884007f3	VCMAX.f32 	V4, V4, P1
    3cdc:				863007f3	VCMAX.f32 	V3, V3, P1
    3ce0:				842007f3	VCMAX.f32 	V2, V2, P1
    3ce4:				821007f3	VCMAX.f32 	V1, V1, P1
    3ce8:				800007f3	VCMAX.f32 	V0, V0, P1
    3cec:				8e7007f3	VCMAX.f32 	V7, V7, P1
    3cf0:				8c6007f3	VCMAX.f32 	V6, V6, P1
    3cf4:				8a5007f3	VCMAX.f32 	V5, V5, P1
    3cf8:				884007f3	VCMAX.f32 	V4, V4, P1
    3cfc:				863007f3	VCMAX.f32 	V3, V3, P1
    3d00:				842007f3	VCMAX.f32 	V2, V2, P1
    3d04:				821007f3	VCMAX.f32 	V1, V1, P1
    3d08:				800007f3	VCMAX.f32 	V0, V0, P1
    3d0c:				4e50010a	VSTI 	V7, [S20], #0, #2, P1, #0
    3d10:				4c58010a	VSTI 	V6, [S22], #0, #2, P1, #0
    3d14:				4a60010a	VSTI 	V5, [S24], #0, #2, P1, #0
    3d18:				4868010a	VSTI 	V4, [S26], #0, #2, P1, #0
    3d1c:				4670010a	VSTI 	V3, [S28], #0, #2, P1, #0
    3d20:				4478010a	VSTI 	V2, [S30], #0, #2, P1, #0
    3d24:				4280010a	VSTI 	V1, [S32], #0, #2, P1, #0
    3d28:				4088010a	VSTI 	V0, [S34], #0, #2, P1, #0
    3d2c:				c0000017	SEND

0000000000003d30 <_ZL6chainsILi1ELi5EEvPU3AS6fS1_t.vector.thread>:
    3d30:				82040155	PSET.b32 	P1, #0
    3d34:				00100018	VLDI 	V0, [S4], #0, #0, #0
    3d38:				02180018	VLDI 	V1, [S6], #0, #0, #0
    3d3c:				c180431e	VLOOPV2_V310 	S3, #16, #1, #1
    3d40:				84140783	VCMP.GT.f32 	P2, V1, V0, P1
    3d44:				82100952	VSEL.b32 	V1, V1, V0, P2
    3d48:				84140783	VCMP.GT.f32 	P2, V1, V0, P1
    3d4c:				82100952	VSEL.b32 	V1, V1, V0, P2
    3d50:				84140783	VCMP.GT.f32 	P2, V1, V0, P1
    3d54:				82100952	VSEL.b32 	V1, V1, V0, P2
    3d58:				84140783	VCMP.GT.f32 	P2, V1, V0, P1
    3d5c:				82100952	VSEL.b32 	V1, V1, V0, P2
    3d60:				84140783	VCMP.GT.f32 	P2, V1, V0, P1
    3d64:				82100952	VSEL.b32 	V1, V1, V0, P2
    3d68:				84140783	VCMP.GT.f32 	P2, V1, V0, P1
    3d6c:				82100952	VSEL.b32 	V1, V1, V0, P2
    3d70:				84140783	VCMP.GT.f32 	P2, V1, V0, P1
    3d74:				82100952	VSEL.b32 	V1, V1, V0, P2
    3d78:				84140783	VCMP.GT.f32 	P2, V1, V0, P1
    3d7c:				82100952	VSEL.b32 	V1, V1, V0, P2
    3d80:				4220010a	VSTI 	V1, [S8], #0, #2, P1, #0
    3d84:				c0000017	SEND

0000000000003d88 <_ZL6chainsILi2ELi5EEvPU3AS6fS1_t.vector.thread>:
    3d88:				82040155	PSET.b32 	P1, #0
    3d8c:				00100018	VLDI 	V0, [S4], #0, #0, #0
    3d90:				04180018	VLDI 	V2, [S6], #0, #0, #0
    3d94:				02200018	VLDI 	V1, [S8], #0, #0, #0
    3d98:				c180831e	VLOOPV2_V310 	S3, #32, #1, #1
    3d9c:				84240783	VCMP.GT.f32 	P2, V2, V0, P1
    3da0:				86140783	VCMP.GT.f32 	P3, V1, V0, P1
    3da4:				84200952	VSEL.b32 	V2, V2, V0, P2
    3da8:				82100d52	VSEL.b32 	V1, V1, V0, P3
    3dac:				84240783	VCMP.GT.f32 	P2, V2, V0, P1
    3db0:				86140783	VCMP.GT.f32 	P3, V1, V0, P1
    3db4:				84200952	VSEL.b32 	V2, V2, V0, P2
    3db8:				82100d52	VSEL.b32 	V1, V1, V0, P3
    3dbc:				84240783	VCMP.GT.f32 	P2, V2, V0, P1
    3dc0:				86140783	VCMP.GT.f32 	P3, V1, V0, P1
    3dc4:				84200952	VSEL.b32 	V2, V2, V0, P2
    3dc8:				82100d52	VSEL.b32 	V1, V1, V0, P3
    3dcc:				84240783	VCMP.GT.f32 	P2, V2, V0, P1
    3dd0:				86140783	VCMP.GT.f32 	P3, V1, V0, P1
    3dd4:				84200952	VSEL.b32 	V2, V2, V0, P2
    3dd8:				82100d52	VSEL.b32 	V1, V1, V0, P3
    3ddc:				84240783	VCMP.GT.f32 	P2, V2, V0, P1
    3de0:				86140783	VCMP.GT.f32 	P3, V1, V0, P1
    3de4:				84200952	VSEL.b32 	V2, V2, V0, P2
    3de8:				82100d52	VSEL.b32 	V1, V1, V0, P3
    3dec:				84240783	VCMP.GT.f32 	P2, V2, V0, P1
    3df0:				86140783	VCMP.GT.f32 	P3, V1, V0, P1
    3df4:				84200952	VSEL.b32 	V2, V2, V0, P2
    3df8:				82100d52	VSEL.b32 	V1, V1, V0, P3
    3dfc:				84240783	VCMP.GT.f32 	P2, V2, V0, P1
    3e00:				86140783	VCMP.GT.f32 	P3, V1, V0, P1
    3e04:				84200952	VSEL.b32 	V2, V2, V0, P2
    3e08:				82100d52	VSEL.b32 	V1, V1, V0, P3
    3e0c:				84240783	VCMP.GT.f32 	P2, V2, V0, P1
    3e10:				86140783	VCMP.GT.f32 	P3, V1, V0, P1
    3e14:				84200952	VSEL.b32 	V2, V2, V0, P2
    3e18:				82100d52	VSEL.b32 	V1, V1, V0, P3
    3e1c:				4428010a	VSTI 	V2, [S10], #0, #2, P1, #0
    3e20:				4230010a	VSTI 	V1, [S12], #0, #2, P1, #0
    3e24:				c0000017	SEND

0000000000003e28 <_ZL6chainsILi4ELi5EEvPU3AS6fS1_t.vector.thread>:
    3e28:				82040155	PSET.b32 	P1, #0
    3e2c:				00100018	VLDI 	V0, [S4], #0, #0, #0
    3e30:				08180018	VLDI 	V4, [S6], #0, #0, #0
    3e34:				06200018	VLDI 	V3, [S8], #0, #0, #0
    3e38:				04280018	VLDI 	V2, [S10], #0, #0, #0
    3e3c:				02300018	VLDI 	V1, [S12], #0, #0, #0
    3e40:				c181031e	VLOOPV2_V310 	S3, #64, #1, #1
    3e44:				84440783	VCMP.GT.f32 	P2, V4, V0, P1
    3e48:				86340783	VCMP.GT.f32 	P3, V3, V0, P1
    3e4c:				88240783	VCMP.GT.f32 	P4, V2, V0, P1
    3e50:				8a140783	VCMP.GT.f32 	P5, V1, V0, P1
    3e54:				88400952	VSEL.b32 	V4, V4, V0, P2
    3e58:				86300d52	VSEL.b32 	V3, V3, V0, P3
    3e5c:				84201152	VSEL.b32 	V2, V2, V0, P4
    3e60:				82101552	VSEL.b32 	V1, V1, V0, P5
    3e64:				84440783	VCMP.GT.f32 	P2, V4, V0, P1
    3e68:				86340783	VCMP.GT.f32 	P3, V3, V0, P1
    3e6c:				88240783	VCMP.GT.f32 	P4, V2, V0, P1
    3e70:				8a140783	VCMP.GT.f32 	P5, V1, V0, P1
    3e74:				88400952	VSEL.b32 	V4, V4, V0, P2
    3e78:				86300d52	VSEL.b32 	V3, V3, V0, P3
    3e7c:				84201152	VSEL.b32 	V2, V2, V0, P4
    3e80:				82101552	VSEL.b32 	V1, V1, V0, P5
    3e84:				84440783	VCMP.GT.f32 	P2, V4, V0, P1
    3e88:				86340783	VCMP.GT.f32 	P3, V3, V0, P1
    3e8c:				88240783	VCMP.GT.f32 	P4, V2, V0, P1
    3e90:				8a140783	VCMP.GT.f32 	P5, V1, V0, P1
    3e94:				88400952	VSEL.b32 	V4, V4, V0, P2
    3e98:				86300d52	VSEL.b32 	V3, V3, V0, P3
    3e9c:				84201152	VSEL.b32 	V2, V2, V0, P4
    3ea0:				82101552	VSEL.b32 	V1, V1, V0, P5
    3ea4:				84440783	VCMP.GT.f32 	P2, V4, V0, P1
    3ea8:				86340783	VCMP.GT.f32 	P3, V3, V0, P1
    3eac:				88240783	VCMP.GT.f32 	P4, V2, V0, P1
    3eb0:				8a140783	VCMP.GT.f32 	P5, V1, V0, P1
    3eb4:				88400952	VSEL.b32 	V4, V4, V0, P2
    3eb8:				86300d52	VSEL.b32 	V3, V3, V0, P3
    3ebc:				84201152	VSEL.b32 	V2, V2, V0, P4
    3ec0:				82101552	VSEL.b32 	V1, V1, V0, P5
    3ec4:				84440783	VCMP.GT.f32 	P2, V4, V0, P1
    3ec8:				86340783	VCMP.GT.f32 	P3, V3, V0, P1
    3ecc:				88240783	VCMP.GT.f32 	P4, V2, V0, P1
    3ed0:				8a140783	VCMP.GT.f32 	P5, V1, V0, P1
    3ed4:				88400952	VSEL.b32 	V4, V4, V0, P2
    3ed8:				86300d52	VSEL.b32 	V3, V3, V0, P3
    3edc:				84201152	VSEL.b32 	V2, V2, V0, P4
    3ee0:				82101552	VSEL.b32 	V1, V1, V0, P5
    3ee4:				84440783	VCMP.GT.f32 	P2, V4, V0, P1
    3ee8:				86340783	VCMP.GT.f32 	P3, V3, V0, P1
    3eec:				88240783	VCMP.GT.f32 	P4, V2, V0, P1
    3ef0:				8a140783	VCMP.GT.f32 	P5, V1, V0, P1
    3ef4:				88400952	VSEL.b32 	V4, V4, V0, P2
    3ef8:				86300d52	VSEL.b32 	V3, V3, V0, P3
    3efc:				84201152	VSEL.b32 	V2, V2, V0, P4
    3f00:				82101552	VSEL.b32 	V1, V1, V0, P5
    3f04:				84440783	VCMP.GT.f32 	P2, V4, V0, P1
    3f08:				86340783	VCMP.GT.f32 	P3, V3, V0, P1
    3f0c:				88240783	VCMP.GT.f32 	P4, V2, V0, P1
    3f10:				8a140783	VCMP.GT.f32 	P5, V1, V0, P1
    3f14:				88400952	VSEL.b32 	V4, V4, V0, P2
    3f18:				86300d52	VSEL.b32 	V3, V3, V0, P3
    3f1c:				84201152	VSEL.b32 	V2, V2, V0, P4
    3f20:				82101552	VSEL.b32 	V1, V1, V0, P5
    3f24:				84440783	VCMP.GT.f32 	P2, V4, V0, P1
    3f28:				86340783	VCMP.GT.f32 	P3, V3, V0, P1
    3f2c:				88240783	VCMP.GT.f32 	P4, V2, V0, P1
    3f30:				8a140783	VCMP.GT.f32 	P5, V1, V0, P1
    3f34:				88400952	VSEL.b32 	V4, V4, V0, P2
    3f38:				86300d52	VSEL.b32 	V3, V3, V0, P3
    3f3c:				84201152	VSEL.b32 	V2, V2, V0, P4
    3f40:				82101552	VSEL.b32 	V1, V1, V0, P5
    3f44:				4838010a	VSTI 	V4, [S14], #0, #2, P1, #0
    3f48:				4640010a	VSTI 	V3, [S16], #0, #2, P1, #0
    3f4c:				4448010a	VSTI 	V2, [S18], #0, #2, P1, #0
    3f50:				4250010a	VSTI 	V1, [S20], #0, #2, P1, #0
    3f54:				c0000017	SEND

0000000000003f58 <_ZL6chainsILi8ELi5EEvPU3AS6fS1_t.vector.thread>:
    3f58:				82040155	PSET.b32 	P1, #0
    3f5c:				00100018	VLDI 	V0, [S4], #0, #0, #0
    3f60:				10180018	VLDI 	V8, [S6], #0, #0, #0
    3f64:				0e200018	VLDI 	V7, [S8], #0, #0, #0
    3f68:				0c280018	VLDI 	V6, [S10], #0, #0, #0
    3f6c:				0a300018	VLDI 	V5, [S12], #0, #0, #0
    3f70:				08380018	VLDI 	V4, [S14], #0, #0, #0
    3f74:				06400018	VLDI 	V3, [S16], #0, #0, #0
    3f78:				04480018	VLDI 	V2, [S18], #0, #0, #0
    3f7c:				02500018	VLDI 	V1, [S20], #0, #0, #0
    3f80:				c182031e	VLOOPV2_V310 	S3, #128, #1, #1
    3f84:				84840783	VCMP.GT.f32 	P2, V8, V0, P1
    3f88:				90800952	VSEL.b32 	V8, V8, V0, P2
    3f8c:				84740783	VCMP.GT.f32 	P2, V7, V0, P1
    3f90:				8e700952	VSEL.b32 	V7, V7, V0, P2
    3f94:				84640783	VCMP.GT.f32 	P2, V6, V0, P1
    3f98:				8c600952	VSEL.b32 	V6, V6, V0, P2
    3f9c:				84540783	VCMP.GT.f32 	P2, V5, V0, P1
    3fa0:				8a500952	VSEL.b32 	V5, V5, V0, P2
    3fa4:				84440783	VCMP.GT.f32 	P2, V4, V0, P1
    3fa8:				88400952	VSEL.b32 	V4, V4, V0, P2
    3fac:				84340783	VCMP.GT.f32 	P2, V3, V0, P1
    3fb0:				86300952	VSEL.b32 	V3, V3, V0, P2
    3fb4:				84240783	VCMP.GT.f32 	P2, V2, V0, P1
    3fb8:				84200952	VSEL.b32 	V2, V2, V0, P2
    3fbc:				84140783	VCMP.GT.f32 	P2, V1, V0, P1
    3fc0:				82100952	VSEL.b32 	V1, V1, V0, P2
    3fc4:				84840783	VCMP.GT.f32 	P2, V8, V0, P1
    3fc8:				90800952	VSEL.b32 	V8, V8, V0, P2
    3fcc:				84740783	VCMP.GT.f32 	P2, V7, V0, P1
    3fd0:				8e700952	VSEL.b32 	V7, V7, V0, P2
    3fd4:				84640783	VCMP.GT.f32 	P2, V6, V0, P1
    3fd8:				8c600952	VSEL.b32 	V6, V6, V0, P2
    3fdc:				84540783	VCMP.GT.f32 	P2, V5, V0, P1
    3fe0:				8a500952	VSEL.b32 	V5, V5, V0, P2
    3fe4:				84440783	VCMP.GT.f32 	P2, V4, V0, P1
    3fe8:				88400952	VSEL.b32 	V4, V4, V0, P2
    3fec:				84340783	VCMP.GT.f32 	P2, V3, V0, P1
    3ff0:				86300952	VSEL.b32 	V3, V3, V0, P2
    3ff4:				84240783	VCMP.GT.f32 	P2, V2, V0, P1
    3ff8:				84200952	VSEL.b32 	V2, V2, V0, P2
    3ffc:				84140783	VCMP.GT.f32 	P2, V1, V0, P1
    4000:				82100952	VSEL.b32 	V1, V1, V0, P2
    4004:				84840783	VCMP.GT.f32 	P2, V8, V0, P1
    4008:				90800952	VSEL.b32 	V8, V8, V0, P2
    400c:				84740783	VCMP.GT.f32 	P2, V7, V0, P1
    4010:				8e700952	VSEL.b32 	V7, V7, V0, P2
    4014:				84640783	VCMP.GT.f32 	P2, V6, V0, P1
    4018:				8c600952	VSEL.b32 	V6, V6, V0, P2
    401c:				84540783	VCMP.GT.f32 	P2, V5, V0, P1
    4020:				8a500952	VSEL.b32 	V5, V5, V0, P2
    4024:				84440783	VCMP.GT.f32 	P2, V4, V0, P1
    4028:				88400952	VSEL.b32 	V4, V4, V0, P2
    402c:				84340783	VCMP.GT.f32 	P2, V3, V0, P1
    4030:				86300952	VSEL.b32 	V3, V3, V0, P2
    4034:				84240783	VCMP.GT.f32 	P2, V2, V0, P1
    4038:				84200952	VSEL.b32 	V2, V2, V0, P2
    403c:				84140783	VCMP.GT.f32 	P2, V1, V0, P1
    4040:				82100952	VSEL.b32 	V1, V1, V0, P2
    4044:				84840783	VCMP.GT.f32 	P2, V8, V0, P1
    4048:				90800952	VSEL.b32 	V8, V8, V0, P2
    404c:				84740783	VCMP.GT.f32 	P2, V7, V0, P1
    4050:				8e700952	VSEL.b32 	V7, V7, V0, P2
    4054:				84640783	VCMP.GT.f32 	P2, V6, V0, P1
    4058:				8c600952	VSEL.b32 	V6, V6, V0, P2
    405c:				84540783	VCMP.GT.f32 	P2, V5, V0, P1
    4060:				8a500952	VSEL.b32 	V5, V5, V0, P2
    4064:				84440783	VCMP.GT.f32 	P2, V4, V0, P1
    4068:				88400952	VSEL.b32 	V4, V4, V0, P2
    406c:				84340783	VCMP.GT.f32 	P2, V3, V0, P1
    4070:				86300952	VSEL.b32 	V3, V3, V0, P2
    4074:				84240783	VCMP.GT.f32 	P2, V2, V0, P1
    4078:				84200952	VSEL.b32 	V2, V2, V0, P2
    407c:				84140783	VCMP.GT.f32 	P2, V1, V0, P1
    4080:				82100952	VSEL.b32 	V1, V1, V0, P2
    4084:				84840783	VCMP.GT.f32 	P2, V8, V0, P1
    4088:				90800952	VSEL.b32 	V8, V8, V0, P2
    408c:				84740783	VCMP.GT.f32 	P2, V7, V0, P1
    4090:				8e700952	VSEL.b32 	V7, V7, V0, P2
    4094:				84640783	VCMP.GT.f32 	P2, V6, V0, P1
    4098:				8c600952	VSEL.b32 	V6, V6, V0, P2
    409c:				84540783	VCMP.GT.f32 	P2, V5, V0, P1
    40a0:				8a500952	VSEL.b32 	V5, V5, V0, P2
    40a4:				84440783	VCMP.GT.f32 	P2, V4, V0, P1
    40a8:				88400952	VSEL.b32 	V4, V4, V0, P2
    40ac:				84340783	VCMP.GT.f32 	P2, V3, V0, P1
    40b0:				86300952	VSEL.b32 	V3, V3, V0, P2
    40b4:				84240783	VCMP.GT.f32 	P2, V2, V0, P1
    40b8:				84200952	VSEL.b32 	V2, V2, V0, P2
    40bc:				84140783	VCMP.GT.f32 	P2, V1, V0, P1
    40c0:				82100952	VSEL.b32 	V1, V1, V0, P2
    40c4:				84840783	VCMP.GT.f32 	P2, V8, V0, P1
    40c8:				90800952	VSEL.b32 	V8, V8, V0, P2
    40cc:				84740783	VCMP.GT.f32 	P2, V7, V0, P1
    40d0:				8e700952	VSEL.b32 	V7, V7, V0, P2
    40d4:				84640783	VCMP.GT.f32 	P2, V6, V0, P1
    40d8:				8c600952	VSEL.b32 	V6, V6, V0, P2
    40dc:				84540783	VCMP.GT.f32 	P2, V5, V0, P1
    40e0:				8a500952	VSEL.b32 	V5, V5, V0, P2
    40e4:				84440783	VCMP.GT.f32 	P2, V4, V0, P1
    40e8:				88400952	VSEL.b32 	V4, V4, V0, P2
    40ec:				84340783	VCMP.GT.f32 	P2, V3, V0, P1
    40f0:				86300952	VSEL.b32 	V3, V3, V0, P2
    40f4:				84240783	VCMP.GT.f32 	P2, V2, V0, P1
    40f8:				84200952	VSEL.b32 	V2, V2, V0, P2
    40fc:				84140783	VCMP.GT.f32 	P2, V1, V0, P1
    4100:				82100952	VSEL.b32 	V1, V1, V0, P2
    4104:				84840783	VCMP.GT.f32 	P2, V8, V0, P1
    4108:				90800952	VSEL.b32 	V8, V8, V0, P2
    410c:				84740783	VCMP.GT.f32 	P2, V7, V0, P1
    4110:				8e700952	VSEL.b32 	V7, V7, V0, P2
    4114:				84640783	VCMP.GT.f32 	P2, V6, V0, P1
    4118:				8c600952	VSEL.b32 	V6, V6, V0, P2
    411c:				84540783	VCMP.GT.f32 	P2, V5, V0, P1
    4120:				8a500952	VSEL.b32 	V5, V5, V0, P2
    4124:				84440783	VCMP.GT.f32 	P2, V4, V0, P1
    4128:				88400952	VSEL.b32 	V4, V4, V0, P2
    412c:				84340783	VCMP.GT.f32 	P2, V3, V0, P1
    4130:				86300952	VSEL.b32 	V3, V3, V0, P2
    4134:				84240783	VCMP.GT.f32 	P2, V2, V0, P1
    4138:				84200952	VSEL.b32 	V2, V2, V0, P2
    413c:				84140783	VCMP.GT.f32 	P2, V1, V0, P1
    4140:				82100952	VSEL.b32 	V1, V1, V0, P2
    4144:				84840783	VCMP.GT.f32 	P2, V8, V0, P1
    4148:				90800952	VSEL.b32 	V8, V8, V0, P2
    414c:				84740783	VCMP.GT.f32 	P2, V7, V0, P1
    4150:				8e700952	VSEL.b32 	V7, V7, V0, P2
    4154:				84640783	VCMP.GT.f32 	P2, V6, V0, P1
    4158:				8c600952	VSEL.b32 	V6, V6, V0, P2
    415c:				84540783	VCMP.GT.f32 	P2, V5, V0, P1
    4160:				8a500952	VSEL.b32 	V5, V5, V0, P2
    4164:				84440783	VCMP.GT.f32 	P2, V4, V0, P1
    4168:				88400952	VSEL.b32 	V4, V4, V0, P2
    416c:				84340783	VCMP.GT.f32 	P2, V3, V0, P1
    4170:				86300952	VSEL.b32 	V3, V3, V0, P2
    4174:				84240783	VCMP.GT.f32 	P2, V2, V0, P1
    4178:				84200952	VSEL.b32 	V2, V2, V0, P2
    417c:				84140783	VCMP.GT.f32 	P2, V1, V0, P1
    4180:				82100952	VSEL.b32 	V1, V1, V0, P2
    4184:				5058010a	VSTI 	V8, [S22], #0, #2, P1, #0
    4188:				4e60010a	VSTI 	V7, [S24], #0, #2, P1, #0
    418c:				4c68010a	VSTI 	V6, [S26], #0, #2, P1, #0
    4190:				4a70010a	VSTI 	V5, [S28], #0, #2, P1, #0
    4194:				4878010a	VSTI 	V4, [S30], #0, #2, P1, #0
    4198:				4680010a	VSTI 	V3, [S32], #0, #2, P1, #0
    419c:				4488010a	VSTI 	V2, [S34], #0, #2, P1, #0
    41a0:				4290010a	VSTI 	V1, [S36], #0, #2, P1, #0
    41a4:				c0000017	SEND

00000000000041a8 <_ZL6chainsILi12ELi5EEvPU3AS6fS1_t.vector.thread>:
    41a8:				82040155	PSET.b32 	P1, #0
    41ac:				00100018	VLDI 	V0, [S4], #0, #0, #0
    41b0:				18180018	VLDI 	V12, [S6], #0, #0, #0
    41b4:				16200018	VLDI 	V11, [S8], #0, #0, #0
    41b8:				14280018	VLDI 	V10, [S10], #0, #0, #0
    41bc:				12300018	VLDI 	V9, [S12], #0, #0, #0
    41c0:				10380018	VLDI 	V8, [S14], #0, #0, #0
    41c4:				0e400018	VLDI 	V7, [S16], #0, #0, #0
    41c8:				0c480018	VLDI 	V6, [S18], #0, #0, #0
    41cc:				0a500018	VLDI 	V5, [S20], #0, #0, #0
    41d0:				08580018	VLDI 	V4, [S22], #0, #0, #0
    41d4:				06600018	VLDI 	V3, [S24], #0, #0, #0
    41d8:				04680018	VLDI 	V2, [S26], #0, #0, #0
    41dc:				02700018	VLDI 	V1, [S28], #0, #0, #0
    41e0:				c183031e	VLOOPV2_V310 	S3, #192, #1, #1
    41e4:				84c40783	VCMP.GT.f32 	P2, V12, V0, P1
    41e8:				98c00952	VSEL.b32 	V12, V12, V0, P2
    41ec:				84b40783	VCMP.GT.f32 	P2, V11, V0, P1
    41f0:				96b00952	VSEL.b32 	V11, V11, V0, P2
    41f4:				84a40783	VCMP.GT.f32 	P2, V10, V0, P1
    41f8:				94a00952	VSEL.b32 	V10, V10, V0, P2
    41fc:				84940783	VCMP.GT.f32 	P2, V9, V0, P1
    4200:				92900952	VSEL.b32 	V9, V9, V0, P2
    4204:				84840783	VCMP.GT.f32 	P2, V8, V0, P1
    4208:				90800952	VSEL.b32 	V8, V8, V0, P2
    420c:				84740783	VCMP.GT.f32 	P2, V7, V0, P1
    4210:				8e700952	VSEL.b32 	V7, V7, V0, P2
    4214:				84640783	VCMP.GT.f32 	P2, V6, V0, P1
    4218:				8c600952	VSEL.b32 	V6, V6, V0, P2
    421c:				84540783	VCMP.GT.f32 	P2, V5, V0, P1
    4220:				8a500952	VSEL.b32 	V5, V5, V0, P2
    4224:				84440783	VCMP.GT.f32 	P2, V4, V0, P1
    4228:				88400952	VSEL.b32 	V4, V4, V0, P2
    422c:				84340783	VCMP.GT.f32 	P2, V3, V0, P1
    4230:				86300952	VSEL.b32 	V3, V3, V0, P2
    4234:				84240783	VCMP.GT.f32 	P2, V2, V0, P1
    4238:				84200952	VSEL.b32 	V2, V2, V0, P2
    423c:				84140783	VCMP.GT.f32 	P2, V1, V0, P1
    4240:				82100952	VSEL.b32 	V1, V1, V0, P2
    4244:				84c40783	VCMP.GT.f32 	P2, V12, V0, P1
    4248:				98c00952	VSEL.b32 	V12, V12, V0, P2
    424c:				84b40783	VCMP.GT.f32 	P2, V11, V0, P1
    4250:				96b00952	VSEL.b32 	V11, V11, V0, P2
    4254:				84a40783	VCMP.GT.f32 	P2, V10, V0, P1
    4258:				94a00952	VSEL.b32 	V10, V10, V0, P2
    425c:				84940783	VCMP.GT.f32 	P2, V9, V0, P1
    4260:				92900952	VSEL.b32 	V9, V9, V0, P2
    4264:				84840783	VCMP.GT.f32 	P2, V8, V0, P1
    4268:				90800952	VSEL.b32 	V8, V8, V0, P2
    426c:				84740783	VCMP.GT.f32 	P2, V7, V0, P1
    4270:				8e700952	VSEL.b32 	V7, V7, V0, P2
    4274:				84640783	VCMP.GT.f32 	P2, V6, V0, P1
    4278:				8c600952	VSEL.b32 	V6, V6, V0, P2
    427c:				84540783	VCMP.GT.f32 	P2, V5, V0, P1
    4280:				8a500952	VSEL.b32 	V5, V5, V0, P2
    4284:				84440783	VCMP.GT.f32 	P2, V4, V0, P1
    4288:				88400952	VSEL.b32 	V4, V4, V0, P2
    428c:				84340783	VCMP.GT.f32 	P2, V3, V0, P1
    4290:				86300952	VSEL.b32 	V3, V3, V0, P2
    4294:				84240783	VCMP.GT.f32 	P2, V2, V0, P1
    4298:				84200952	VSEL.b32 	V2, V2, V0, P2
    429c:				84140783	VCMP.GT.f32 	P2, V1, V0, P1
    42a0:				82100952	VSEL.b32 	V1, V1, V0, P2
    42a4:				84c40783	VCMP.GT.f32 	P2, V12, V0, P1
    42a8:				98c00952	VSEL.b32 	V12, V12, V0, P2
    42ac:				84b40783	VCMP.GT.f32 	P2, V11, V0, P1
    42b0:				96b00952	VSEL.b32 	V11, V11, V0, P2
    42b4:				84a40783	VCMP.GT.f32 	P2, V10, V0, P1
    42b8:				94a00952	VSEL.b32 	V10, V10, V0, P2
    42bc:				84940783	VCMP.GT.f32 	P2, V9, V0, P1
    42c0:				92900952	VSEL.b32 	V9, V9, V0, P2
    42c4:				84840783	VCMP.GT.f32 	P2, V8, V0, P1
    42c8:				90800952	VSEL.b32 	V8, V8, V0, P2
    42cc:				84740783	VCMP.GT.f32 	P2, V7, V0, P1
    42d0:				8e700952	VSEL.b32 	V7, V7, V0, P2
    42d4:				84640783	VCMP.GT.f32 	P2, V6, V0, P1
    42d8:				8c600952	VSEL.b32 	V6, V6, V0, P2
    42dc:				84540783	VCMP.GT.f32 	P2, V5, V0, P1
    42e0:				8a500952	VSEL.b32 	V5, V5, V0, P2
    42e4:				84440783	VCMP.GT.f32 	P2, V4, V0, P1
    42e8:				88400952	VSEL.b32 	V4, V4, V0, P2
    42ec:				84340783	VCMP.GT.f32 	P2, V3, V0, P1
    42f0:				86300952	VSEL.b32 	V3, V3, V0, P2
    42f4:				84240783	VCMP.GT.f32 	P2, V2, V0, P1
    42f8:				84200952	VSEL.b32 	V2, V2, V0, P2
    42fc:				84140783	VCMP.GT.f32 	P2, V1, V0, P1
    4300:				82100952	VSEL.b32 	V1, V1, V0, P2
    4304:				84c40783	VCMP.GT.f32 	P2, V12, V0, P1
    4308:				98c00952	VSEL.b32 	V12, V12, V0, P2
    430c:				84b40783	VCMP.GT.f32 	P2, V11, V0, P1
    4310:				96b00952	VSEL.b32 	V11, V11, V0, P2
    4314:				84a40783	VCMP.GT.f32 	P2, V10, V0, P1
    4318:				94a00952	VSEL.b32 	V10, V10, V0, P2
    431c:				84940783	VCMP.GT.f32 	P2, V9, V0, P1
    4320:				92900952	VSEL.b32 	V9, V9, V0, P2
    4324:				84840783	VCMP.GT.f32 	P2, V8, V0, P1
    4328:				90800952	VSEL.b32 	V8, V8, V0, P2
    432c:				84740783	VCMP.GT.f32 	P2, V7, V0, P1
    4330:				8e700952	VSEL.b32 	V7, V7, V0, P2
    4334:				84640783	VCMP.GT.f32 	P2, V6, V0, P1
    4338:				8c600952	VSEL.b32 	V6, V6, V0, P2
    433c:				84540783	VCMP.GT.f32 	P2, V5, V0, P1
    4340:				8a500952	VSEL.b32 	V5, V5, V0, P2
    4344:				84440783	VCMP.GT.f32 	P2, V4, V0, P1
    4348:				88400952	VSEL.b32 	V4, V4, V0, P2
    434c:				84340783	VCMP.GT.f32 	P2, V3, V0, P1
    4350:				86300952	VSEL.b32 	V3, V3, V0, P2
    4354:				84240783	VCMP.GT.f32 	P2, V2, V0, P1
    4358:				84200952	VSEL.b32 	V2, V2, V0, P2
    435c:				84140783	VCMP.GT.f32 	P2, V1, V0, P1
    4360:				82100952	VSEL.b32 	V1, V1, V0, P2
    4364:				84c40783	VCMP.GT.f32 	P2, V12, V0, P1
    4368:				98c00952	VSEL.b32 	V12, V12, V0, P2
    436c:				84b40783	VCMP.GT.f32 	P2, V11, V0, P1
    4370:				96b00952	VSEL.b32 	V11, V11, V0, P2
    4374:				84a40783	VCMP.GT.f32 	P2, V10, V0, P1
    4378:				94a00952	VSEL.b32 	V10, V10, V0, P2
    437c:				84940783	VCMP.GT.f32 	P2, V9, V0, P1
    4380:				92900952	VSEL.b32 	V9, V9, V0, P2
    4384:				84840783	VCMP.GT.f32 	P2, V8, V0, P1
    4388:				90800952	VSEL.b32 	V8, V8, V0, P2
    438c:				84740783	VCMP.GT.f32 	P2, V7, V0, P1
    4390:				8e700952	VSEL.b32 	V7, V7, V0, P2
    4394:				84640783	VCMP.GT.f32 	P2, V6, V0, P1
    4398:				8c600952	VSEL.b32 	V6, V6, V0, P2
    439c:				84540783	VCMP.GT.f32 	P2, V5, V0, P1
    43a0:				8a500952	VSEL.b32 	V5, V5, V0, P2
    43a4:				84440783	VCMP.GT.f32 	P2, V4, V0, P1
    43a8:				88400952	VSEL.b32 	V4, V4, V0, P2
    43ac:				84340783	VCMP.GT.f32 	P2, V3, V0, P1
    43b0:				86300952	VSEL.b32 	V3, V3, V0, P2
    43b4:				84240783	VCMP.GT.f32 	P2, V2, V0, P1
    43b8:				84200952	VSEL.b32 	V2, V2, V0, P2
    43bc:				84140783	VCMP.GT.f32 	P2, V1, V0, P1
    43c0:				82100952	VSEL.b32 	V1, V1, V0, P2
    43c4:				84c40783	VCMP.GT.f32 	P2, V12, V0, P1
    43c8:				98c00952	VSEL.b32 	V12, V12, V0, P2
    43cc:				84b40783	VCMP.GT.f32 	P2, V11, V0, P1
    43d0:				96b00952	VSEL.b32 	V11, V11, V0, P2
    43d4:				84a40783	VCMP.GT.f32 	P2, V10, V0, P1
    43d8:				94a00952	VSEL.b32 	V10, V10, V0, P2
    43dc:				84940783	VCMP.GT.f32 	P2, V9, V0, P1
    43e0:				92900952	VSEL.b32 	V9, V9, V0, P2
    43e4:				84840783	VCMP.GT.f32 	P2, V8, V0, P1
    43e8:				90800952	VSEL.b32 	V8, V8, V0, P2
    43ec:				84740783	VCMP.GT.f32 	P2, V7, V0, P1
    43f0:				8e700952	VSEL.b32 	V7, V7, V0, P2
    43f4:				84640783	VCMP.GT.f32 	P2, V6, V0, P1
    43f8:				8c600952	VSEL.b32 	V6, V6, V0, P2
    43fc:				84540783	VCMP.GT.f32 	P2, V5, V0, P1
    4400:				8a500952	VSEL.b32 	V5, V5, V0, P2
    4404:				84440783	VCMP.GT.f32 	P2, V4, V0, P1
    4408:				88400952	VSEL.b32 	V4, V4, V0, P2
    440c:				84340783	VCMP.GT.f32 	P2, V3, V0, P1
    4410:				86300952	VSEL.b32 	V3, V3, V0, P2
    4414:				84240783	VCMP.GT.f32 	P2, V2, V0, P1
    4418:				84200952	VSEL.b32 	V2, V2, V0, P2
    441c:				84140783	VCMP.GT.f32 	P2, V1, V0, P1
    4420:				82100952	VSEL.b32 	V1, V1, V0, P2
    4424:				84c40783	VCMP.GT.f32 	P2, V12, V0, P1
    4428:				98c00952	VSEL.b32 	V12, V12, V0, P2
    442c:				84b40783	VCMP.GT.f32 	P2, V11, V0, P1
    4430:				96b00952	VSEL.b32 	V11, V11, V0, P2
    4434:				84a40783	VCMP.GT.f32 	P2, V10, V0, P1
    4438:				94a00952	VSEL.b32 	V10, V10, V0, P2
    443c:				84940783	VCMP.GT.f32 	P2, V9, V0, P1
    4440:				92900952	VSEL.b32 	V9, V9, V0, P2
    4444:				84840783	VCMP.GT.f32 	P2, V8, V0, P1
    4448:				90800952	VSEL.b32 	V8, V8, V0, P2
    444c:				84740783	VCMP.GT.f32 	P2, V7, V0, P1
    4450:				8e700952	VSEL.b32 	V7, V7, V0, P2
    4454:				84640783	VCMP.GT.f32 	P2, V6, V0, P1
    4458:				8c600952	VSEL.b32 	V6, V6, V0, P2
    445c:				84540783	VCMP.GT.f32 	P2, V5, V0, P1
    4460:				8a500952	VSEL.b32 	V5, V5, V0, P2
    4464:				84440783	VCMP.GT.f32 	P2, V4, V0, P1
    4468:				88400952	VSEL.b32 	V4, V4, V0, P2
    446c:				84340783	VCMP.GT.f32 	P2, V3, V0, P1
    4470:				86300952	VSEL.b32 	V3, V3, V0, P2
    4474:				84240783	VCMP.GT.f32 	P2, V2, V0, P1
    4478:				84200952	VSEL.b32 	V2, V2, V0, P2
    447c:				84140783	VCMP.GT.f32 	P2, V1, V0, P1
    4480:				82100952	VSEL.b32 	V1, V1, V0, P2
    4484:				84c40783	VCMP.GT.f32 	P2, V12, V0, P1
    4488:				98c00952	VSEL.b32 	V12, V12, V0, P2
    448c:				84b40783	VCMP.GT.f32 	P2, V11, V0, P1
    4490:				96b00952	VSEL.b32 	V11, V11, V0, P2
    4494:				84a40783	VCMP.GT.f32 	P2, V10, V0, P1
    4498:				94a00952	VSEL.b32 	V10, V10, V0, P2
    449c:				84940783	VCMP.GT.f32 	P2, V9, V0, P1
    44a0:				92900952	VSEL.b32 	V9, V9, V0, P2
    44a4:				84840783	VCMP.GT.f32 	P2, V8, V0, P1
    44a8:				90800952	VSEL.b32 	V8, V8, V0, P2
    44ac:				84740783	VCMP.GT.f32 	P2, V7, V0, P1
    44b0:				8e700952	VSEL.b32 	V7, V7, V0, P2
    44b4:				84640783	VCMP.GT.f32 	P2, V6, V0, P1
    44b8:				8c600952	VSEL.b32 	V6, V6, V0, P2
    44bc:				84540783	VCMP.GT.f32 	P2, V5, V0, P1
    44c0:				8a500952	VSEL.b32 	V5, V5, V0, P2
    44c4:				84440783	VCMP.GT.f32 	P2, V4, V0, P1
    44c8:				88400952	VSEL.b32 	V4, V4, V0, P2
    44cc:				84340783	VCMP.GT.f32 	P2, V3, V0, P1
    44d0:				86300952	VSEL.b32 	V3, V3, V0, P2
    44d4:				84240783	VCMP.GT.f32 	P2, V2, V0, P1
    44d8:				84200952	VSEL.b32 	V2, V2, V0, P2
    44dc:				84140783	VCMP.GT.f32 	P2, V1, V0, P1
    44e0:				82100952	VSEL.b32 	V1, V1, V0, P2
    44e4:				5878010a	VSTI 	V12, [S30], #0, #2, P1, #0
    44e8:				5680010a	VSTI 	V11, [S32], #0, #2, P1, #0
    44ec:				5488010a	VSTI 	V10, [S34], #0, #2, P1, #0
    44f0:				5290010a	VSTI 	V9, [S36], #0, #2, P1, #0
    44f4:				5098010a	VSTI 	V8, [S38], #0, #2, P1, #0
    44f8:				4ea0010a	VSTI 	V7, [S40], #0, #2, P1, #0
    44fc:				4ca8010a	VSTI 	V6, [S42], #0, #2, P1, #0
    4500:				4ab0010a	VSTI 	V5, [S44], #0, #2, P1, #0
    4504:				48b8010a	VSTI 	V4, [S46], #0, #2, P1, #0
    4508:				46c0010a	VSTI 	V3, [S48], #0, #2, P1, #0
    450c:				44c8010a	VSTI 	V2, [S50], #0, #2, P1, #0
    4510:				42d0010a	VSTI 	V1, [S52], #0, #2, P1, #0
    4514:				c0000017	SEND

0000000000004518 <_ZL6chainsILi12ELi4EEvPU3AS6fS1_t.vector.thread>:
    4518:				82040155	PSET.b32 	P1, #0
    451c:				16100018	VLDI 	V11, [S4], #0, #0, #0
    4520:				14180018	VLDI 	V10, [S6], #0, #0, #0
    4524:				12200018	VLDI 	V9, [S8], #0, #0, #0
    4528:				10280018	VLDI 	V8, [S10], #0, #0, #0
    452c:				0e300018	VLDI 	V7, [S12], #0, #0, #0
    4530:				0c380018	VLDI 	V6, [S14], #0, #0, #0
    4534:				0a400018	VLDI 	V5, [S16], #0, #0, #0
    4538:				08480018	VLDI 	V4, [S18], #0, #0, #0
    453c:				06500018	VLDI 	V3, [S20], #0, #0, #0
    4540:				04580018	VLDI 	V2, [S22], #0, #0, #0
    4544:				02600018	VLDI 	V1, [S24], #0, #0, #0
    4548:				00680018	VLDI 	V0, [S26], #0, #0, #0
    454c:				c181831e	VLOOPV2_V310 	S3, #96, #1, #1
    4550:				96b007f3	VCMAX.f32 	V11, V11, P1
    4554:				94a007f3	VCMAX.f32 	V10, V10, P1
    4558:				929007f3	VCMAX.f32 	V9, V9, P1
    455c:				908007f3	VCMAX.f32 	V8, V8, P1
    4560:				8e7007f3	VCMAX.f32 	V7, V7, P1
    4564:				8c6007f3	VCMAX.f32 	V6, V6, P1
    4568:				8a5007f3	VCMAX.f32 	V5, V5, P1
    456c:				884007f3	VCMAX.f32 	V4, V4, P1
    4570:				863007f3	VCMAX.f32 	V3, V3, P1
    4574:				842007f3	VCMAX.f32 	V2, V2, P1
    4578:				821007f3	VCMAX.f32 	V1, V1, P1
    457c:				800007f3	VCMAX.f32 	V0, V0, P1
    4580:				96b007f3	VCMAX.f32 	V11, V11, P1
    4584:				94a007f3	VCMAX.f32 	V10, V10, P1
    4588:				929007f3	VCMAX.f32 	V9, V9, P1
    458c:				908007f3	VCMAX.f32 	V8, V8, P1
    4590:				8e7007f3	VCMAX.f32 	V7, V7, P1
    4594:				8c6007f3	VCMAX.f32 	V6, V6, P1
    4598:				8a5007f3	VCMAX.f32 	V5, V5, P1
    459c:				884007f3	VCMAX.f32 	V4, V4, P1
    45a0:				863007f3	VCMAX.f32 	V3, V3, P1
    45a4:				842007f3	VCMAX.f32 	V2, V2, P1
    45a8:				821007f3	VCMAX.f32 	V1, V1, P1
    45ac:				800007f3	VCMAX.f32 	V0, V0, P1
    45b0:				96b007f3	VCMAX.f32 	V11, V11, P1
    45b4:				94a007f3	VCMAX.f32 	V10, V10, P1
    45b8:				929007f3	VCMAX.f32 	V9, V9, P1
    45bc:				908007f3	VCMAX.f32 	V8, V8, P1
    45c0:				8e7007f3	VCMAX.f32 	V7, V7, P1
    45c4:				8c6007f3	VCMAX.f32 	V6, V6, P1
    45c8:				8a5007f3	VCMAX.f32 	V5, V5, P1
    45cc:				884007f3	VCMAX.f32 	V4, V4, P1
    45d0:				863007f3	VCMAX.f32 	V3, V3, P1
    45d4:				842007f3	VCMAX.f32 	V2, V2, P1
    45d8:				821007f3	VCMAX.f32 	V1, V1, P1
    45dc:				800007f3	VCMAX.f32 	V0, V0, P1
    45e0:				96b007f3	VCMAX.f32 	V11, V11, P1
    45e4:				94a007f3	VCMAX.f32 	V10, V10, P1
    45e8:				929007f3	VCMAX.f32 	V9, V9, P1
    45ec:				908007f3	VCMAX.f32 	V8, V8, P1
    45f0:				8e7007f3	VCMAX.f32 	V7, V7, P1
    45f4:				8c6007f3	VCMAX.f32 	V6, V6, P1
    45f8:				8a5007f3	VCMAX.f32 	V5, V5, P1
    45fc:				884007f3	VCMAX.f32 	V4, V4, P1
    4600:				863007f3	VCMAX.f32 	V3, V3, P1
    4604:				842007f3	VCMAX.f32 	V2, V2, P1
    4608:				821007f3	VCMAX.f32 	V1, V1, P1
    460c:				800007f3	VCMAX.f32 	V0, V0, P1
    4610:				96b007f3	VCMAX.f32 	V11, V11, P1
    4614:				94a007f3	VCMAX.f32 	V10, V10, P1
    4618:				929007f3	VCMAX.f32 	V9, V9, P1
    461c:				908007f3	VCMAX.f32 	V8, V8, P1
    4620:				8e7007f3	VCMAX.f32 	V7, V7, P1
    4624:				8c6007f3	VCMAX.f32 	V6, V6, P1
    4628:				8a5007f3	VCMAX.f32 	V5, V5, P1
    462c:				884007f3	VCMAX.f32 	V4, V4, P1
    4630:				863007f3	VCMAX.f32 	V3, V3, P1
    4634:				842007f3	VCMAX.f32 	V2, V2, P1
    4638:				821007f3	VCMAX.f32 	V1, V1, P1
    463c:				800007f3	VCMAX.f32 	V0, V0, P1
    4640:				96b007f3	VCMAX.f32 	V11, V11, P1
    4644:				94a007f3	VCMAX.f32 	V10, V10, P1
    4648:				929007f3	VCMAX.f32 	V9, V9, P1
    464c:				908007f3	VCMAX.f32 	V8, V8, P1
    4650:				8e7007f3	VCMAX.f32 	V7, V7, P1
    4654:				8c6007f3	VCMAX.f32 	V6, V6, P1
    4658:				8a5007f3	VCMAX.f32 	V5, V5, P1
    465c:				884007f3	VCMAX.f32 	V4, V4, P1
    4660:				863007f3	VCMAX.f32 	V3, V3, P1
    4664:				842007f3	VCMAX.f32 	V2, V2, P1
    4668:				821007f3	VCMAX.f32 	V1, V1, P1
    466c:				800007f3	VCMAX.f32 	V0, V0, P1
    4670:				96b007f3	VCMAX.f32 	V11, V11, P1
    4674:				94a007f3	VCMAX.f32 	V10, V10, P1
    4678:				929007f3	VCMAX.f32 	V9, V9, P1
    467c:				908007f3	VCMAX.f32 	V8, V8, P1
    4680:				8e7007f3	VCMAX.f32 	V7, V7, P1
    4684:				8c6007f3	VCMAX.f32 	V6, V6, P1
    4688:				8a5007f3	VCMAX.f32 	V5, V5, P1
    468c:				884007f3	VCMAX.f32 	V4, V4, P1
    4690:				863007f3	VCMAX.f32 	V3, V3, P1
    4694:				842007f3	VCMAX.f32 	V2, V2, P1
    4698:				821007f3	VCMAX.f32 	V1, V1, P1
    469c:				800007f3	VCMAX.f32 	V0, V0, P1
    46a0:				96b007f3	VCMAX.f32 	V11, V11, P1
    46a4:				94a007f3	VCMAX.f32 	V10, V10, P1
    46a8:				929007f3	VCMAX.f32 	V9, V9, P1
    46ac:				908007f3	VCMAX.f32 	V8, V8, P1
    46b0:				8e7007f3	VCMAX.f32 	V7, V7, P1
    46b4:				8c6007f3	VCMAX.f32 	V6, V6, P1
    46b8:				8a5007f3	VCMAX.f32 	V5, V5, P1
    46bc:				884007f3	VCMAX.f32 	V4, V4, P1
    46c0:				863007f3	VCMAX.f32 	V3, V3, P1
    46c4:				842007f3	VCMAX.f32 	V2, V2, P1
    46c8:				821007f3	VCMAX.f32 	V1, V1, P1
    46cc:				800007f3	VCMAX.f32 	V0, V0, P1
    46d0:				5670010a	VSTI 	V11, [S28], #0, #2, P1, #0
    46d4:				5478010a	VSTI 	V10, [S30], #0, #2, P1, #0
    46d8:				5280010a	VSTI 	V9, [S32], #0, #2, P1, #0
    46dc:				5088010a	VSTI 	V8, [S34], #0, #2, P1, #0
    46e0:				4e90010a	VSTI 	V7, [S36], #0, #2, P1, #0
    46e4:				4c98010a	VSTI 	V6, [S38], #0, #2, P1, #0
    46e8:				4aa0010a	VSTI 	V5, [S40], #0, #2, P1, #0
    46ec:				48a8010a	VSTI 	V4, [S42], #0, #2, P1, #0
    46f0:				46b0010a	VSTI 	V3, [S44], #0, #2, P1, #0
    46f4:				44b8010a	VSTI 	V2, [S46], #0, #2, P1, #0
    46f8:				42c0010a	VSTI 	V1, [S48], #0, #2, P1, #0
    46fc:				40c8010a	VSTI 	V0, [S50], #0, #2, P1, #0
    4700:				c0000017	SEND

0000000000004704 <_ZL6chainsILi1ELi6EEvPU3AS6fS1_t.vector.thread>:
    4704:				00100018	VLDI 	V0, [S4], #0, #0, #0
    4708:				02180018	VLDI 	V1, [S6], #0, #0, #0
    470c:				c180231e	VLOOPV2_V310 	S3, #8, #1, #1
    4710:				82100162	VSELR.b32	V1, V1, V0
    4714:				82100162	VSELR.b32	V1, V1, V0
    4718:				82100162	VSELR.b32	V1, V1, V0
    471c:				82100162	VSELR.b32	V1, V1, V0
    4720:				82100162	VSELR.b32	V1, V1, V0
    4724:				82100162	VSELR.b32	V1, V1, V0
    4728:				82100162	VSELR.b32	V1, V1, V0
    472c:				82100162	VSELR.b32	V1, V1, V0
    4730:				82040155	PSET.b32 	P1, #0
    4734:				4220010a	VSTI 	V1, [S8], #0, #2, P1, #0
    4738:				c0000017	SEND

000000000000473c <_ZL6chainsILi2ELi6EEvPU3AS6fS1_t.vector.thread>:
    473c:				00100018	VLDI 	V0, [S4], #0, #0, #0
    4740:				04180018	VLDI 	V2, [S6], #0, #0, #0
    4744:				02200018	VLDI 	V1, [S8], #0, #0, #0
    4748:				c180431e	VLOOPV2_V310 	S3, #16, #1, #1
    474c:				84200162	VSELR.b32	V2, V2, V0
    4750:				82100162	VSELR.b32	V1, V1, V0
    4754:				84200162	VSELR.b32	V2, V2, V0
    4758:				82100162	VSELR.b32	V1, V1, V0
    475c:				84200162	VSELR.b32	V2, V2, V0
    4760:				82100162	VSELR.b32	V1, V1, V0
    4764:				84200162	VSELR.b32	V2, V2, V0
    4768:				82100162	VSELR.b32	V1, V1, V0
    476c:				84200162	VSELR.b32	V2, V2, V0
    4770:				82100162	VSELR.b32	V1, V1, V0
    4774:				84200162	VSELR.b32	V2, V2, V0
    4778:				82100162	VSELR.b32	V1, V1, V0
    477c:				84200162	VSELR.b32	V2, V2, V0
    4780:				82100162	VSELR.b32	V1, V1, V0
    4784:				84200162	VSELR.b32	V2, V2, V0
    4788:				82100162	VSELR.b32	V1, V1, V0
    478c:				82040155	PSET.b32 	P1, #0
    4790:				4428010a	VSTI 	V2, [S10], #0, #2, P1, #0
    4794:				4230010a	VSTI 	V1, [S12], #0, #2, P1, #0
    4798:				c0000017	SEND

000000000000479c <_ZL6chainsILi4ELi6EEvPU3AS6fS1_t.vector.thread>:
    479c:				00100018	VLDI 	V0, [S4], #0, #0, #0
    47a0:				08180018	VLDI 	V4, [S6], #0, #0, #0
    47a4:				06200018	VLDI 	V3, [S8], #0, #0, #0
    47a8:				04280018	VLDI 	V2, [S10], #0, #0, #0
    47ac:				02300018	VLDI 	V1, [S12], #0, #0, #0
    47b0:				c180831e	VLOOPV2_V310 	S3, #32, #1, #1
    47b4:				88400162	VSELR.b32	V4, V4, V0
    47b8:				86300162	VSELR.b32	V3, V3, V0
    47bc:				84200162	VSELR.b32	V2, V2, V0
    47c0:				82100162	VSELR.b32	V1, V1, V0
    47c4:				88400162	VSELR.b32	V4, V4, V0
    47c8:				86300162	VSELR.b32	V3, V3, V0
    47cc:				84200162	VSELR.b32	V2, V2, V0
    47d0:				82100162	VSELR.b32	V1, V1, V0
    47d4:				88400162	VSELR.b32	V4, V4, V0
    47d8:				86300162	VSELR.b32	V3, V3, V0
    47dc:				84200162	VSELR.b32	V2, V2, V0
    47e0:				82100162	VSELR.b32	V1, V1, V0
    47e4:				88400162	VSELR.b32	V4, V4, V0
    47e8:				86300162	VSELR.b32	V3, V3, V0
    47ec:				84200162	VSELR.b32	V2, V2, V0
    47f0:				82100162	VSELR.b32	V1, V1, V0
    47f4:				88400162	VSELR.b32	V4, V4, V0
    47f8:				86300162	VSELR.b32	V3, V3, V0
    47fc:				84200162	VSELR.b32	V2, V2, V0
    4800:				82100162	VSELR.b32	V1, V1, V0
    4804:				88400162	VSELR.b32	V4, V4, V0
    4808:				86300162	VSELR.b32	V3, V3, V0
    480c:				84200162	VSELR.b32	V2, V2, V0
    4810:				82100162	VSELR.b32	V1, V1, V0
    4814:				88400162	VSELR.b32	V4, V4, V0
    4818:				86300162	VSELR.b32	V3, V3, V0
    481c:				84200162	VSELR.b32	V2, V2, V0
    4820:				82100162	VSELR.b32	V1, V1, V0
    4824:				88400162	VSELR.b32	V4, V4, V0
    4828:				86300162	VSELR.b32	V3, V3, V0
    482c:				84200162	VSELR.b32	V2, V2, V0
    4830:				82100162	VSELR.b32	V1, V1, V0
    4834:				82040155	PSET.b32 	P1, #0
    4838:				4838010a	VSTI 	V4, [S14], #0, #2, P1, #0
    483c:				4640010a	VSTI 	V3, [S16], #0, #2, P1, #0
    4840:				4448010a	VSTI 	V2, [S18], #0, #2, P1, #0
    4844:				4250010a	VSTI 	V1, [S20], #0, #2, P1, #0
    4848:				c0000017	SEND

000000000000484c <_ZL6chainsILi8ELi6EEvPU3AS6fS1_t.vector.thread>:
    484c:				00100018	VLDI 	V0, [S4], #0, #0, #0
    4850:				10180018	VLDI 	V8, [S6], #0, #0, #0
    4854:				0e200018	VLDI 	V7, [S8], #0, #0, #0
    4858:				0c280018	VLDI 	V6, [S10], #0, #0, #0
    485c:				0a300018	VLDI 	V5, [S12], #0, #0, #0
    4860:				08380018	VLDI 	V4, [S14], #0, #0, #0
    4864:				06400018	VLDI 	V3, [S16], #0, #0, #0
    4868:				04480018	VLDI 	V2, [S18], #0, #0, #0
    486c:				02500018	VLDI 	V1, [S20], #0, #0, #0
    4870:				c181031e	VLOOPV2_V310 	S3, #64, #1, #1
    4874:				90800162	VSELR.b32	V8, V8, V0
    4878:				8e700162	VSELR.b32	V7, V7, V0
    487c:				8c600162	VSELR.b32	V6, V6, V0
    4880:				8a500162	VSELR.b32	V5, V5, V0
    4884:				88400162	VSELR.b32	V4, V4, V0
    4888:				86300162	VSELR.b32	V3, V3, V0
    488c:				84200162	VSELR.b32	V2, V2, V0
    4890:				82100162	VSELR.b32	V1, V1, V0
    4894:				90800162	VSELR.b32	V8, V8, V0
    4898:				8e700162	VSELR.b32	V7, V7, V0
    489c:				8c600162	VSELR.b32	V6, V6, V0
    48a0:				8a500162	VSELR.b32	V5, V5, V0
    48a4:				88400162	VSELR.b32	V4, V4, V0
    48a8:				86300162	VSELR.b32	V3, V3, V0
    48ac:				84200162	VSELR.b32	V2, V2, V0
    48b0:				82100162	VSELR.b32	V1, V1, V0
    48b4:				90800162	VSELR.b32	V8, V8, V0
    48b8:				8e700162	VSELR.b32	V7, V7, V0
    48bc:				8c600162	VSELR.b32	V6, V6, V0
    48c0:				8a500162	VSELR.b32	V5, V5, V0
    48c4:				88400162	VSELR.b32	V4, V4, V0
    48c8:				86300162	VSELR.b32	V3, V3, V0
    48cc:				84200162	VSELR.b32	V2, V2, V0
    48d0:				82100162	VSELR.b32	V1, V1, V0
    48d4:				90800162	VSELR.b32	V8, V8, V0
    48d8:				8e700162	VSELR.b32	V7, V7, V0
    48dc:				8c600162	VSELR.b32	V6, V6, V0
    48e0:				8a500162	VSELR.b32	V5, V5, V0
    48e4:				88400162	VSELR.b32	V4, V4, V0
    48e8:				86300162	VSELR.b32	V3, V3, V0
    48ec:				84200162	VSELR.b32	V2, V2, V0
    48f0:				82100162	VSELR.b32	V1, V1, V0
    48f4:				90800162	VSELR.b32	V8, V8, V0
    48f8:				8e700162	VSELR.b32	V7, V7, V0
    48fc:				8c600162	VSELR.b32	V6, V6, V0
    4900:				8a500162	VSELR.b32	V5, V5, V0
    4904:				88400162	VSELR.b32	V4, V4, V0
    4908:				86300162	VSELR.b32	V3, V3, V0
    490c:				84200162	VSELR.b32	V2, V2, V0
    4910:				82100162	VSELR.b32	V1, V1, V0
    4914:				90800162	VSELR.b32	V8, V8, V0
    4918:				8e700162	VSELR.b32	V7, V7, V0
    491c:				8c600162	VSELR.b32	V6, V6, V0
    4920:				8a500162	VSELR.b32	V5, V5, V0
    4924:				88400162	VSELR.b32	V4, V4, V0
    4928:				86300162	VSELR.b32	V3, V3, V0
    492c:				84200162	VSELR.b32	V2, V2, V0
    4930:				82100162	VSELR.b32	V1, V1, V0
    4934:				90800162	VSELR.b32	V8, V8, V0
    4938:				8e700162	VSELR.b32	V7, V7, V0
    493c:				8c600162	VSELR.b32	V6, V6, V0
    4940:				8a500162	VSELR.b32	V5, V5, V0
    4944:				88400162	VSELR.b32	V4, V4, V0
    4948:				86300162	VSELR.b32	V3, V3, V0
    494c:				84200162	VSELR.b32	V2, V2, V0
    4950:				82100162	VSELR.b32	V1, V1, V0
    4954:				90800162	VSELR.b32	V8, V8, V0
    4958:				8e700162	VSELR.b32	V7, V7, V0
    495c:				8c600162	VSELR.b32	V6, V6, V0
    4960:				8a500162	VSELR.b32	V5, V5, V0
    4964:				88400162	VSELR.b32	V4, V4, V0
    4968:				86300162	VSELR.b32	V3, V3, V0
    496c:				84200162	VSELR.b32	V2, V2, V0
    4970:				82100162	VSELR.b32	V1, V1, V0
    4974:				82040155	PSET.b32 	P1, #0
    4978:				5058010a	VSTI 	V8, [S22], #0, #2, P1, #0
    497c:				4e60010a	VSTI 	V7, [S24], #0, #2, P1, #0
    4980:				4c68010a	VSTI 	V6, [S26], #0, #2, P1, #0
    4984:				4a70010a	VSTI 	V5, [S28], #0, #2, P1, #0
    4988:				4878010a	VSTI 	V4, [S30], #0, #2, P1, #0
    498c:				4680010a	VSTI 	V3, [S32], #0, #2, P1, #0
    4990:				4488010a	VSTI 	V2, [S34], #0, #2, P1, #0
    4994:				4290010a	VSTI 	V1, [S36], #0, #2, P1, #0
    4998:				c0000017	SEND

000000000000499c <_ZL6chainsILi1ELi7EEvPU3AS6fS1_t.vector.thread>:
    499c:				82040155	PSET.b32 	P1, #0
    49a0:				00100018	VLDI 	V0, [S4], #0, #0, #0
    49a4:				c180431e	VLOOPV2_V310 	S3, #16, #1, #1
    49a8:				80084491	VCVTFF.f322bf16 	V0, V0, P1, #0, #1, #0
    49ac:				80090411	VCVTFF.bf162f32 	V0, V0, P1, #0
    49b0:				80084491	VCVTFF.f322bf16 	V0, V0, P1, #0, #1, #0
    49b4:				80090411	VCVTFF.bf162f32 	V0, V0, P1, #0
    49b8:				80084491	VCVTFF.f322bf16 	V0, V0, P1, #0, #1, #0
    49bc:				80090411	VCVTFF.bf162f32 	V0, V0, P1, #0
    49c0:				80084491	VCVTFF.f322bf16 	V0, V0, P1, #0, #1, #0
    49c4:				80090411	VCVTFF.bf162f32 	V0, V0, P1, #0
    49c8:				80084491	VCVTFF.f322bf16 	V0, V0, P1, #0, #1, #0
    49cc:				80090411	VCVTFF.bf162f32 	V0, V0, P1, #0
    49d0:				80084491	VCVTFF.f322bf16 	V0, V0, P1, #0, #1, #0
    49d4:				80090411	VCVTFF.bf162f32 	V0, V0, P1, #0
    49d8:				80084491	VCVTFF.f322bf16 	V0, V0, P1, #0, #1, #0
    49dc:				80090411	VCVTFF.bf162f32 	V0, V0, P1, #0
    49e0:				80084491	VCVTFF.f322bf16 	V0, V0, P1, #0, #1, #0
    49e4:				80090411	VCVTFF.bf162f32 	V0, V0, P1, #0
    49e8:				4018010a	VSTI 	V0, [S6], #0, #2, P1, #0
    49ec:				c0000017	SEND

00000000000049f0 <_ZL6chainsILi2ELi7EEvPU3AS6fS1_t.vector.thread>:
    49f0:				82040155	PSET.b32 	P1, #0
    49f4:				02100018	VLDI 	V1, [S4], #0, #0, #0
    49f8:				00180018	VLDI 	V0, [S6], #0, #0, #0
    49fc:				c180831e	VLOOPV2_V310 	S3, #32, #1, #1
    4a00:				82184491	VCVTFF.f322bf16 	V1, V1, P1, #0, #1, #0
    4a04:				80084491	VCVTFF.f322bf16 	V0, V0, P1, #0, #1, #0
    4a08:				82190411	VCVTFF.bf162f32 	V1, V1, P1, #0
    4a0c:				80090411	VCVTFF.bf162f32 	V0, V0, P1, #0
    4a10:				82184491	VCVTFF.f322bf16 	V1, V1, P1, #0, #1, #0
    4a14:				80084491	VCVTFF.f322bf16 	V0, V0, P1, #0, #1, #0
    4a18:				82190411	VCVTFF.bf162f32 	V1, V1, P1, #0
    4a1c:				80090411	VCVTFF.bf162f32 	V0, V0, P1, #0
    4a20:				82184491	VCVTFF.f322bf16 	V1, V1, P1, #0, #1, #0
    4a24:				80084491	VCVTFF.f322bf16 	V0, V0, P1, #0, #1, #0
    4a28:				82190411	VCVTFF.bf162f32 	V1, V1, P1, #0
    4a2c:				80090411	VCVTFF.bf162f32 	V0, V0, P1, #0
    4a30:				82184491	VCVTFF.f322bf16 	V1, V1, P1, #0, #1, #0
    4a34:				80084491	VCVTFF.f322bf16 	V0, V0, P1, #0, #1, #0
    4a38:				82190411	VCVTFF.bf162f32 	V1, V1, P1, #0
    4a3c:				80090411	VCVTFF.bf162f32 	V0, V0, P1, #0
    4a40:				82184491	VCVTFF.f322bf16 	V1, V1, P1, #0, #1, #0
    4a44:				80084491	VCVTFF.f322bf16 	V0, V0, P1, #0, #1, #0
    4a48:				82190411	VCVTFF.bf162f32 	V1, V1, P1, #0
    4a4c:				80090411	VCVTFF.bf162f32 	V0, V0, P1, #0
    4a50:				82184491	VCVTFF.f322bf16 	V1, V1, P1, #0, #1, #0
    4a54:				80084491	VCVTFF.f322bf16 	V0, V0, P1, #0, #1, #0
    4a58:				82190411	VCVTFF.bf162f32 	V1, V1, P1, #0
    4a5c:				80090411	VCVTFF.bf162f32 	V0, V0, P1, #0
    4a60:				82184491	VCVTFF.f322bf16 	V1, V1, P1, #0, #1, #0
    4a64:				80084491	VCVTFF.f322bf16 	V0, V0, P1, #0, #1, #0
    4a68:				82190411	VCVTFF.bf162f32 	V1, V1, P1, #0
    4a6c:				80090411	VCVTFF.bf162f32 	V0, V0, P1, #0
    4a70:				82184491	VCVTFF.f322bf16 	V1, V1, P1, #0, #1, #0
    4a74:				80084491	VCVTFF.f322bf16 	V0, V0, P1, #0, #1, #0
    4a78:				82190411	VCVTFF.bf162f32 	V1, V1, P1, #0
    4a7c:				80090411	VCVTFF.bf162f32 	V0, V0, P1, #0
    4a80:				4220010a	VSTI 	V1, [S8], #0, #2, P1, #0
    4a84:				4028010a	VSTI 	V0, [S10], #0, #2, P1, #0
    4a88:				c0000017	SEND

0000000000004a8c <_ZL6chainsILi4ELi7EEvPU3AS6fS1_t.vector.thread>:
    4a8c:				82040155	PSET.b32 	P1, #0
    4a90:				06100018	VLDI 	V3, [S4], #0, #0, #0
    4a94:				04180018	VLDI 	V2, [S6], #0, #0, #0
    4a98:				02200018	VLDI 	V1, [S8], #0, #0, #0
    4a9c:				00280018	VLDI 	V0, [S10], #0, #0, #0
    4aa0:				c181031e	VLOOPV2_V310 	S3, #64, #1, #1
    4aa4:				86384491	VCVTFF.f322bf16 	V3, V3, P1, #0, #1, #0
    4aa8:				84284491	VCVTFF.f322bf16 	V2, V2, P1, #0, #1, #0
    4aac:				82184491	VCVTFF.f322bf16 	V1, V1, P1, #0, #1, #0
    4ab0:				80084491	VCVTFF.f322bf16 	V0, V0, P1, #0, #1, #0
    4ab4:				86390411	VCVTFF.bf162f32 	V3, V3, P1, #0
    4ab8:				84290411	VCVTFF.bf162f32 	V2, V2, P1, #0
    4abc:				82190411	VCVTFF.bf162f32 	V1, V1, P1, #0
    4ac0:				80090411	VCVTFF.bf162f32 	V0, V0, P1, #0
    4ac4:				86384491	VCVTFF.f322bf16 	V3, V3, P1, #0, #1, #0
    4ac8:				84284491	VCVTFF.f322bf16 	V2, V2, P1, #0, #1, #0
    4acc:				82184491	VCVTFF.f322bf16 	V1, V1, P1, #0, #1, #0
    4ad0:				80084491	VCVTFF.f322bf16 	V0, V0, P1, #0, #1, #0
    4ad4:				86390411	VCVTFF.bf162f32 	V3, V3, P1, #0
    4ad8:				84290411	VCVTFF.bf162f32 	V2, V2, P1, #0
    4adc:				82190411	VCVTFF.bf162f32 	V1, V1, P1, #0
    4ae0:				80090411	VCVTFF.bf162f32 	V0, V0, P1, #0
    4ae4:				86384491	VCVTFF.f322bf16 	V3, V3, P1, #0, #1, #0
    4ae8:				84284491	VCVTFF.f322bf16 	V2, V2, P1, #0, #1, #0
    4aec:				82184491	VCVTFF.f322bf16 	V1, V1, P1, #0, #1, #0
    4af0:				80084491	VCVTFF.f322bf16 	V0, V0, P1, #0, #1, #0
    4af4:				86390411	VCVTFF.bf162f32 	V3, V3, P1, #0
    4af8:				84290411	VCVTFF.bf162f32 	V2, V2, P1, #0
    4afc:				82190411	VCVTFF.bf162f32 	V1, V1, P1, #0
    4b00:				80090411	VCVTFF.bf162f32 	V0, V0, P1, #0
    4b04:				86384491	VCVTFF.f322bf16 	V3, V3, P1, #0, #1, #0
    4b08:				84284491	VCVTFF.f322bf16 	V2, V2, P1, #0, #1, #0
    4b0c:				82184491	VCVTFF.f322bf16 	V1, V1, P1, #0, #1, #0
    4b10:				80084491	VCVTFF.f322bf16 	V0, V0, P1, #0, #1, #0
    4b14:				86390411	VCVTFF.bf162f32 	V3, V3, P1, #0
    4b18:				84290411	VCVTFF.bf162f32 	V2, V2, P1, #0
    4b1c:				82190411	VCVTFF.bf162f32 	V1, V1, P1, #0
    4b20:				80090411	VCVTFF.bf162f32 	V0, V0, P1, #0
    4b24:				86384491	VCVTFF.f322bf16 	V3, V3, P1, #0, #1, #0
    4b28:				84284491	VCVTFF.f322bf16 	V2, V2, P1, #0, #1, #0
    4b2c:				82184491	VCVTFF.f322bf16 	V1, V1, P1, #0, #1, #0
    4b30:				80084491	VCVTFF.f322bf16 	V0, V0, P1, #0, #1, #0
    4b34:				86390411	VCVTFF.bf162f32 	V3, V3, P1, #0
    4b38:				84290411	VCVTFF.bf162f32 	V2, V2, P1, #0
    4b3c:				82190411	VCVTFF.bf162f32 	V1, V1, P1, #0
    4b40:				80090411	VCVTFF.bf162f32 	V0, V0, P1, #0
    4b44:				86384491	VCVTFF.f322bf16 	V3, V3, P1, #0, #1, #0
    4b48:				84284491	VCVTFF.f322bf16 	V2, V2, P1, #0, #1, #0
    4b4c:				82184491	VCVTFF.f322bf16 	V1, V1, P1, #0, #1, #0
    4b50:				80084491	VCVTFF.f322bf16 	V0, V0, P1, #0, #1, #0
    4b54:				86390411	VCVTFF.bf162f32 	V3, V3, P1, #0
    4b58:				84290411	VCVTFF.bf162f32 	V2, V2, P1, #0
    4b5c:				82190411	VCVTFF.bf162f32 	V1, V1, P1, #0
    4b60:				80090411	VCVTFF.bf162f32 	V0, V0, P1, #0
    4b64:				86384491	VCVTFF.f322bf16 	V3, V3, P1, #0, #1, #0
    4b68:				84284491	VCVTFF.f322bf16 	V2, V2, P1, #0, #1, #0
    4b6c:				82184491	VCVTFF.f322bf16 	V1, V1, P1, #0, #1, #0
    4b70:				80084491	VCVTFF.f322bf16 	V0, V0, P1, #0, #1, #0
    4b74:				86390411	VCVTFF.bf162f32 	V3, V3, P1, #0
    4b78:				84290411	VCVTFF.bf162f32 	V2, V2, P1, #0
    4b7c:				82190411	VCVTFF.bf162f32 	V1, V1, P1, #0
    4b80:				80090411	VCVTFF.bf162f32 	V0, V0, P1, #0
    4b84:				86384491	VCVTFF.f322bf16 	V3, V3, P1, #0, #1, #0
    4b88:				84284491	VCVTFF.f322bf16 	V2, V2, P1, #0, #1, #0
    4b8c:				82184491	VCVTFF.f322bf16 	V1, V1, P1, #0, #1, #0
    4b90:				80084491	VCVTFF.f322bf16 	V0, V0, P1, #0, #1, #0
    4b94:				86390411	VCVTFF.bf162f32 	V3, V3, P1, #0
    4b98:				84290411	VCVTFF.bf162f32 	V2, V2, P1, #0
    4b9c:				82190411	VCVTFF.bf162f32 	V1, V1, P1, #0
    4ba0:				80090411	VCVTFF.bf162f32 	V0, V0, P1, #0
    4ba4:				4630010a	VSTI 	V3, [S12], #0, #2, P1, #0
    4ba8:				4438010a	VSTI 	V2, [S14], #0, #2, P1, #0
    4bac:				4240010a	VSTI 	V1, [S16], #0, #2, P1, #0
    4bb0:				4048010a	VSTI 	V0, [S18], #0, #2, P1, #0
    4bb4:				c0000017	SEND

0000000000004bb8 <_ZL6chainsILi8ELi7EEvPU3AS6fS1_t.vector.thread>:
    4bb8:				82040155	PSET.b32 	P1, #0
    4bbc:				0e100018	VLDI 	V7, [S4], #0, #0, #0
    4bc0:				0c180018	VLDI 	V6, [S6], #0, #0, #0
    4bc4:				0a200018	VLDI 	V5, [S8], #0, #0, #0
    4bc8:				08280018	VLDI 	V4, [S10], #0, #0, #0
    4bcc:				06300018	VLDI 	V3, [S12], #0, #0, #0
    4bd0:				04380018	VLDI 	V2, [S14], #0, #0, #0
    4bd4:				02400018	VLDI 	V1, [S16], #0, #0, #0
    4bd8:				00480018	VLDI 	V0, [S18], #0, #0, #0
    4bdc:				c182031e	VLOOPV2_V310 	S3, #128, #1, #1
    4be0:				8e784491	VCVTFF.f322bf16 	V7, V7, P1, #0, #1, #0
    4be4:				8c684491	VCVTFF.f322bf16 	V6, V6, P1, #0, #1, #0
    4be8:				8a584491	VCVTFF.f322bf16 	V5, V5, P1, #0, #1, #0
    4bec:				88484491	VCVTFF.f322bf16 	V4, V4, P1, #0, #1, #0
    4bf0:				86384491	VCVTFF.f322bf16 	V3, V3, P1, #0, #1, #0
    4bf4:				84284491	VCVTFF.f322bf16 	V2, V2, P1, #0, #1, #0
    4bf8:				82184491	VCVTFF.f322bf16 	V1, V1, P1, #0, #1, #0
    4bfc:				80084491	VCVTFF.f322bf16 	V0, V0, P1, #0, #1, #0
    4c00:				8e790411	VCVTFF.bf162f32 	V7, V7, P1, #0
    4c04:				8c690411	VCVTFF.bf162f32 	V6, V6, P1, #0
    4c08:				8a590411	VCVTFF.bf162f32 	V5, V5, P1, #0
    4c0c:				88490411	VCVTFF.bf162f32 	V4, V4, P1, #0
    4c10:				86390411	VCVTFF.bf162f32 	V3, V3, P1, #0
    4c14:				84290411	VCVTFF.bf162f32 	V2, V2, P1, #0
    4c18:				82190411	VCVTFF.bf162f32 	V1, V1, P1, #0
    4c1c:				80090411	VCVTFF.bf162f32 	V0, V0, P1, #0
    4c20:				8e784491	VCVTFF.f322bf16 	V7, V7, P1, #0, #1, #0
    4c24:				8c684491	VCVTFF.f322bf16 	V6, V6, P1, #0, #1, #0
    4c28:				8a584491	VCVTFF.f322bf16 	V5, V5, P1, #0, #1, #0
    4c2c:				88484491	VCVTFF.f322bf16 	V4, V4, P1, #0, #1, #0
    4c30:				86384491	VCVTFF.f322bf16 	V3, V3, P1, #0, #1, #0
    4c34:				84284491	VCVTFF.f322bf16 	V2, V2, P1, #0, #1, #0
    4c38:				82184491	VCVTFF.f322bf16 	V1, V1, P1, #0, #1, #0
    4c3c:				80084491	VCVTFF.f322bf16 	V0, V0, P1, #0, #1, #0
    4c40:				8e790411	VCVTFF.bf162f32 	V7, V7, P1, #0
    4c44:				8c690411	VCVTFF.bf162f32 	V6, V6, P1, #0
    4c48:				8a590411	VCVTFF.bf162f32 	V5, V5, P1, #0
    4c4c:				88490411	VCVTFF.bf162f32 	V4, V4, P1, #0
    4c50:				86390411	VCVTFF.bf162f32 	V3, V3, P1, #0
    4c54:				84290411	VCVTFF.bf162f32 	V2, V2, P1, #0
    4c58:				82190411	VCVTFF.bf162f32 	V1, V1, P1, #0
    4c5c:				80090411	VCVTFF.bf162f32 	V0, V0, P1, #0
    4c60:				8e784491	VCVTFF.f322bf16 	V7, V7, P1, #0, #1, #0
    4c64:				8c684491	VCVTFF.f322bf16 	V6, V6, P1, #0, #1, #0
    4c68:				8a584491	VCVTFF.f322bf16 	V5, V5, P1, #0, #1, #0
    4c6c:				88484491	VCVTFF.f322bf16 	V4, V4, P1, #0, #1, #0
    4c70:				86384491	VCVTFF.f322bf16 	V3, V3, P1, #0, #1, #0
    4c74:				84284491	VCVTFF.f322bf16 	V2, V2, P1, #0, #1, #0
    4c78:				82184491	VCVTFF.f322bf16 	V1, V1, P1, #0, #1, #0
    4c7c:				80084491	VCVTFF.f322bf16 	V0, V0, P1, #0, #1, #0
    4c80:				8e790411	VCVTFF.bf162f32 	V7, V7, P1, #0
    4c84:				8c690411	VCVTFF.bf162f32 	V6, V6, P1, #0
    4c88:				8a590411	VCVTFF.bf162f32 	V5, V5, P1, #0
    4c8c:				88490411	VCVTFF.bf162f32 	V4, V4, P1, #0
    4c90:				86390411	VCVTFF.bf162f32 	V3, V3, P1, #0
    4c94:				84290411	VCVTFF.bf162f32 	V2, V2, P1, #0
    4c98:				82190411	VCVTFF.bf162f32 	V1, V1, P1, #0
    4c9c:				80090411	VCVTFF.bf162f32 	V0, V0, P1, #0
    4ca0:				8e784491	VCVTFF.f322bf16 	V7, V7, P1, #0, #1, #0
    4ca4:				8c684491	VCVTFF.f322bf16 	V6, V6, P1, #0, #1, #0
    4ca8:				8a584491	VCVTFF.f322bf16 	V5, V5, P1, #0, #1, #0
    4cac:				88484491	VCVTFF.f322bf16 	V4, V4, P1, #0, #1, #0
    4cb0:				86384491	VCVTFF.f322bf16 	V3, V3, P1, #0, #1, #0
    4cb4:				84284491	VCVTFF.f322bf16 	V2, V2, P1, #0, #1, #0
    4cb8:				82184491	VCVTFF.f322bf16 	V1, V1, P1, #0, #1, #0
    4cbc:				80084491	VCVTFF.f322bf16 	V0, V0, P1, #0, #1, #0
    4cc0:				8e790411	VCVTFF.bf162f32 	V7, V7, P1, #0
    4cc4:				8c690411	VCVTFF.bf162f32 	V6, V6, P1, #0
    4cc8:				8a590411	VCVTFF.bf162f32 	V5, V5, P1, #0
    4ccc:				88490411	VCVTFF.bf162f32 	V4, V4, P1, #0
    4cd0:				86390411	VCVTFF.bf162f32 	V3, V3, P1, #0
    4cd4:				84290411	VCVTFF.bf162f32 	V2, V2, P1, #0
    4cd8:				82190411	VCVTFF.bf162f32 	V1, V1, P1, #0
    4cdc:				80090411	VCVTFF.bf162f32 	V0, V0, P1, #0
    4ce0:				8e784491	VCVTFF.f322bf16 	V7, V7, P1, #0, #1, #0
    4ce4:				8c684491	VCVTFF.f322bf16 	V6, V6, P1, #0, #1, #0
    4ce8:				8a584491	VCVTFF.f322bf16 	V5, V5, P1, #0, #1, #0
    4cec:				88484491	VCVTFF.f322bf16 	V4, V4, P1, #0, #1, #0
    4cf0:				86384491	VCVTFF.f322bf16 	V3, V3, P1, #0, #1, #0
    4cf4:				84284491	VCVTFF.f322bf16 	V2, V2, P1, #0, #1, #0
    4cf8:				82184491	VCVTFF.f322bf16 	V1, V1, P1, #0, #1, #0
    4cfc:				80084491	VCVTFF.f322bf16 	V0, V0, P1, #0, #1, #0
    4d00:				8e790411	VCVTFF.bf162f32 	V7, V7, P1, #0
    4d04:				8c690411	VCVTFF.bf162f32 	V6, V6, P1, #0
    4d08:				8a590411	VCVTFF.bf162f32 	V5, V5, P1, #0
    4d0c:				88490411	VCVTFF.bf162f32 	V4, V4, P1, #0
    4d10:				86390411	VCVTFF.bf162f32 	V3, V3, P1, #0
    4d14:				84290411	VCVTFF.bf162f32 	V2, V2, P1, #0
    4d18:				82190411	VCVTFF.bf162f32 	V1, V1, P1, #0
    4d1c:				80090411	VCVTFF.bf162f32 	V0, V0, P1, #0
    4d20:				8e784491	VCVTFF.f322bf16 	V7, V7, P1, #0, #1, #0
    4d24:				8c684491	VCVTFF.f322bf16 	V6, V6, P1, #0, #1, #0
    4d28:				8a584491	VCVTFF.f322bf16 	V5, V5, P1, #0, #1, #0
    4d2c:				88484491	VCVTFF.f322bf16 	V4, V4, P1, #0, #1, #0
    4d30:				86384491	VCVTFF.f322bf16 	V3, V3, P1, #0, #1, #0
    4d34:				84284491	VCVTFF.f322bf16 	V2, V2, P1, #0, #1, #0
    4d38:				82184491	VCVTFF.f322bf16 	V1, V1, P1, #0, #1, #0
    4d3c:				80084491	VCVTFF.f322bf16 	V0, V0, P1, #0, #1, #0
    4d40:				8e790411	VCVTFF.bf162f32 	V7, V7, P1, #0
    4d44:				8c690411	VCVTFF.bf162f32 	V6, V6, P1, #0
    4d48:				8a590411	VCVTFF.bf162f32 	V5, V5, P1, #0
    4d4c:				88490411	VCVTFF.bf162f32 	V4, V4, P1, #0
    4d50:				86390411	VCVTFF.bf162f32 	V3, V3, P1, #0
    4d54:				84290411	VCVTFF.bf162f32 	V2, V2, P1, #0
    4d58:				82190411	VCVTFF.bf162f32 	V1, V1, P1, #0
    4d5c:				80090411	VCVTFF.bf162f32 	V0, V0, P1, #0
    4d60:				8e784491	VCVTFF.f322bf16 	V7, V7, P1, #0, #1, #0
    4d64:				8c684491	VCVTFF.f322bf16 	V6, V6, P1, #0, #1, #0
    4d68:				8a584491	VCVTFF.f322bf16 	V5, V5, P1, #0, #1, #0
    4d6c:				88484491	VCVTFF.f322bf16 	V4, V4, P1, #0, #1, #0
    4d70:				86384491	VCVTFF.f322bf16 	V3, V3, P1, #0, #1, #0
    4d74:				84284491	VCVTFF.f322bf16 	V2, V2, P1, #0, #1, #0
    4d78:				82184491	VCVTFF.f322bf16 	V1, V1, P1, #0, #1, #0
    4d7c:				80084491	VCVTFF.f322bf16 	V0, V0, P1, #0, #1, #0
    4d80:				8e790411	VCVTFF.bf162f32 	V7, V7, P1, #0
    4d84:				8c690411	VCVTFF.bf162f32 	V6, V6, P1, #0
    4d88:				8a590411	VCVTFF.bf162f32 	V5, V5, P1, #0
    4d8c:				88490411	VCVTFF.bf162f32 	V4, V4, P1, #0
    4d90:				86390411	VCVTFF.bf162f32 	V3, V3, P1, #0
    4d94:				84290411	VCVTFF.bf162f32 	V2, V2, P1, #0
    4d98:				82190411	VCVTFF.bf162f32 	V1, V1, P1, #0
    4d9c:				80090411	VCVTFF.bf162f32 	V0, V0, P1, #0
    4da0:				8e784491	VCVTFF.f322bf16 	V7, V7, P1, #0, #1, #0
    4da4:				8c684491	VCVTFF.f322bf16 	V6, V6, P1, #0, #1, #0
    4da8:				8a584491	VCVTFF.f322bf16 	V5, V5, P1, #0, #1, #0
    4dac:				88484491	VCVTFF.f322bf16 	V4, V4, P1, #0, #1, #0
    4db0:				86384491	VCVTFF.f322bf16 	V3, V3, P1, #0, #1, #0
    4db4:				84284491	VCVTFF.f322bf16 	V2, V2, P1, #0, #1, #0
    4db8:				82184491	VCVTFF.f322bf16 	V1, V1, P1, #0, #1, #0
    4dbc:				80084491	VCVTFF.f322bf16 	V0, V0, P1, #0, #1, #0
    4dc0:				8e790411	VCVTFF.bf162f32 	V7, V7, P1, #0
    4dc4:				8c690411	VCVTFF.bf162f32 	V6, V6, P1, #0
    4dc8:				8a590411	VCVTFF.bf162f32 	V5, V5, P1, #0
    4dcc:				88490411	VCVTFF.bf162f32 	V4, V4, P1, #0
    4dd0:				86390411	VCVTFF.bf162f32 	V3, V3, P1, #0
    4dd4:				84290411	VCVTFF.bf162f32 	V2, V2, P1, #0
    4dd8:				82190411	VCVTFF.bf162f32 	V1, V1, P1, #0
    4ddc:				80090411	VCVTFF.bf162f32 	V0, V0, P1, #0
    4de0:				4e50010a	VSTI 	V7, [S20], #0, #2, P1, #0
    4de4:				4c58010a	VSTI 	V6, [S22], #0, #2, P1, #0
    4de8:				4a60010a	VSTI 	V5, [S24], #0, #2, P1, #0
    4dec:				4868010a	VSTI 	V4, [S26], #0, #2, P1, #0
    4df0:				4670010a	VSTI 	V3, [S28], #0, #2, P1, #0
    4df4:				4478010a	VSTI 	V2, [S30], #0, #2, P1, #0
    4df8:				4280010a	VSTI 	V1, [S32], #0, #2, P1, #0
    4dfc:				4088010a	VSTI 	V0, [S34], #0, #2, P1, #0
    4e00:				c0000017	SEND

0000000000004e04 <_ZL6chainsILi12ELi7EEvPU3AS6fS1_t.vector.thread>:
    4e04:				82040155	PSET.b32 	P1, #0
    4e08:				16100018	VLDI 	V11, [S4], #0, #0, #0
    4e0c:				14180018	VLDI 	V10, [S6], #0, #0, #0
    4e10:				12200018	VLDI 	V9, [S8], #0, #0, #0
    4e14:				10280018	VLDI 	V8, [S10], #0, #0, #0
    4e18:				0e300018	VLDI 	V7, [S12], #0, #0, #0
    4e1c:				0c380018	VLDI 	V6, [S14], #0, #0, #0
    4e20:				0a400018	VLDI 	V5, [S16], #0, #0, #0
    4e24:				08480018	VLDI 	V4, [S18], #0, #0, #0
    4e28:				06500018	VLDI 	V3, [S20], #0, #0, #0
    4e2c:				04580018	VLDI 	V2, [S22], #0, #0, #0
    4e30:				02600018	VLDI 	V1, [S24], #0, #0, #0
    4e34:				00680018	VLDI 	V0, [S26], #0, #0, #0
    4e38:				c183031e	VLOOPV2_V310 	S3, #192, #1, #1
    4e3c:				96b84491	VCVTFF.f322bf16 	V11, V11, P1, #0, #1, #0
    4e40:				94a84491	VCVTFF.f322bf16 	V10, V10, P1, #0, #1, #0
    4e44:				92984491	VCVTFF.f322bf16 	V9, V9, P1, #0, #1, #0
    4e48:				90884491	VCVTFF.f322bf16 	V8, V8, P1, #0, #1, #0
    4e4c:				8e784491	VCVTFF.f322bf16 	V7, V7, P1, #0, #1, #0
    4e50:				8c684491	VCVTFF.f322bf16 	V6, V6, P1, #0, #1, #0
    4e54:				8a584491	VCVTFF.f322bf16 	V5, V5, P1, #0, #1, #0
    4e58:				88484491	VCVTFF.f322bf16 	V4, V4, P1, #0, #1, #0
    4e5c:				86384491	VCVTFF.f322bf16 	V3, V3, P1, #0, #1, #0
    4e60:				84284491	VCVTFF.f322bf16 	V2, V2, P1, #0, #1, #0
    4e64:				82184491	VCVTFF.f322bf16 	V1, V1, P1, #0, #1, #0
    4e68:				80084491	VCVTFF.f322bf16 	V0, V0, P1, #0, #1, #0
    4e6c:				96b90411	VCVTFF.bf162f32 	V11, V11, P1, #0
    4e70:				94a90411	VCVTFF.bf162f32 	V10, V10, P1, #0
    4e74:				92990411	VCVTFF.bf162f32 	V9, V9, P1, #0
    4e78:				90890411	VCVTFF.bf162f32 	V8, V8, P1, #0
    4e7c:				8e790411	VCVTFF.bf162f32 	V7, V7, P1, #0
    4e80:				8c690411	VCVTFF.bf162f32 	V6, V6, P1, #0
    4e84:				8a590411	VCVTFF.bf162f32 	V5, V5, P1, #0
    4e88:				88490411	VCVTFF.bf162f32 	V4, V4, P1, #0
    4e8c:				86390411	VCVTFF.bf162f32 	V3, V3, P1, #0
    4e90:				84290411	VCVTFF.bf162f32 	V2, V2, P1, #0
    4e94:				82190411	VCVTFF.bf162f32 	V1, V1, P1, #0
    4e98:				80090411	VCVTFF.bf162f32 	V0, V0, P1, #0
    4e9c:				96b84491	VCVTFF.f322bf16 	V11, V11, P1, #0, #1, #0
    4ea0:				94a84491	VCVTFF.f322bf16 	V10, V10, P1, #0, #1, #0
    4ea4:				92984491	VCVTFF.f322bf16 	V9, V9, P1, #0, #1, #0
    4ea8:				90884491	VCVTFF.f322bf16 	V8, V8, P1, #0, #1, #0
    4eac:				8e784491	VCVTFF.f322bf16 	V7, V7, P1, #0, #1, #0
    4eb0:				8c684491	VCVTFF.f322bf16 	V6, V6, P1, #0, #1, #0
    4eb4:				8a584491	VCVTFF.f322bf16 	V5, V5, P1, #0, #1, #0
    4eb8:				88484491	VCVTFF.f322bf16 	V4, V4, P1, #0, #1, #0
    4ebc:				86384491	VCVTFF.f322bf16 	V3, V3, P1, #0, #1, #0
    4ec0:				84284491	VCVTFF.f322bf16 	V2, V2, P1, #0, #1, #0
    4ec4:				82184491	VCVTFF.f322bf16 	V1, V1, P1, #0, #1, #0
    4ec8:				80084491	VCVTFF.f322bf16 	V0, V0, P1, #0, #1, #0
    4ecc:				96b90411	VCVTFF.bf162f32 	V11, V11, P1, #0
    4ed0:				94a90411	VCVTFF.bf162f32 	V10, V10, P1, #0
    4ed4:				92990411	VCVTFF.bf162f32 	V9, V9, P1, #0
    4ed8:				90890411	VCVTFF.bf162f32 	V8, V8, P1, #0
    4edc:				8e790411	VCVTFF.bf162f32 	V7, V7, P1, #0
    4ee0:				8c690411	VCVTFF.bf162f32 	V6, V6, P1, #0
    4ee4:				8a590411	VCVTFF.bf162f32 	V5, V5, P1, #0
    4ee8:				88490411	VCVTFF.bf162f32 	V4, V4, P1, #0
    4eec:				86390411	VCVTFF.bf162f32 	V3, V3, P1, #0
    4ef0:				84290411	VCVTFF.bf162f32 	V2, V2, P1, #0
    4ef4:				82190411	VCVTFF.bf162f32 	V1, V1, P1, #0
    4ef8:				80090411	VCVTFF.bf162f32 	V0, V0, P1, #0
    4efc:				96b84491	VCVTFF.f322bf16 	V11, V11, P1, #0, #1, #0
    4f00:				94a84491	VCVTFF.f322bf16 	V10, V10, P1, #0, #1, #0
    4f04:				92984491	VCVTFF.f322bf16 	V9, V9, P1, #0, #1, #0
    4f08:				90884491	VCVTFF.f322bf16 	V8, V8, P1, #0, #1, #0
    4f0c:				8e784491	VCVTFF.f322bf16 	V7, V7, P1, #0, #1, #0
    4f10:				8c684491	VCVTFF.f322bf16 	V6, V6, P1, #0, #1, #0
    4f14:				8a584491	VCVTFF.f322bf16 	V5, V5, P1, #0, #1, #0
    4f18:				88484491	VCVTFF.f322bf16 	V4, V4, P1, #0, #1, #0
    4f1c:				86384491	VCVTFF.f322bf16 	V3, V3, P1, #0, #1, #0
    4f20:				84284491	VCVTFF.f322bf16 	V2, V2, P1, #0, #1, #0
    4f24:				82184491	VCVTFF.f322bf16 	V1, V1, P1, #0, #1, #0
    4f28:				80084491	VCVTFF.f322bf16 	V0, V0, P1, #0, #1, #0
    4f2c:				96b90411	VCVTFF.bf162f32 	V11, V11, P1, #0
    4f30:				94a90411	VCVTFF.bf162f32 	V10, V10, P1, #0
    4f34:				92990411	VCVTFF.bf162f32 	V9, V9, P1, #0
    4f38:				90890411	VCVTFF.bf162f32 	V8, V8, P1, #0
    4f3c:				8e790411	VCVTFF.bf162f32 	V7, V7, P1, #0
    4f40:				8c690411	VCVTFF.bf162f32 	V6, V6, P1, #0
    4f44:				8a590411	VCVTFF.bf162f32 	V5, V5, P1, #0
    4f48:				88490411	VCVTFF.bf162f32 	V4, V4, P1, #0
    4f4c:				86390411	VCVTFF.bf162f32 	V3, V3, P1, #0
    4f50:				84290411	VCVTFF.bf162f32 	V2, V2, P1, #0
    4f54:				82190411	VCVTFF.bf162f32 	V1, V1, P1, #0
    4f58:				80090411	VCVTFF.bf162f32 	V0, V0, P1, #0
    4f5c:				96b84491	VCVTFF.f322bf16 	V11, V11, P1, #0, #1, #0
    4f60:				94a84491	VCVTFF.f322bf16 	V10, V10, P1, #0, #1, #0
    4f64:				92984491	VCVTFF.f322bf16 	V9, V9, P1, #0, #1, #0
    4f68:				90884491	VCVTFF.f322bf16 	V8, V8, P1, #0, #1, #0
    4f6c:				8e784491	VCVTFF.f322bf16 	V7, V7, P1, #0, #1, #0
    4f70:				8c684491	VCVTFF.f322bf16 	V6, V6, P1, #0, #1, #0
    4f74:				8a584491	VCVTFF.f322bf16 	V5, V5, P1, #0, #1, #0
    4f78:				88484491	VCVTFF.f322bf16 	V4, V4, P1, #0, #1, #0
    4f7c:				86384491	VCVTFF.f322bf16 	V3, V3, P1, #0, #1, #0
    4f80:				84284491	VCVTFF.f322bf16 	V2, V2, P1, #0, #1, #0
    4f84:				82184491	VCVTFF.f322bf16 	V1, V1, P1, #0, #1, #0
    4f88:				80084491	VCVTFF.f322bf16 	V0, V0, P1, #0, #1, #0
    4f8c:				96b90411	VCVTFF.bf162f32 	V11, V11, P1, #0
    4f90:				94a90411	VCVTFF.bf162f32 	V10, V10, P1, #0
    4f94:				92990411	VCVTFF.bf162f32 	V9, V9, P1, #0
    4f98:				90890411	VCVTFF.bf162f32 	V8, V8, P1, #0
    4f9c:				8e790411	VCVTFF.bf162f32 	V7, V7, P1, #0
    4fa0:				8c690411	VCVTFF.bf162f32 	V6, V6, P1, #0
    4fa4:				8a590411	VCVTFF.bf162f32 	V5, V5, P1, #0
    4fa8:				88490411	VCVTFF.bf162f32 	V4, V4, P1, #0
    4fac:				86390411	VCVTFF.bf162f32 	V3, V3, P1, #0
    4fb0:				84290411	VCVTFF.bf162f32 	V2, V2, P1, #0
    4fb4:				82190411	VCVTFF.bf162f32 	V1, V1, P1, #0
    4fb8:				80090411	VCVTFF.bf162f32 	V0, V0, P1, #0
    4fbc:				96b84491	VCVTFF.f322bf16 	V11, V11, P1, #0, #1, #0
    4fc0:				94a84491	VCVTFF.f322bf16 	V10, V10, P1, #0, #1, #0
    4fc4:				92984491	VCVTFF.f322bf16 	V9, V9, P1, #0, #1, #0
    4fc8:				90884491	VCVTFF.f322bf16 	V8, V8, P1, #0, #1, #0
    4fcc:				8e784491	VCVTFF.f322bf16 	V7, V7, P1, #0, #1, #0
    4fd0:				8c684491	VCVTFF.f322bf16 	V6, V6, P1, #0, #1, #0
    4fd4:				8a584491	VCVTFF.f322bf16 	V5, V5, P1, #0, #1, #0
    4fd8:				88484491	VCVTFF.f322bf16 	V4, V4, P1, #0, #1, #0
    4fdc:				86384491	VCVTFF.f322bf16 	V3, V3, P1, #0, #1, #0
    4fe0:				84284491	VCVTFF.f322bf16 	V2, V2, P1, #0, #1, #0
    4fe4:				82184491	VCVTFF.f322bf16 	V1, V1, P1, #0, #1, #0
    4fe8:				80084491	VCVTFF.f322bf16 	V0, V0, P1, #0, #1, #0
    4fec:				96b90411	VCVTFF.bf162f32 	V11, V11, P1, #0
    4ff0:				94a90411	VCVTFF.bf162f32 	V10, V10, P1, #0
    4ff4:				92990411	VCVTFF.bf162f32 	V9, V9, P1, #0
    4ff8:				90890411	VCVTFF.bf162f32 	V8, V8, P1, #0
    4ffc:				8e790411	VCVTFF.bf162f32 	V7, V7, P1, #0
    5000:				8c690411	VCVTFF.bf162f32 	V6, V6, P1, #0
    5004:				8a590411	VCVTFF.bf162f32 	V5, V5, P1, #0
    5008:				88490411	VCVTFF.bf162f32 	V4, V4, P1, #0
    500c:				86390411	VCVTFF.bf162f32 	V3, V3, P1, #0
    5010:				84290411	VCVTFF.bf162f32 	V2, V2, P1, #0
    5014:				82190411	VCVTFF.bf162f32 	V1, V1, P1, #0
    5018:				80090411	VCVTFF.bf162f32 	V0, V0, P1, #0
    501c:				96b84491	VCVTFF.f322bf16 	V11, V11, P1, #0, #1, #0
    5020:				94a84491	VCVTFF.f322bf16 	V10, V10, P1, #0, #1, #0
    5024:				92984491	VCVTFF.f322bf16 	V9, V9, P1, #0, #1, #0
    5028:				90884491	VCVTFF.f322bf16 	V8, V8, P1, #0, #1, #0
    502c:				8e784491	VCVTFF.f322bf16 	V7, V7, P1, #0, #1, #0
    5030:				8c684491	VCVTFF.f322bf16 	V6, V6, P1, #0, #1, #0
    5034:				8a584491	VCVTFF.f322bf16 	V5, V5, P1, #0, #1, #0
    5038:				88484491	VCVTFF.f322bf16 	V4, V4, P1, #0, #1, #0
    503c:				86384491	VCVTFF.f322bf16 	V3, V3, P1, #0, #1, #0
    5040:				84284491	VCVTFF.f322bf16 	V2, V2, P1, #0, #1, #0
    5044:				82184491	VCVTFF.f322bf16 	V1, V1, P1, #0, #1, #0
    5048:				80084491	VCVTFF.f322bf16 	V0, V0, P1, #0, #1, #0
    504c:				96b90411	VCVTFF.bf162f32 	V11, V11, P1, #0
    5050:				94a90411	VCVTFF.bf162f32 	V10, V10, P1, #0
    5054:				92990411	VCVTFF.bf162f32 	V9, V9, P1, #0
    5058:				90890411	VCVTFF.bf162f32 	V8, V8, P1, #0
    505c:				8e790411	VCVTFF.bf162f32 	V7, V7, P1, #0
    5060:				8c690411	VCVTFF.bf162f32 	V6, V6, P1, #0
    5064:				8a590411	VCVTFF.bf162f32 	V5, V5, P1, #0
    5068:				88490411	VCVTFF.bf162f32 	V4, V4, P1, #0
    506c:				86390411	VCVTFF.bf162f32 	V3, V3, P1, #0
    5070:				84290411	VCVTFF.bf162f32 	V2, V2, P1, #0
    5074:				82190411	VCVTFF.bf162f32 	V1, V1, P1, #0
    5078:				80090411	VCVTFF.bf162f32 	V0, V0, P1, #0
    507c:				96b84491	VCVTFF.f322bf16 	V11, V11, P1, #0, #1, #0
    5080:				94a84491	VCVTFF.f322bf16 	V10, V10, P1, #0, #1, #0
    5084:				92984491	VCVTFF.f322bf16 	V9, V9, P1, #0, #1, #0
    5088:				90884491	VCVTFF.f322bf16 	V8, V8, P1, #0, #1, #0
    508c:				8e784491	VCVTFF.f322bf16 	V7, V7, P1, #0, #1, #0
    5090:				8c684491	VCVTFF.f322bf16 	V6, V6, P1, #0, #1, #0
    5094:				8a584491	VCVTFF.f322bf16 	V5, V5, P1, #0, #1, #0
    5098:				88484491	VCVTFF.f322bf16 	V4, V4, P1, #0, #1, #0
    509c:				86384491	VCVTFF.f322bf16 	V3, V3, P1, #0, #1, #0
    50a0:				84284491	VCVTFF.f322bf16 	V2, V2, P1, #0, #1, #0
    50a4:				82184491	VCVTFF.f322bf16 	V1, V1, P1, #0, #1, #0
    50a8:				80084491	VCVTFF.f322bf16 	V0, V0, P1, #0, #1, #0
    50ac:				96b90411	VCVTFF.bf162f32 	V11, V11, P1, #0
    50b0:				94a90411	VCVTFF.bf162f32 	V10, V10, P1, #0
    50b4:				92990411	VCVTFF.bf162f32 	V9, V9, P1, #0
    50b8:				90890411	VCVTFF.bf162f32 	V8, V8, P1, #0
    50bc:				8e790411	VCVTFF.bf162f32 	V7, V7, P1, #0
    50c0:				8c690411	VCVTFF.bf162f32 	V6, V6, P1, #0
    50c4:				8a590411	VCVTFF.bf162f32 	V5, V5, P1, #0
    50c8:				88490411	VCVTFF.bf162f32 	V4, V4, P1, #0
    50cc:				86390411	VCVTFF.bf162f32 	V3, V3, P1, #0
    50d0:				84290411	VCVTFF.bf162f32 	V2, V2, P1, #0
    50d4:				82190411	VCVTFF.bf162f32 	V1, V1, P1, #0
    50d8:				80090411	VCVTFF.bf162f32 	V0, V0, P1, #0
    50dc:				96b84491	VCVTFF.f322bf16 	V11, V11, P1, #0, #1, #0
    50e0:				94a84491	VCVTFF.f322bf16 	V10, V10, P1, #0, #1, #0
    50e4:				92984491	VCVTFF.f322bf16 	V9, V9, P1, #0, #1, #0
    50e8:				90884491	VCVTFF.f322bf16 	V8, V8, P1, #0, #1, #0
    50ec:				8e784491	VCVTFF.f322bf16 	V7, V7, P1, #0, #1, #0
    50f0:				8c684491	VCVTFF.f322bf16 	V6, V6, P1, #0, #1, #0
    50f4:				8a584491	VCVTFF.f322bf16 	V5, V5, P1, #0, #1, #0
    50f8:				88484491	VCVTFF.f322bf16 	V4, V4, P1, #0, #1, #0
    50fc:				86384491	VCVTFF.f322bf16 	V3, V3, P1, #0, #1, #0
    5100:				84284491	VCVTFF.f322bf16 	V2, V2, P1, #0, #1, #0
    5104:				82184491	VCVTFF.f322bf16 	V1, V1, P1, #0, #1, #0
    5108:				80084491	VCVTFF.f322bf16 	V0, V0, P1, #0, #1, #0
    510c:				96b90411	VCVTFF.bf162f32 	V11, V11, P1, #0
    5110:				94a90411	VCVTFF.bf162f32 	V10, V10, P1, #0
    5114:				92990411	VCVTFF.bf162f32 	V9, V9, P1, #0
    5118:				90890411	VCVTFF.bf162f32 	V8, V8, P1, #0
    511c:				8e790411	VCVTFF.bf162f32 	V7, V7, P1, #0
    5120:				8c690411	VCVTFF.bf162f32 	V6, V6, P1, #0
    5124:				8a590411	VCVTFF.bf162f32 	V5, V5, P1, #0
    5128:				88490411	VCVTFF.bf162f32 	V4, V4, P1, #0
    512c:				86390411	VCVTFF.bf162f32 	V3, V3, P1, #0
    5130:				84290411	VCVTFF.bf162f32 	V2, V2, P1, #0
    5134:				82190411	VCVTFF.bf162f32 	V1, V1, P1, #0
    5138:				80090411	VCVTFF.bf162f32 	V0, V0, P1, #0
    513c:				5670010a	VSTI 	V11, [S28], #0, #2, P1, #0
    5140:				5478010a	VSTI 	V10, [S30], #0, #2, P1, #0
    5144:				5280010a	VSTI 	V9, [S32], #0, #2, P1, #0
    5148:				5088010a	VSTI 	V8, [S34], #0, #2, P1, #0
    514c:				4e90010a	VSTI 	V7, [S36], #0, #2, P1, #0
    5150:				4c98010a	VSTI 	V6, [S38], #0, #2, P1, #0
    5154:				4aa0010a	VSTI 	V5, [S40], #0, #2, P1, #0
    5158:				48a8010a	VSTI 	V4, [S42], #0, #2, P1, #0
    515c:				46b0010a	VSTI 	V3, [S44], #0, #2, P1, #0
    5160:				44b8010a	VSTI 	V2, [S46], #0, #2, P1, #0
    5164:				42c0010a	VSTI 	V1, [S48], #0, #2, P1, #0
    5168:				40c8010a	VSTI 	V0, [S50], #0, #2, P1, #0
    516c:				c0000017	SEND

0000000000005170 <_ZL6chainsILi1ELi8EEvPU3AS6fS1_t.vector.thread>:
    5170:				82040155	PSET.b32 	P1, #0
    5174:				00100018	VLDI 	V0, [S4], #0, #0, #0
    5178:				02180018	VLDI 	V1, [S6], #0, #0, #0
    517c:				c180831e	VLOOPV2_V310 	S3, #32, #1, #1
    5180:				821107c8	VMULS.f32 	V1, V1, S8, P1
    5184:				821407da	VEXP.f32 	V1, V1, P1
    5188:				82180780	VADD.f32 	V1, V1, V0, P1
    518c:				820427db	VDIV.f32 	V1, V0, V1, P1
    5190:				821107c8	VMULS.f32 	V1, V1, S8, P1
    5194:				821407da	VEXP.f32 	V1, V1, P1
    5198:				82180780	VADD.f32 	V1, V1, V0, P1
    519c:				820427db	VDIV.f32 	V1, V0, V1, P1
    51a0:				821107c8	VMULS.f32 	V1, V1, S8, P1
    51a4:				821407da	VEXP.f32 	V1, V1, P1
    51a8:				82180780	VADD.f32 	V1, V1, V0, P1
    51ac:				820427db	VDIV.f32 	V1, V0, V1, P1
    51b0:				821107c8	VMULS.f32 	V1, V1, S8, P1
    51b4:				821407da	VEXP.f32 	V1, V1, P1
    51b8:				82180780	VADD.f32 	V1, V1, V0, P1
    51bc:				820427db	VDIV.f32 	V1, V0, V1, P1
    51c0:				821107c8	VMULS.f32 	V1, V1, S8, P1
    51c4:				821407da	VEXP.f32 	V1, V1, P1
    51c8:				82180780	VADD.f32 	V1, V1, V0, P1
    51cc:				820427db	VDIV.f32 	V1, V0, V1, P1
    51d0:				821107c8	VMULS.f32 	V1, V1, S8, P1
    51d4:				821407da	VEXP.f32 	V1, V1, P1
    51d8:				82180780	VADD.f32 	V1, V1, V0, P1
    51dc:				820427db	VDIV.f32 	V1, V0, V1, P1
    51e0:				821107c8	VMULS.f32 	V1, V1, S8, P1
    51e4:				821407da	VEXP.f32 	V1, V1, P1
    51e8:				82180780	VADD.f32 	V1, V1, V0, P1
    51ec:				820427db	VDIV.f32 	V1, V0, V1, P1
    51f0:				821107c8	VMULS.f32 	V1, V1, S8, P1
    51f4:				821407da	VEXP.f32 	V1, V1, P1
    51f8:				82180780	VADD.f32 	V1, V1, V0, P1
    51fc:				820427db	VDIV.f32 	V1, V0, V1, P1
    5200:				4228010a	VSTI 	V1, [S10], #0, #2, P1, #0
    5204:				c0000017	SEND

0000000000005208 <_ZL6chainsILi2ELi8EEvPU3AS6fS1_t.vector.thread>:
    5208:				82040155	PSET.b32 	P1, #0
    520c:				00100018	VLDI 	V0, [S4], #0, #0, #0
    5210:				04180018	VLDI 	V2, [S6], #0, #0, #0
    5214:				02200018	VLDI 	V1, [S8], #0, #0, #0
    5218:				c181031e	VLOOPV2_V310 	S3, #64, #1, #1
    521c:				842147c8	VMULS.f32 	V2, V2, S10, P1
    5220:				821147c8	VMULS.f32 	V1, V1, S10, P1
    5224:				842407da	VEXP.f32 	V2, V2, P1
    5228:				821407da	VEXP.f32 	V1, V1, P1
    522c:				84280780	VADD.f32 	V2, V2, V0, P1
    5230:				82180780	VADD.f32 	V1, V1, V0, P1
    5234:				840447db	VDIV.f32 	V2, V0, V2, P1
    5238:				820427db	VDIV.f32 	V1, V0, V1, P1
    523c:				842147c8	VMULS.f32 	V2, V2, S10, P1
    5240:				821147c8	VMULS.f32 	V1, V1, S10, P1
    5244:				842407da	VEXP.f32 	V2, V2, P1
    5248:				821407da	VEXP.f32 	V1, V1, P1
    524c:				84280780	VADD.f32 	V2, V2, V0, P1
    5250:				82180780	VADD.f32 	V1, V1, V0, P1
    5254:				840447db	VDIV.f32 	V2, V0, V2, P1
    5258:				820427db	VDIV.f32 	V1, V0, V1, P1
    525c:				842147c8	VMULS.f32 	V2, V2, S10, P1
    5260:				821147c8	VMULS.f32 	V1, V1, S10, P1
    5264:				842407da	VEXP.f32 	V2, V2, P1
    5268:				821407da	VEXP.f32 	V1, V1, P1
    526c:				84280780	VADD.f32 	V2, V2, V0, P1
    5270:				82180780	VADD.f32 	V1, V1, V0, P1
    5274:				840447db	VDIV.f32 	V2, V0, V2, P1
    5278:				820427db	VDIV.f32 	V1, V0, V1, P1
    527c:				842147c8	VMULS.f32 	V2, V2, S10, P1
    5280:				821147c8	VMULS.f32 	V1, V1, S10, P1
    5284:				842407da	VEXP.f32 	V2, V2, P1
    5288:				821407da	VEXP.f32 	V1, V1, P1
    528c:				84280780	VADD.f32 	V2, V2, V0, P1
    5290:				82180780	VADD.f32 	V1, V1, V0, P1
    5294:				840447db	VDIV.f32 	V2, V0, V2, P1
    5298:				820427db	VDIV.f32 	V1, V0, V1, P1
    529c:				842147c8	VMULS.f32 	V2, V2, S10, P1
    52a0:				821147c8	VMULS.f32 	V1, V1, S10, P1
    52a4:				842407da	VEXP.f32 	V2, V2, P1
    52a8:				821407da	VEXP.f32 	V1, V1, P1
    52ac:				84280780	VADD.f32 	V2, V2, V0, P1
    52b0:				82180780	VADD.f32 	V1, V1, V0, P1
    52b4:				840447db	VDIV.f32 	V2, V0, V2, P1
    52b8:				820427db	VDIV.f32 	V1, V0, V1, P1
    52bc:				842147c8	VMULS.f32 	V2, V2, S10, P1
    52c0:				821147c8	VMULS.f32 	V1, V1, S10, P1
    52c4:				842407da	VEXP.f32 	V2, V2, P1
    52c8:				821407da	VEXP.f32 	V1, V1, P1
    52cc:				84280780	VADD.f32 	V2, V2, V0, P1
    52d0:				82180780	VADD.f32 	V1, V1, V0, P1
    52d4:				840447db	VDIV.f32 	V2, V0, V2, P1
    52d8:				820427db	VDIV.f32 	V1, V0, V1, P1
    52dc:				842147c8	VMULS.f32 	V2, V2, S10, P1
    52e0:				821147c8	VMULS.f32 	V1, V1, S10, P1
    52e4:				842407da	VEXP.f32 	V2, V2, P1
    52e8:				821407da	VEXP.f32 	V1, V1, P1
    52ec:				84280780	VADD.f32 	V2, V2, V0, P1
    52f0:				82180780	VADD.f32 	V1, V1, V0, P1
    52f4:				840447db	VDIV.f32 	V2, V0, V2, P1
    52f8:				820427db	VDIV.f32 	V1, V0, V1, P1
    52fc:				842147c8	VMULS.f32 	V2, V2, S10, P1
    5300:				821147c8	VMULS.f32 	V1, V1, S10, P1
    5304:				842407da	VEXP.f32 	V2, V2, P1
    5308:				821407da	VEXP.f32 	V1, V1, P1
    530c:				84280780	VADD.f32 	V2, V2, V0, P1
    5310:				82180780	VADD.f32 	V1, V1, V0, P1
    5314:				840447db	VDIV.f32 	V2, V0, V2, P1
    5318:				820427db	VDIV.f32 	V1, V0, V1, P1
    531c:				4430010a	VSTI 	V2, [S12], #0, #2, P1, #0
    5320:				4238010a	VSTI 	V1, [S14], #0, #2, P1, #0
    5324:				c0000017	SEND

0000000000005328 <_ZL6chainsILi4ELi8EEvPU3AS6fS1_t.vector.thread>:
    5328:				82040155	PSET.b32 	P1, #0
    532c:				00100018	VLDI 	V0, [S4], #0, #0, #0
    5330:				08180018	VLDI 	V4, [S6], #0, #0, #0
    5334:				06200018	VLDI 	V3, [S8], #0, #0, #0
    5338:				04280018	VLDI 	V2, [S10], #0, #0, #0
    533c:				02300018	VLDI 	V1, [S12], #0, #0, #0
    5340:				c182031e	VLOOPV2_V310 	S3, #128, #1, #1
    5344:				8841c7c8	VMULS.f32 	V4, V4, S14, P1
    5348:				8631c7c8	VMULS.f32 	V3, V3, S14, P1
    534c:				8421c7c8	VMULS.f32 	V2, V2, S14, P1
    5350:				8211c7c8	VMULS.f32 	V1, V1, S14, P1
    5354:				884407da	VEXP.f32 	V4, V4, P1
    5358:				863407da	VEXP.f32 	V3, V3, P1
    535c:				842407da	VEXP.f32 	V2, V2, P1
    5360:				821407da	VEXP.f32 	V1, V1, P1
    5364:				88480780	VADD.f32 	V4, V4, V0, P1
    5368:				86380780	VADD.f32 	V3, V3, V0, P1
    536c:				84280780	VADD.f32 	V2, V2, V0, P1
    5370:				82180780	VADD.f32 	V1, V1, V0, P1
    5374:				880487db	VDIV.f32 	V4, V0, V4, P1
    5378:				860467db	VDIV.f32 	V3, V0, V3, P1
    537c:				840447db	VDIV.f32 	V2, V0, V2, P1
    5380:				820427db	VDIV.f32 	V1, V0, V1, P1
    5384:				8841c7c8	VMULS.f32 	V4, V4, S14, P1
    5388:				8631c7c8	VMULS.f32 	V3, V3, S14, P1
    538c:				8421c7c8	VMULS.f32 	V2, V2, S14, P1
    5390:				8211c7c8	VMULS.f32 	V1, V1, S14, P1
    5394:				884407da	VEXP.f32 	V4, V4, P1
    5398:				863407da	VEXP.f32 	V3, V3, P1
    539c:				842407da	VEXP.f32 	V2, V2, P1
    53a0:				821407da	VEXP.f32 	V1, V1, P1
    53a4:				88480780	VADD.f32 	V4, V4, V0, P1
    53a8:				86380780	VADD.f32 	V3, V3, V0, P1
    53ac:				84280780	VADD.f32 	V2, V2, V0, P1
    53b0:				82180780	VADD.f32 	V1, V1, V0, P1
    53b4:				880487db	VDIV.f32 	V4, V0, V4, P1
    53b8:				860467db	VDIV.f32 	V3, V0, V3, P1
    53bc:				840447db	VDIV.f32 	V2, V0, V2, P1
    53c0:				820427db	VDIV.f32 	V1, V0, V1, P1
    53c4:				8841c7c8	VMULS.f32 	V4, V4, S14, P1
    53c8:				8631c7c8	VMULS.f32 	V3, V3, S14, P1
    53cc:				8421c7c8	VMULS.f32 	V2, V2, S14, P1
    53d0:				8211c7c8	VMULS.f32 	V1, V1, S14, P1
    53d4:				884407da	VEXP.f32 	V4, V4, P1
    53d8:				863407da	VEXP.f32 	V3, V3, P1
    53dc:				842407da	VEXP.f32 	V2, V2, P1
    53e0:				821407da	VEXP.f32 	V1, V1, P1
    53e4:				88480780	VADD.f32 	V4, V4, V0, P1
    53e8:				86380780	VADD.f32 	V3, V3, V0, P1
    53ec:				84280780	VADD.f32 	V2, V2, V0, P1
    53f0:				82180780	VADD.f32 	V1, V1, V0, P1
    53f4:				880487db	VDIV.f32 	V4, V0, V4, P1
    53f8:				860467db	VDIV.f32 	V3, V0, V3, P1
    53fc:				840447db	VDIV.f32 	V2, V0, V2, P1
    5400:				820427db	VDIV.f32 	V1, V0, V1, P1
    5404:				8841c7c8	VMULS.f32 	V4, V4, S14, P1
    5408:				8631c7c8	VMULS.f32 	V3, V3, S14, P1
    540c:				8421c7c8	VMULS.f32 	V2, V2, S14, P1
    5410:				8211c7c8	VMULS.f32 	V1, V1, S14, P1
    5414:				884407da	VEXP.f32 	V4, V4, P1
    5418:				863407da	VEXP.f32 	V3, V3, P1
    541c:				842407da	VEXP.f32 	V2, V2, P1
    5420:				821407da	VEXP.f32 	V1, V1, P1
    5424:				88480780	VADD.f32 	V4, V4, V0, P1
    5428:				86380780	VADD.f32 	V3, V3, V0, P1
    542c:				84280780	VADD.f32 	V2, V2, V0, P1
    5430:				82180780	VADD.f32 	V1, V1, V0, P1
    5434:				880487db	VDIV.f32 	V4, V0, V4, P1
    5438:				860467db	VDIV.f32 	V3, V0, V3, P1
    543c:				840447db	VDIV.f32 	V2, V0, V2, P1
    5440:				820427db	VDIV.f32 	V1, V0, V1, P1
    5444:				8841c7c8	VMULS.f32 	V4, V4, S14, P1
    5448:				8631c7c8	VMULS.f32 	V3, V3, S14, P1
    544c:				8421c7c8	VMULS.f32 	V2, V2, S14, P1
    5450:				8211c7c8	VMULS.f32 	V1, V1, S14, P1
    5454:				884407da	VEXP.f32 	V4, V4, P1
    5458:				863407da	VEXP.f32 	V3, V3, P1
    545c:				842407da	VEXP.f32 	V2, V2, P1
    5460:				821407da	VEXP.f32 	V1, V1, P1
    5464:				88480780	VADD.f32 	V4, V4, V0, P1
    5468:				86380780	VADD.f32 	V3, V3, V0, P1
    546c:				84280780	VADD.f32 	V2, V2, V0, P1
    5470:				82180780	VADD.f32 	V1, V1, V0, P1
    5474:				880487db	VDIV.f32 	V4, V0, V4, P1
    5478:				860467db	VDIV.f32 	V3, V0, V3, P1
    547c:				840447db	VDIV.f32 	V2, V0, V2, P1
    5480:				820427db	VDIV.f32 	V1, V0, V1, P1
    5484:				8841c7c8	VMULS.f32 	V4, V4, S14, P1
    5488:				8631c7c8	VMULS.f32 	V3, V3, S14, P1
    548c:				8421c7c8	VMULS.f32 	V2, V2, S14, P1
    5490:				8211c7c8	VMULS.f32 	V1, V1, S14, P1
    5494:				884407da	VEXP.f32 	V4, V4, P1
    5498:				863407da	VEXP.f32 	V3, V3, P1
    549c:				842407da	VEXP.f32 	V2, V2, P1
    54a0:				821407da	VEXP.f32 	V1, V1, P1
    54a4:				88480780	VADD.f32 	V4, V4, V0, P1
    54a8:				86380780	VADD.f32 	V3, V3, V0, P1
    54ac:				84280780	VADD.f32 	V2, V2, V0, P1
    54b0:				82180780	VADD.f32 	V1, V1, V0, P1
    54b4:				880487db	VDIV.f32 	V4, V0, V4, P1
    54b8:				860467db	VDIV.f32 	V3, V0, V3, P1
    54bc:				840447db	VDIV.f32 	V2, V0, V2, P1
    54c0:				820427db	VDIV.f32 	V1, V0, V1, P1
    54c4:				8841c7c8	VMULS.f32 	V4, V4, S14, P1
    54c8:				8631c7c8	VMULS.f32 	V3, V3, S14, P1
    54cc:				8421c7c8	VMULS.f32 	V2, V2, S14, P1
    54d0:				8211c7c8	VMULS.f32 	V1, V1, S14, P1
    54d4:				884407da	VEXP.f32 	V4, V4, P1
    54d8:				863407da	VEXP.f32 	V3, V3, P1
    54dc:				842407da	VEXP.f32 	V2, V2, P1
    54e0:				821407da	VEXP.f32 	V1, V1, P1
    54e4:				88480780	VADD.f32 	V4, V4, V0, P1
    54e8:				86380780	VADD.f32 	V3, V3, V0, P1
    54ec:				84280780	VADD.f32 	V2, V2, V0, P1
    54f0:				82180780	VADD.f32 	V1, V1, V0, P1
    54f4:				880487db	VDIV.f32 	V4, V0, V4, P1
    54f8:				860467db	VDIV.f32 	V3, V0, V3, P1
    54fc:				840447db	VDIV.f32 	V2, V0, V2, P1
    5500:				820427db	VDIV.f32 	V1, V0, V1, P1
    5504:				8841c7c8	VMULS.f32 	V4, V4, S14, P1
    5508:				8631c7c8	VMULS.f32 	V3, V3, S14, P1
    550c:				8421c7c8	VMULS.f32 	V2, V2, S14, P1
    5510:				8211c7c8	VMULS.f32 	V1, V1, S14, P1
    5514:				884407da	VEXP.f32 	V4, V4, P1
    5518:				863407da	VEXP.f32 	V3, V3, P1
    551c:				842407da	VEXP.f32 	V2, V2, P1
    5520:				821407da	VEXP.f32 	V1, V1, P1
    5524:				88480780	VADD.f32 	V4, V4, V0, P1
    5528:				86380780	VADD.f32 	V3, V3, V0, P1
    552c:				84280780	VADD.f32 	V2, V2, V0, P1
    5530:				82180780	VADD.f32 	V1, V1, V0, P1
    5534:				880487db	VDIV.f32 	V4, V0, V4, P1
    5538:				860467db	VDIV.f32 	V3, V0, V3, P1
    553c:				840447db	VDIV.f32 	V2, V0, V2, P1
    5540:				820427db	VDIV.f32 	V1, V0, V1, P1
    5544:				4840010a	VSTI 	V4, [S16], #0, #2, P1, #0
    5548:				4648010a	VSTI 	V3, [S18], #0, #2, P1, #0
    554c:				4450010a	VSTI 	V2, [S20], #0, #2, P1, #0
    5550:				4258010a	VSTI 	V1, [S22], #0, #2, P1, #0
    5554:				c0000017	SEND

0000000000005558 <_ZL6chainsILi8ELi8EEvPU3AS6fS1_t.vector.thread>:
    5558:				82040155	PSET.b32 	P1, #0
    555c:				00100018	VLDI 	V0, [S4], #0, #0, #0
    5560:				10180018	VLDI 	V8, [S6], #0, #0, #0
    5564:				0e200018	VLDI 	V7, [S8], #0, #0, #0
    5568:				0c280018	VLDI 	V6, [S10], #0, #0, #0
    556c:				0a300018	VLDI 	V5, [S12], #0, #0, #0
    5570:				08380018	VLDI 	V4, [S14], #0, #0, #0
    5574:				06400018	VLDI 	V3, [S16], #0, #0, #0
    5578:				04480018	VLDI 	V2, [S18], #0, #0, #0
    557c:				02500018	VLDI 	V1, [S20], #0, #0, #0
    5580:				c184031e	VLOOPV2_V310 	S3, #256, #1, #1
    5584:				9082c7c8	VMULS.f32 	V8, V8, S22, P1
    5588:				8e72c7c8	VMULS.f32 	V7, V7, S22, P1
    558c:				8c62c7c8	VMULS.f32 	V6, V6, S22, P1
    5590:				8a52c7c8	VMULS.f32 	V5, V5, S22, P1
    5594:				8842c7c8	VMULS.f32 	V4, V4, S22, P1
    5598:				8632c7c8	VMULS.f32 	V3, V3, S22, P1
    559c:				8422c7c8	VMULS.f32 	V2, V2, S22, P1
    55a0:				8212c7c8	VMULS.f32 	V1, V1, S22, P1
    55a4:				908407da	VEXP.f32 	V8, V8, P1
    55a8:				8e7407da	VEXP.f32 	V7, V7, P1
    55ac:				8c6407da	VEXP.f32 	V6, V6, P1
    55b0:				8a5407da	VEXP.f32 	V5, V5, P1
    55b4:				884407da	VEXP.f32 	V4, V4, P1
    55b8:				90880780	VADD.f32 	V8, V8, V0, P1
    55bc:				863407da	VEXP.f32 	V3, V3, P1
    55c0:				842407da	VEXP.f32 	V2, V2, P1
    55c4:				821407da	VEXP.f32 	V1, V1, P1
    55c8:				8e780780	VADD.f32 	V7, V7, V0, P1
    55cc:				8c680780	VADD.f32 	V6, V6, V0, P1
    55d0:				8a580780	VADD.f32 	V5, V5, V0, P1
    55d4:				88480780	VADD.f32 	V4, V4, V0, P1
    55d8:				86380780	VADD.f32 	V3, V3, V0, P1
    55dc:				84280780	VADD.f32 	V2, V2, V0, P1
    55e0:				82180780	VADD.f32 	V1, V1, V0, P1
    55e4:				900507db	VDIV.f32 	V8, V0, V8, P1
    55e8:				8e04e7db	VDIV.f32 	V7, V0, V7, P1
    55ec:				8c04c7db	VDIV.f32 	V6, V0, V6, P1
    55f0:				8a04a7db	VDIV.f32 	V5, V0, V5, P1
    55f4:				880487db	VDIV.f32 	V4, V0, V4, P1
    55f8:				860467db	VDIV.f32 	V3, V0, V3, P1
    55fc:				840447db	VDIV.f32 	V2, V0, V2, P1
    5600:				820427db	VDIV.f32 	V1, V0, V1, P1
    5604:				9082c7c8	VMULS.f32 	V8, V8, S22, P1
    5608:				8e72c7c8	VMULS.f32 	V7, V7, S22, P1
    560c:				8c62c7c8	VMULS.f32 	V6, V6, S22, P1
    5610:				8a52c7c8	VMULS.f32 	V5, V5, S22, P1
    5614:				8842c7c8	VMULS.f32 	V4, V4, S22, P1
    5618:				8632c7c8	VMULS.f32 	V3, V3, S22, P1
    561c:				8422c7c8	VMULS.f32 	V2, V2, S22, P1
    5620:				8212c7c8	VMULS.f32 	V1, V1, S22, P1
    5624:				908407da	VEXP.f32 	V8, V8, P1
    5628:				8e7407da	VEXP.f32 	V7, V7, P1
    562c:				8c6407da	VEXP.f32 	V6, V6, P1
    5630:				8a5407da	VEXP.f32 	V5, V5, P1
    5634:				884407da	VEXP.f32 	V4, V4, P1
    5638:				863407da	VEXP.f32 	V3, V3, P1
    563c:				842407da	VEXP.f32 	V2, V2, P1
    5640:				821407da	VEXP.f32 	V1, V1, P1
    5644:				90880780	VADD.f32 	V8, V8, V0, P1
    5648:				8e780780	VADD.f32 	V7, V7, V0, P1
    564c:				8c680780	VADD.f32 	V6, V6, V0, P1
    5650:				8a580780	VADD.f32 	V5, V5, V0, P1
    5654:				88480780	VADD.f32 	V4, V4, V0, P1
    5658:				86380780	VADD.f32 	V3, V3, V0, P1
    565c:				84280780	VADD.f32 	V2, V2, V0, P1
    5660:				82180780	VADD.f32 	V1, V1, V0, P1
    5664:				900507db	VDIV.f32 	V8, V0, V8, P1
    5668:				8e04e7db	VDIV.f32 	V7, V0, V7, P1
    566c:				8c04c7db	VDIV.f32 	V6, V0, V6, P1
    5670:				8a04a7db	VDIV.f32 	V5, V0, V5, P1
    5674:				880487db	VDIV.f32 	V4, V0, V4, P1
    5678:				860467db	VDIV.f32 	V3, V0, V3, P1
    567c:				840447db	VDIV.f32 	V2, V0, V2, P1
    5680:				820427db	VDIV.f32 	V1, V0, V1, P1
    5684:				9082c7c8	VMULS.f32 	V8, V8, S22, P1
    5688:				8e72c7c8	VMULS.f32 	V7, V7, S22, P1
    568c:				8c62c7c8	VMULS.f32 	V6, V6, S22, P1
    5690:				8a52c7c8	VMULS.f32 	V5, V5, S22, P1
    5694:				8842c7c8	VMULS.f32 	V4, V4, S22, P1
    5698:				8632c7c8	VMULS.f32 	V3, V3, S22, P1
    569c:				8422c7c8	VMULS.f32 	V2, V2, S22, P1
    56a0:				8212c7c8	VMULS.f32 	V1, V1, S22, P1
    56a4:				908407da	VEXP.f32 	V8, V8, P1
    56a8:				8e7407da	VEXP.f32 	V7, V7, P1
    56ac:				8c6407da	VEXP.f32 	V6, V6, P1
    56b0:				8a5407da	VEXP.f32 	V5, V5, P1
    56b4:				884407da	VEXP.f32 	V4, V4, P1
    56b8:				863407da	VEXP.f32 	V3, V3, P1
    56bc:				842407da	VEXP.f32 	V2, V2, P1
    56c0:				821407da	VEXP.f32 	V1, V1, P1
    56c4:				90880780	VADD.f32 	V8, V8, V0, P1
    56c8:				8e780780	VADD.f32 	V7, V7, V0, P1
    56cc:				8c680780	VADD.f32 	V6, V6, V0, P1
    56d0:				8a580780	VADD.f32 	V5, V5, V0, P1
    56d4:				88480780	VADD.f32 	V4, V4, V0, P1
    56d8:				86380780	VADD.f32 	V3, V3, V0, P1
    56dc:				84280780	VADD.f32 	V2, V2, V0, P1
    56e0:				82180780	VADD.f32 	V1, V1, V0, P1
    56e4:				900507db	VDIV.f32 	V8, V0, V8, P1
    56e8:				8e04e7db	VDIV.f32 	V7, V0, V7, P1
    56ec:				8c04c7db	VDIV.f32 	V6, V0, V6, P1
    56f0:				8a04a7db	VDIV.f32 	V5, V0, V5, P1
    56f4:				880487db	VDIV.f32 	V4, V0, V4, P1
    56f8:				860467db	VDIV.f32 	V3, V0, V3, P1
    56fc:				840447db	VDIV.f32 	V2, V0, V2, P1
    5700:				820427db	VDIV.f32 	V1, V0, V1, P1
    5704:				9082c7c8	VMULS.f32 	V8, V8, S22, P1
    5708:				8e72c7c8	VMULS.f32 	V7, V7, S22, P1
    570c:				8c62c7c8	VMULS.f32 	V6, V6, S22, P1
    5710:				8a52c7c8	VMULS.f32 	V5, V5, S22, P1
    5714:				8842c7c8	VMULS.f32 	V4, V4, S22, P1
    5718:				8632c7c8	VMULS.f32 	V3, V3, S22, P1
    571c:				8422c7c8	VMULS.f32 	V2, V2, S22, P1
    5720:				8212c7c8	VMULS.f32 	V1, V1, S22, P1
    5724:				908407da	VEXP.f32 	V8, V8, P1
    5728:				8e7407da	VEXP.f32 	V7, V7, P1
    572c:				8c6407da	VEXP.f32 	V6, V6, P1
    5730:				8a5407da	VEXP.f32 	V5, V5, P1
    5734:				884407da	VEXP.f32 	V4, V4, P1
    5738:				863407da	VEXP.f32 	V3, V3, P1
    573c:				842407da	VEXP.f32 	V2, V2, P1
    5740:				821407da	VEXP.f32 	V1, V1, P1
    5744:				90880780	VADD.f32 	V8, V8, V0, P1
    5748:				8e780780	VADD.f32 	V7, V7, V0, P1
    574c:				8c680780	VADD.f32 	V6, V6, V0, P1
    5750:				8a580780	VADD.f32 	V5, V5, V0, P1
    5754:				88480780	VADD.f32 	V4, V4, V0, P1
    5758:				86380780	VADD.f32 	V3, V3, V0, P1
    575c:				84280780	VADD.f32 	V2, V2, V0, P1
    5760:				82180780	VADD.f32 	V1, V1, V0, P1
    5764:				900507db	VDIV.f32 	V8, V0, V8, P1
    5768:				8e04e7db	VDIV.f32 	V7, V0, V7, P1
    576c:				8c04c7db	VDIV.f32 	V6, V0, V6, P1
    5770:				8a04a7db	VDIV.f32 	V5, V0, V5, P1
    5774:				880487db	VDIV.f32 	V4, V0, V4, P1
    5778:				860467db	VDIV.f32 	V3, V0, V3, P1
    577c:				840447db	VDIV.f32 	V2, V0, V2, P1
    5780:				820427db	VDIV.f32 	V1, V0, V1, P1
    5784:				9082c7c8	VMULS.f32 	V8, V8, S22, P1
    5788:				8e72c7c8	VMULS.f32 	V7, V7, S22, P1
    578c:				8c62c7c8	VMULS.f32 	V6, V6, S22, P1
    5790:				8a52c7c8	VMULS.f32 	V5, V5, S22, P1
    5794:				8842c7c8	VMULS.f32 	V4, V4, S22, P1
    5798:				8632c7c8	VMULS.f32 	V3, V3, S22, P1
    579c:				8422c7c8	VMULS.f32 	V2, V2, S22, P1
    57a0:				8212c7c8	VMULS.f32 	V1, V1, S22, P1
    57a4:				908407da	VEXP.f32 	V8, V8, P1
    57a8:				8e7407da	VEXP.f32 	V7, V7, P1
    57ac:				8c6407da	VEXP.f32 	V6, V6, P1
    57b0:				8a5407da	VEXP.f32 	V5, V5, P1
    57b4:				884407da	VEXP.f32 	V4, V4, P1
    57b8:				863407da	VEXP.f32 	V3, V3, P1
    57bc:				842407da	VEXP.f32 	V2, V2, P1
    57c0:				821407da	VEXP.f32 	V1, V1, P1
    57c4:				90880780	VADD.f32 	V8, V8, V0, P1
    57c8:				8e780780	VADD.f32 	V7, V7, V0, P1
    57cc:				8c680780	VADD.f32 	V6, V6, V0, P1
    57d0:				8a580780	VADD.f32 	V5, V5, V0, P1
    57d4:				88480780	VADD.f32 	V4, V4, V0, P1
    57d8:				86380780	VADD.f32 	V3, V3, V0, P1
    57dc:				84280780	VADD.f32 	V2, V2, V0, P1
    57e0:				82180780	VADD.f32 	V1, V1, V0, P1
    57e4:				900507db	VDIV.f32 	V8, V0, V8, P1
    57e8:				8e04e7db	VDIV.f32 	V7, V0, V7, P1
    57ec:				8c04c7db	VDIV.f32 	V6, V0, V6, P1
    57f0:				8a04a7db	VDIV.f32 	V5, V0, V5, P1
    57f4:				880487db	VDIV.f32 	V4, V0, V4, P1
    57f8:				860467db	VDIV.f32 	V3, V0, V3, P1
    57fc:				840447db	VDIV.f32 	V2, V0, V2, P1
    5800:				820427db	VDIV.f32 	V1, V0, V1, P1
    5804:				9082c7c8	VMULS.f32 	V8, V8, S22, P1
    5808:				8e72c7c8	VMULS.f32 	V7, V7, S22, P1
    580c:				8c62c7c8	VMULS.f32 	V6, V6, S22, P1
    5810:				8a52c7c8	VMULS.f32 	V5, V5, S22, P1
    5814:				8842c7c8	VMULS.f32 	V4, V4, S22, P1
    5818:				8632c7c8	VMULS.f32 	V3, V3, S22, P1
    581c:				8422c7c8	VMULS.f32 	V2, V2, S22, P1
    5820:				8212c7c8	VMULS.f32 	V1, V1, S22, P1
    5824:				908407da	VEXP.f32 	V8, V8, P1
    5828:				8e7407da	VEXP.f32 	V7, V7, P1
    582c:				8c6407da	VEXP.f32 	V6, V6, P1
    5830:				8a5407da	VEXP.f32 	V5, V5, P1
    5834:				884407da	VEXP.f32 	V4, V4, P1
    5838:				863407da	VEXP.f32 	V3, V3, P1
    583c:				842407da	VEXP.f32 	V2, V2, P1
    5840:				821407da	VEXP.f32 	V1, V1, P1
    5844:				90880780	VADD.f32 	V8, V8, V0, P1
    5848:				8e780780	VADD.f32 	V7, V7, V0, P1
    584c:				8c680780	VADD.f32 	V6, V6, V0, P1
    5850:				8a580780	VADD.f32 	V5, V5, V0, P1
    5854:				88480780	VADD.f32 	V4, V4, V0, P1
    5858:				86380780	VADD.f32 	V3, V3, V0, P1
    585c:				84280780	VADD.f32 	V2, V2, V0, P1
    5860:				82180780	VADD.f32 	V1, V1, V0, P1
    5864:				900507db	VDIV.f32 	V8, V0, V8, P1
    5868:				8e04e7db	VDIV.f32 	V7, V0, V7, P1
    586c:				8c04c7db	VDIV.f32 	V6, V0, V6, P1
    5870:				8a04a7db	VDIV.f32 	V5, V0, V5, P1
    5874:				880487db	VDIV.f32 	V4, V0, V4, P1
    5878:				860467db	VDIV.f32 	V3, V0, V3, P1
    587c:				840447db	VDIV.f32 	V2, V0, V2, P1
    5880:				820427db	VDIV.f32 	V1, V0, V1, P1
    5884:				9082c7c8	VMULS.f32 	V8, V8, S22, P1
    5888:				8e72c7c8	VMULS.f32 	V7, V7, S22, P1
    588c:				8c62c7c8	VMULS.f32 	V6, V6, S22, P1
    5890:				8a52c7c8	VMULS.f32 	V5, V5, S22, P1
    5894:				8842c7c8	VMULS.f32 	V4, V4, S22, P1
    5898:				8632c7c8	VMULS.f32 	V3, V3, S22, P1
    589c:				8422c7c8	VMULS.f32 	V2, V2, S22, P1
    58a0:				8212c7c8	VMULS.f32 	V1, V1, S22, P1
    58a4:				908407da	VEXP.f32 	V8, V8, P1
    58a8:				8e7407da	VEXP.f32 	V7, V7, P1
    58ac:				8c6407da	VEXP.f32 	V6, V6, P1
    58b0:				8a5407da	VEXP.f32 	V5, V5, P1
    58b4:				884407da	VEXP.f32 	V4, V4, P1
    58b8:				863407da	VEXP.f32 	V3, V3, P1
    58bc:				842407da	VEXP.f32 	V2, V2, P1
    58c0:				821407da	VEXP.f32 	V1, V1, P1
    58c4:				90880780	VADD.f32 	V8, V8, V0, P1
    58c8:				8e780780	VADD.f32 	V7, V7, V0, P1
    58cc:				8c680780	VADD.f32 	V6, V6, V0, P1
    58d0:				8a580780	VADD.f32 	V5, V5, V0, P1
    58d4:				88480780	VADD.f32 	V4, V4, V0, P1
    58d8:				86380780	VADD.f32 	V3, V3, V0, P1
    58dc:				84280780	VADD.f32 	V2, V2, V0, P1
    58e0:				82180780	VADD.f32 	V1, V1, V0, P1
    58e4:				900507db	VDIV.f32 	V8, V0, V8, P1
    58e8:				8e04e7db	VDIV.f32 	V7, V0, V7, P1
    58ec:				8c04c7db	VDIV.f32 	V6, V0, V6, P1
    58f0:				8a04a7db	VDIV.f32 	V5, V0, V5, P1
    58f4:				880487db	VDIV.f32 	V4, V0, V4, P1
    58f8:				860467db	VDIV.f32 	V3, V0, V3, P1
    58fc:				840447db	VDIV.f32 	V2, V0, V2, P1
    5900:				820427db	VDIV.f32 	V1, V0, V1, P1
    5904:				9082c7c8	VMULS.f32 	V8, V8, S22, P1
    5908:				8e72c7c8	VMULS.f32 	V7, V7, S22, P1
    590c:				8c62c7c8	VMULS.f32 	V6, V6, S22, P1
    5910:				8a52c7c8	VMULS.f32 	V5, V5, S22, P1
    5914:				8842c7c8	VMULS.f32 	V4, V4, S22, P1
    5918:				8632c7c8	VMULS.f32 	V3, V3, S22, P1
    591c:				8422c7c8	VMULS.f32 	V2, V2, S22, P1
    5920:				8212c7c8	VMULS.f32 	V1, V1, S22, P1
    5924:				908407da	VEXP.f32 	V8, V8, P1
    5928:				8e7407da	VEXP.f32 	V7, V7, P1
    592c:				8c6407da	VEXP.f32 	V6, V6, P1
    5930:				8a5407da	VEXP.f32 	V5, V5, P1
    5934:				884407da	VEXP.f32 	V4, V4, P1
    5938:				863407da	VEXP.f32 	V3, V3, P1
    593c:				842407da	VEXP.f32 	V2, V2, P1
    5940:				821407da	VEXP.f32 	V1, V1, P1
    5944:				90880780	VADD.f32 	V8, V8, V0, P1
    5948:				8e780780	VADD.f32 	V7, V7, V0, P1
    594c:				8c680780	VADD.f32 	V6, V6, V0, P1
    5950:				8a580780	VADD.f32 	V5, V5, V0, P1
    5954:				88480780	VADD.f32 	V4, V4, V0, P1
    5958:				86380780	VADD.f32 	V3, V3, V0, P1
    595c:				84280780	VADD.f32 	V2, V2, V0, P1
    5960:				82180780	VADD.f32 	V1, V1, V0, P1
    5964:				900507db	VDIV.f32 	V8, V0, V8, P1
    5968:				8e04e7db	VDIV.f32 	V7, V0, V7, P1
    596c:				8c04c7db	VDIV.f32 	V6, V0, V6, P1
    5970:				8a04a7db	VDIV.f32 	V5, V0, V5, P1
    5974:				880487db	VDIV.f32 	V4, V0, V4, P1
    5978:				860467db	VDIV.f32 	V3, V0, V3, P1
    597c:				840447db	VDIV.f32 	V2, V0, V2, P1
    5980:				820427db	VDIV.f32 	V1, V0, V1, P1
    5984:				5060010a	VSTI 	V8, [S24], #0, #2, P1, #0
    5988:				4e68010a	VSTI 	V7, [S26], #0, #2, P1, #0
    598c:				4c70010a	VSTI 	V6, [S28], #0, #2, P1, #0
    5990:				4a78010a	VSTI 	V5, [S30], #0, #2, P1, #0
    5994:				4880010a	VSTI 	V4, [S32], #0, #2, P1, #0
    5998:				4688010a	VSTI 	V3, [S34], #0, #2, P1, #0
    599c:				4490010a	VSTI 	V2, [S36], #0, #2, P1, #0
    59a0:				4298010a	VSTI 	V1, [S38], #0, #2, P1, #0
    59a4:				c0000017	SEND

00000000000059a8 <_ZL6chainsILi1ELi9EEvPU3AS6fS1_t.vector.thread>:
    59a8:				82040155	PSET.b32 	P1, #0
    59ac:				00100018	VLDI 	V0, [S4], #0, #0, #0
    59b0:				02180018	VLDI 	V1, [S6], #0, #0, #0
    59b4:				c180231e	VLOOPV2_V310 	S3, #8, #1, #1
    59b8:				82180782	VMAX.f32 	V1, V1, V0, P1
    59bc:				82180782	VMAX.f32 	V1, V1, V0, P1
    59c0:				82180782	VMAX.f32 	V1, V1, V0, P1
    59c4:				82180782	VMAX.f32 	V1, V1, V0, P1
    59c8:				82180782	VMAX.f32 	V1, V1, V0, P1
    59cc:				82180782	VMAX.f32 	V1, V1, V0, P1
    59d0:				82180782	VMAX.f32 	V1, V1, V0, P1
    59d4:				82180782	VMAX.f32 	V1, V1, V0, P1
    59d8:				4220010a	VSTI 	V1, [S8], #0, #2, P1, #0
    59dc:				c0000017	SEND

00000000000059e0 <_ZL6chainsILi2ELi9EEvPU3AS6fS1_t.vector.thread>:
    59e0:				82040155	PSET.b32 	P1, #0
    59e4:				00100018	VLDI 	V0, [S4], #0, #0, #0
    59e8:				04180018	VLDI 	V2, [S6], #0, #0, #0
    59ec:				02200018	VLDI 	V1, [S8], #0, #0, #0
    59f0:				c180431e	VLOOPV2_V310 	S3, #16, #1, #1
    59f4:				84280782	VMAX.f32 	V2, V2, V0, P1
    59f8:				82180782	VMAX.f32 	V1, V1, V0, P1
    59fc:				84280782	VMAX.f32 	V2, V2, V0, P1
    5a00:				82180782	VMAX.f32 	V1, V1, V0, P1
    5a04:				84280782	VMAX.f32 	V2, V2, V0, P1
    5a08:				82180782	VMAX.f32 	V1, V1, V0, P1
    5a0c:				84280782	VMAX.f32 	V2, V2, V0, P1
    5a10:				82180782	VMAX.f32 	V1, V1, V0, P1
    5a14:				84280782	VMAX.f32 	V2, V2, V0, P1
    5a18:				82180782	VMAX.f32 	V1, V1, V0, P1
    5a1c:				84280782	VMAX.f32 	V2, V2, V0, P1
    5a20:				82180782	VMAX.f32 	V1, V1, V0, P1
    5a24:				84280782	VMAX.f32 	V2, V2, V0, P1
    5a28:				82180782	VMAX.f32 	V1, V1, V0, P1
    5a2c:				84280782	VMAX.f32 	V2, V2, V0, P1
    5a30:				82180782	VMAX.f32 	V1, V1, V0, P1
    5a34:				4428010a	VSTI 	V2, [S10], #0, #2, P1, #0
    5a38:				4230010a	VSTI 	V1, [S12], #0, #2, P1, #0
    5a3c:				c0000017	SEND

0000000000005a40 <_ZL6chainsILi4ELi9EEvPU3AS6fS1_t.vector.thread>:
    5a40:				82040155	PSET.b32 	P1, #0
    5a44:				00100018	VLDI 	V0, [S4], #0, #0, #0
    5a48:				08180018	VLDI 	V4, [S6], #0, #0, #0
    5a4c:				06200018	VLDI 	V3, [S8], #0, #0, #0
    5a50:				04280018	VLDI 	V2, [S10], #0, #0, #0
    5a54:				02300018	VLDI 	V1, [S12], #0, #0, #0
    5a58:				c180831e	VLOOPV2_V310 	S3, #32, #1, #1
    5a5c:				88480782	VMAX.f32 	V4, V4, V0, P1
    5a60:				86380782	VMAX.f32 	V3, V3, V0, P1
    5a64:				84280782	VMAX.f32 	V2, V2, V0, P1
    5a68:				82180782	VMAX.f32 	V1, V1, V0, P1
    5a6c:				88480782	VMAX.f32 	V4, V4, V0, P1
    5a70:				86380782	VMAX.f32 	V3, V3, V0, P1
    5a74:				84280782	VMAX.f32 	V2, V2, V0, P1
    5a78:				82180782	VMAX.f32 	V1, V1, V0, P1
    5a7c:				88480782	VMAX.f32 	V4, V4, V0, P1
    5a80:				86380782	VMAX.f32 	V3, V3, V0, P1
    5a84:				84280782	VMAX.f32 	V2, V2, V0, P1
    5a88:				82180782	VMAX.f32 	V1, V1, V0, P1
    5a8c:				88480782	VMAX.f32 	V4, V4, V0, P1
    5a90:				86380782	VMAX.f32 	V3, V3, V0, P1
    5a94:				84280782	VMAX.f32 	V2, V2, V0, P1
    5a98:				82180782	VMAX.f32 	V1, V1, V0, P1
    5a9c:				88480782	VMAX.f32 	V4, V4, V0, P1
    5aa0:				86380782	VMAX.f32 	V3, V3, V0, P1
    5aa4:				84280782	VMAX.f32 	V2, V2, V0, P1
    5aa8:				82180782	VMAX.f32 	V1, V1, V0, P1
    5aac:				88480782	VMAX.f32 	V4, V4, V0, P1
    5ab0:				86380782	VMAX.f32 	V3, V3, V0, P1
    5ab4:				84280782	VMAX.f32 	V2, V2, V0, P1
    5ab8:				82180782	VMAX.f32 	V1, V1, V0, P1
    5abc:				88480782	VMAX.f32 	V4, V4, V0, P1
    5ac0:				86380782	VMAX.f32 	V3, V3, V0, P1
    5ac4:				84280782	VMAX.f32 	V2, V2, V0, P1
    5ac8:				82180782	VMAX.f32 	V1, V1, V0, P1
    5acc:				88480782	VMAX.f32 	V4, V4, V0, P1
    5ad0:				86380782	VMAX.f32 	V3, V3, V0, P1
    5ad4:				84280782	VMAX.f32 	V2, V2, V0, P1
    5ad8:				82180782	VMAX.f32 	V1, V1, V0, P1
    5adc:				4838010a	VSTI 	V4, [S14], #0, #2, P1, #0
    5ae0:				4640010a	VSTI 	V3, [S16], #0, #2, P1, #0
    5ae4:				4448010a	VSTI 	V2, [S18], #0, #2, P1, #0
    5ae8:				4250010a	VSTI 	V1, [S20], #0, #2, P1, #0
    5aec:				c0000017	SEND

0000000000005af0 <_ZL6chainsILi8ELi9EEvPU3AS6fS1_t.vector.thread>:
    5af0:				82040155	PSET.b32 	P1, #0
    5af4:				00100018	VLDI 	V0, [S4], #0, #0, #0
    5af8:				10180018	VLDI 	V8, [S6], #0, #0, #0
    5afc:				0e200018	VLDI 	V7, [S8], #0, #0, #0
    5b00:				0c280018	VLDI 	V6, [S10], #0, #0, #0
    5b04:				0a300018	VLDI 	V5, [S12], #0, #0, #0
    5b08:				08380018	VLDI 	V4, [S14], #0, #0, #0
    5b0c:				06400018	VLDI 	V3, [S16], #0, #0, #0
    5b10:				04480018	VLDI 	V2, [S18], #0, #0, #0
    5b14:				02500018	VLDI 	V1, [S20], #0, #0, #0
    5b18:				c181031e	VLOOPV2_V310 	S3, #64, #1, #1
    5b1c:				90880782	VMAX.f32 	V8, V8, V0, P1
    5b20:				8e780782	VMAX.f32 	V7, V7, V0, P1
    5b24:				8c680782	VMAX.f32 	V6, V6, V0, P1
    5b28:				8a580782	VMAX.f32 	V5, V5, V0, P1
    5b2c:				88480782	VMAX.f32 	V4, V4, V0, P1
    5b30:				86380782	VMAX.f32 	V3, V3, V0, P1
    5b34:				84280782	VMAX.f32 	V2, V2, V0, P1
    5b38:				82180782	VMAX.f32 	V1, V1, V0, P1
    5b3c:				90880782	VMAX.f32 	V8, V8, V0, P1
    5b40:				8e780782	VMAX.f32 	V7, V7, V0, P1
    5b44:				8c680782	VMAX.f32 	V6, V6, V0, P1
    5b48:				8a580782	VMAX.f32 	V5, V5, V0, P1
    5b4c:				88480782	VMAX.f32 	V4, V4, V0, P1
    5b50:				86380782	VMAX.f32 	V3, V3, V0, P1
    5b54:				84280782	VMAX.f32 	V2, V2, V0, P1
    5b58:				82180782	VMAX.f32 	V1, V1, V0, P1
    5b5c:				90880782	VMAX.f32 	V8, V8, V0, P1
    5b60:				8e780782	VMAX.f32 	V7, V7, V0, P1
    5b64:				8c680782	VMAX.f32 	V6, V6, V0, P1
    5b68:				8a580782	VMAX.f32 	V5, V5, V0, P1
    5b6c:				88480782	VMAX.f32 	V4, V4, V0, P1
    5b70:				86380782	VMAX.f32 	V3, V3, V0, P1
    5b74:				84280782	VMAX.f32 	V2, V2, V0, P1
    5b78:				82180782	VMAX.f32 	V1, V1, V0, P1
    5b7c:				90880782	VMAX.f32 	V8, V8, V0, P1
    5b80:				8e780782	VMAX.f32 	V7, V7, V0, P1
    5b84:				8c680782	VMAX.f32 	V6, V6, V0, P1
    5b88:				8a580782	VMAX.f32 	V5, V5, V0, P1
    5b8c:				88480782	VMAX.f32 	V4, V4, V0, P1
    5b90:				86380782	VMAX.f32 	V3, V3, V0, P1
    5b94:				84280782	VMAX.f32 	V2, V2, V0, P1
    5b98:				82180782	VMAX.f32 	V1, V1, V0, P1
    5b9c:				90880782	VMAX.f32 	V8, V8, V0, P1
    5ba0:				8e780782	VMAX.f32 	V7, V7, V0, P1
    5ba4:				8c680782	VMAX.f32 	V6, V6, V0, P1
    5ba8:				8a580782	VMAX.f32 	V5, V5, V0, P1
    5bac:				88480782	VMAX.f32 	V4, V4, V0, P1
    5bb0:				86380782	VMAX.f32 	V3, V3, V0, P1
    5bb4:				84280782	VMAX.f32 	V2, V2, V0, P1
    5bb8:				82180782	VMAX.f32 	V1, V1, V0, P1
    5bbc:				90880782	VMAX.f32 	V8, V8, V0, P1
    5bc0:				8e780782	VMAX.f32 	V7, V7, V0, P1
    5bc4:				8c680782	VMAX.f32 	V6, V6, V0, P1
    5bc8:				8a580782	VMAX.f32 	V5, V5, V0, P1
    5bcc:				88480782	VMAX.f32 	V4, V4, V0, P1
    5bd0:				86380782	VMAX.f32 	V3, V3, V0, P1
    5bd4:				84280782	VMAX.f32 	V2, V2, V0, P1
    5bd8:				82180782	VMAX.f32 	V1, V1, V0, P1
    5bdc:				90880782	VMAX.f32 	V8, V8, V0, P1
    5be0:				8e780782	VMAX.f32 	V7, V7, V0, P1
    5be4:				8c680782	VMAX.f32 	V6, V6, V0, P1
    5be8:				8a580782	VMAX.f32 	V5, V5, V0, P1
    5bec:				88480782	VMAX.f32 	V4, V4, V0, P1
    5bf0:				86380782	VMAX.f32 	V3, V3, V0, P1
    5bf4:				84280782	VMAX.f32 	V2, V2, V0, P1
    5bf8:				82180782	VMAX.f32 	V1, V1, V0, P1
    5bfc:				90880782	VMAX.f32 	V8, V8, V0, P1
    5c00:				8e780782	VMAX.f32 	V7, V7, V0, P1
    5c04:				8c680782	VMAX.f32 	V6, V6, V0, P1
    5c08:				8a580782	VMAX.f32 	V5, V5, V0, P1
    5c0c:				88480782	VMAX.f32 	V4, V4, V0, P1
    5c10:				86380782	VMAX.f32 	V3, V3, V0, P1
    5c14:				84280782	VMAX.f32 	V2, V2, V0, P1
    5c18:				82180782	VMAX.f32 	V1, V1, V0, P1
    5c1c:				5058010a	VSTI 	V8, [S22], #0, #2, P1, #0
    5c20:				4e60010a	VSTI 	V7, [S24], #0, #2, P1, #0
    5c24:				4c68010a	VSTI 	V6, [S26], #0, #2, P1, #0
    5c28:				4a70010a	VSTI 	V5, [S28], #0, #2, P1, #0
    5c2c:				4878010a	VSTI 	V4, [S30], #0, #2, P1, #0
    5c30:				4680010a	VSTI 	V3, [S32], #0, #2, P1, #0
    5c34:				4488010a	VSTI 	V2, [S34], #0, #2, P1, #0
    5c38:				4290010a	VSTI 	V1, [S36], #0, #2, P1, #0
    5c3c:				c0000017	SEND

0000000000005c40 <_ZL6chainsILi12ELi9EEvPU3AS6fS1_t.vector.thread>:
    5c40:				82040155	PSET.b32 	P1, #0
    5c44:				00100018	VLDI 	V0, [S4], #0, #0, #0
    5c48:				18180018	VLDI 	V12, [S6], #0, #0, #0
    5c4c:				16200018	VLDI 	V11, [S8], #0, #0, #0
    5c50:				14280018	VLDI 	V10, [S10], #0, #0, #0
    5c54:				12300018	VLDI 	V9, [S12], #0, #0, #0
    5c58:				10380018	VLDI 	V8, [S14], #0, #0, #0
    5c5c:				0e400018	VLDI 	V7, [S16], #0, #0, #0
    5c60:				0c480018	VLDI 	V6, [S18], #0, #0, #0
    5c64:				0a500018	VLDI 	V5, [S20], #0, #0, #0
    5c68:				08580018	VLDI 	V4, [S22], #0, #0, #0
    5c6c:				06600018	VLDI 	V3, [S24], #0, #0, #0
    5c70:				04680018	VLDI 	V2, [S26], #0, #0, #0
    5c74:				02700018	VLDI 	V1, [S28], #0, #0, #0
    5c78:				c181831e	VLOOPV2_V310 	S3, #96, #1, #1
    5c7c:				98c80782	VMAX.f32 	V12, V12, V0, P1
    5c80:				96b80782	VMAX.f32 	V11, V11, V0, P1
    5c84:				94a80782	VMAX.f32 	V10, V10, V0, P1
    5c88:				92980782	VMAX.f32 	V9, V9, V0, P1
    5c8c:				90880782	VMAX.f32 	V8, V8, V0, P1
    5c90:				8e780782	VMAX.f32 	V7, V7, V0, P1
    5c94:				8c680782	VMAX.f32 	V6, V6, V0, P1
    5c98:				8a580782	VMAX.f32 	V5, V5, V0, P1
    5c9c:				88480782	VMAX.f32 	V4, V4, V0, P1
    5ca0:				86380782	VMAX.f32 	V3, V3, V0, P1
    5ca4:				84280782	VMAX.f32 	V2, V2, V0, P1
    5ca8:				82180782	VMAX.f32 	V1, V1, V0, P1
    5cac:				98c80782	VMAX.f32 	V12, V12, V0, P1
    5cb0:				96b80782	VMAX.f32 	V11, V11, V0, P1
    5cb4:				94a80782	VMAX.f32 	V10, V10, V0, P1
    5cb8:				92980782	VMAX.f32 	V9, V9, V0, P1
    5cbc:				90880782	VMAX.f32 	V8, V8, V0, P1
    5cc0:				8e780782	VMAX.f32 	V7, V7, V0, P1
    5cc4:				8c680782	VMAX.f32 	V6, V6, V0, P1
    5cc8:				8a580782	VMAX.f32 	V5, V5, V0, P1
    5ccc:				88480782	VMAX.f32 	V4, V4, V0, P1
    5cd0:				86380782	VMAX.f32 	V3, V3, V0, P1
    5cd4:				84280782	VMAX.f32 	V2, V2, V0, P1
    5cd8:				82180782	VMAX.f32 	V1, V1, V0, P1
    5cdc:				98c80782	VMAX.f32 	V12, V12, V0, P1
    5ce0:				96b80782	VMAX.f32 	V11, V11, V0, P1
    5ce4:				94a80782	VMAX.f32 	V10, V10, V0, P1
    5ce8:				92980782	VMAX.f32 	V9, V9, V0, P1
    5cec:				90880782	VMAX.f32 	V8, V8, V0, P1
    5cf0:				8e780782	VMAX.f32 	V7, V7, V0, P1
    5cf4:				8c680782	VMAX.f32 	V6, V6, V0, P1
    5cf8:				8a580782	VMAX.f32 	V5, V5, V0, P1
    5cfc:				88480782	VMAX.f32 	V4, V4, V0, P1
    5d00:				86380782	VMAX.f32 	V3, V3, V0, P1
    5d04:				84280782	VMAX.f32 	V2, V2, V0, P1
    5d08:				82180782	VMAX.f32 	V1, V1, V0, P1
    5d0c:				98c80782	VMAX.f32 	V12, V12, V0, P1
    5d10:				96b80782	VMAX.f32 	V11, V11, V0, P1
    5d14:				94a80782	VMAX.f32 	V10, V10, V0, P1
    5d18:				92980782	VMAX.f32 	V9, V9, V0, P1
    5d1c:				90880782	VMAX.f32 	V8, V8, V0, P1
    5d20:				8e780782	VMAX.f32 	V7, V7, V0, P1
    5d24:				8c680782	VMAX.f32 	V6, V6, V0, P1
    5d28:				8a580782	VMAX.f32 	V5, V5, V0, P1
    5d2c:				88480782	VMAX.f32 	V4, V4, V0, P1
    5d30:				86380782	VMAX.f32 	V3, V3, V0, P1
    5d34:				84280782	VMAX.f32 	V2, V2, V0, P1
    5d38:				82180782	VMAX.f32 	V1, V1, V0, P1
    5d3c:				98c80782	VMAX.f32 	V12, V12, V0, P1
    5d40:				96b80782	VMAX.f32 	V11, V11, V0, P1
    5d44:				94a80782	VMAX.f32 	V10, V10, V0, P1
    5d48:				92980782	VMAX.f32 	V9, V9, V0, P1
    5d4c:				90880782	VMAX.f32 	V8, V8, V0, P1
    5d50:				8e780782	VMAX.f32 	V7, V7, V0, P1
    5d54:				8c680782	VMAX.f32 	V6, V6, V0, P1
    5d58:				8a580782	VMAX.f32 	V5, V5, V0, P1
    5d5c:				88480782	VMAX.f32 	V4, V4, V0, P1
    5d60:				86380782	VMAX.f32 	V3, V3, V0, P1
    5d64:				84280782	VMAX.f32 	V2, V2, V0, P1
    5d68:				82180782	VMAX.f32 	V1, V1, V0, P1
    5d6c:				98c80782	VMAX.f32 	V12, V12, V0, P1
    5d70:				96b80782	VMAX.f32 	V11, V11, V0, P1
    5d74:				94a80782	VMAX.f32 	V10, V10, V0, P1
    5d78:				92980782	VMAX.f32 	V9, V9, V0, P1
    5d7c:				90880782	VMAX.f32 	V8, V8, V0, P1
    5d80:				8e780782	VMAX.f32 	V7, V7, V0, P1
    5d84:				8c680782	VMAX.f32 	V6, V6, V0, P1
    5d88:				8a580782	VMAX.f32 	V5, V5, V0, P1
    5d8c:				88480782	VMAX.f32 	V4, V4, V0, P1
    5d90:				86380782	VMAX.f32 	V3, V3, V0, P1
    5d94:				84280782	VMAX.f32 	V2, V2, V0, P1
    5d98:				82180782	VMAX.f32 	V1, V1, V0, P1
    5d9c:				98c80782	VMAX.f32 	V12, V12, V0, P1
    5da0:				96b80782	VMAX.f32 	V11, V11, V0, P1
    5da4:				94a80782	VMAX.f32 	V10, V10, V0, P1
    5da8:				92980782	VMAX.f32 	V9, V9, V0, P1
    5dac:				90880782	VMAX.f32 	V8, V8, V0, P1
    5db0:				8e780782	VMAX.f32 	V7, V7, V0, P1
    5db4:				8c680782	VMAX.f32 	V6, V6, V0, P1
    5db8:				8a580782	VMAX.f32 	V5, V5, V0, P1
    5dbc:				88480782	VMAX.f32 	V4, V4, V0, P1
    5dc0:				86380782	VMAX.f32 	V3, V3, V0, P1
    5dc4:				84280782	VMAX.f32 	V2, V2, V0, P1
    5dc8:				82180782	VMAX.f32 	V1, V1, V0, P1
    5dcc:				98c80782	VMAX.f32 	V12, V12, V0, P1
    5dd0:				96b80782	VMAX.f32 	V11, V11, V0, P1
    5dd4:				94a80782	VMAX.f32 	V10, V10, V0, P1
    5dd8:				92980782	VMAX.f32 	V9, V9, V0, P1
    5ddc:				90880782	VMAX.f32 	V8, V8, V0, P1
    5de0:				8e780782	VMAX.f32 	V7, V7, V0, P1
    5de4:				8c680782	VMAX.f32 	V6, V6, V0, P1
    5de8:				8a580782	VMAX.f32 	V5, V5, V0, P1
    5dec:				88480782	VMAX.f32 	V4, V4, V0, P1
    5df0:				86380782	VMAX.f32 	V3, V3, V0, P1
    5df4:				84280782	VMAX.f32 	V2, V2, V0, P1
    5df8:				82180782	VMAX.f32 	V1, V1, V0, P1
    5dfc:				5878010a	VSTI 	V12, [S30], #0, #2, P1, #0
    5e00:				5680010a	VSTI 	V11, [S32], #0, #2, P1, #0
    5e04:				5488010a	VSTI 	V10, [S34], #0, #2, P1, #0
    5e08:				5290010a	VSTI 	V9, [S36], #0, #2, P1, #0
    5e0c:				5098010a	VSTI 	V8, [S38], #0, #2, P1, #0
    5e10:				4ea0010a	VSTI 	V7, [S40], #0, #2, P1, #0
    5e14:				4ca8010a	VSTI 	V6, [S42], #0, #2, P1, #0
    5e18:				4ab0010a	VSTI 	V5, [S44], #0, #2, P1, #0
    5e1c:				48b8010a	VSTI 	V4, [S46], #0, #2, P1, #0
    5e20:				46c0010a	VSTI 	V3, [S48], #0, #2, P1, #0
    5e24:				44c8010a	VSTI 	V2, [S50], #0, #2, P1, #0
    5e28:				42d0010a	VSTI 	V1, [S52], #0, #2, P1, #0
    5e2c:				c0000017	SEND

0000000000005e30 <_ZL6chainsILi12ELi8EEvPU3AS6fS1_t.vector.thread>:
    5e30:				82040155	PSET.b32 	P1, #0
    5e34:				00100018	VLDI 	V0, [S4], #0, #0, #0
    5e38:				18180018	VLDI 	V12, [S6], #0, #0, #0
    5e3c:				16200018	VLDI 	V11, [S8], #0, #0, #0
    5e40:				14280018	VLDI 	V10, [S10], #0, #0, #0
    5e44:				12300018	VLDI 	V9, [S12], #0, #0, #0
    5e48:				10380018	VLDI 	V8, [S14], #0, #0, #0
    5e4c:				0e400018	VLDI 	V7, [S16], #0, #0, #0
    5e50:				0c480018	VLDI 	V6, [S18], #0, #0, #0
    5e54:				0a500018	VLDI 	V5, [S20], #0, #0, #0
    5e58:				08580018	VLDI 	V4, [S22], #0, #0, #0
    5e5c:				06600018	VLDI 	V3, [S24], #0, #0, #0
    5e60:				04680018	VLDI 	V2, [S26], #0, #0, #0
    5e64:				02700018	VLDI 	V1, [S28], #0, #0, #0
    5e68:				c186031e	VLOOPV2_V310 	S3, #384, #1, #1
    5e6c:				98c3c7c8	VMULS.f32 	V12, V12, S30, P1
    5e70:				96b3c7c8	VMULS.f32 	V11, V11, S30, P1
    5e74:				94a3c7c8	VMULS.f32 	V10, V10, S30, P1
    5e78:				9293c7c8	VMULS.f32 	V9, V9, S30, P1
    5e7c:				9083c7c8	VMULS.f32 	V8, V8, S30, P1
    5e80:				8e73c7c8	VMULS.f32 	V7, V7, S30, P1
    5e84:				8c63c7c8	VMULS.f32 	V6, V6, S30, P1
    5e88:				8a53c7c8	VMULS.f32 	V5, V5, S30, P1
    5e8c:				8843c7c8	VMULS.f32 	V4, V4, S30, P1
    5e90:				8633c7c8	VMULS.f32 	V3, V3, S30, P1
    5e94:				8423c7c8	VMULS.f32 	V2, V2, S30, P1
    5e98:				8213c7c8	VMULS.f32 	V1, V1, S30, P1
    5e9c:				98c407da	VEXP.f32 	V12, V12, P1
    5ea0:				98c80780	VADD.f32 	V12, V12, V0, P1
    5ea4:				96b407da	VEXP.f32 	V11, V11, P1
    5ea8:				94a407da	VEXP.f32 	V10, V10, P1
    5eac:				929407da	VEXP.f32 	V9, V9, P1
    5eb0:				908407da	VEXP.f32 	V8, V8, P1
    5eb4:				8e7407da	VEXP.f32 	V7, V7, P1
    5eb8:				8c6407da	VEXP.f32 	V6, V6, P1
    5ebc:				8a5407da	VEXP.f32 	V5, V5, P1
    5ec0:				884407da	VEXP.f32 	V4, V4, P1
    5ec4:				863407da	VEXP.f32 	V3, V3, P1
    5ec8:				842407da	VEXP.f32 	V2, V2, P1
    5ecc:				821407da	VEXP.f32 	V1, V1, P1
    5ed0:				96b80780	VADD.f32 	V11, V11, V0, P1
    5ed4:				94a80780	VADD.f32 	V10, V10, V0, P1
    5ed8:				92980780	VADD.f32 	V9, V9, V0, P1
    5edc:				90880780	VADD.f32 	V8, V8, V0, P1
    5ee0:				8e780780	VADD.f32 	V7, V7, V0, P1
    5ee4:				8c680780	VADD.f32 	V6, V6, V0, P1
    5ee8:				8a580780	VADD.f32 	V5, V5, V0, P1
    5eec:				88480780	VADD.f32 	V4, V4, V0, P1
    5ef0:				86380780	VADD.f32 	V3, V3, V0, P1
    5ef4:				84280780	VADD.f32 	V2, V2, V0, P1
    5ef8:				82180780	VADD.f32 	V1, V1, V0, P1
    5efc:				980587db	VDIV.f32 	V12, V0, V12, P1
    5f00:				960567db	VDIV.f32 	V11, V0, V11, P1
    5f04:				940547db	VDIV.f32 	V10, V0, V10, P1
    5f08:				920527db	VDIV.f32 	V9, V0, V9, P1
    5f0c:				900507db	VDIV.f32 	V8, V0, V8, P1
    5f10:				98c3c7c8	VMULS.f32 	V12, V12, S30, P1
    5f14:				8e04e7db	VDIV.f32 	V7, V0, V7, P1
    5f18:				8c04c7db	VDIV.f32 	V6, V0, V6, P1
    5f1c:				8a04a7db	VDIV.f32 	V5, V0, V5, P1
    5f20:				880487db	VDIV.f32 	V4, V0, V4, P1
    5f24:				860467db	VDIV.f32 	V3, V0, V3, P1
    5f28:				840447db	VDIV.f32 	V2, V0, V2, P1
    5f2c:				820427db	VDIV.f32 	V1, V0, V1, P1
    5f30:				96b3c7c8	VMULS.f32 	V11, V11, S30, P1
    5f34:				94a3c7c8	VMULS.f32 	V10, V10, S30, P1
    5f38:				9293c7c8	VMULS.f32 	V9, V9, S30, P1
    5f3c:				9083c7c8	VMULS.f32 	V8, V8, S30, P1
    5f40:				8e73c7c8	VMULS.f32 	V7, V7, S30, P1
    5f44:				8c63c7c8	VMULS.f32 	V6, V6, S30, P1
    5f48:				8a53c7c8	VMULS.f32 	V5, V5, S30, P1
    5f4c:				8843c7c8	VMULS.f32 	V4, V4, S30, P1
    5f50:				8633c7c8	VMULS.f32 	V3, V3, S30, P1
    5f54:				8423c7c8	VMULS.f32 	V2, V2, S30, P1
    5f58:				8213c7c8	VMULS.f32 	V1, V1, S30, P1
    5f5c:				98c407da	VEXP.f32 	V12, V12, P1
    5f60:				96b407da	VEXP.f32 	V11, V11, P1
    5f64:				94a407da	VEXP.f32 	V10, V10, P1
    5f68:				98c80780	VADD.f32 	V12, V12, V0, P1
    5f6c:				929407da	VEXP.f32 	V9, V9, P1
    5f70:				908407da	VEXP.f32 	V8, V8, P1
    5f74:				8e7407da	VEXP.f32 	V7, V7, P1
    5f78:				8c6407da	VEXP.f32 	V6, V6, P1
    5f7c:				8a5407da	VEXP.f32 	V5, V5, P1
    5f80:				884407da	VEXP.f32 	V4, V4, P1
    5f84:				863407da	VEXP.f32 	V3, V3, P1
    5f88:				842407da	VEXP.f32 	V2, V2, P1
    5f8c:				821407da	VEXP.f32 	V1, V1, P1
    5f90:				96b80780	VADD.f32 	V11, V11, V0, P1
    5f94:				94a80780	VADD.f32 	V10, V10, V0, P1
    5f98:				92980780	VADD.f32 	V9, V9, V0, P1
    5f9c:				90880780	VADD.f32 	V8, V8, V0, P1
    5fa0:				8e780780	VADD.f32 	V7, V7, V0, P1
    5fa4:				8c680780	VADD.f32 	V6, V6, V0, P1
    5fa8:				8a580780	VADD.f32 	V5, V5, V0, P1
    5fac:				88480780	VADD.f32 	V4, V4, V0, P1
    5fb0:				86380780	VADD.f32 	V3, V3, V0, P1
    5fb4:				84280780	VADD.f32 	V2, V2, V0, P1
    5fb8:				82180780	VADD.f32 	V1, V1, V0, P1
    5fbc:				980587db	VDIV.f32 	V12, V0, V12, P1
    5fc0:				960567db	VDIV.f32 	V11, V0, V11, P1
    5fc4:				940547db	VDIV.f32 	V10, V0, V10, P1
    5fc8:				920527db	VDIV.f32 	V9, V0, V9, P1
    5fcc:				900507db	VDIV.f32 	V8, V0, V8, P1
    5fd0:				8e04e7db	VDIV.f32 	V7, V0, V7, P1
    5fd4:				98c3c7c8	VMULS.f32 	V12, V12, S30, P1
    5fd8:				8c04c7db	VDIV.f32 	V6, V0, V6, P1
    5fdc:				8a04a7db	VDIV.f32 	V5, V0, V5, P1
    5fe0:				880487db	VDIV.f32 	V4, V0, V4, P1
    5fe4:				860467db	VDIV.f32 	V3, V0, V3, P1
    5fe8:				840447db	VDIV.f32 	V2, V0, V2, P1
    5fec:				820427db	VDIV.f32 	V1, V0, V1, P1
    5ff0:				96b3c7c8	VMULS.f32 	V11, V11, S30, P1
    5ff4:				94a3c7c8	VMULS.f32 	V10, V10, S30, P1
    5ff8:				9293c7c8	VMULS.f32 	V9, V9, S30, P1
    5ffc:				9083c7c8	VMULS.f32 	V8, V8, S30, P1
    6000:				8e73c7c8	VMULS.f32 	V7, V7, S30, P1
    6004:				8c63c7c8	VMULS.f32 	V6, V6, S30, P1
    6008:				8a53c7c8	VMULS.f32 	V5, V5, S30, P1
    600c:				8843c7c8	VMULS.f32 	V4, V4, S30, P1
    6010:				8633c7c8	VMULS.f32 	V3, V3, S30, P1
    6014:				8423c7c8	VMULS.f32 	V2, V2, S30, P1
    6018:				8213c7c8	VMULS.f32 	V1, V1, S30, P1
    601c:				98c407da	VEXP.f32 	V12, V12, P1
    6020:				96b407da	VEXP.f32 	V11, V11, P1
    6024:				94a407da	VEXP.f32 	V10, V10, P1
    6028:				929407da	VEXP.f32 	V9, V9, P1
    602c:				908407da	VEXP.f32 	V8, V8, P1
    6030:				8e7407da	VEXP.f32 	V7, V7, P1
    6034:				98c80780	VADD.f32 	V12, V12, V0, P1
    6038:				8c6407da	VEXP.f32 	V6, V6, P1
    603c:				8a5407da	VEXP.f32 	V5, V5, P1
    6040:				884407da	VEXP.f32 	V4, V4, P1
    6044:				863407da	VEXP.f32 	V3, V3, P1
    6048:				842407da	VEXP.f32 	V2, V2, P1
    604c:				821407da	VEXP.f32 	V1, V1, P1
    6050:				96b80780	VADD.f32 	V11, V11, V0, P1
    6054:				94a80780	VADD.f32 	V10, V10, V0, P1
    6058:				92980780	VADD.f32 	V9, V9, V0, P1
    605c:				90880780	VADD.f32 	V8, V8, V0, P1
    6060:				8e780780	VADD.f32 	V7, V7, V0, P1
    6064:				8c680780	VADD.f32 	V6, V6, V0, P1
    6068:				8a580780	VADD.f32 	V5, V5, V0, P1
    606c:				88480780	VADD.f32 	V4, V4, V0, P1
    6070:				86380780	VADD.f32 	V3, V3, V0, P1
    6074:				84280780	VADD.f32 	V2, V2, V0, P1
    6078:				82180780	VADD.f32 	V1, V1, V0, P1
    607c:				980587db	VDIV.f32 	V12, V0, V12, P1
    6080:				960567db	VDIV.f32 	V11, V0, V11, P1
    6084:				940547db	VDIV.f32 	V10, V0, V10, P1
    6088:				920527db	VDIV.f32 	V9, V0, V9, P1
    608c:				900507db	VDIV.f32 	V8, V0, V8, P1
    6090:				8e04e7db	VDIV.f32 	V7, V0, V7, P1
    6094:				8c04c7db	VDIV.f32 	V6, V0, V6, P1
    6098:				98c3c7c8	VMULS.f32 	V12, V12, S30, P1
    609c:				8a04a7db	VDIV.f32 	V5, V0, V5, P1
    60a0:				880487db	VDIV.f32 	V4, V0, V4, P1
    60a4:				860467db	VDIV.f32 	V3, V0, V3, P1
    60a8:				840447db	VDIV.f32 	V2, V0, V2, P1
    60ac:				820427db	VDIV.f32 	V1, V0, V1, P1
    60b0:				96b3c7c8	VMULS.f32 	V11, V11, S30, P1
    60b4:				94a3c7c8	VMULS.f32 	V10, V10, S30, P1
    60b8:				9293c7c8	VMULS.f32 	V9, V9, S30, P1
    60bc:				9083c7c8	VMULS.f32 	V8, V8, S30, P1
    60c0:				8e73c7c8	VMULS.f32 	V7, V7, S30, P1
    60c4:				8c63c7c8	VMULS.f32 	V6, V6, S30, P1
    60c8:				8a53c7c8	VMULS.f32 	V5, V5, S30, P1
    60cc:				8843c7c8	VMULS.f32 	V4, V4, S30, P1
    60d0:				8633c7c8	VMULS.f32 	V3, V3, S30, P1
    60d4:				8423c7c8	VMULS.f32 	V2, V2, S30, P1
    60d8:				8213c7c8	VMULS.f32 	V1, V1, S30, P1
    60dc:				98c407da	VEXP.f32 	V12, V12, P1
    60e0:				96b407da	VEXP.f32 	V11, V11, P1
    60e4:				94a407da	VEXP.f32 	V10, V10, P1
    60e8:				929407da	VEXP.f32 	V9, V9, P1
    60ec:				908407da	VEXP.f32 	V8, V8, P1
    60f0:				8e7407da	VEXP.f32 	V7, V7, P1
    60f4:				8c6407da	VEXP.f32 	V6, V6, P1
    60f8:				8a5407da	VEXP.f32 	V5, V5, P1
    60fc:				884407da	VEXP.f32 	V4, V4, P1
    6100:				98c80780	VADD.f32 	V12, V12, V0, P1
    6104:				863407da	VEXP.f32 	V3, V3, P1
    6108:				842407da	VEXP.f32 	V2, V2, P1
    610c:				821407da	VEXP.f32 	V1, V1, P1
    6110:				96b80780	VADD.f32 	V11, V11, V0, P1
    6114:				94a80780	VADD.f32 	V10, V10, V0, P1
    6118:				92980780	VADD.f32 	V9, V9, V0, P1
    611c:				90880780	VADD.f32 	V8, V8, V0, P1
    6120:				8e780780	VADD.f32 	V7, V7, V0, P1
    6124:				8c680780	VADD.f32 	V6, V6, V0, P1
    6128:				8a580780	VADD.f32 	V5, V5, V0, P1
    612c:				88480780	VADD.f32 	V4, V4, V0, P1
    6130:				86380780	VADD.f32 	V3, V3, V0, P1
    6134:				84280780	VADD.f32 	V2, V2, V0, P1
    6138:				82180780	VADD.f32 	V1, V1, V0, P1
    613c:				980587db	VDIV.f32 	V12, V0, V12, P1
    6140:				960567db	VDIV.f32 	V11, V0, V11, P1
    6144:				940547db	VDIV.f32 	V10, V0, V10, P1
    6148:				920527db	VDIV.f32 	V9, V0, V9, P1
    614c:				900507db	VDIV.f32 	V8, V0, V8, P1
    6150:				8e04e7db	VDIV.f32 	V7, V0, V7, P1
    6154:				8c04c7db	VDIV.f32 	V6, V0, V6, P1
    6158:				8a04a7db	VDIV.f32 	V5, V0, V5, P1
    615c:				880487db	VDIV.f32 	V4, V0, V4, P1
    6160:				860467db	VDIV.f32 	V3, V0, V3, P1
    6164:				98c3c7c8	VMULS.f32 	V12, V12, S30, P1
    6168:				840447db	VDIV.f32 	V2, V0, V2, P1
    616c:				820427db	VDIV.f32 	V1, V0, V1, P1
    6170:				96b3c7c8	VMULS.f32 	V11, V11, S30, P1
    6174:				94a3c7c8	VMULS.f32 	V10, V10, S30, P1
    6178:				9293c7c8	VMULS.f32 	V9, V9, S30, P1
    617c:				9083c7c8	VMULS.f32 	V8, V8, S30, P1
    6180:				8e73c7c8	VMULS.f32 	V7, V7, S30, P1
    6184:				8c63c7c8	VMULS.f32 	V6, V6, S30, P1
    6188:				8a53c7c8	VMULS.f32 	V5, V5, S30, P1
    618c:				8843c7c8	VMULS.f32 	V4, V4, S30, P1
    6190:				8633c7c8	VMULS.f32 	V3, V3, S30, P1
    6194:				8423c7c8	VMULS.f32 	V2, V2, S30, P1
    6198:				8213c7c8	VMULS.f32 	V1, V1, S30, P1
    619c:				98c407da	VEXP.f32 	V12, V12, P1
    61a0:				96b407da	VEXP.f32 	V11, V11, P1
    61a4:				94a407da	VEXP.f32 	V10, V10, P1
    61a8:				929407da	VEXP.f32 	V9, V9, P1
    61ac:				908407da	VEXP.f32 	V8, V8, P1
    61b0:				8e7407da	VEXP.f32 	V7, V7, P1
    61b4:				8c6407da	VEXP.f32 	V6, V6, P1
    61b8:				8a5407da	VEXP.f32 	V5, V5, P1
    61bc:				884407da	VEXP.f32 	V4, V4, P1
    61c0:				863407da	VEXP.f32 	V3, V3, P1
    61c4:				842407da	VEXP.f32 	V2, V2, P1
    61c8:				821407da	VEXP.f32 	V1, V1, P1
    61cc:				98c80780	VADD.f32 	V12, V12, V0, P1
    61d0:				96b80780	VADD.f32 	V11, V11, V0, P1
    61d4:				94a80780	VADD.f32 	V10, V10, V0, P1
    61d8:				92980780	VADD.f32 	V9, V9, V0, P1
    61dc:				90880780	VADD.f32 	V8, V8, V0, P1
    61e0:				8e780780	VADD.f32 	V7, V7, V0, P1
    61e4:				8c680780	VADD.f32 	V6, V6, V0, P1
    61e8:				8a580780	VADD.f32 	V5, V5, V0, P1
    61ec:				88480780	VADD.f32 	V4, V4, V0, P1
    61f0:				86380780	VADD.f32 	V3, V3, V0, P1
    61f4:				84280780	VADD.f32 	V2, V2, V0, P1
    61f8:				82180780	VADD.f32 	V1, V1, V0, P1
    61fc:				980587db	VDIV.f32 	V12, V0, V12, P1
    6200:				960567db	VDIV.f32 	V11, V0, V11, P1
    6204:				940547db	VDIV.f32 	V10, V0, V10, P1
    6208:				920527db	VDIV.f32 	V9, V0, V9, P1
    620c:				900507db	VDIV.f32 	V8, V0, V8, P1
    6210:				8e04e7db	VDIV.f32 	V7, V0, V7, P1
    6214:				8c04c7db	VDIV.f32 	V6, V0, V6, P1
    6218:				8a04a7db	VDIV.f32 	V5, V0, V5, P1
    621c:				880487db	VDIV.f32 	V4, V0, V4, P1
    6220:				860467db	VDIV.f32 	V3, V0, V3, P1
    6224:				840447db	VDIV.f32 	V2, V0, V2, P1
    6228:				820427db	VDIV.f32 	V1, V0, V1, P1
    622c:				98c3c7c8	VMULS.f32 	V12, V12, S30, P1
    6230:				96b3c7c8	VMULS.f32 	V11, V11, S30, P1
    6234:				94a3c7c8	VMULS.f32 	V10, V10, S30, P1
    6238:				9293c7c8	VMULS.f32 	V9, V9, S30, P1
    623c:				9083c7c8	VMULS.f32 	V8, V8, S30, P1
    6240:				8e73c7c8	VMULS.f32 	V7, V7, S30, P1
    6244:				8c63c7c8	VMULS.f32 	V6, V6, S30, P1
    6248:				8a53c7c8	VMULS.f32 	V5, V5, S30, P1
    624c:				8843c7c8	VMULS.f32 	V4, V4, S30, P1
    6250:				8633c7c8	VMULS.f32 	V3, V3, S30, P1
    6254:				8423c7c8	VMULS.f32 	V2, V2, S30, P1
    6258:				8213c7c8	VMULS.f32 	V1, V1, S30, P1
    625c:				98c407da	VEXP.f32 	V12, V12, P1
    6260:				96b407da	VEXP.f32 	V11, V11, P1
    6264:				94a407da	VEXP.f32 	V10, V10, P1
    6268:				929407da	VEXP.f32 	V9, V9, P1
    626c:				908407da	VEXP.f32 	V8, V8, P1
    6270:				8e7407da	VEXP.f32 	V7, V7, P1
    6274:				8c6407da	VEXP.f32 	V6, V6, P1
    6278:				8a5407da	VEXP.f32 	V5, V5, P1
    627c:				884407da	VEXP.f32 	V4, V4, P1
    6280:				863407da	VEXP.f32 	V3, V3, P1
    6284:				842407da	VEXP.f32 	V2, V2, P1
    6288:				821407da	VEXP.f32 	V1, V1, P1
    628c:				98c80780	VADD.f32 	V12, V12, V0, P1
    6290:				96b80780	VADD.f32 	V11, V11, V0, P1
    6294:				94a80780	VADD.f32 	V10, V10, V0, P1
    6298:				92980780	VADD.f32 	V9, V9, V0, P1
    629c:				90880780	VADD.f32 	V8, V8, V0, P1
    62a0:				8e780780	VADD.f32 	V7, V7, V0, P1
    62a4:				8c680780	VADD.f32 	V6, V6, V0, P1
    62a8:				8a580780	VADD.f32 	V5, V5, V0, P1
    62ac:				88480780	VADD.f32 	V4, V4, V0, P1
    62b0:				86380780	VADD.f32 	V3, V3, V0, P1
    62b4:				84280780	VADD.f32 	V2, V2, V0, P1
    62b8:				82180780	VADD.f32 	V1, V1, V0, P1
    62bc:				980587db	VDIV.f32 	V12, V0, V12, P1
    62c0:				960567db	VDIV.f32 	V11, V0, V11, P1
    62c4:				940547db	VDIV.f32 	V10, V0, V10, P1
    62c8:				920527db	VDIV.f32 	V9, V0, V9, P1
    62cc:				900507db	VDIV.f32 	V8, V0, V8, P1
    62d0:				8e04e7db	VDIV.f32 	V7, V0, V7, P1
    62d4:				8c04c7db	VDIV.f32 	V6, V0, V6, P1
    62d8:				8a04a7db	VDIV.f32 	V5, V0, V5, P1
    62dc:				880487db	VDIV.f32 	V4, V0, V4, P1
    62e0:				860467db	VDIV.f32 	V3, V0, V3, P1
    62e4:				840447db	VDIV.f32 	V2, V0, V2, P1
    62e8:				820427db	VDIV.f32 	V1, V0, V1, P1
    62ec:				98c3c7c8	VMULS.f32 	V12, V12, S30, P1
    62f0:				96b3c7c8	VMULS.f32 	V11, V11, S30, P1
    62f4:				94a3c7c8	VMULS.f32 	V10, V10, S30, P1
    62f8:				9293c7c8	VMULS.f32 	V9, V9, S30, P1
    62fc:				9083c7c8	VMULS.f32 	V8, V8, S30, P1
    6300:				8e73c7c8	VMULS.f32 	V7, V7, S30, P1
    6304:				8c63c7c8	VMULS.f32 	V6, V6, S30, P1
    6308:				8a53c7c8	VMULS.f32 	V5, V5, S30, P1
    630c:				8843c7c8	VMULS.f32 	V4, V4, S30, P1
    6310:				8633c7c8	VMULS.f32 	V3, V3, S30, P1
    6314:				8423c7c8	VMULS.f32 	V2, V2, S30, P1
    6318:				8213c7c8	VMULS.f32 	V1, V1, S30, P1
    631c:				98c407da	VEXP.f32 	V12, V12, P1
    6320:				96b407da	VEXP.f32 	V11, V11, P1
    6324:				94a407da	VEXP.f32 	V10, V10, P1
    6328:				929407da	VEXP.f32 	V9, V9, P1
    632c:				908407da	VEXP.f32 	V8, V8, P1
    6330:				8e7407da	VEXP.f32 	V7, V7, P1
    6334:				8c6407da	VEXP.f32 	V6, V6, P1
    6338:				8a5407da	VEXP.f32 	V5, V5, P1
    633c:				884407da	VEXP.f32 	V4, V4, P1
    6340:				863407da	VEXP.f32 	V3, V3, P1
    6344:				842407da	VEXP.f32 	V2, V2, P1
    6348:				821407da	VEXP.f32 	V1, V1, P1
    634c:				98c80780	VADD.f32 	V12, V12, V0, P1
    6350:				96b80780	VADD.f32 	V11, V11, V0, P1
    6354:				94a80780	VADD.f32 	V10, V10, V0, P1
    6358:				92980780	VADD.f32 	V9, V9, V0, P1
    635c:				90880780	VADD.f32 	V8, V8, V0, P1
    6360:				8e780780	VADD.f32 	V7, V7, V0, P1
    6364:				8c680780	VADD.f32 	V6, V6, V0, P1
    6368:				8a580780	VADD.f32 	V5, V5, V0, P1
    636c:				88480780	VADD.f32 	V4, V4, V0, P1
    6370:				86380780	VADD.f32 	V3, V3, V0, P1
    6374:				84280780	VADD.f32 	V2, V2, V0, P1
    6378:				82180780	VADD.f32 	V1, V1, V0, P1
    637c:				980587db	VDIV.f32 	V12, V0, V12, P1
    6380:				960567db	VDIV.f32 	V11, V0, V11, P1
    6384:				940547db	VDIV.f32 	V10, V0, V10, P1
    6388:				920527db	VDIV.f32 	V9, V0, V9, P1
    638c:				900507db	VDIV.f32 	V8, V0, V8, P1
    6390:				8e04e7db	VDIV.f32 	V7, V0, V7, P1
    6394:				8c04c7db	VDIV.f32 	V6, V0, V6, P1
    6398:				8a04a7db	VDIV.f32 	V5, V0, V5, P1
    639c:				880487db	VDIV.f32 	V4, V0, V4, P1
    63a0:				860467db	VDIV.f32 	V3, V0, V3, P1
    63a4:				840447db	VDIV.f32 	V2, V0, V2, P1
    63a8:				820427db	VDIV.f32 	V1, V0, V1, P1
    63ac:				98c3c7c8	VMULS.f32 	V12, V12, S30, P1
    63b0:				96b3c7c8	VMULS.f32 	V11, V11, S30, P1
    63b4:				94a3c7c8	VMULS.f32 	V10, V10, S30, P1
    63b8:				9293c7c8	VMULS.f32 	V9, V9, S30, P1
    63bc:				9083c7c8	VMULS.f32 	V8, V8, S30, P1
    63c0:				8e73c7c8	VMULS.f32 	V7, V7, S30, P1
    63c4:				8c63c7c8	VMULS.f32 	V6, V6, S30, P1
    63c8:				8a53c7c8	VMULS.f32 	V5, V5, S30, P1
    63cc:				8843c7c8	VMULS.f32 	V4, V4, S30, P1
    63d0:				8633c7c8	VMULS.f32 	V3, V3, S30, P1
    63d4:				8423c7c8	VMULS.f32 	V2, V2, S30, P1
    63d8:				8213c7c8	VMULS.f32 	V1, V1, S30, P1
    63dc:				98c407da	VEXP.f32 	V12, V12, P1
    63e0:				96b407da	VEXP.f32 	V11, V11, P1
    63e4:				94a407da	VEXP.f32 	V10, V10, P1
    63e8:				929407da	VEXP.f32 	V9, V9, P1
    63ec:				908407da	VEXP.f32 	V8, V8, P1
    63f0:				8e7407da	VEXP.f32 	V7, V7, P1
    63f4:				8c6407da	VEXP.f32 	V6, V6, P1
    63f8:				8a5407da	VEXP.f32 	V5, V5, P1
    63fc:				884407da	VEXP.f32 	V4, V4, P1
    6400:				863407da	VEXP.f32 	V3, V3, P1
    6404:				842407da	VEXP.f32 	V2, V2, P1
    6408:				821407da	VEXP.f32 	V1, V1, P1
    640c:				98c80780	VADD.f32 	V12, V12, V0, P1
    6410:				96b80780	VADD.f32 	V11, V11, V0, P1
    6414:				94a80780	VADD.f32 	V10, V10, V0, P1
    6418:				92980780	VADD.f32 	V9, V9, V0, P1
    641c:				90880780	VADD.f32 	V8, V8, V0, P1
    6420:				8e780780	VADD.f32 	V7, V7, V0, P1
    6424:				8c680780	VADD.f32 	V6, V6, V0, P1
    6428:				8a580780	VADD.f32 	V5, V5, V0, P1
    642c:				88480780	VADD.f32 	V4, V4, V0, P1
    6430:				86380780	VADD.f32 	V3, V3, V0, P1
    6434:				84280780	VADD.f32 	V2, V2, V0, P1
    6438:				82180780	VADD.f32 	V1, V1, V0, P1
    643c:				980587db	VDIV.f32 	V12, V0, V12, P1
    6440:				960567db	VDIV.f32 	V11, V0, V11, P1
    6444:				940547db	VDIV.f32 	V10, V0, V10, P1
    6448:				920527db	VDIV.f32 	V9, V0, V9, P1
    644c:				900507db	VDIV.f32 	V8, V0, V8, P1
    6450:				8e04e7db	VDIV.f32 	V7, V0, V7, P1
    6454:				8c04c7db	VDIV.f32 	V6, V0, V6, P1
    6458:				8a04a7db	VDIV.f32 	V5, V0, V5, P1
    645c:				880487db	VDIV.f32 	V4, V0, V4, P1
    6460:				860467db	VDIV.f32 	V3, V0, V3, P1
    6464:				840447db	VDIV.f32 	V2, V0, V2, P1
    6468:				820427db	VDIV.f32 	V1, V0, V1, P1
    646c:				5880010a	VSTI 	V12, [S32], #0, #2, P1, #0
    6470:				5688010a	VSTI 	V11, [S34], #0, #2, P1, #0
    6474:				5490010a	VSTI 	V10, [S36], #0, #2, P1, #0
    6478:				5298010a	VSTI 	V9, [S38], #0, #2, P1, #0
    647c:				50a0010a	VSTI 	V8, [S40], #0, #2, P1, #0
    6480:				4ea8010a	VSTI 	V7, [S42], #0, #2, P1, #0
    6484:				4cb0010a	VSTI 	V6, [S44], #0, #2, P1, #0
    6488:				4ab8010a	VSTI 	V5, [S46], #0, #2, P1, #0
    648c:				48c0010a	VSTI 	V4, [S48], #0, #2, P1, #0
    6490:				46c8010a	VSTI 	V3, [S50], #0, #2, P1, #0
    6494:				44d0010a	VSTI 	V2, [S52], #0, #2, P1, #0
    6498:				42d8010a	VSTI 	V1, [S54], #0, #2, P1, #0
    649c:				c0000017	SEND

00000000000064a0 <_ZL6chainsILi12ELi6EEvPU3AS6fS1_t.vector.thread>:
    64a0:				00100018	VLDI 	V0, [S4], #0, #0, #0
    64a4:				18180018	VLDI 	V12, [S6], #0, #0, #0
    64a8:				16200018	VLDI 	V11, [S8], #0, #0, #0
    64ac:				14280018	VLDI 	V10, [S10], #0, #0, #0
    64b0:				12300018	VLDI 	V9, [S12], #0, #0, #0
    64b4:				10380018	VLDI 	V8, [S14], #0, #0, #0
    64b8:				0e400018	VLDI 	V7, [S16], #0, #0, #0
    64bc:				0c480018	VLDI 	V6, [S18], #0, #0, #0
    64c0:				0a500018	VLDI 	V5, [S20], #0, #0, #0
    64c4:				08580018	VLDI 	V4, [S22], #0, #0, #0
    64c8:				06600018	VLDI 	V3, [S24], #0, #0, #0
    64cc:				04680018	VLDI 	V2, [S26], #0, #0, #0
    64d0:				02700018	VLDI 	V1, [S28], #0, #0, #0
    64d4:				c181831e	VLOOPV2_V310 	S3, #96, #1, #1
    64d8:				98c00162	VSELR.b32	V12, V12, V0
    64dc:				96b00162	VSELR.b32	V11, V11, V0
    64e0:				94a00162	VSELR.b32	V10, V10, V0
    64e4:				92900162	VSELR.b32	V9, V9, V0
    64e8:				90800162	VSELR.b32	V8, V8, V0
    64ec:				8e700162	VSELR.b32	V7, V7, V0
    64f0:				8c600162	VSELR.b32	V6, V6, V0
    64f4:				8a500162	VSELR.b32	V5, V5, V0
    64f8:				88400162	VSELR.b32	V4, V4, V0
    64fc:				86300162	VSELR.b32	V3, V3, V0
    6500:				84200162	VSELR.b32	V2, V2, V0
    6504:				82100162	VSELR.b32	V1, V1, V0
    6508:				98c00162	VSELR.b32	V12, V12, V0
    650c:				96b00162	VSELR.b32	V11, V11, V0
    6510:				94a00162	VSELR.b32	V10, V10, V0
    6514:				92900162	VSELR.b32	V9, V9, V0
    6518:				90800162	VSELR.b32	V8, V8, V0
    651c:				8e700162	VSELR.b32	V7, V7, V0
    6520:				8c600162	VSELR.b32	V6, V6, V0
    6524:				8a500162	VSELR.b32	V5, V5, V0
    6528:				88400162	VSELR.b32	V4, V4, V0
    652c:				86300162	VSELR.b32	V3, V3, V0
    6530:				84200162	VSELR.b32	V2, V2, V0
    6534:				82100162	VSELR.b32	V1, V1, V0
    6538:				98c00162	VSELR.b32	V12, V12, V0
    653c:				96b00162	VSELR.b32	V11, V11, V0
    6540:				94a00162	VSELR.b32	V10, V10, V0
    6544:				92900162	VSELR.b32	V9, V9, V0
    6548:				90800162	VSELR.b32	V8, V8, V0
    654c:				8e700162	VSELR.b32	V7, V7, V0
    6550:				8c600162	VSELR.b32	V6, V6, V0
    6554:				8a500162	VSELR.b32	V5, V5, V0
    6558:				88400162	VSELR.b32	V4, V4, V0
    655c:				86300162	VSELR.b32	V3, V3, V0
    6560:				84200162	VSELR.b32	V2, V2, V0
    6564:				82100162	VSELR.b32	V1, V1, V0
    6568:				98c00162	VSELR.b32	V12, V12, V0
    656c:				96b00162	VSELR.b32	V11, V11, V0
    6570:				94a00162	VSELR.b32	V10, V10, V0
    6574:				92900162	VSELR.b32	V9, V9, V0
    6578:				90800162	VSELR.b32	V8, V8, V0
    657c:				8e700162	VSELR.b32	V7, V7, V0
    6580:				8c600162	VSELR.b32	V6, V6, V0
    6584:				8a500162	VSELR.b32	V5, V5, V0
    6588:				88400162	VSELR.b32	V4, V4, V0
    658c:				86300162	VSELR.b32	V3, V3, V0
    6590:				84200162	VSELR.b32	V2, V2, V0
    6594:				82100162	VSELR.b32	V1, V1, V0
    6598:				98c00162	VSELR.b32	V12, V12, V0
    659c:				96b00162	VSELR.b32	V11, V11, V0
    65a0:				94a00162	VSELR.b32	V10, V10, V0
    65a4:				92900162	VSELR.b32	V9, V9, V0
    65a8:				90800162	VSELR.b32	V8, V8, V0
    65ac:				8e700162	VSELR.b32	V7, V7, V0
    65b0:				8c600162	VSELR.b32	V6, V6, V0
    65b4:				8a500162	VSELR.b32	V5, V5, V0
    65b8:				88400162	VSELR.b32	V4, V4, V0
    65bc:				86300162	VSELR.b32	V3, V3, V0
    65c0:				84200162	VSELR.b32	V2, V2, V0
    65c4:				82100162	VSELR.b32	V1, V1, V0
    65c8:				98c00162	VSELR.b32	V12, V12, V0
    65cc:				96b00162	VSELR.b32	V11, V11, V0
    65d0:				94a00162	VSELR.b32	V10, V10, V0
    65d4:				92900162	VSELR.b32	V9, V9, V0
    65d8:				90800162	VSELR.b32	V8, V8, V0
    65dc:				8e700162	VSELR.b32	V7, V7, V0
    65e0:				8c600162	VSELR.b32	V6, V6, V0
    65e4:				8a500162	VSELR.b32	V5, V5, V0
    65e8:				88400162	VSELR.b32	V4, V4, V0
    65ec:				86300162	VSELR.b32	V3, V3, V0
    65f0:				84200162	VSELR.b32	V2, V2, V0
    65f4:				82100162	VSELR.b32	V1, V1, V0
    65f8:				98c00162	VSELR.b32	V12, V12, V0
    65fc:				96b00162	VSELR.b32	V11, V11, V0
    6600:				94a00162	VSELR.b32	V10, V10, V0
    6604:				92900162	VSELR.b32	V9, V9, V0
    6608:				90800162	VSELR.b32	V8, V8, V0
    660c:				8e700162	VSELR.b32	V7, V7, V0
    6610:				8c600162	VSELR.b32	V6, V6, V0
    6614:				8a500162	VSELR.b32	V5, V5, V0
    6618:				88400162	VSELR.b32	V4, V4, V0
    661c:				86300162	VSELR.b32	V3, V3, V0
    6620:				84200162	VSELR.b32	V2, V2, V0
    6624:				82100162	VSELR.b32	V1, V1, V0
    6628:				98c00162	VSELR.b32	V12, V12, V0
    662c:				96b00162	VSELR.b32	V11, V11, V0
    6630:				94a00162	VSELR.b32	V10, V10, V0
    6634:				92900162	VSELR.b32	V9, V9, V0
    6638:				90800162	VSELR.b32	V8, V8, V0
    663c:				8e700162	VSELR.b32	V7, V7, V0
    6640:				8c600162	VSELR.b32	V6, V6, V0
    6644:				8a500162	VSELR.b32	V5, V5, V0
    6648:				88400162	VSELR.b32	V4, V4, V0
    664c:				86300162	VSELR.b32	V3, V3, V0
    6650:				84200162	VSELR.b32	V2, V2, V0
    6654:				82100162	VSELR.b32	V1, V1, V0
    6658:				82040155	PSET.b32 	P1, #0
    665c:				5878010a	VSTI 	V12, [S30], #0, #2, P1, #0
    6660:				5680010a	VSTI 	V11, [S32], #0, #2, P1, #0
    6664:				5488010a	VSTI 	V10, [S34], #0, #2, P1, #0
    6668:				5290010a	VSTI 	V9, [S36], #0, #2, P1, #0
    666c:				5098010a	VSTI 	V8, [S38], #0, #2, P1, #0
    6670:				4ea0010a	VSTI 	V7, [S40], #0, #2, P1, #0
    6674:				4ca8010a	VSTI 	V6, [S42], #0, #2, P1, #0
    6678:				4ab0010a	VSTI 	V5, [S44], #0, #2, P1, #0
    667c:				48b8010a	VSTI 	V4, [S46], #0, #2, P1, #0
    6680:				46c0010a	VSTI 	V3, [S48], #0, #2, P1, #0
    6684:				44c8010a	VSTI 	V2, [S50], #0, #2, P1, #0
    6688:				42d0010a	VSTI 	V1, [S52], #0, #2, P1, #0
    668c:				c0000017	SEND
    6690:				41400000	VST 	V0, [S72], A0, #0, P0
    6694:				41400000	VST 	V0, [S72], A0, #0, P0
