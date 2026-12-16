
simd_mix.o:	file format elf64-hiipu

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
      d8:				07100000	MOVI 		X8, #0
      dc:				02042080	NEG.s64 	X2, X2
      e0:				07d1f000	MOVK 		X8, #61440, #3
      e4:				07120000	MOVI 		X9, #0
      e8:				00ce610a	AND.b64  	X7, X6, X2
      ec:				00cc640a	AND.b64  	X6, X6, X8
      f0:				07100010	MOVI 		X8, #16
      f4:				07910024	MOVK 		X8, #36, #2
      f8:				07d10400	MOVK 		X8, #1024, #3
      fc:				00cc640b	OR.b64  	X6, X6, X8
     100:				07101200	MOVI 		X8, #4608
     104:				0285f880	MOV		X2, SUBBLOCKDIM
     108:				07d10012	MOVK 		X8, #18, #3
     10c:				02c60880	MOV		X3, SUBBLOCKID
     110:				0000549e	CMP.NE.s64	X5, X9
     114:				74927322	MOV_OUT_TO_UB_ALIGN_V2.b32	[X9], [X7], X6, X8
     118:				020cb880	MOV		X6, CONDITION_FLAG
     11c:				40a210a4	SET_FLAG.MTE2.V  	X9 <micro$local+0x4>
     120:				15c92000	WAIT_FLAG_V.MTE2 	X9 <micro$local+0x4>
     124:				03cde878	ST_IO.b64 		X6, [X30], #-1928, #0
     128:				40200019	JUMPCI 		#396 <micro$local+0x18c>
     12c:				070c0001	MOVI 		X6, #1
     130:				0000031e	CMP.NE.s64	X0, X6
     134:				40200016	JUMPCI 		#396 <micro$local+0x18c>
     138:				070e1000	MOVI 		X7, #4096
     13c:				07100000	MOVI 		X8, #0
     140:				02107c1f	INSERT 		X8, X7, #0, #31
     144:				020e4800	MOV 		X7, X4
     148:				070c0000	MOVI 		X6, #0
     14c:				02ce0210	SHLI.b64 	X7, #16
     150:				020e6c0f	INSERT 		X7, X6, #0, #15
     154:				02ce0220	SHLI.b64 	X7, #32
     158:				0712001e	MOVI 		X9, #30
     15c:				020e9c1f	INSERT 		X7, X9, #0, #31
     160:				07122000	MOVI 		X9, #8192
     164:				430e84a4	PUSH_PB 	X7, X8, X9, X9
     168:				020e0880	MOV		X7, PC
     16c:				07100e83	MOVI 		X8, #3715
     170:				41400000	NOP
     174:				41400000	NOP
     178:				02d00202	SHLI.b64 	X8, #2
     17c:				00108381	ADD.s64 	X8, X8, X7
     180:			15e001c515480000	VF 		X8, #14
     188:				400000cb	JUMPI 		#1204 <micro$local+0x4b4>
     18c:				1ccde878	LD_IO.b64 		X6, [X30], #-1928, #0
     190:				02166900	MOV		CONDITION_FLAG, X6
     194:				4020001d	JUMPCI 		#520 <micro$local+0x208>
     198:				070c0002	MOVI 		X6, #2
     19c:				0000031e	CMP.NE.s64	X0, X6
     1a0:				4020001a	JUMPCI 		#520 <micro$local+0x208>
     1a4:				070e0000	MOVI 		X7, #0
     1a8:				07101000	MOVI 		X8, #4096
     1ac:				07120000	MOVI 		X9, #0
     1b0:				070c0100	MOVI 		X6, #256
     1b4:				078f2000	MOVK 		X7, #8192, #2
     1b8:				02128c1f	INSERT 		X9, X8, #0, #31
     1bc:				02104800	MOV 		X8, X4
     1c0:				020e6c1f	INSERT 		X7, X6, #0, #31
     1c4:				070c0000	MOVI 		X6, #0
     1c8:				02d00210	SHLI.b64 	X8, #16
     1cc:				02106c0f	INSERT 		X8, X6, #0, #15
     1d0:				02d00220	SHLI.b64 	X8, #32
     1d4:				0714007e	MOVI 		X10, #126
     1d8:				0210ac1f	INSERT 		X8, X10, #0, #31
     1dc:				07142100	MOVI 		X10, #8448
     1e0:				431093a8	PUSH_PB 	X8, X9, X7, X10
     1e4:				020e0880	MOV		X7, PC
     1e8:				07100e4c	MOVI 		X8, #3660
     1ec:				41400000	NOP
     1f0:				41400000	NOP
     1f4:				02d00202	SHLI.b64 	X8, #2
     1f8:				00108381	ADD.s64 	X8, X8, X7
     1fc:			15e0030515480000	VF 		X8, #24
     204:				400000ac	JUMPI 		#1204 <micro$local+0x4b4>
     208:				070c0000	MOVI 		X6, #0
     20c:				0000531e	CMP.NE.s64	X5, X6
     210:				020cb880	MOV		X6, CONDITION_FLAG
     214:				03cde878	ST_IO.b64 		X6, [X30], #-1928, #0
     218:				40200022	JUMPCI 		#672 <micro$local+0x2a0>
     21c:				070c0003	MOVI 		X6, #3
     220:				0000031e	CMP.NE.s64	X0, X6
     224:				4020001f	JUMPCI 		#672 <micro$local+0x2a0>
     228:				070e0000	MOVI 		X7, #0
     22c:				070c2000	MOVI 		X6, #8192
     230:				078f2100	MOVK 		X7, #8448, #2
     234:				07100000	MOVI 		X8, #0
     238:				07121000	MOVI 		X9, #4096
     23c:				07140000	MOVI 		X10, #0
     240:				020e6c1f	INSERT 		X7, X6, #0, #31
     244:				070c0100	MOVI 		X6, #256
     248:				07910200	MOVK 		X8, #512, #2
     24c:				02149c1f	INSERT 		X10, X9, #0, #31
     250:				02124800	MOV 		X9, X4
     254:				02106c1f	INSERT 		X8, X6, #0, #31
     258:				070c0000	MOVI 		X6, #0
     25c:				02d20210	SHLI.b64 	X9, #16
     260:				02126c0f	INSERT 		X9, X6, #0, #15
     264:				02d20220	SHLI.b64 	X9, #32
     268:				071601fe	MOVI 		X11, #510
     26c:				0212bc1f	INSERT 		X9, X11, #0, #31
     270:				4312a41c	PUSH_PB 	X9, X10, X8, X7
     274:				070e2200	MOVI 		X7, #8704
     278:				430e739c	PUSH_PB 	X7, X7, X7, X7
     27c:				020e0880	MOV		X7, PC
     280:				07100e04	MOVI 		X8, #3588
     284:				41400000	NOP
     288:				41400000	NOP
     28c:				02d00202	SHLI.b64 	X8, #2
     290:				00108381	ADD.s64 	X8, X8, X7
     294:			15e0044515480000	VF 		X8, #34
     29c:				40000086	JUMPI 		#1204 <micro$local+0x4b4>
     2a0:				1ccde878	LD_IO.b64 		X6, [X30], #-1928, #0
     2a4:				02166900	MOV		CONDITION_FLAG, X6
     2a8:				40200026	JUMPCI 		#832 <micro$local+0x340>
     2ac:				070c0004	MOVI 		X6, #4
     2b0:				0000031e	CMP.NE.s64	X0, X6
     2b4:				40200023	JUMPCI 		#832 <micro$local+0x340>
     2b8:				070e0000	MOVI 		X7, #0
     2bc:				070c0300	MOVI 		X6, #768
     2c0:				078f2000	MOVK 		X7, #8192, #2
     2c4:				07100000	MOVI 		X8, #0
     2c8:				07121000	MOVI 		X9, #4096
     2cc:				07140000	MOVI 		X10, #0
     2d0:				020e6c1f	INSERT 		X7, X6, #0, #31
     2d4:				070c0100	MOVI 		X6, #256
     2d8:				07910200	MOVK 		X8, #512, #2
     2dc:				02149c1f	INSERT 		X10, X9, #0, #31
     2e0:				02124800	MOV 		X9, X4
     2e4:				02106c1f	INSERT 		X8, X6, #0, #31
     2e8:				070c0000	MOVI 		X6, #0
     2ec:				02d20210	SHLI.b64 	X9, #16
     2f0:				02126c0f	INSERT 		X9, X6, #0, #15
     2f4:				02d20220	SHLI.b64 	X9, #32
     2f8:				071607fe	MOVI 		X11, #2046
     2fc:				0212bc1f	INSERT 		X9, X11, #0, #31
     300:				4312a41c	PUSH_PB 	X9, X10, X8, X7
     304:				07100000	MOVI 		X8, #0
     308:				070e2100	MOVI 		X7, #8448
     30c:				07912200	MOVK 		X8, #8704, #2
     310:				02107c1f	INSERT 		X8, X7, #0, #31
     314:				070e2300	MOVI 		X7, #8960
     318:				4310739c	PUSH_PB 	X8, X7, X7, X7
     31c:				020e0880	MOV		X7, PC
     320:				07100db0	MOVI 		X8, #3504
     324:				41400000	NOP
     328:				41400000	NOP
     32c:				02d00202	SHLI.b64 	X8, #2
     330:				00108381	ADD.s64 	X8, X8, X7
     334:			15e0058515480000	VF 		X8, #44
     33c:				4000005e	JUMPI 		#1204 <micro$local+0x4b4>
     340:				070c0000	MOVI 		X6, #0
     344:				0000531e	CMP.NE.s64	X5, X6
     348:				020cb880	MOV		X6, CONDITION_FLAG
     34c:				03cde878	ST_IO.b64 		X6, [X30], #-1928, #0
     350:				4020002a	JUMPCI 		#1016 <micro$local+0x3f8>
     354:				070c0005	MOVI 		X6, #5
     358:				0000031e	CMP.NE.s64	X0, X6
     35c:				40200027	JUMPCI 		#1016 <micro$local+0x3f8>
     360:				070e0000	MOVI 		X7, #0
     364:				070c0300	MOVI 		X6, #768
     368:				078f0400	MOVK 		X7, #1024, #2
     36c:				07100000	MOVI 		X8, #0
     370:				07121000	MOVI 		X9, #4096
     374:				07140000	MOVI 		X10, #0
     378:				020e6c1f	INSERT 		X7, X6, #0, #31
     37c:				070c0100	MOVI 		X6, #256
     380:				07910200	MOVK 		X8, #512, #2
     384:				02149c1f	INSERT 		X10, X9, #0, #31
     388:				02124800	MOV 		X9, X4
     38c:				02106c1f	INSERT 		X8, X6, #0, #31
     390:				070c0000	MOVI 		X6, #0
     394:				02d20210	SHLI.b64 	X9, #16
     398:				02126c0f	INSERT 		X9, X6, #0, #15
     39c:				02d20220	SHLI.b64 	X9, #32
     3a0:				07161ffe	MOVI 		X11, #8190
     3a4:				0212bc1f	INSERT 		X9, X11, #0, #31
     3a8:				4312a41c	PUSH_PB 	X9, X10, X8, X7
     3ac:				07100000	MOVI 		X8, #0
     3b0:				070e2200	MOVI 		X7, #8704
     3b4:				07912300	MOVK 		X8, #8960, #2
     3b8:				07120000	MOVI 		X9, #0
     3bc:				02107c1f	INSERT 		X8, X7, #0, #31
     3c0:				070e2000	MOVI 		X7, #8192
     3c4:				07932100	MOVK 		X9, #8448, #2
     3c8:				02127c1f	INSERT 		X9, X7, #0, #31
     3cc:				070e2400	MOVI 		X7, #9216
     3d0:				4312839c	PUSH_PB 	X9, X8, X7, X7
     3d4:				020e0880	MOV		X7, PC
     3d8:				07100d4c	MOVI 		X8, #3404
     3dc:				41400000	NOP
     3e0:				41400000	NOP
     3e4:				02d00202	SHLI.b64 	X8, #2
     3e8:				00108381	ADD.s64 	X8, X8, X7
     3ec:			15e006c515480000	VF 		X8, #54
     3f4:				40000030	JUMPI 		#1204 <micro$local+0x4b4>
     3f8:				1ccde878	LD_IO.b64 		X6, [X30], #-1928, #0
     3fc:				02166900	MOV		CONDITION_FLAG, X6
     400:				402000cd	JUMPCI 		#1844 <micro$local+0x734>
     404:				070c0006	MOVI 		X6, #6
     408:				0000031e	CMP.NE.s64	X0, X6
     40c:				402000ca	JUMPCI 		#1844 <micro$local+0x734>
     410:				070e0000	MOVI 		X7, #0
     414:				070c0300	MOVI 		X6, #768
     418:				078f0400	MOVK 		X7, #1024, #2
     41c:				07100000	MOVI 		X8, #0
     420:				07121000	MOVI 		X9, #4096
     424:				07140000	MOVI 		X10, #0
     428:				020e6c1f	INSERT 		X7, X6, #0, #31
     42c:				070c0100	MOVI 		X6, #256
     430:				07910200	MOVK 		X8, #512, #2
     434:				02149c1f	INSERT 		X10, X9, #0, #31
     438:				02124800	MOV 		X9, X4
     43c:				02106c1f	INSERT 		X8, X6, #0, #31
     440:				070c0000	MOVI 		X6, #0
     444:				02d20210	SHLI.b64 	X9, #16
     448:				02126c0f	INSERT 		X9, X6, #0, #15
     44c:				02d20220	SHLI.b64 	X9, #32
     450:				07167ffe	MOVI 		X11, #32766
     454:				0212bc1f	INSERT 		X9, X11, #0, #31
     458:				4312a41c	PUSH_PB 	X9, X10, X8, X7
     45c:				07100000	MOVI 		X8, #0
     460:				070e2300	MOVI 		X7, #8960
     464:				07912400	MOVK 		X8, #9216, #2
     468:				07120000	MOVI 		X9, #0
     46c:				02107c1f	INSERT 		X8, X7, #0, #31
     470:				070e2100	MOVI 		X7, #8448
     474:				07932200	MOVK 		X9, #8704, #2
     478:				07140000	MOVI 		X10, #0
     47c:				02127c1f	INSERT 		X9, X7, #0, #31
     480:				070e0500	MOVI 		X7, #1280
     484:				07952000	MOVK 		X10, #8192, #2
     488:				02147c1f	INSERT 		X10, X7, #0, #31
     48c:				070e2500	MOVI 		X7, #9472
     490:				4314941c	PUSH_PB 	X10, X9, X8, X7
     494:				020e0880	MOV		X7, PC
     498:				07100cdc	MOVI 		X8, #3292
     49c:				41400000	NOP
     4a0:				41400000	NOP
     4a4:				02d00202	SHLI.b64 	X8, #2
     4a8:				00108381	ADD.s64 	X8, X8, X7
     4ac:			15e0080515480000	VF 		X8, #64
     4b4:				070e0000	MOVI 		X7, #0
     4b8:				07140000	MOVI 		X10, #0
     4bc:				07100004	MOVI 		X8, #4
     4c0:				0012540f	CMPN.EQ.s64	X9, X5, X8
     4c4:				07100000	MOVI 		X8, #0
     4c8:				0000640e	CMP.EQ.s64	X6, X8
     4cc:				4020004a	JUMPCI 		#1524 <micro$local+0x5f4>
     4d0:				0000940e	CMP.EQ.s64	X9, X8
     4d4:				40200048	JUMPCI 		#1524 <micro$local+0x5f4>
     4d8:				071c0000	MOVI 		X14, #0
     4dc:				07160000	MOVI 		X11, #0
     4e0:				071a1000	MOVI 		X13, #4096
     4e4:				079d1100	MOVK 		X14, #4352, #2
     4e8:				07100200	MOVI 		X8, #512
     4ec:				07970300	MOVK 		X11, #768, #2
     4f0:				07180000	MOVI 		X12, #0
     4f4:				021cdc1f	INSERT 		X14, X13, #0, #31
     4f8:				021a4800	MOV 		X13, X4
     4fc:				02168c1f	INSERT 		X11, X8, #0, #31
     500:				07100000	MOVI 		X8, #0
     504:				07990100	MOVK 		X12, #256, #2
     508:				02da0210	SHLI.b64 	X13, #16
     50c:				02188c1f	INSERT 		X12, X8, #0, #31
     510:				021a8c0f	INSERT 		X13, X8, #0, #15
     514:				0710fffe	MOVI 		X8, #65534
     518:				02da0220	SHLI.b64 	X13, #32
     51c:				07510fff	MOVK 		X8, #4095, #1
     520:				021a8c1f	INSERT 		X13, X8, #0, #31
     524:				431ae62c	PUSH_PB 	X13, X14, X12, X11
     528:				07160000	MOVI 		X11, #0
     52c:				07100a00	MOVI 		X8, #2560
     530:				07970b00	MOVK 		X11, #2816, #2
     534:				07180000	MOVI 		X12, #0
     538:				02168c1f	INSERT 		X11, X8, #0, #31
     53c:				07100800	MOVI 		X8, #2048
     540:				07990900	MOVK 		X12, #2304, #2
     544:				071a0000	MOVI 		X13, #0
     548:				02188c1f	INSERT 		X12, X8, #0, #31
     54c:				07100600	MOVI 		X8, #1536
     550:				079b0700	MOVK 		X13, #1792, #2
     554:				071c0000	MOVI 		X14, #0
     558:				021a8c1f	INSERT 		X13, X8, #0, #31
     55c:				07100400	MOVI 		X8, #1024
     560:				079d0500	MOVK 		X14, #1280, #2
     564:				021c8c1f	INSERT 		X14, X8, #0, #31
     568:				431cd62c	PUSH_PB 	X14, X13, X12, X11
     56c:				07160000	MOVI 		X11, #0
     570:				07102600	MOVI 		X8, #9728
     574:				07972700	MOVK 		X11, #9984, #2
     578:				07180000	MOVI 		X12, #0
     57c:				02168c1f	INSERT 		X11, X8, #0, #31
     580:				07102400	MOVI 		X8, #9216
     584:				07992500	MOVK 		X12, #9472, #2
     588:				071a0000	MOVI 		X13, #0
     58c:				02188c1f	INSERT 		X12, X8, #0, #31
     590:				07102200	MOVI 		X8, #8704
     594:				079b2300	MOVK 		X13, #8960, #2
     598:				071c0000	MOVI 		X14, #0
     59c:				021a8c1f	INSERT 		X13, X8, #0, #31
     5a0:				07102000	MOVI 		X8, #8192
     5a4:				079d2100	MOVK 		X14, #8448, #2
     5a8:				021c8c1f	INSERT 		X14, X8, #0, #31
     5ac:				431cd62c	PUSH_PB 	X14, X13, X12, X11
     5b0:				07160000	MOVI 		X11, #0
     5b4:				07102a00	MOVI 		X8, #10752
     5b8:				07972b00	MOVK 		X11, #11008, #2
     5bc:				07180000	MOVI 		X12, #0
     5c0:				02168c1f	INSERT 		X11, X8, #0, #31
     5c4:				07102800	MOVI 		X8, #10240
     5c8:				07992900	MOVK 		X12, #10496, #2
     5cc:				02188c1f	INSERT 		X12, X8, #0, #31
     5d0:				4318b5ac	PUSH_PB 	X12, X11, X11, X11
     5d4:				02100880	MOV		X8, PC
     5d8:				07160e94	MOVI 		X11, #3732
     5dc:				41400000	NOP
     5e0:				41400000	NOP
     5e4:				02d60202	SHLI.b64 	X11, #2
     5e8:				0016b401	ADD.s64 	X11, X11, X8
     5ec:			15e00fa5154b0000	VF 		X11, #125
     5f4:				00d0a48a	AND.b64  	X8, X10, X9
     5f8:				07120001	MOVI 		X9, #1
     5fc:				0000849e	CMP.NE.s64	X8, X9
     600:				4020048d	JUMPCI 		#6196 <micro$local+0x1834>
     604:				070c0000	MOVI 		X6, #0
     608:				070a0200	MOVI 		X5, #512
     60c:				078d0300	MOVK 		X6, #768, #2
     610:				070e0000	MOVI 		X7, #0
     614:				020c5c1f	INSERT 		X6, X5, #0, #31
     618:				070a0000	MOVI 		X5, #0
     61c:				078f0100	MOVK 		X7, #256, #2
     620:				07100000	MOVI 		X8, #0
     624:				020e5c1f	INSERT 		X7, X5, #0, #31
     628:				070a1000	MOVI 		X5, #4096
     62c:				07911100	MOVK 		X8, #4352, #2
     630:				02105c1f	INSERT 		X8, X5, #0, #31
     634:				070a0000	MOVI 		X5, #0
     638:				074b0004	MOVK 		X5, #4, #1
     63c:				020a4c0f	INSERT 		X5, X4, #0, #15
     640:				0708fffe	MOVI 		X4, #65534
     644:				02ca0220	SHLI.b64 	X5, #32
     648:				07493fff	MOVK 		X4, #16383, #1
     64c:				020a4c1f	INSERT 		X5, X4, #0, #31
     650:				430a8398	PUSH_PB 	X5, X8, X7, X6
     654:				070a0000	MOVI 		X5, #0
     658:				07080a00	MOVI 		X4, #2560
     65c:				078b0b00	MOVK 		X5, #2816, #2
     660:				070c0000	MOVI 		X6, #0
     664:				020a4c1f	INSERT 		X5, X4, #0, #31
     668:				07080800	MOVI 		X4, #2048
     66c:				078d0900	MOVK 		X6, #2304, #2
     670:				070e0000	MOVI 		X7, #0
     674:				020c4c1f	INSERT 		X6, X4, #0, #31
     678:				07080600	MOVI 		X4, #1536
     67c:				078f0700	MOVK 		X7, #1792, #2
     680:				07100000	MOVI 		X8, #0
     684:				020e4c1f	INSERT 		X7, X4, #0, #31
     688:				07080400	MOVI 		X4, #1024
     68c:				07910500	MOVK 		X8, #1280, #2
     690:				02104c1f	INSERT 		X8, X4, #0, #31
     694:				43107314	PUSH_PB 	X8, X7, X6, X5
     698:				070a0000	MOVI 		X5, #0
     69c:				07082200	MOVI 		X4, #8704
     6a0:				078b2300	MOVK 		X5, #8960, #2
     6a4:				070c0000	MOVI 		X6, #0
     6a8:				020a4c1f	INSERT 		X5, X4, #0, #31
     6ac:				07082000	MOVI 		X4, #8192
     6b0:				078d2100	MOVK 		X6, #8448, #2
     6b4:				070e0000	MOVI 		X7, #0
     6b8:				020c4c1f	INSERT 		X6, X4, #0, #31
     6bc:				07080e00	MOVI 		X4, #3584
     6c0:				078f0f00	MOVK 		X7, #3840, #2
     6c4:				07100000	MOVI 		X8, #0
     6c8:				020e4c1f	INSERT 		X7, X4, #0, #31
     6cc:				07080c00	MOVI 		X4, #3072
     6d0:				07910d00	MOVK 		X8, #3328, #2
     6d4:				02104c1f	INSERT 		X8, X4, #0, #31
     6d8:				43107314	PUSH_PB 	X8, X7, X6, X5
     6dc:				070a0000	MOVI 		X5, #0
     6e0:				07082800	MOVI 		X4, #10240
     6e4:				078b2900	MOVK 		X5, #10496, #2
     6e8:				070c0000	MOVI 		X6, #0
     6ec:				020a4c1f	INSERT 		X5, X4, #0, #31
     6f0:				07082600	MOVI 		X4, #9728
     6f4:				078d2700	MOVK 		X6, #9984, #2
     6f8:				070e0000	MOVI 		X7, #0
     6fc:				020c4c1f	INSERT 		X6, X4, #0, #31
     700:				07082400	MOVI 		X4, #9216
     704:				078f2500	MOVK 		X7, #9472, #2
     708:				020e4c1f	INSERT 		X7, X4, #0, #31
     70c:				430e6294	PUSH_PB 	X7, X6, X5, X5
     710:				02080880	MOV		X4, PC
     714:				070a0fe0	MOVI 		X5, #4064
     718:				41400000	NOP
     71c:				41400000	NOP
     720:				02ca0202	SHLI.b64 	X5, #2
     724:				000a5201	ADD.s64 	X5, X5, X4
     728:			15e0098515450000	VF 		X5, #76
     730:				40000517	JUMPI 		#7052 <micro$local+0x1b8c>
     734:				070e0000	MOVI 		X7, #0
     738:				0000539e	CMP.NE.s64	X5, X7
     73c:				070c0008	MOVI 		X6, #8
     740:				020eb880	MOV		X7, CONDITION_FLAG
     744:				03cfe878	ST_IO.b64 		X7, [X30], #-1928, #0
     748:				40200038	JUMPCI 		#2088 <micro$local+0x828>
     74c:				0000031e	CMP.NE.s64	X0, X6
     750:				40200036	JUMPCI 		#2088 <micro$local+0x828>
     754:				070e0000	MOVI 		X7, #0
     758:				070c0300	MOVI 		X6, #768
     75c:				078f0400	MOVK 		X7, #1024, #2
     760:				07100000	MOVI 		X8, #0
     764:				07121000	MOVI 		X9, #4096
     768:				07140000	MOVI 		X10, #0
     76c:				020e6c1f	INSERT 		X7, X6, #0, #31
     770:				070c0100	MOVI 		X6, #256
     774:				07910200	MOVK 		X8, #512, #2
     778:				02149c1f	INSERT 		X10, X9, #0, #31
     77c:				02124800	MOV 		X9, X4
     780:				02106c1f	INSERT 		X8, X6, #0, #31
     784:				070c0000	MOVI 		X6, #0
     788:				02d20210	SHLI.b64 	X9, #16
     78c:				02126c0f	INSERT 		X9, X6, #0, #15
     790:				0716fffe	MOVI 		X11, #65534
     794:				02d20220	SHLI.b64 	X9, #32
     798:				07570007	MOVK 		X11, #7, #1
     79c:				0212bc1f	INSERT 		X9, X11, #0, #31
     7a0:				4312a41c	PUSH_PB 	X9, X10, X8, X7
     7a4:				07100000	MOVI 		X8, #0
     7a8:				070e2300	MOVI 		X7, #8960
     7ac:				07912400	MOVK 		X8, #9216, #2
     7b0:				07120000	MOVI 		X9, #0
     7b4:				02107c1f	INSERT 		X8, X7, #0, #31
     7b8:				070e2100	MOVI 		X7, #8448
     7bc:				07932200	MOVK 		X9, #8704, #2
     7c0:				07140000	MOVI 		X10, #0
     7c4:				02127c1f	INSERT 		X9, X7, #0, #31
     7c8:				070e0700	MOVI 		X7, #1792
     7cc:				07952000	MOVK 		X10, #8192, #2
     7d0:				07160000	MOVI 		X11, #0
     7d4:				02147c1f	INSERT 		X10, X7, #0, #31
     7d8:				070e0500	MOVI 		X7, #1280
     7dc:				07970600	MOVK 		X11, #1536, #2
     7e0:				02167c1f	INSERT 		X11, X7, #0, #31
     7e4:				4316a4a0	PUSH_PB 	X11, X10, X9, X8
     7e8:				07100000	MOVI 		X8, #0
     7ec:				070e2500	MOVI 		X7, #9472
     7f0:				07912600	MOVK 		X8, #9728, #2
     7f4:				02107c1f	INSERT 		X8, X7, #0, #31
     7f8:				070e2700	MOVI 		X7, #9984
     7fc:				4310739c	PUSH_PB 	X8, X7, X7, X7
     800:				020e0880	MOV		X7, PC
     804:				07100bad	MOVI 		X8, #2989
     808:				41400000	NOP
     80c:				41400000	NOP
     810:				02d00202	SHLI.b64 	X8, #2
     814:				00108381	ADD.s64 	X8, X8, X7
     818:			15e00a8515480000	VF 		X8, #84
     820:				070e0001	MOVI 		X7, #1
     824:				4000ff25	JUMPI 		#1208 <micro$local+0x4b8>
     828:				1cd1e878	LD_IO.b64 		X8, [X30], #-1928, #0
     82c:				000e030f	CMPN.EQ.s64	X7, X0, X6
     830:				070c000c	MOVI 		X6, #12
     834:				02168900	MOV		CONDITION_FLAG, X8
     838:				40200049	JUMPCI 		#2396 <micro$local+0x95c>
     83c:				0000031e	CMP.NE.s64	X0, X6
     840:				40200047	JUMPCI 		#2396 <micro$local+0x95c>
     844:				07100000	MOVI 		X8, #0
     848:				070c0300	MOVI 		X6, #768
     84c:				07910400	MOVK 		X8, #1024, #2
     850:				07120000	MOVI 		X9, #0
     854:				02106c1f	INSERT 		X8, X6, #0, #31
     858:				070c0100	MOVI 		X6, #256
     85c:				07930200	MOVK 		X9, #512, #2
     860:				02126c1f	INSERT 		X9, X6, #0, #31
     864:				070c1000	MOVI 		X6, #4096
     868:				07160000	MOVI 		X11, #0
     86c:				02166c1f	INSERT 		X11, X6, #0, #31
     870:				020c4800	MOV 		X6, X4
     874:				07140000	MOVI 		X10, #0
     878:				02cc0210	SHLI.b64 	X6, #16
     87c:				020cac0f	INSERT 		X6, X10, #0, #15
     880:				0718fffe	MOVI 		X12, #65534
     884:				02cc0220	SHLI.b64 	X6, #32
     888:				075907ff	MOVK 		X12, #2047, #1
     88c:				020ccc1f	INSERT 		X6, X12, #0, #31
     890:				430cb4a0	PUSH_PB 	X6, X11, X9, X8
     894:				07100000	MOVI 		X8, #0
     898:				070c0b00	MOVI 		X6, #2816
     89c:				07912000	MOVK 		X8, #8192, #2
     8a0:				07120000	MOVI 		X9, #0
     8a4:				02106c1f	INSERT 		X8, X6, #0, #31
     8a8:				070c0900	MOVI 		X6, #2304
     8ac:				07930a00	MOVK 		X9, #2560, #2
     8b0:				07160000	MOVI 		X11, #0
     8b4:				02126c1f	INSERT 		X9, X6, #0, #31
     8b8:				070c0700	MOVI 		X6, #1792
     8bc:				07970800	MOVK 		X11, #2048, #2
     8c0:				07180000	MOVI 		X12, #0
     8c4:				02166c1f	INSERT 		X11, X6, #0, #31
     8c8:				070c0500	MOVI 		X6, #1280
     8cc:				07990600	MOVK 		X12, #1536, #2
     8d0:				02186c1f	INSERT 		X12, X6, #0, #31
     8d4:				4318b4a0	PUSH_PB 	X12, X11, X9, X8
     8d8:				07100000	MOVI 		X8, #0
     8dc:				070c2700	MOVI 		X6, #9984
     8e0:				07912800	MOVK 		X8, #10240, #2
     8e4:				07120000	MOVI 		X9, #0
     8e8:				02106c1f	INSERT 		X8, X6, #0, #31
     8ec:				070c2500	MOVI 		X6, #9472
     8f0:				07932600	MOVK 		X9, #9728, #2
     8f4:				07160000	MOVI 		X11, #0
     8f8:				02126c1f	INSERT 		X9, X6, #0, #31
     8fc:				070c2300	MOVI 		X6, #8960
     900:				07972400	MOVK 		X11, #9216, #2
     904:				07180000	MOVI 		X12, #0
     908:				02166c1f	INSERT 		X11, X6, #0, #31
     90c:				070c2100	MOVI 		X6, #8448
     910:				07992200	MOVK 		X12, #8704, #2
     914:				02186c1f	INSERT 		X12, X6, #0, #31
     918:				4318b4a0	PUSH_PB 	X12, X11, X9, X8
     91c:				07100000	MOVI 		X8, #0
     920:				070c2900	MOVI 		X6, #10496
     924:				07912a00	MOVK 		X8, #10752, #2
     928:				02106c1f	INSERT 		X8, X6, #0, #31
     92c:				070c2b00	MOVI 		X6, #11008
     930:				43106318	PUSH_PB 	X8, X6, X6, X6
     934:				020c0880	MOV		X6, PC
     938:				07100ae4	MOVI 		X8, #2788
     93c:				41400000	NOP
     940:				41400000	NOP
     944:				02d00202	SHLI.b64 	X8, #2
     948:				00108301	ADD.s64 	X8, X8, X6
     94c:			15e00f8515480000	VF 		X8, #124
     954:				070c0001	MOVI 		X6, #1
     958:				4000fed9	JUMPI 		#1212 <micro$local+0x4bc>
     95c:				07100000	MOVI 		X8, #0
     960:				000c030f	CMPN.EQ.s64	X6, X0, X6
     964:				07120010	MOVI 		X9, #16
     968:				0000541e	CMP.NE.s64	X5, X8
     96c:				4020004f	JUMPCI 		#2728 <micro$local+0xaa8>
     970:				0000049e	CMP.NE.s64	X0, X9
     974:				4020004d	JUMPCI 		#2728 <micro$local+0xaa8>
     978:				07120000	MOVI 		X9, #0
     97c:				07100300	MOVI 		X8, #768
     980:				07930400	MOVK 		X9, #1024, #2
     984:				07140000	MOVI 		X10, #0
     988:				02128c1f	INSERT 		X9, X8, #0, #31
     98c:				07100100	MOVI 		X8, #256
     990:				07950200	MOVK 		X10, #512, #2
     994:				02148c1f	INSERT 		X10, X8, #0, #31
     998:				07101000	MOVI 		X8, #4096
     99c:				07160000	MOVI 		X11, #0
     9a0:				02168c1f	INSERT 		X11, X8, #0, #31
     9a4:				07100000	MOVI 		X8, #0
     9a8:				07510002	MOVK 		X8, #2, #1
     9ac:				02104c0f	INSERT 		X8, X4, #0, #15
     9b0:				0718fffe	MOVI 		X12, #65534
     9b4:				02d00220	SHLI.b64 	X8, #32
     9b8:				07593fff	MOVK 		X12, #16383, #1
     9bc:				0210cc1f	INSERT 		X8, X12, #0, #31
     9c0:				4310b524	PUSH_PB 	X8, X11, X10, X9
     9c4:				07120000	MOVI 		X9, #0
     9c8:				07100b00	MOVI 		X8, #2816
     9cc:				07930c00	MOVK 		X9, #3072, #2
     9d0:				07140000	MOVI 		X10, #0
     9d4:				02128c1f	INSERT 		X9, X8, #0, #31
     9d8:				07100900	MOVI 		X8, #2304
     9dc:				07950a00	MOVK 		X10, #2560, #2
     9e0:				07160000	MOVI 		X11, #0
     9e4:				02148c1f	INSERT 		X10, X8, #0, #31
     9e8:				07100700	MOVI 		X8, #1792
     9ec:				07970800	MOVK 		X11, #2048, #2
     9f0:				07180000	MOVI 		X12, #0
     9f4:				02168c1f	INSERT 		X11, X8, #0, #31
     9f8:				07100500	MOVI 		X8, #1280
     9fc:				07990600	MOVK 		X12, #1536, #2
     a00:				02188c1f	INSERT 		X12, X8, #0, #31
     a04:				4318b524	PUSH_PB 	X12, X11, X10, X9
     a08:				07120000	MOVI 		X9, #0
     a0c:				07102300	MOVI 		X8, #8960
     a10:				07932400	MOVK 		X9, #9216, #2
     a14:				07140000	MOVI 		X10, #0
     a18:				02128c1f	INSERT 		X9, X8, #0, #31
     a1c:				07102100	MOVI 		X8, #8448
     a20:				07952200	MOVK 		X10, #8704, #2
     a24:				07160000	MOVI 		X11, #0
     a28:				02148c1f	INSERT 		X10, X8, #0, #31
     a2c:				07100f00	MOVI 		X8, #3840
     a30:				07972000	MOVK 		X11, #8192, #2
     a34:				07180000	MOVI 		X12, #0
     a38:				02168c1f	INSERT 		X11, X8, #0, #31
     a3c:				07100d00	MOVI 		X8, #3328
     a40:				07990e00	MOVK 		X12, #3584, #2
     a44:				02188c1f	INSERT 		X12, X8, #0, #31
     a48:				4318b524	PUSH_PB 	X12, X11, X10, X9
     a4c:				07120000	MOVI 		X9, #0
     a50:				07102900	MOVI 		X8, #10496
     a54:				07932a00	MOVK 		X9, #10752, #2
     a58:				07140000	MOVI 		X10, #0
     a5c:				02128c1f	INSERT 		X9, X8, #0, #31
     a60:				07102700	MOVI 		X8, #9984
     a64:				07952800	MOVK 		X10, #10240, #2
     a68:				07160000	MOVI 		X11, #0
     a6c:				02148c1f	INSERT 		X10, X8, #0, #31
     a70:				07102500	MOVI 		X8, #9472
     a74:				07972600	MOVK 		X11, #9728, #2
     a78:				02168c1f	INSERT 		X11, X8, #0, #31
     a7c:				4316a4a4	PUSH_PB 	X11, X10, X9, X9
     a80:				02100880	MOV		X8, PC
     a84:				07120a27	MOVI 		X9, #2599
     a88:				41400000	NOP
     a8c:				41400000	NOP
     a90:				02d20202	SHLI.b64 	X9, #2
     a94:				00129401	ADD.s64 	X9, X9, X8
     a98:			15e00d4515490000	VF 		X9, #106
     aa0:				07140001	MOVI 		X10, #1
     aa4:				4000fe86	JUMPI 		#1212 <micro$local+0x4bc>
     aa8:				07160001	MOVI 		X11, #1
     aac:				02104800	MOV 		X8, X4
     ab0:				0014558f	CMPN.EQ.s64	X10, X5, X11
     ab4:				02d00210	SHLI.b64 	X8, #16
     ab8:				0000559e	CMP.NE.s64	X5, X11
     abc:				4020001a	JUMPCI 		#2852 <micro$local+0xb24>
     ac0:				0000059e	CMP.NE.s64	X0, X11
     ac4:				40200018	JUMPCI 		#2852 <micro$local+0xb24>
     ac8:				071a0000	MOVI 		X13, #0
     acc:				07181000	MOVI 		X12, #4096
     ad0:				079b1100	MOVK 		X13, #4352, #2
     ad4:				07140000	MOVI 		X10, #0
     ad8:				07160000	MOVI 		X11, #0
     adc:				021acc1f	INSERT 		X13, X12, #0, #31
     ae0:				02188800	MOV 		X12, X8
     ae4:				07972000	MOVK 		X11, #8192, #2
     ae8:				0218ac0f	INSERT 		X12, X10, #0, #15
     aec:				0216ac1f	INSERT 		X11, X10, #0, #31
     af0:				02d80220	SHLI.b64 	X12, #32
     af4:				0714003e	MOVI 		X10, #62
     af8:				0218ac1f	INSERT 		X12, X10, #0, #31
     afc:				4318d5ac	PUSH_PB 	X12, X13, X11, X11
     b00:				02140880	MOV		X10, PC
     b04:				07160560	MOVI 		X11, #1376
     b08:				41400000	NOP
     b0c:				41400000	NOP
     b10:				02d60202	SHLI.b64 	X11, #2
     b14:				0016b501	ADD.s64 	X11, X11, X10
     b18:			15e001e5154b0000	VF 		X11, #15
     b20:				07140001	MOVI 		X10, #1
     b24:				07160002	MOVI 		X11, #2
     b28:				0000059e	CMP.NE.s64	X0, X11
     b2c:				4020001d	JUMPCI 		#2976 <micro$local+0xba0>
     b30:				07160000	MOVI 		X11, #0
     b34:				0000a58e	CMP.EQ.s64	X10, X11
     b38:				4020001a	JUMPCI 		#2976 <micro$local+0xba0>
     b3c:				071a0000	MOVI 		X13, #0
     b40:				071e0000	MOVI 		X15, #0
     b44:				07182000	MOVI 		X12, #8192
     b48:				079b2100	MOVK 		X13, #8448, #2
     b4c:				071c1000	MOVI 		X14, #4096
     b50:				079f1100	MOVK 		X15, #4352, #2
     b54:				021acc1f	INSERT 		X13, X12, #0, #31
     b58:				07180000	MOVI 		X12, #0
     b5c:				021eec1f	INSERT 		X15, X14, #0, #31
     b60:				021c8800	MOV 		X14, X8
     b64:				07990100	MOVK 		X12, #256, #2
     b68:				021cbc0f	INSERT 		X14, X11, #0, #15
     b6c:				0218bc1f	INSERT 		X12, X11, #0, #31
     b70:				02dc0220	SHLI.b64 	X14, #32
     b74:				071600fe	MOVI 		X11, #254
     b78:				021cbc1f	INSERT 		X14, X11, #0, #31
     b7c:				431cf634	PUSH_PB 	X14, X15, X12, X13
     b80:				02160880	MOV		X11, PC
     b84:				0718054f	MOVI 		X12, #1359
     b88:				41400000	NOP
     b8c:				41400000	NOP
     b90:				02d80202	SHLI.b64 	X12, #2
     b94:				0018c581	ADD.s64 	X12, X12, X11
     b98:			15e00325154c0000	VF 		X12, #25
     ba0:				07160003	MOVI 		X11, #3
     ba4:				0018059f	CMPN.NE.s64	X12, X0, X11
     ba8:				07160001	MOVI 		X11, #1
     bac:				00d6a58c	XOR.b64  	X11, X10, X11
     bb0:				00d8c58b	OR.b64  	X12, X12, X11
     bb4:				0216c900	MOV		CONDITION_FLAG, X12
     bb8:				40200020	JUMPCI 		#3128 <micro$local+0xc38>
     bbc:				071a0000	MOVI 		X13, #0
     bc0:				07200000	MOVI 		X16, #0
     bc4:				07180200	MOVI 		X12, #512
     bc8:				079b2000	MOVK 		X13, #8192, #2
     bcc:				071e1000	MOVI 		X15, #4096
     bd0:				07a11100	MOVK 		X16, #4352, #2
     bd4:				021acc1f	INSERT 		X13, X12, #0, #31
     bd8:				07180000	MOVI 		X12, #0
     bdc:				071c0000	MOVI 		X14, #0
     be0:				0220fc1f	INSERT 		X16, X15, #0, #31
     be4:				021e8800	MOV 		X15, X8
     be8:				079d0100	MOVK 		X14, #256, #2
     bec:				021ecc0f	INSERT 		X15, X12, #0, #15
     bf0:				021ccc1f	INSERT 		X14, X12, #0, #31
     bf4:				02de0220	SHLI.b64 	X15, #32
     bf8:				071803fe	MOVI 		X12, #1022
     bfc:				021ecc1f	INSERT 		X15, X12, #0, #31
     c00:				431f0734	PUSH_PB 	X15, X16, X14, X13
     c04:				071a0000	MOVI 		X13, #0
     c08:				07182100	MOVI 		X12, #8448
     c0c:				079b2200	MOVK 		X13, #8704, #2
     c10:				021acc1f	INSERT 		X13, X12, #0, #31
     c14:				431ad6b4	PUSH_PB 	X13, X13, X13, X13
     c18:				02180880	MOV		X12, PC
     c1c:				071a0542	MOVI 		X13, #1346
     c20:				41400000	NOP
     c24:				41400000	NOP
     c28:				02da0202	SHLI.b64 	X13, #2
     c2c:				001ad601	ADD.s64 	X13, X13, X12
     c30:			15e00465154d0000	VF 		X13, #35
     c38:				07180004	MOVI 		X12, #4
     c3c:				0018061f	CMPN.NE.s64	X12, X0, X12
     c40:				00d6c58b	OR.b64  	X11, X12, X11
     c44:				0216b900	MOV		CONDITION_FLAG, X11
     c48:				40200024	JUMPCI 		#3288 <micro$local+0xcd8>
     c4c:				07180000	MOVI 		X12, #0
     c50:				071e0000	MOVI 		X15, #0
     c54:				07160200	MOVI 		X11, #512
     c58:				07990300	MOVK 		X12, #768, #2
     c5c:				071c1000	MOVI 		X14, #4096
     c60:				079f1100	MOVK 		X15, #4352, #2
     c64:				0218bc1f	INSERT 		X12, X11, #0, #31
     c68:				07160000	MOVI 		X11, #0
     c6c:				071a0000	MOVI 		X13, #0
     c70:				021eec1f	INSERT 		X15, X14, #0, #31
     c74:				021c8800	MOV 		X14, X8
     c78:				079b0100	MOVK 		X13, #256, #2
     c7c:				021cbc0f	INSERT 		X14, X11, #0, #15
     c80:				021abc1f	INSERT 		X13, X11, #0, #31
     c84:				02dc0220	SHLI.b64 	X14, #32
     c88:				07160ffe	MOVI 		X11, #4094
     c8c:				021cbc1f	INSERT 		X14, X11, #0, #31
     c90:				431cf6b0	PUSH_PB 	X14, X15, X13, X12
     c94:				07180000	MOVI 		X12, #0
     c98:				07162200	MOVI 		X11, #8704
     c9c:				07992300	MOVK 		X12, #8960, #2
     ca0:				071a0000	MOVI 		X13, #0
     ca4:				0218bc1f	INSERT 		X12, X11, #0, #31
     ca8:				07162000	MOVI 		X11, #8192
     cac:				079b2100	MOVK 		X13, #8448, #2
     cb0:				021abc1f	INSERT 		X13, X11, #0, #31
     cb4:				431ac630	PUSH_PB 	X13, X12, X12, X12
     cb8:				02160880	MOV		X11, PC
     cbc:				0718053d	MOVI 		X12, #1341
     cc0:				41400000	NOP
     cc4:				41400000	NOP
     cc8:				02d80202	SHLI.b64 	X12, #2
     ccc:				0018c581	ADD.s64 	X12, X12, X11
     cd0:			15e005a5154c0000	VF 		X12, #45
     cd8:				07160005	MOVI 		X11, #5
     cdc:				0018059f	CMPN.NE.s64	X12, X0, X11
     ce0:				07160001	MOVI 		X11, #1
     ce4:				00d6a58c	XOR.b64  	X11, X10, X11
     ce8:				00d8c58b	OR.b64  	X12, X12, X11
     cec:				0216c900	MOV		CONDITION_FLAG, X12
     cf0:				40200028	JUMPCI 		#3472 <micro$local+0xd90>
     cf4:				071a0000	MOVI 		X13, #0
     cf8:				07200000	MOVI 		X16, #0
     cfc:				07180200	MOVI 		X12, #512
     d00:				079b0300	MOVK 		X13, #768, #2
     d04:				071e1000	MOVI 		X15, #4096
     d08:				07a11100	MOVK 		X16, #4352, #2
     d0c:				021acc1f	INSERT 		X13, X12, #0, #31
     d10:				07180000	MOVI 		X12, #0
     d14:				071c0000	MOVI 		X14, #0
     d18:				0220fc1f	INSERT 		X16, X15, #0, #31
     d1c:				021e8800	MOV 		X15, X8
     d20:				079d0100	MOVK 		X14, #256, #2
     d24:				021ecc0f	INSERT 		X15, X12, #0, #15
     d28:				021ccc1f	INSERT 		X14, X12, #0, #31
     d2c:				02de0220	SHLI.b64 	X15, #32
     d30:				07183ffe	MOVI 		X12, #16382
     d34:				021ecc1f	INSERT 		X15, X12, #0, #31
     d38:				431f0734	PUSH_PB 	X15, X16, X14, X13
     d3c:				071a0000	MOVI 		X13, #0
     d40:				07182300	MOVI 		X12, #8960
     d44:				079b2400	MOVK 		X13, #9216, #2
     d48:				071c0000	MOVI 		X14, #0
     d4c:				021acc1f	INSERT 		X13, X12, #0, #31
     d50:				07182100	MOVI 		X12, #8448
     d54:				079d2200	MOVK 		X14, #8704, #2
     d58:				071e0000	MOVI 		X15, #0
     d5c:				021ccc1f	INSERT 		X14, X12, #0, #31
     d60:				07180400	MOVI 		X12, #1024
     d64:				079f2000	MOVK 		X15, #8192, #2
     d68:				021ecc1f	INSERT 		X15, X12, #0, #31
     d6c:				431ee6b4	PUSH_PB 	X15, X14, X13, X13
     d70:				02180880	MOV		X12, PC
     d74:				071a053c	MOVI 		X13, #1340
     d78:				41400000	NOP
     d7c:				41400000	NOP
     d80:				02da0202	SHLI.b64 	X13, #2
     d84:				001ad601	ADD.s64 	X13, X13, X12
     d88:			15e006e5154d0000	VF 		X13, #55
     d90:				07180006	MOVI 		X12, #6
     d94:				0018061f	CMPN.NE.s64	X12, X0, X12
     d98:				00d6c58b	OR.b64  	X11, X12, X11
     d9c:				0216b900	MOV		CONDITION_FLAG, X11
     da0:				4020002c	JUMPCI 		#3664 <micro$local+0xe50>
     da4:				07180000	MOVI 		X12, #0
     da8:				071e0000	MOVI 		X15, #0
     dac:				07160200	MOVI 		X11, #512
     db0:				07990300	MOVK 		X12, #768, #2
     db4:				071c1000	MOVI 		X14, #4096
     db8:				079f1100	MOVK 		X15, #4352, #2
     dbc:				0218bc1f	INSERT 		X12, X11, #0, #31
     dc0:				07160000	MOVI 		X11, #0
     dc4:				071a0000	MOVI 		X13, #0
     dc8:				021eec1f	INSERT 		X15, X14, #0, #31
     dcc:				021c8800	MOV 		X14, X8
     dd0:				079b0100	MOVK 		X13, #256, #2
     dd4:				021cbc0f	INSERT 		X14, X11, #0, #15
     dd8:				021abc1f	INSERT 		X13, X11, #0, #31
     ddc:				02dc0220	SHLI.b64 	X14, #32
     de0:				0716fffe	MOVI 		X11, #65534
     de4:				021cbc1f	INSERT 		X14, X11, #0, #31
     de8:				431cf6b0	PUSH_PB 	X14, X15, X13, X12
     dec:				07180000	MOVI 		X12, #0
     df0:				07162400	MOVI 		X11, #9216
     df4:				07992500	MOVK 		X12, #9472, #2
     df8:				071a0000	MOVI 		X13, #0
     dfc:				0218bc1f	INSERT 		X12, X11, #0, #31
     e00:				07162200	MOVI 		X11, #8704
     e04:				079b2300	MOVK 		X13, #8960, #2
     e08:				071c0000	MOVI 		X14, #0
     e0c:				021abc1f	INSERT 		X13, X11, #0, #31
     e10:				07162000	MOVI 		X11, #8192
     e14:				079d2100	MOVK 		X14, #8448, #2
     e18:				071e0000	MOVI 		X15, #0
     e1c:				021cbc1f	INSERT 		X14, X11, #0, #31
     e20:				07160400	MOVI 		X11, #1024
     e24:				079f0500	MOVK 		X15, #1280, #2
     e28:				021ebc1f	INSERT 		X15, X11, #0, #31
     e2c:				431ee6b0	PUSH_PB 	X15, X14, X13, X12
     e30:				02160880	MOV		X11, PC
     e34:				07180543	MOVI 		X12, #1347
     e38:				41400000	NOP
     e3c:				41400000	NOP
     e40:				02d80202	SHLI.b64 	X12, #2
     e44:				0018c581	ADD.s64 	X12, X12, X11
     e48:			15e00825154c0000	VF 		X12, #65
     e50:				07160008	MOVI 		X11, #8
     e54:				0018059f	CMPN.NE.s64	X12, X0, X11
     e58:				07160001	MOVI 		X11, #1
     e5c:				00d6a58c	XOR.b64  	X11, X10, X11
     e60:				00d8c58b	OR.b64  	X12, X12, X11
     e64:				0216c900	MOV		CONDITION_FLAG, X12
     e68:				40200036	JUMPCI 		#3904 <micro$local+0xf40>
     e6c:				071a0000	MOVI 		X13, #0
     e70:				07200000	MOVI 		X16, #0
     e74:				07180200	MOVI 		X12, #512
     e78:				079b0300	MOVK 		X13, #768, #2
     e7c:				071c0000	MOVI 		X14, #0
     e80:				071e1000	MOVI 		X15, #4096
     e84:				07a11100	MOVK 		X16, #4352, #2
     e88:				021acc1f	INSERT 		X13, X12, #0, #31
     e8c:				07180000	MOVI 		X12, #0
     e90:				079d0100	MOVK 		X14, #256, #2
     e94:				0220fc1f	INSERT 		X16, X15, #0, #31
     e98:				021e8800	MOV 		X15, X8
     e9c:				021ccc1f	INSERT 		X14, X12, #0, #31
     ea0:				021ecc0f	INSERT 		X15, X12, #0, #15
     ea4:				0718fffe	MOVI 		X12, #65534
     ea8:				02de0220	SHLI.b64 	X15, #32
     eac:				0759000f	MOVK 		X12, #15, #1
     eb0:				021ecc1f	INSERT 		X15, X12, #0, #31
     eb4:				431f0734	PUSH_PB 	X15, X16, X14, X13
     eb8:				071a0000	MOVI 		X13, #0
     ebc:				07182200	MOVI 		X12, #8704
     ec0:				079b2300	MOVK 		X13, #8960, #2
     ec4:				071c0000	MOVI 		X14, #0
     ec8:				021acc1f	INSERT 		X13, X12, #0, #31
     ecc:				07182000	MOVI 		X12, #8192
     ed0:				079d2100	MOVK 		X14, #8448, #2
     ed4:				071e0000	MOVI 		X15, #0
     ed8:				021ccc1f	INSERT 		X14, X12, #0, #31
     edc:				07180600	MOVI 		X12, #1536
     ee0:				079f0700	MOVK 		X15, #1792, #2
     ee4:				07200000	MOVI 		X16, #0
     ee8:				021ecc1f	INSERT 		X15, X12, #0, #31
     eec:				07180400	MOVI 		X12, #1024
     ef0:				07a10500	MOVK 		X16, #1280, #2
     ef4:				0220cc1f	INSERT 		X16, X12, #0, #31
     ef8:				4320f734	PUSH_PB 	X16, X15, X14, X13
     efc:				071a0000	MOVI 		X13, #0
     f00:				07182600	MOVI 		X12, #9728
     f04:				079b2700	MOVK 		X13, #9984, #2
     f08:				071c0000	MOVI 		X14, #0
     f0c:				021acc1f	INSERT 		X13, X12, #0, #31
     f10:				07182400	MOVI 		X12, #9216
     f14:				079d2500	MOVK 		X14, #9472, #2
     f18:				021ccc1f	INSERT 		X14, X12, #0, #31
     f1c:				431cd6b4	PUSH_PB 	X14, X13, X13, X13
     f20:				02180880	MOV		X12, PC
     f24:				071a0548	MOVI 		X13, #1352
     f28:				41400000	NOP
     f2c:				41400000	NOP
     f30:				02da0202	SHLI.b64 	X13, #2
     f34:				001ad601	ADD.s64 	X13, X13, X12
     f38:			15e00aa5154d0000	VF 		X13, #85
     f40:				0718000c	MOVI 		X12, #12
     f44:				0018061f	CMPN.NE.s64	X12, X0, X12
     f48:				00d6c58b	OR.b64  	X11, X12, X11
     f4c:				0216b900	MOV		CONDITION_FLAG, X11
     f50:				40200047	JUMPCI 		#4204 <micro$local+0x106c>
     f54:				07180000	MOVI 		X12, #0
     f58:				071e0000	MOVI 		X15, #0
     f5c:				07160200	MOVI 		X11, #512
     f60:				07990300	MOVK 		X12, #768, #2
     f64:				071a0000	MOVI 		X13, #0
     f68:				071c1000	MOVI 		X14, #4096
     f6c:				079f1100	MOVK 		X15, #4352, #2
     f70:				0218bc1f	INSERT 		X12, X11, #0, #31
     f74:				07160000	MOVI 		X11, #0
     f78:				079b0100	MOVK 		X13, #256, #2
     f7c:				021eec1f	INSERT 		X15, X14, #0, #31
     f80:				021c8800	MOV 		X14, X8
     f84:				021abc1f	INSERT 		X13, X11, #0, #31
     f88:				021cbc0f	INSERT 		X14, X11, #0, #15
     f8c:				0716fffe	MOVI 		X11, #65534
     f90:				02dc0220	SHLI.b64 	X14, #32
     f94:				07570fff	MOVK 		X11, #4095, #1
     f98:				021cbc1f	INSERT 		X14, X11, #0, #31
     f9c:				431cf6b0	PUSH_PB 	X14, X15, X13, X12
     fa0:				07180000	MOVI 		X12, #0
     fa4:				07160a00	MOVI 		X11, #2560
     fa8:				07990b00	MOVK 		X12, #2816, #2
     fac:				071a0000	MOVI 		X13, #0
     fb0:				0218bc1f	INSERT 		X12, X11, #0, #31
     fb4:				07160800	MOVI 		X11, #2048
     fb8:				079b0900	MOVK 		X13, #2304, #2
     fbc:				071c0000	MOVI 		X14, #0
     fc0:				021abc1f	INSERT 		X13, X11, #0, #31
     fc4:				07160600	MOVI 		X11, #1536
     fc8:				079d0700	MOVK 		X14, #1792, #2
     fcc:				071e0000	MOVI 		X15, #0
     fd0:				021cbc1f	INSERT 		X14, X11, #0, #31
     fd4:				07160400	MOVI 		X11, #1024
     fd8:				079f0500	MOVK 		X15, #1280, #2
     fdc:				021ebc1f	INSERT 		X15, X11, #0, #31
     fe0:				431ee6b0	PUSH_PB 	X15, X14, X13, X12
     fe4:				07180000	MOVI 		X12, #0
     fe8:				07162600	MOVI 		X11, #9728
     fec:				07992700	MOVK 		X12, #9984, #2
     ff0:				071a0000	MOVI 		X13, #0
     ff4:				0218bc1f	INSERT 		X12, X11, #0, #31
     ff8:				07162400	MOVI 		X11, #9216
     ffc:				079b2500	MOVK 		X13, #9472, #2
    1000:				071c0000	MOVI 		X14, #0
    1004:				021abc1f	INSERT 		X13, X11, #0, #31
    1008:				07162200	MOVI 		X11, #8704
    100c:				079d2300	MOVK 		X14, #8960, #2
    1010:				071e0000	MOVI 		X15, #0
    1014:				021cbc1f	INSERT 		X14, X11, #0, #31
    1018:				07162000	MOVI 		X11, #8192
    101c:				079f2100	MOVK 		X15, #8448, #2
    1020:				021ebc1f	INSERT 		X15, X11, #0, #31
    1024:				431ee6b0	PUSH_PB 	X15, X14, X13, X12
    1028:				07180000	MOVI 		X12, #0
    102c:				07162a00	MOVI 		X11, #10752
    1030:				07992b00	MOVK 		X12, #11008, #2
    1034:				071a0000	MOVI 		X13, #0
    1038:				0218bc1f	INSERT 		X12, X11, #0, #31
    103c:				07162800	MOVI 		X11, #10240
    1040:				079b2900	MOVK 		X13, #10496, #2
    1044:				021abc1f	INSERT 		X13, X11, #0, #31
    1048:				431ac630	PUSH_PB 	X13, X12, X12, X12
    104c:				02160880	MOV		X11, PC
    1050:				07180552	MOVI 		X12, #1362
    1054:				41400000	NOP
    1058:				41400000	NOP
    105c:				02d80202	SHLI.b64 	X12, #2
    1060:				0018c581	ADD.s64 	X12, X12, X11
    1064:			15e00fa5154c0000	VF 		X12, #125
    106c:				07160010	MOVI 		X11, #16
    1070:				07180001	MOVI 		X12, #1
    1074:				0016059f	CMPN.NE.s64	X11, X0, X11
    1078:				00d4a60c	XOR.b64  	X10, X10, X12
    107c:				00d4b50b	OR.b64  	X10, X11, X10
    1080:				0216a900	MOV		CONDITION_FLAG, X10
    1084:				4020004c	JUMPCI 		#4532 <micro$local+0x11b4>
    1088:				07160000	MOVI 		X11, #0
    108c:				07140200	MOVI 		X10, #512
    1090:				07970300	MOVK 		X11, #768, #2
    1094:				07180000	MOVI 		X12, #0
    1098:				0216ac1f	INSERT 		X11, X10, #0, #31
    109c:				07140000	MOVI 		X10, #0
    10a0:				07990100	MOVK 		X12, #256, #2
    10a4:				071a0000	MOVI 		X13, #0
    10a8:				0218ac1f	INSERT 		X12, X10, #0, #31
    10ac:				07141000	MOVI 		X10, #4096
    10b0:				079b1100	MOVK 		X13, #4352, #2
    10b4:				021aac1f	INSERT 		X13, X10, #0, #31
    10b8:				07140000	MOVI 		X10, #0
    10bc:				07550002	MOVK 		X10, #2, #1
    10c0:				02144c0f	INSERT 		X10, X4, #0, #15
    10c4:				071cfffe	MOVI 		X14, #65534
    10c8:				02d40220	SHLI.b64 	X10, #32
    10cc:				075d3fff	MOVK 		X14, #16383, #1
    10d0:				0214ec1f	INSERT 		X10, X14, #0, #31
    10d4:				4314d62c	PUSH_PB 	X10, X13, X12, X11
    10d8:				07160000	MOVI 		X11, #0
    10dc:				07140a00	MOVI 		X10, #2560
    10e0:				07970b00	MOVK 		X11, #2816, #2
    10e4:				07180000	MOVI 		X12, #0
    10e8:				0216ac1f	INSERT 		X11, X10, #0, #31
    10ec:				07140800	MOVI 		X10, #2048
    10f0:				07990900	MOVK 		X12, #2304, #2
    10f4:				071a0000	MOVI 		X13, #0
    10f8:				0218ac1f	INSERT 		X12, X10, #0, #31
    10fc:				07140600	MOVI 		X10, #1536
    1100:				079b0700	MOVK 		X13, #1792, #2
    1104:				071c0000	MOVI 		X14, #0
    1108:				021aac1f	INSERT 		X13, X10, #0, #31
    110c:				07140400	MOVI 		X10, #1024
    1110:				079d0500	MOVK 		X14, #1280, #2
    1114:				021cac1f	INSERT 		X14, X10, #0, #31
    1118:				431cd62c	PUSH_PB 	X14, X13, X12, X11
    111c:				07160000	MOVI 		X11, #0
    1120:				07142200	MOVI 		X10, #8704
    1124:				07972300	MOVK 		X11, #8960, #2
    1128:				07180000	MOVI 		X12, #0
    112c:				0216ac1f	INSERT 		X11, X10, #0, #31
    1130:				07142000	MOVI 		X10, #8192
    1134:				07992100	MOVK 		X12, #8448, #2
    1138:				071a0000	MOVI 		X13, #0
    113c:				0218ac1f	INSERT 		X12, X10, #0, #31
    1140:				07140e00	MOVI 		X10, #3584
    1144:				079b0f00	MOVK 		X13, #3840, #2
    1148:				071c0000	MOVI 		X14, #0
    114c:				021aac1f	INSERT 		X13, X10, #0, #31
    1150:				07140c00	MOVI 		X10, #3072
    1154:				079d0d00	MOVK 		X14, #3328, #2
    1158:				021cac1f	INSERT 		X14, X10, #0, #31
    115c:				431cd62c	PUSH_PB 	X14, X13, X12, X11
    1160:				07160000	MOVI 		X11, #0
    1164:				07142800	MOVI 		X10, #10240
    1168:				07972900	MOVK 		X11, #10496, #2
    116c:				07180000	MOVI 		X12, #0
    1170:				0216ac1f	INSERT 		X11, X10, #0, #31
    1174:				07142600	MOVI 		X10, #9728
    1178:				07992700	MOVK 		X12, #9984, #2
    117c:				071a0000	MOVI 		X13, #0
    1180:				0218ac1f	INSERT 		X12, X10, #0, #31
    1184:				07142400	MOVI 		X10, #9216
    1188:				079b2500	MOVK 		X13, #9472, #2
    118c:				021aac1f	INSERT 		X13, X10, #0, #31
    1190:				431ac5ac	PUSH_PB 	X13, X12, X11, X11
    1194:				02140880	MOV		X10, PC
    1198:				0716057d	MOVI 		X11, #1405
    119c:				41400000	NOP
    11a0:				41400000	NOP
    11a4:				02d60202	SHLI.b64 	X11, #2
    11a8:				0016b501	ADD.s64 	X11, X11, X10
    11ac:			15e00d85154b0000	VF 		X11, #108
    11b4:				07140002	MOVI 		X10, #2
    11b8:				0016550f	CMPN.EQ.s64	X11, X5, X10
    11bc:				0000551e	CMP.NE.s64	X5, X10
    11c0:				40200017	JUMPCI 		#4636 <micro$local+0x121c>
    11c4:				07180001	MOVI 		X12, #1
    11c8:				0000061e	CMP.NE.s64	X0, X12
    11cc:				40200014	JUMPCI 		#4636 <micro$local+0x121c>
    11d0:				07180000	MOVI 		X12, #0
    11d4:				021a8800	MOV 		X13, X8
    11d8:				07161100	MOVI 		X11, #4352
    11dc:				021acc0f	INSERT 		X13, X12, #0, #15
    11e0:				0218bc1f	INSERT 		X12, X11, #0, #31
    11e4:				02da0220	SHLI.b64 	X13, #32
    11e8:				0716001e	MOVI 		X11, #30
    11ec:				021abc1f	INSERT 		X13, X11, #0, #31
    11f0:				07162000	MOVI 		X11, #8192
    11f4:				431ac5ac	PUSH_PB 	X13, X12, X11, X11
    11f8:				02160880	MOV		X11, PC
    11fc:				071805d0	MOVI 		X12, #1488
    1200:				41400000	NOP
    1204:				41400000	NOP
    1208:				02d80202	SHLI.b64 	X12, #2
    120c:				0018c581	ADD.s64 	X12, X12, X11
    1210:			15e001c5154c0000	VF 		X12, #14
    1218:				07160001	MOVI 		X11, #1
    121c:				0000051e	CMP.NE.s64	X0, X10
    1220:				40200019	JUMPCI 		#4740 <micro$local+0x1284>
    1224:				07140000	MOVI 		X10, #0
    1228:				0000b50e	CMP.EQ.s64	X11, X10
    122c:				40200016	JUMPCI 		#4740 <micro$local+0x1284>
    1230:				071a0000	MOVI 		X13, #0
    1234:				07180100	MOVI 		X12, #256
    1238:				079b2000	MOVK 		X13, #8192, #2
    123c:				021c8800	MOV 		X14, X8
    1240:				021acc1f	INSERT 		X13, X12, #0, #31
    1244:				07181100	MOVI 		X12, #4352
    1248:				021cac0f	INSERT 		X14, X10, #0, #15
    124c:				0214cc1f	INSERT 		X10, X12, #0, #31
    1250:				02dc0220	SHLI.b64 	X14, #32
    1254:				0718007e	MOVI 		X12, #126
    1258:				021ccc1f	INSERT 		X14, X12, #0, #31
    125c:				07182100	MOVI 		X12, #8448
    1260:				431ca6b0	PUSH_PB 	X14, X10, X13, X12
    1264:				02140880	MOV		X10, PC
    1268:				071805c3	MOVI 		X12, #1475
    126c:				41400000	NOP
    1270:				41400000	NOP
    1274:				02d80202	SHLI.b64 	X12, #2
    1278:				0018c501	ADD.s64 	X12, X12, X10
    127c:			15e00305154c0000	VF 		X12, #24
    1284:				07140003	MOVI 		X10, #3
    1288:				0018051f	CMPN.NE.s64	X12, X0, X10
    128c:				07140001	MOVI 		X10, #1
    1290:				00d4b50c	XOR.b64  	X10, X11, X10
    1294:				00d8c50b	OR.b64  	X12, X12, X10
    1298:				0216c900	MOV		CONDITION_FLAG, X12
    129c:				4020001c	JUMPCI 		#4876 <micro$local+0x130c>
    12a0:				071a0000	MOVI 		X13, #0
    12a4:				07182000	MOVI 		X12, #8192
    12a8:				079b2100	MOVK 		X13, #8448, #2
    12ac:				071c0000	MOVI 		X14, #0
    12b0:				021acc1f	INSERT 		X13, X12, #0, #31
    12b4:				07180100	MOVI 		X12, #256
    12b8:				079d0200	MOVK 		X14, #512, #2
    12bc:				071e0000	MOVI 		X15, #0
    12c0:				02208800	MOV 		X16, X8
    12c4:				021ccc1f	INSERT 		X14, X12, #0, #31
    12c8:				07181100	MOVI 		X12, #4352
    12cc:				0220fc0f	INSERT 		X16, X15, #0, #15
    12d0:				021ecc1f	INSERT 		X15, X12, #0, #31
    12d4:				02e00220	SHLI.b64 	X16, #32
    12d8:				071801fe	MOVI 		X12, #510
    12dc:				0220cc1f	INSERT 		X16, X12, #0, #31
    12e0:				07182200	MOVI 		X12, #8704
    12e4:				4320f734	PUSH_PB 	X16, X15, X14, X13
    12e8:				4318c630	PUSH_PB 	X12, X12, X12, X12
    12ec:				02180880	MOV		X12, PC
    12f0:				071a05b9	MOVI 		X13, #1465
    12f4:				41400000	NOP
    12f8:				41400000	NOP
    12fc:				02da0202	SHLI.b64 	X13, #2
    1300:				001ad601	ADD.s64 	X13, X13, X12
    1304:			15e00445154d0000	VF 		X13, #34
    130c:				07180004	MOVI 		X12, #4
    1310:				0018061f	CMPN.NE.s64	X12, X0, X12
    1314:				00d4c50b	OR.b64  	X10, X12, X10
    1318:				0216a900	MOV		CONDITION_FLAG, X10
    131c:				40200020	JUMPCI 		#5020 <micro$local+0x139c>
    1320:				07180000	MOVI 		X12, #0
    1324:				07140300	MOVI 		X10, #768
    1328:				07992000	MOVK 		X12, #8192, #2
    132c:				071a0000	MOVI 		X13, #0
    1330:				0218ac1f	INSERT 		X12, X10, #0, #31
    1334:				07140100	MOVI 		X10, #256
    1338:				079b0200	MOVK 		X13, #512, #2
    133c:				071c0000	MOVI 		X14, #0
    1340:				021e8800	MOV 		X15, X8
    1344:				021aac1f	INSERT 		X13, X10, #0, #31
    1348:				07141100	MOVI 		X10, #4352
    134c:				021eec0f	INSERT 		X15, X14, #0, #15
    1350:				021cac1f	INSERT 		X14, X10, #0, #31
    1354:				02de0220	SHLI.b64 	X15, #32
    1358:				071407fe	MOVI 		X10, #2046
    135c:				021eac1f	INSERT 		X15, X10, #0, #31
    1360:				431ee6b0	PUSH_PB 	X15, X14, X13, X12
    1364:				07180000	MOVI 		X12, #0
    1368:				07142100	MOVI 		X10, #8448
    136c:				07992200	MOVK 		X12, #8704, #2
    1370:				0218ac1f	INSERT 		X12, X10, #0, #31
    1374:				07142300	MOVI 		X10, #8960
    1378:				4318a528	PUSH_PB 	X12, X10, X10, X10
    137c:				02140880	MOV		X10, PC
    1380:				071805b7	MOVI 		X12, #1463
    1384:				41400000	NOP
    1388:				41400000	NOP
    138c:				02d80202	SHLI.b64 	X12, #2
    1390:				0018c501	ADD.s64 	X12, X12, X10
    1394:			15e00585154c0000	VF 		X12, #44
    139c:				07140005	MOVI 		X10, #5
    13a0:				0018051f	CMPN.NE.s64	X12, X0, X10
    13a4:				07140001	MOVI 		X10, #1
    13a8:				00d4b50c	XOR.b64  	X10, X11, X10
    13ac:				00d8c50b	OR.b64  	X12, X12, X10
    13b0:				0216c900	MOV		CONDITION_FLAG, X12
    13b4:				40200024	JUMPCI 		#5188 <micro$local+0x1444>
    13b8:				071a0000	MOVI 		X13, #0
    13bc:				07180300	MOVI 		X12, #768
    13c0:				079b0400	MOVK 		X13, #1024, #2
    13c4:				071c0000	MOVI 		X14, #0
    13c8:				021acc1f	INSERT 		X13, X12, #0, #31
    13cc:				07180100	MOVI 		X12, #256
    13d0:				079d0200	MOVK 		X14, #512, #2
    13d4:				071e0000	MOVI 		X15, #0
    13d8:				02208800	MOV 		X16, X8
    13dc:				021ccc1f	INSERT 		X14, X12, #0, #31
    13e0:				07181100	MOVI 		X12, #4352
    13e4:				0220fc0f	INSERT 		X16, X15, #0, #15
    13e8:				021ecc1f	INSERT 		X15, X12, #0, #31
    13ec:				02e00220	SHLI.b64 	X16, #32
    13f0:				07181ffe	MOVI 		X12, #8190
    13f4:				0220cc1f	INSERT 		X16, X12, #0, #31
    13f8:				4320f734	PUSH_PB 	X16, X15, X14, X13
    13fc:				071a0000	MOVI 		X13, #0
    1400:				07182200	MOVI 		X12, #8704
    1404:				079b2300	MOVK 		X13, #8960, #2
    1408:				071c0000	MOVI 		X14, #0
    140c:				021acc1f	INSERT 		X13, X12, #0, #31
    1410:				07182000	MOVI 		X12, #8192
    1414:				079d2100	MOVK 		X14, #8448, #2
    1418:				021ccc1f	INSERT 		X14, X12, #0, #31
    141c:				07182400	MOVI 		X12, #9216
    1420:				431cd630	PUSH_PB 	X14, X13, X12, X12
    1424:				02180880	MOV		X12, PC
    1428:				071a05b9	MOVI 		X13, #1465
    142c:				41400000	NOP
    1430:				41400000	NOP
    1434:				02da0202	SHLI.b64 	X13, #2
    1438:				001ad601	ADD.s64 	X13, X13, X12
    143c:			15e006c5154d0000	VF 		X13, #54
    1444:				07180006	MOVI 		X12, #6
    1448:				0018061f	CMPN.NE.s64	X12, X0, X12
    144c:				00d4c50b	OR.b64  	X10, X12, X10
    1450:				0216a900	MOV		CONDITION_FLAG, X10
    1454:				40200028	JUMPCI 		#5364 <micro$local+0x14f4>
    1458:				07180000	MOVI 		X12, #0
    145c:				07140300	MOVI 		X10, #768
    1460:				07990400	MOVK 		X12, #1024, #2
    1464:				071a0000	MOVI 		X13, #0
    1468:				0218ac1f	INSERT 		X12, X10, #0, #31
    146c:				07140100	MOVI 		X10, #256
    1470:				079b0200	MOVK 		X13, #512, #2
    1474:				071c0000	MOVI 		X14, #0
    1478:				021e8800	MOV 		X15, X8
    147c:				021aac1f	INSERT 		X13, X10, #0, #31
    1480:				07141100	MOVI 		X10, #4352
    1484:				021eec0f	INSERT 		X15, X14, #0, #15
    1488:				021cac1f	INSERT 		X14, X10, #0, #31
    148c:				02de0220	SHLI.b64 	X15, #32
    1490:				07147ffe	MOVI 		X10, #32766
    1494:				021eac1f	INSERT 		X15, X10, #0, #31
    1498:				431ee6b0	PUSH_PB 	X15, X14, X13, X12
    149c:				07180000	MOVI 		X12, #0
    14a0:				07142300	MOVI 		X10, #8960
    14a4:				07992400	MOVK 		X12, #9216, #2
    14a8:				071a0000	MOVI 		X13, #0
    14ac:				0218ac1f	INSERT 		X12, X10, #0, #31
    14b0:				07142100	MOVI 		X10, #8448
    14b4:				079b2200	MOVK 		X13, #8704, #2
    14b8:				071c0000	MOVI 		X14, #0
    14bc:				021aac1f	INSERT 		X13, X10, #0, #31
    14c0:				07140500	MOVI 		X10, #1280
    14c4:				079d2000	MOVK 		X14, #8192, #2
    14c8:				021cac1f	INSERT 		X14, X10, #0, #31
    14cc:				07142500	MOVI 		X10, #9472
    14d0:				431cd628	PUSH_PB 	X14, X13, X12, X10
    14d4:				02140880	MOV		X10, PC
    14d8:				071805c3	MOVI 		X12, #1475
    14dc:				41400000	NOP
    14e0:				41400000	NOP
    14e4:				02d80202	SHLI.b64 	X12, #2
    14e8:				0018c501	ADD.s64 	X12, X12, X10
    14ec:			15e00805154c0000	VF 		X12, #64
    14f4:				07140008	MOVI 		X10, #8
    14f8:				0018051f	CMPN.NE.s64	X12, X0, X10
    14fc:				07140001	MOVI 		X10, #1
    1500:				00d4b50c	XOR.b64  	X10, X11, X10
    1504:				00d8c50b	OR.b64  	X12, X12, X10
    1508:				0216c900	MOV		CONDITION_FLAG, X12
    150c:				40200032	JUMPCI 		#5588 <micro$local+0x15d4>
    1510:				071a0000	MOVI 		X13, #0
    1514:				07180300	MOVI 		X12, #768
    1518:				079b0400	MOVK 		X13, #1024, #2
    151c:				071c0000	MOVI 		X14, #0
    1520:				021acc1f	INSERT 		X13, X12, #0, #31
    1524:				07180100	MOVI 		X12, #256
    1528:				079d0200	MOVK 		X14, #512, #2
    152c:				021ccc1f	INSERT 		X14, X12, #0, #31
    1530:				07181100	MOVI 		X12, #4352
    1534:				071e0000	MOVI 		X15, #0
    1538:				02208800	MOV 		X16, X8
    153c:				0220fc0f	INSERT 		X16, X15, #0, #15
    1540:				021ecc1f	INSERT 		X15, X12, #0, #31
    1544:				0718fffe	MOVI 		X12, #65534
    1548:				02e00220	SHLI.b64 	X16, #32
    154c:				07590007	MOVK 		X12, #7, #1
    1550:				0220cc1f	INSERT 		X16, X12, #0, #31
    1554:				4320f734	PUSH_PB 	X16, X15, X14, X13
    1558:				071a0000	MOVI 		X13, #0
    155c:				07182300	MOVI 		X12, #8960
    1560:				079b2400	MOVK 		X13, #9216, #2
    1564:				071c0000	MOVI 		X14, #0
    1568:				021acc1f	INSERT 		X13, X12, #0, #31
    156c:				07182100	MOVI 		X12, #8448
    1570:				079d2200	MOVK 		X14, #8704, #2
    1574:				071e0000	MOVI 		X15, #0
    1578:				021ccc1f	INSERT 		X14, X12, #0, #31
    157c:				07180700	MOVI 		X12, #1792
    1580:				079f2000	MOVK 		X15, #8192, #2
    1584:				07200000	MOVI 		X16, #0
    1588:				021ecc1f	INSERT 		X15, X12, #0, #31
    158c:				07180500	MOVI 		X12, #1280
    1590:				07a10600	MOVK 		X16, #1536, #2
    1594:				0220cc1f	INSERT 		X16, X12, #0, #31
    1598:				4320f734	PUSH_PB 	X16, X15, X14, X13
    159c:				071a0000	MOVI 		X13, #0
    15a0:				07182500	MOVI 		X12, #9472
    15a4:				079b2600	MOVK 		X13, #9728, #2
    15a8:				021acc1f	INSERT 		X13, X12, #0, #31
    15ac:				07182700	MOVI 		X12, #9984
    15b0:				431ac630	PUSH_PB 	X13, X12, X12, X12
    15b4:				02180880	MOV		X12, PC
    15b8:				071a05cb	MOVI 		X13, #1483
    15bc:				41400000	NOP
    15c0:				41400000	NOP
    15c4:				02da0202	SHLI.b64 	X13, #2
    15c8:				001ad601	ADD.s64 	X13, X13, X12
    15cc:			15e00a85154d0000	VF 		X13, #84
    15d4:				0718000c	MOVI 		X12, #12
    15d8:				0018061f	CMPN.NE.s64	X12, X0, X12
    15dc:				00d4c50b	OR.b64  	X10, X12, X10
    15e0:				0216a900	MOV		CONDITION_FLAG, X10
    15e4:				40200043	JUMPCI 		#5872 <micro$local+0x16f0>
    15e8:				07180000	MOVI 		X12, #0
    15ec:				07140300	MOVI 		X10, #768
    15f0:				07990400	MOVK 		X12, #1024, #2
    15f4:				071a0000	MOVI 		X13, #0
    15f8:				0218ac1f	INSERT 		X12, X10, #0, #31
    15fc:				07140100	MOVI 		X10, #256
    1600:				079b0200	MOVK 		X13, #512, #2
    1604:				021aac1f	INSERT 		X13, X10, #0, #31
    1608:				07141100	MOVI 		X10, #4352
    160c:				071c0000	MOVI 		X14, #0
    1610:				021e8800	MOV 		X15, X8
    1614:				021eec0f	INSERT 		X15, X14, #0, #15
    1618:				021cac1f	INSERT 		X14, X10, #0, #31
    161c:				0714fffe	MOVI 		X10, #65534
    1620:				02de0220	SHLI.b64 	X15, #32
    1624:				075507ff	MOVK 		X10, #2047, #1
    1628:				021eac1f	INSERT 		X15, X10, #0, #31
    162c:				431ee6b0	PUSH_PB 	X15, X14, X13, X12
    1630:				07180000	MOVI 		X12, #0
    1634:				07140b00	MOVI 		X10, #2816
    1638:				07992000	MOVK 		X12, #8192, #2
    163c:				071a0000	MOVI 		X13, #0
    1640:				0218ac1f	INSERT 		X12, X10, #0, #31
    1644:				07140900	MOVI 		X10, #2304
    1648:				079b0a00	MOVK 		X13, #2560, #2
    164c:				071c0000	MOVI 		X14, #0
    1650:				021aac1f	INSERT 		X13, X10, #0, #31
    1654:				07140700	MOVI 		X10, #1792
    1658:				079d0800	MOVK 		X14, #2048, #2
    165c:				071e0000	MOVI 		X15, #0
    1660:				021cac1f	INSERT 		X14, X10, #0, #31
    1664:				07140500	MOVI 		X10, #1280
    1668:				079f0600	MOVK 		X15, #1536, #2
    166c:				021eac1f	INSERT 		X15, X10, #0, #31
    1670:				431ee6b0	PUSH_PB 	X15, X14, X13, X12
    1674:				07180000	MOVI 		X12, #0
    1678:				07142700	MOVI 		X10, #9984
    167c:				07992800	MOVK 		X12, #10240, #2
    1680:				071a0000	MOVI 		X13, #0
    1684:				0218ac1f	INSERT 		X12, X10, #0, #31
    1688:				07142500	MOVI 		X10, #9472
    168c:				079b2600	MOVK 		X13, #9728, #2
    1690:				071c0000	MOVI 		X14, #0
    1694:				021aac1f	INSERT 		X13, X10, #0, #31
    1698:				07142300	MOVI 		X10, #8960
    169c:				079d2400	MOVK 		X14, #9216, #2
    16a0:				071e0000	MOVI 		X15, #0
    16a4:				021cac1f	INSERT 		X14, X10, #0, #31
    16a8:				07142100	MOVI 		X10, #8448
    16ac:				079f2200	MOVK 		X15, #8704, #2
    16b0:				021eac1f	INSERT 		X15, X10, #0, #31
    16b4:				431ee6b0	PUSH_PB 	X15, X14, X13, X12
    16b8:				07180000	MOVI 		X12, #0
    16bc:				07142900	MOVI 		X10, #10496
    16c0:				07992a00	MOVK 		X12, #10752, #2
    16c4:				0218ac1f	INSERT 		X12, X10, #0, #31
    16c8:				07142b00	MOVI 		X10, #11008
    16cc:				4318a528	PUSH_PB 	X12, X10, X10, X10
    16d0:				02140880	MOV		X10, PC
    16d4:				071805d8	MOVI 		X12, #1496
    16d8:				41400000	NOP
    16dc:				41400000	NOP
    16e0:				02d80202	SHLI.b64 	X12, #2
    16e4:				0018c501	ADD.s64 	X12, X12, X10
    16e8:			15e00f85154c0000	VF 		X12, #124
    16f0:				07140010	MOVI 		X10, #16
    16f4:				0018051f	CMPN.NE.s64	X12, X0, X10
    16f8:				07140001	MOVI 		X10, #1
    16fc:				00d6b50c	XOR.b64  	X11, X11, X10
    1700:				00d6c58b	OR.b64  	X11, X12, X11
    1704:				0216b900	MOV		CONDITION_FLAG, X11
    1708:				40200143	JUMPCI 		#7188 <micro$local+0x1c14>
    170c:				07120000	MOVI 		X9, #0
    1710:				07100300	MOVI 		X8, #768
    1714:				07930400	MOVK 		X9, #1024, #2
    1718:				07160000	MOVI 		X11, #0
    171c:				02128c1f	INSERT 		X9, X8, #0, #31
    1720:				07100100	MOVI 		X8, #256
    1724:				07970200	MOVK 		X11, #512, #2
    1728:				02168c1f	INSERT 		X11, X8, #0, #31
    172c:				07101100	MOVI 		X8, #4352
    1730:				07180000	MOVI 		X12, #0
    1734:				02188c1f	INSERT 		X12, X8, #0, #31
    1738:				07100000	MOVI 		X8, #0
    173c:				07510002	MOVK 		X8, #2, #1
    1740:				02104c0f	INSERT 		X8, X4, #0, #15
    1744:				071afffe	MOVI 		X13, #65534
    1748:				02d00220	SHLI.b64 	X8, #32
    174c:				075b3fff	MOVK 		X13, #16383, #1
    1750:				0210dc1f	INSERT 		X8, X13, #0, #31
    1754:				4310c5a4	PUSH_PB 	X8, X12, X11, X9
    1758:				07120000	MOVI 		X9, #0
    175c:				07100b00	MOVI 		X8, #2816
    1760:				07930c00	MOVK 		X9, #3072, #2
    1764:				07160000	MOVI 		X11, #0
    1768:				02128c1f	INSERT 		X9, X8, #0, #31
    176c:				07100900	MOVI 		X8, #2304
    1770:				07970a00	MOVK 		X11, #2560, #2
    1774:				07180000	MOVI 		X12, #0
    1778:				02168c1f	INSERT 		X11, X8, #0, #31
    177c:				07100700	MOVI 		X8, #1792
    1780:				07990800	MOVK 		X12, #2048, #2
    1784:				071a0000	MOVI 		X13, #0
    1788:				02188c1f	INSERT 		X12, X8, #0, #31
    178c:				07100500	MOVI 		X8, #1280
    1790:				079b0600	MOVK 		X13, #1536, #2
    1794:				021a8c1f	INSERT 		X13, X8, #0, #31
    1798:				431ac5a4	PUSH_PB 	X13, X12, X11, X9
    179c:				07120000	MOVI 		X9, #0
    17a0:				07102300	MOVI 		X8, #8960
    17a4:				07932400	MOVK 		X9, #9216, #2
    17a8:				07160000	MOVI 		X11, #0
    17ac:				02128c1f	INSERT 		X9, X8, #0, #31
    17b0:				07102100	MOVI 		X8, #8448
    17b4:				07972200	MOVK 		X11, #8704, #2
    17b8:				07180000	MOVI 		X12, #0
    17bc:				02168c1f	INSERT 		X11, X8, #0, #31
    17c0:				07100f00	MOVI 		X8, #3840
    17c4:				07992000	MOVK 		X12, #8192, #2
    17c8:				071a0000	MOVI 		X13, #0
    17cc:				02188c1f	INSERT 		X12, X8, #0, #31
    17d0:				07100d00	MOVI 		X8, #3328
    17d4:				079b0e00	MOVK 		X13, #3584, #2
    17d8:				021a8c1f	INSERT 		X13, X8, #0, #31
    17dc:				431ac5a4	PUSH_PB 	X13, X12, X11, X9
    17e0:				07120000	MOVI 		X9, #0
    17e4:				07102900	MOVI 		X8, #10496
    17e8:				07932a00	MOVK 		X9, #10752, #2
    17ec:				07160000	MOVI 		X11, #0
    17f0:				02128c1f	INSERT 		X9, X8, #0, #31
    17f4:				07102700	MOVI 		X8, #9984
    17f8:				07972800	MOVK 		X11, #10240, #2
    17fc:				07180000	MOVI 		X12, #0
    1800:				02168c1f	INSERT 		X11, X8, #0, #31
    1804:				07102500	MOVI 		X8, #9472
    1808:				07992600	MOVK 		X12, #9728, #2
    180c:				02188c1f	INSERT 		X12, X8, #0, #31
    1810:				4318b4a4	PUSH_PB 	X12, X11, X9, X9
    1814:				02100880	MOV		X8, PC
    1818:				07120658	MOVI 		X9, #1624
    181c:				41400000	NOP
    1820:				41400000	NOP
    1824:				02d20202	SHLI.b64 	X9, #2
    1828:				00129401	ADD.s64 	X9, X9, X8
    182c:			15e00d4515490000	VF 		X9, #106
    1834:				07120005	MOVI 		X9, #5
    1838:				0010548f	CMPN.EQ.s64	X8, X5, X9
    183c:				0000549e	CMP.NE.s64	X5, X9
    1840:				4020003a	JUMPCI 		#6440 <micro$local+0x1928>
    1844:				070a0000	MOVI 		X5, #0
    1848:				0000728e	CMP.EQ.s64	X7, X5
    184c:				40200037	JUMPCI 		#6440 <micro$local+0x1928>
    1850:				07100000	MOVI 		X8, #0
    1854:				07160000	MOVI 		X11, #0
    1858:				070e0200	MOVI 		X7, #512
    185c:				07910300	MOVK 		X8, #768, #2
    1860:				07121000	MOVI 		X9, #4096
    1864:				07971100	MOVK 		X11, #4352, #2
    1868:				02107c1f	INSERT 		X8, X7, #0, #31
    186c:				070e0000	MOVI 		X7, #0
    1870:				02169c1f	INSERT 		X11, X9, #0, #31
    1874:				02124800	MOV 		X9, X4
    1878:				078f0100	MOVK 		X7, #256, #2
    187c:				02d20210	SHLI.b64 	X9, #16
    1880:				020e5c1f	INSERT 		X7, X5, #0, #31
    1884:				02125c0f	INSERT 		X9, X5, #0, #15
    1888:				070afffe	MOVI 		X5, #65534
    188c:				02d20220	SHLI.b64 	X9, #32
    1890:				074b000f	MOVK 		X5, #15, #1
    1894:				02125c1f	INSERT 		X9, X5, #0, #31
    1898:				4312b3a0	PUSH_PB 	X9, X11, X7, X8
    189c:				070e0000	MOVI 		X7, #0
    18a0:				070a2200	MOVI 		X5, #8704
    18a4:				078f2300	MOVK 		X7, #8960, #2
    18a8:				07100000	MOVI 		X8, #0
    18ac:				020e5c1f	INSERT 		X7, X5, #0, #31
    18b0:				070a2000	MOVI 		X5, #8192
    18b4:				07912100	MOVK 		X8, #8448, #2
    18b8:				07120000	MOVI 		X9, #0
    18bc:				02105c1f	INSERT 		X8, X5, #0, #31
    18c0:				070a0600	MOVI 		X5, #1536
    18c4:				07930700	MOVK 		X9, #1792, #2
    18c8:				07160000	MOVI 		X11, #0
    18cc:				02125c1f	INSERT 		X9, X5, #0, #31
    18d0:				070a0400	MOVI 		X5, #1024
    18d4:				07970500	MOVK 		X11, #1280, #2
    18d8:				02165c1f	INSERT 		X11, X5, #0, #31
    18dc:				4316941c	PUSH_PB 	X11, X9, X8, X7
    18e0:				070e0000	MOVI 		X7, #0
    18e4:				070a2600	MOVI 		X5, #9728
    18e8:				078f2700	MOVK 		X7, #9984, #2
    18ec:				07100000	MOVI 		X8, #0
    18f0:				020e5c1f	INSERT 		X7, X5, #0, #31
    18f4:				070a2400	MOVI 		X5, #9216
    18f8:				07912500	MOVK 		X8, #9472, #2
    18fc:				02105c1f	INSERT 		X8, X5, #0, #31
    1900:				4310739c	PUSH_PB 	X8, X7, X7, X7
    1904:				020a0880	MOV		X5, PC
    1908:				070e0a45	MOVI 		X7, #2629
    190c:				41400000	NOP
    1910:				41400000	NOP
    1914:				02ce0202	SHLI.b64 	X7, #2
    1918:				000e7281	ADD.s64 	X7, X7, X5
    191c:			15e00aa515470000	VF 		X7, #85
    1924:				07100001	MOVI 		X8, #1
    1928:				00cc640a	AND.b64  	X6, X6, X8
    192c:				070a0001	MOVI 		X5, #1
    1930:				0000629e	CMP.NE.s64	X6, X5
    1934:				40200048	JUMPCI 		#6740 <micro$local+0x1a54>
    1938:				07180000	MOVI 		X12, #0
    193c:				070e0000	MOVI 		X7, #0
    1940:				07161000	MOVI 		X11, #4096
    1944:				07991100	MOVK 		X12, #4352, #2
    1948:				070c0200	MOVI 		X6, #512
    194c:				078f0300	MOVK 		X7, #768, #2
    1950:				07120000	MOVI 		X9, #0
    1954:				0218bc1f	INSERT 		X12, X11, #0, #31
    1958:				02164800	MOV 		X11, X4
    195c:				020e6c1f	INSERT 		X7, X6, #0, #31
    1960:				070c0000	MOVI 		X6, #0
    1964:				07930100	MOVK 		X9, #256, #2
    1968:				02d60210	SHLI.b64 	X11, #16
    196c:				02126c1f	INSERT 		X9, X6, #0, #31
    1970:				02166c0f	INSERT 		X11, X6, #0, #15
    1974:				070cfffe	MOVI 		X6, #65534
    1978:				02d60220	SHLI.b64 	X11, #32
    197c:				074d0fff	MOVK 		X6, #4095, #1
    1980:				02166c1f	INSERT 		X11, X6, #0, #31
    1984:				4316c49c	PUSH_PB 	X11, X12, X9, X7
    1988:				070e0000	MOVI 		X7, #0
    198c:				070c0a00	MOVI 		X6, #2560
    1990:				078f0b00	MOVK 		X7, #2816, #2
    1994:				07120000	MOVI 		X9, #0
    1998:				020e6c1f	INSERT 		X7, X6, #0, #31
    199c:				070c0800	MOVI 		X6, #2048
    19a0:				07930900	MOVK 		X9, #2304, #2
    19a4:				07160000	MOVI 		X11, #0
    19a8:				02126c1f	INSERT 		X9, X6, #0, #31
    19ac:				070c0600	MOVI 		X6, #1536
    19b0:				07970700	MOVK 		X11, #1792, #2
    19b4:				07180000	MOVI 		X12, #0
    19b8:				02166c1f	INSERT 		X11, X6, #0, #31
    19bc:				070c0400	MOVI 		X6, #1024
    19c0:				07990500	MOVK 		X12, #1280, #2
    19c4:				02186c1f	INSERT 		X12, X6, #0, #31
    19c8:				4318b49c	PUSH_PB 	X12, X11, X9, X7
    19cc:				070e0000	MOVI 		X7, #0
    19d0:				070c2600	MOVI 		X6, #9728
    19d4:				078f2700	MOVK 		X7, #9984, #2
    19d8:				07120000	MOVI 		X9, #0
    19dc:				020e6c1f	INSERT 		X7, X6, #0, #31
    19e0:				070c2400	MOVI 		X6, #9216
    19e4:				07932500	MOVK 		X9, #9472, #2
    19e8:				07160000	MOVI 		X11, #0
    19ec:				02126c1f	INSERT 		X9, X6, #0, #31
    19f0:				070c2200	MOVI 		X6, #8704
    19f4:				07972300	MOVK 		X11, #8960, #2
    19f8:				07180000	MOVI 		X12, #0
    19fc:				02166c1f	INSERT 		X11, X6, #0, #31
    1a00:				070c2000	MOVI 		X6, #8192
    1a04:				07992100	MOVK 		X12, #8448, #2
    1a08:				02186c1f	INSERT 		X12, X6, #0, #31
    1a0c:				4318b49c	PUSH_PB 	X12, X11, X9, X7
    1a10:				070e0000	MOVI 		X7, #0
    1a14:				070c2a00	MOVI 		X6, #10752
    1a18:				078f2b00	MOVK 		X7, #11008, #2
    1a1c:				07120000	MOVI 		X9, #0
    1a20:				020e6c1f	INSERT 		X7, X6, #0, #31
    1a24:				070c2800	MOVI 		X6, #10240
    1a28:				07932900	MOVK 		X9, #10496, #2
    1a2c:				02126c1f	INSERT 		X9, X6, #0, #31
    1a30:				4312739c	PUSH_PB 	X9, X7, X7, X7
    1a34:				020c0880	MOV		X6, PC
    1a38:				070e0a4e	MOVI 		X7, #2638
    1a3c:				41400000	NOP
    1a40:				41400000	NOP
    1a44:				02ce0202	SHLI.b64 	X7, #2
    1a48:				000e7301	ADD.s64 	X7, X7, X6
    1a4c:			15e00fa515470000	VF 		X7, #125
    1a54:				00cca40a	AND.b64  	X6, X10, X8
    1a58:				0000629e	CMP.NE.s64	X6, X5
    1a5c:				4020004c	JUMPCI 		#7052 <micro$local+0x1b8c>
    1a60:				070c0000	MOVI 		X6, #0
    1a64:				070a0200	MOVI 		X5, #512
    1a68:				078d0300	MOVK 		X6, #768, #2
    1a6c:				070e0000	MOVI 		X7, #0
    1a70:				020c5c1f	INSERT 		X6, X5, #0, #31
    1a74:				070a0000	MOVI 		X5, #0
    1a78:				078f0100	MOVK 		X7, #256, #2
    1a7c:				07100000	MOVI 		X8, #0
    1a80:				020e5c1f	INSERT 		X7, X5, #0, #31
    1a84:				070a1000	MOVI 		X5, #4096
    1a88:				07911100	MOVK 		X8, #4352, #2
    1a8c:				02105c1f	INSERT 		X8, X5, #0, #31
    1a90:				070a0000	MOVI 		X5, #0
    1a94:				074b0004	MOVK 		X5, #4, #1
    1a98:				020a4c0f	INSERT 		X5, X4, #0, #15
    1a9c:				0708fffe	MOVI 		X4, #65534
    1aa0:				02ca0220	SHLI.b64 	X5, #32
    1aa4:				07493fff	MOVK 		X4, #16383, #1
    1aa8:				020a4c1f	INSERT 		X5, X4, #0, #31
    1aac:				430a8398	PUSH_PB 	X5, X8, X7, X6
    1ab0:				070a0000	MOVI 		X5, #0
    1ab4:				07080a00	MOVI 		X4, #2560
    1ab8:				078b0b00	MOVK 		X5, #2816, #2
    1abc:				070c0000	MOVI 		X6, #0
    1ac0:				020a4c1f	INSERT 		X5, X4, #0, #31
    1ac4:				07080800	MOVI 		X4, #2048
    1ac8:				078d0900	MOVK 		X6, #2304, #2
    1acc:				070e0000	MOVI 		X7, #0
    1ad0:				020c4c1f	INSERT 		X6, X4, #0, #31
    1ad4:				07080600	MOVI 		X4, #1536
    1ad8:				078f0700	MOVK 		X7, #1792, #2
    1adc:				07100000	MOVI 		X8, #0
    1ae0:				020e4c1f	INSERT 		X7, X4, #0, #31
    1ae4:				07080400	MOVI 		X4, #1024
    1ae8:				07910500	MOVK 		X8, #1280, #2
    1aec:				02104c1f	INSERT 		X8, X4, #0, #31
    1af0:				43107314	PUSH_PB 	X8, X7, X6, X5
    1af4:				070a0000	MOVI 		X5, #0
    1af8:				07082200	MOVI 		X4, #8704
    1afc:				078b2300	MOVK 		X5, #8960, #2
    1b00:				070c0000	MOVI 		X6, #0
    1b04:				020a4c1f	INSERT 		X5, X4, #0, #31
    1b08:				07082000	MOVI 		X4, #8192
    1b0c:				078d2100	MOVK 		X6, #8448, #2
    1b10:				070e0000	MOVI 		X7, #0
    1b14:				020c4c1f	INSERT 		X6, X4, #0, #31
    1b18:				07080e00	MOVI 		X4, #3584
    1b1c:				078f0f00	MOVK 		X7, #3840, #2
    1b20:				07100000	MOVI 		X8, #0
    1b24:				020e4c1f	INSERT 		X7, X4, #0, #31
    1b28:				07080c00	MOVI 		X4, #3072
    1b2c:				07910d00	MOVK 		X8, #3328, #2
    1b30:				02104c1f	INSERT 		X8, X4, #0, #31
    1b34:				43107314	PUSH_PB 	X8, X7, X6, X5
    1b38:				070a0000	MOVI 		X5, #0
    1b3c:				07082800	MOVI 		X4, #10240
    1b40:				078b2900	MOVK 		X5, #10496, #2
    1b44:				070c0000	MOVI 		X6, #0
    1b48:				020a4c1f	INSERT 		X5, X4, #0, #31
    1b4c:				07082600	MOVI 		X4, #9728
    1b50:				078d2700	MOVK 		X6, #9984, #2
    1b54:				070e0000	MOVI 		X7, #0
    1b58:				020c4c1f	INSERT 		X6, X4, #0, #31
    1b5c:				07082400	MOVI 		X4, #9216
    1b60:				078f2500	MOVK 		X7, #9472, #2
    1b64:				020e4c1f	INSERT 		X7, X4, #0, #31
    1b68:				430e6294	PUSH_PB 	X7, X6, X5, X5
    1b6c:				02080880	MOV		X4, PC
    1b70:				070a0a7d	MOVI 		X5, #2685
    1b74:				41400000	NOP
    1b78:				41400000	NOP
    1b7c:				02ca0202	SHLI.b64 	X5, #2
    1b80:				000a5201	ADD.s64 	X5, X5, X4
    1b84:			15e0098515450000	VF 		X5, #76
    1b8c:				02081880	MOV		X4, BLOCKID
    1b90:				02884980	SIGNEXT.s32 	X4, X4
    1b94:				00044103	MUL.s64 	X2, X4, X2
    1b98:				02c00208	SHLI.b64 	X0, #8
    1b9c:				00042181	ADD.s64 	X2, X2, X3
    1ba0:				07061200	MOVI 		X3, #4608
    1ba4:				00042183	MUL.s64 	X2, X2, X3
    1ba8:				07060000	MOVI 		X3, #0
    1bac:				00021101	ADD.s64 	X1, X1, X2
    1bb0:				07040001	MOVI 		X2, #1
    1bb4:				15c3a800	SET_FLAG_V.MTE3 	X3 <micro$local+0x5>
    1bb8:				07c5f000	MOVK 		X2, #61440, #3
    1bbc:				40c2068c	WAIT_FLAG.V.MTE3  	X3 <micro$local+0x1>
    1bc0:				07060000	MOVI 		X3, #0
    1bc4:				02042080	NEG.s64 	X2, X2
    1bc8:				07c7f000	MOVK 		X3, #61440, #3
    1bcc:				00c4110a	AND.b64  	X2, X1, X2
    1bd0:				00c2118a	AND.b64  	X1, X1, X3
    1bd4:				0706ff00	MOVI 		X3, #65280
    1bd8:				0747001f	MOVK 		X3, #31, #1
    1bdc:				00c0018a	AND.b64  	X0, X0, X3
    1be0:				02060800	MOV 		X3, X0
    1be4:				02c60219	SHLI.b64 	X3, #25
    1be8:				00c2118b	OR.b64  	X1, X1, X3
    1bec:				07060004	MOVI 		X3, #4
    1bf0:				02c23440	SBITSET1.b64  	X1, X3
    1bf4:				07060001	MOVI 		X3, #1
    1bf8:				07870100	MOVK 		X3, #256, #2
    1bfc:				00000183	MUL.s64 	X0, X0, X3
    1c00:				07062000	MOVI 		X3, #8192
    1c04:				74c43080	MOV_UB_TO_OUT_ALIGN_V2	[X2], [X3], X1, X0
    1c08:				41c00000	DSB 		#0 <micro$local>
    1c0c:				40300000	DCI
    1c10:				41600000	END
    1c14:				07140003	MOVI 		X10, #3
    1c18:				0016550f	CMPN.EQ.s64	X11, X5, X10
    1c1c:				0000551e	CMP.NE.s64	X5, X10
    1c20:				4020003b	JUMPCI 		#7436 <micro$local+0x1d0c>
    1c24:				07140008	MOVI 		X10, #8
    1c28:				0000051e	CMP.NE.s64	X0, X10
    1c2c:				40200038	JUMPCI 		#7436 <micro$local+0x1d0c>
    1c30:				07140000	MOVI 		X10, #0
    1c34:				071a0000	MOVI 		X13, #0
    1c38:				070e0200	MOVI 		X7, #512
    1c3c:				07950300	MOVK 		X10, #768, #2
    1c40:				07160000	MOVI 		X11, #0
    1c44:				07181000	MOVI 		X12, #4096
    1c48:				079b1100	MOVK 		X13, #4352, #2
    1c4c:				02147c1f	INSERT 		X10, X7, #0, #31
    1c50:				070e0000	MOVI 		X7, #0
    1c54:				07970100	MOVK 		X11, #256, #2
    1c58:				021acc1f	INSERT 		X13, X12, #0, #31
    1c5c:				02188800	MOV 		X12, X8
    1c60:				02167c1f	INSERT 		X11, X7, #0, #31
    1c64:				02187c0f	INSERT 		X12, X7, #0, #15
    1c68:				070efffe	MOVI 		X7, #65534
    1c6c:				02d80220	SHLI.b64 	X12, #32
    1c70:				074f000f	MOVK 		X7, #15, #1
    1c74:				02187c1f	INSERT 		X12, X7, #0, #31
    1c78:				4318d5a8	PUSH_PB 	X12, X13, X11, X10
    1c7c:				07140000	MOVI 		X10, #0
    1c80:				070e2200	MOVI 		X7, #8704
    1c84:				07952300	MOVK 		X10, #8960, #2
    1c88:				07160000	MOVI 		X11, #0
    1c8c:				02147c1f	INSERT 		X10, X7, #0, #31
    1c90:				070e2000	MOVI 		X7, #8192
    1c94:				07972100	MOVK 		X11, #8448, #2
    1c98:				07180000	MOVI 		X12, #0
    1c9c:				02167c1f	INSERT 		X11, X7, #0, #31
    1ca0:				070e0600	MOVI 		X7, #1536
    1ca4:				07990700	MOVK 		X12, #1792, #2
    1ca8:				071a0000	MOVI 		X13, #0
    1cac:				02187c1f	INSERT 		X12, X7, #0, #31
    1cb0:				070e0400	MOVI 		X7, #1024
    1cb4:				079b0500	MOVK 		X13, #1280, #2
    1cb8:				021a7c1f	INSERT 		X13, X7, #0, #31
    1cbc:				431ac5a8	PUSH_PB 	X13, X12, X11, X10
    1cc0:				07140000	MOVI 		X10, #0
    1cc4:				070e2600	MOVI 		X7, #9728
    1cc8:				07952700	MOVK 		X10, #9984, #2
    1ccc:				07160000	MOVI 		X11, #0
    1cd0:				02147c1f	INSERT 		X10, X7, #0, #31
    1cd4:				070e2400	MOVI 		X7, #9216
    1cd8:				07972500	MOVK 		X11, #9472, #2
    1cdc:				02167c1f	INSERT 		X11, X7, #0, #31
    1ce0:				4316a528	PUSH_PB 	X11, X10, X10, X10
    1ce4:				020e0880	MOV		X7, PC
    1ce8:				071404cf	MOVI 		X10, #1231
    1cec:				41400000	NOP
    1cf0:				41400000	NOP
    1cf4:				02d40202	SHLI.b64 	X10, #2
    1cf8:				0014a381	ADD.s64 	X10, X10, X7
    1cfc:			15e00aa5154a0000	VF 		X10, #85
    1d04:				070e0001	MOVI 		X7, #1
    1d08:				07160001	MOVI 		X11, #1
    1d0c:				0714000c	MOVI 		X10, #12
    1d10:				0000051e	CMP.NE.s64	X0, X10
    1d14:				4020004b	JUMPCI 		#7744 <micro$local+0x1e40>
    1d18:				07140000	MOVI 		X10, #0
    1d1c:				0000b50e	CMP.EQ.s64	X11, X10
    1d20:				40200048	JUMPCI 		#7744 <micro$local+0x1e40>
    1d24:				07160000	MOVI 		X11, #0
    1d28:				070c0200	MOVI 		X6, #512
    1d2c:				07970300	MOVK 		X11, #768, #2
    1d30:				071a0000	MOVI 		X13, #0
    1d34:				02166c1f	INSERT 		X11, X6, #0, #31
    1d38:				070c0000	MOVI 		X6, #0
    1d3c:				07181000	MOVI 		X12, #4096
    1d40:				079b1100	MOVK 		X13, #4352, #2
    1d44:				078d0100	MOVK 		X6, #256, #2
    1d48:				021acc1f	INSERT 		X13, X12, #0, #31
    1d4c:				02188800	MOV 		X12, X8
    1d50:				020cac1f	INSERT 		X6, X10, #0, #31
    1d54:				0218ac0f	INSERT 		X12, X10, #0, #15
    1d58:				0714fffe	MOVI 		X10, #65534
    1d5c:				02d80220	SHLI.b64 	X12, #32
    1d60:				07550fff	MOVK 		X10, #4095, #1
    1d64:				0218ac1f	INSERT 		X12, X10, #0, #31
    1d68:				07140000	MOVI 		X10, #0
    1d6c:				4318d32c	PUSH_PB 	X12, X13, X6, X11
    1d70:				070c0a00	MOVI 		X6, #2560
    1d74:				07950b00	MOVK 		X10, #2816, #2
    1d78:				07160000	MOVI 		X11, #0
    1d7c:				02146c1f	INSERT 		X10, X6, #0, #31
    1d80:				070c0800	MOVI 		X6, #2048
    1d84:				07970900	MOVK 		X11, #2304, #2
    1d88:				07180000	MOVI 		X12, #0
    1d8c:				02166c1f	INSERT 		X11, X6, #0, #31
    1d90:				070c0600	MOVI 		X6, #1536
    1d94:				07990700	MOVK 		X12, #1792, #2
    1d98:				071a0000	MOVI 		X13, #0
    1d9c:				02186c1f	INSERT 		X12, X6, #0, #31
    1da0:				070c0400	MOVI 		X6, #1024
    1da4:				079b0500	MOVK 		X13, #1280, #2
    1da8:				021a6c1f	INSERT 		X13, X6, #0, #31
    1dac:				431ac5a8	PUSH_PB 	X13, X12, X11, X10
    1db0:				07140000	MOVI 		X10, #0
    1db4:				070c2600	MOVI 		X6, #9728
    1db8:				07952700	MOVK 		X10, #9984, #2
    1dbc:				07160000	MOVI 		X11, #0
    1dc0:				02146c1f	INSERT 		X10, X6, #0, #31
    1dc4:				070c2400	MOVI 		X6, #9216
    1dc8:				07972500	MOVK 		X11, #9472, #2
    1dcc:				07180000	MOVI 		X12, #0
    1dd0:				02166c1f	INSERT 		X11, X6, #0, #31
    1dd4:				070c2200	MOVI 		X6, #8704
    1dd8:				07992300	MOVK 		X12, #8960, #2
    1ddc:				071a0000	MOVI 		X13, #0
    1de0:				02186c1f	INSERT 		X12, X6, #0, #31
    1de4:				070c2000	MOVI 		X6, #8192
    1de8:				079b2100	MOVK 		X13, #8448, #2
    1dec:				021a6c1f	INSERT 		X13, X6, #0, #31
    1df0:				431ac5a8	PUSH_PB 	X13, X12, X11, X10
    1df4:				07140000	MOVI 		X10, #0
    1df8:				070c2a00	MOVI 		X6, #10752
    1dfc:				07952b00	MOVK 		X10, #11008, #2
    1e00:				07160000	MOVI 		X11, #0
    1e04:				02146c1f	INSERT 		X10, X6, #0, #31
    1e08:				070c2800	MOVI 		X6, #10240
    1e0c:				07972900	MOVK 		X11, #10496, #2
    1e10:				02166c1f	INSERT 		X11, X6, #0, #31
    1e14:				4316a528	PUSH_PB 	X11, X10, X10, X10
    1e18:				020c0880	MOV		X6, PC
    1e1c:				07140765	MOVI 		X10, #1893
    1e20:				41400000	NOP
    1e24:				41400000	NOP
    1e28:				02d40202	SHLI.b64 	X10, #2
    1e2c:				0014a301	ADD.s64 	X10, X10, X6
    1e30:			15e00fa5154a0000	VF 		X10, #125
    1e38:				07160001	MOVI 		X11, #1
    1e3c:				070c0001	MOVI 		X6, #1
    1e40:				0014048f	CMPN.EQ.s64	X10, X0, X9
    1e44:				07120010	MOVI 		X9, #16
    1e48:				0000049e	CMP.NE.s64	X0, X9
    1e4c:				4020004f	JUMPCI 		#8072 <micro$local+0x1f88>
    1e50:				07120000	MOVI 		X9, #0
    1e54:				0000b48e	CMP.EQ.s64	X11, X9
    1e58:				4020004c	JUMPCI 		#8072 <micro$local+0x1f88>
    1e5c:				07160000	MOVI 		X11, #0
    1e60:				07140200	MOVI 		X10, #512
    1e64:				07970300	MOVK 		X11, #768, #2
    1e68:				0216ac1f	INSERT 		X11, X10, #0, #31
    1e6c:				07140000	MOVI 		X10, #0
    1e70:				07950100	MOVK 		X10, #256, #2
    1e74:				07180000	MOVI 		X12, #0
    1e78:				02149c1f	INSERT 		X10, X9, #0, #31
    1e7c:				07121000	MOVI 		X9, #4096
    1e80:				07991100	MOVK 		X12, #4352, #2
    1e84:				02189c1f	INSERT 		X12, X9, #0, #31
    1e88:				07120000	MOVI 		X9, #0
    1e8c:				07530004	MOVK 		X9, #4, #1
    1e90:				02124c0f	INSERT 		X9, X4, #0, #15
    1e94:				071afffe	MOVI 		X13, #65534
    1e98:				02d20220	SHLI.b64 	X9, #32
    1e9c:				075b3fff	MOVK 		X13, #16383, #1
    1ea0:				0212dc1f	INSERT 		X9, X13, #0, #31
    1ea4:				4312c52c	PUSH_PB 	X9, X12, X10, X11
    1ea8:				07140000	MOVI 		X10, #0
    1eac:				07120a00	MOVI 		X9, #2560
    1eb0:				07950b00	MOVK 		X10, #2816, #2
    1eb4:				07160000	MOVI 		X11, #0
    1eb8:				02149c1f	INSERT 		X10, X9, #0, #31
    1ebc:				07120800	MOVI 		X9, #2048
    1ec0:				07970900	MOVK 		X11, #2304, #2
    1ec4:				07180000	MOVI 		X12, #0
    1ec8:				02169c1f	INSERT 		X11, X9, #0, #31
    1ecc:				07120600	MOVI 		X9, #1536
    1ed0:				07990700	MOVK 		X12, #1792, #2
    1ed4:				071a0000	MOVI 		X13, #0
    1ed8:				02189c1f	INSERT 		X12, X9, #0, #31
    1edc:				07120400	MOVI 		X9, #1024
    1ee0:				079b0500	MOVK 		X13, #1280, #2
    1ee4:				021a9c1f	INSERT 		X13, X9, #0, #31
    1ee8:				431ac5a8	PUSH_PB 	X13, X12, X11, X10
    1eec:				07140000	MOVI 		X10, #0
    1ef0:				07122200	MOVI 		X9, #8704
    1ef4:				07952300	MOVK 		X10, #8960, #2
    1ef8:				07160000	MOVI 		X11, #0
    1efc:				02149c1f	INSERT 		X10, X9, #0, #31
    1f00:				07122000	MOVI 		X9, #8192
    1f04:				07972100	MOVK 		X11, #8448, #2
    1f08:				07180000	MOVI 		X12, #0
    1f0c:				02169c1f	INSERT 		X11, X9, #0, #31
    1f10:				07120e00	MOVI 		X9, #3584
    1f14:				07990f00	MOVK 		X12, #3840, #2
    1f18:				071a0000	MOVI 		X13, #0
    1f1c:				02189c1f	INSERT 		X12, X9, #0, #31
    1f20:				07120c00	MOVI 		X9, #3072
    1f24:				079b0d00	MOVK 		X13, #3328, #2
    1f28:				021a9c1f	INSERT 		X13, X9, #0, #31
    1f2c:				431ac5a8	PUSH_PB 	X13, X12, X11, X10
    1f30:				07140000	MOVI 		X10, #0
    1f34:				07122800	MOVI 		X9, #10240
    1f38:				07952900	MOVK 		X10, #10496, #2
    1f3c:				07160000	MOVI 		X11, #0
    1f40:				02149c1f	INSERT 		X10, X9, #0, #31
    1f44:				07122600	MOVI 		X9, #9728
    1f48:				07972700	MOVK 		X11, #9984, #2
    1f4c:				07180000	MOVI 		X12, #0
    1f50:				02169c1f	INSERT 		X11, X9, #0, #31
    1f54:				07122400	MOVI 		X9, #9216
    1f58:				07992500	MOVK 		X12, #9472, #2
    1f5c:				02189c1f	INSERT 		X12, X9, #0, #31
    1f60:				4318b528	PUSH_PB 	X12, X11, X10, X10
    1f64:				02120880	MOV		X9, PC
    1f68:				0714078f	MOVI 		X10, #1935
    1f6c:				41400000	NOP
    1f70:				41400000	NOP
    1f74:				02d40202	SHLI.b64 	X10, #2
    1f78:				0014a481	ADD.s64 	X10, X10, X9
    1f7c:			15e00985154a0000	VF 		X10, #76
    1f84:				07140001	MOVI 		X10, #1
    1f88:				07120004	MOVI 		X9, #4
    1f8c:				0016548f	CMPN.EQ.s64	X11, X5, X9
    1f90:				00d8b38a	AND.b64  	X12, X11, X7
    1f94:				07120001	MOVI 		X9, #1
    1f98:				0000c49e	CMP.NE.s64	X12, X9
    1f9c:				40200037	JUMPCI 		#8312 <micro$local+0x2078>
    1fa0:				07160000	MOVI 		X11, #0
    1fa4:				070e0200	MOVI 		X7, #512
    1fa8:				07970300	MOVK 		X11, #768, #2
    1fac:				07180000	MOVI 		X12, #0
    1fb0:				02167c1f	INSERT 		X11, X7, #0, #31
    1fb4:				070e0000	MOVI 		X7, #0
    1fb8:				07990100	MOVK 		X12, #256, #2
    1fbc:				02187c1f	INSERT 		X12, X7, #0, #31
    1fc0:				071c0000	MOVI 		X14, #0
    1fc4:				02107c0f	INSERT 		X8, X7, #0, #15
    1fc8:				070efffe	MOVI 		X7, #65534
    1fcc:				071a1000	MOVI 		X13, #4096
    1fd0:				079d1100	MOVK 		X14, #4352, #2
    1fd4:				02d00220	SHLI.b64 	X8, #32
    1fd8:				074f000f	MOVK 		X7, #15, #1
    1fdc:				021cdc1f	INSERT 		X14, X13, #0, #31
    1fe0:				02107c1f	INSERT 		X8, X7, #0, #31
    1fe4:				4310e62c	PUSH_PB 	X8, X14, X12, X11
    1fe8:				07100000	MOVI 		X8, #0
    1fec:				070e2200	MOVI 		X7, #8704
    1ff0:				07912300	MOVK 		X8, #8960, #2
    1ff4:				07160000	MOVI 		X11, #0
    1ff8:				02107c1f	INSERT 		X8, X7, #0, #31
    1ffc:				070e2000	MOVI 		X7, #8192
    2000:				07972100	MOVK 		X11, #8448, #2
    2004:				07180000	MOVI 		X12, #0
    2008:				02167c1f	INSERT 		X11, X7, #0, #31
    200c:				070e0600	MOVI 		X7, #1536
    2010:				07990700	MOVK 		X12, #1792, #2
    2014:				071a0000	MOVI 		X13, #0
    2018:				02187c1f	INSERT 		X12, X7, #0, #31
    201c:				070e0400	MOVI 		X7, #1024
    2020:				079b0500	MOVK 		X13, #1280, #2
    2024:				021a7c1f	INSERT 		X13, X7, #0, #31
    2028:				431ac5a0	PUSH_PB 	X13, X12, X11, X8
    202c:				07100000	MOVI 		X8, #0
    2030:				070e2600	MOVI 		X7, #9728
    2034:				07912700	MOVK 		X8, #9984, #2
    2038:				07160000	MOVI 		X11, #0
    203c:				02107c1f	INSERT 		X8, X7, #0, #31
    2040:				070e2400	MOVI 		X7, #9216
    2044:				07972500	MOVK 		X11, #9472, #2
    2048:				02167c1f	INSERT 		X11, X7, #0, #31
    204c:				43168420	PUSH_PB 	X11, X8, X8, X8
    2050:				020e0880	MOV		X7, PC
    2054:				071007a0	MOVI 		X8, #1952
    2058:				41400000	NOP
    205c:				41400000	NOP
    2060:				02d00202	SHLI.b64 	X8, #2
    2064:				00108381	ADD.s64 	X8, X8, X7
    2068:			15e00aa515480000	VF 		X8, #85
    2070:				070e0001	MOVI 		X7, #1
    2074:				4000f914	JUMPI 		#1220 <micro$local+0x4c4>
    2078:				0212b800	MOV 		X9, X11
    207c:				4000f912	JUMPI 		#1220 <micro$local+0x4c4>

0000000000002080 <_ZL6chainsILi1ELi1EEvPU3AS6fS1_t.vector.thread>:
    2080:				82040155	PSET.b32 	P1, #0
    2084:				00100018	VLDI 	V0, [S4], #0, #0, #0
    2088:				04180018	VLDI 	V2, [S6], #0, #0, #0
    208c:				02200018	VLDI 	V1, [S8], #0, #0, #0
    2090:				c180231e	VLOOPV2_V310 	S3, #8, #1, #1
    2094:				820047c1	VMULA.f32 	V1, V0, V2, P1
    2098:				820047c1	VMULA.f32 	V1, V0, V2, P1
    209c:				820047c1	VMULA.f32 	V1, V0, V2, P1
    20a0:				820047c1	VMULA.f32 	V1, V0, V2, P1
    20a4:				820047c1	VMULA.f32 	V1, V0, V2, P1
    20a8:				820047c1	VMULA.f32 	V1, V0, V2, P1
    20ac:				820047c1	VMULA.f32 	V1, V0, V2, P1
    20b0:				820047c1	VMULA.f32 	V1, V0, V2, P1
    20b4:				4228010a	VSTI 	V1, [S10], #0, #2, P1, #0
    20b8:				c0000017	SEND

00000000000020bc <_ZL6chainsILi2ELi1EEvPU3AS6fS1_t.vector.thread>:
    20bc:				82040155	PSET.b32 	P1, #0
    20c0:				00100018	VLDI 	V0, [S4], #0, #0, #0
    20c4:				06180018	VLDI 	V3, [S6], #0, #0, #0
    20c8:				04200018	VLDI 	V2, [S8], #0, #0, #0
    20cc:				02280018	VLDI 	V1, [S10], #0, #0, #0
    20d0:				c180431e	VLOOPV2_V310 	S3, #16, #1, #1
    20d4:				840067c1	VMULA.f32 	V2, V0, V3, P1
    20d8:				820067c1	VMULA.f32 	V1, V0, V3, P1
    20dc:				840067c1	VMULA.f32 	V2, V0, V3, P1
    20e0:				820067c1	VMULA.f32 	V1, V0, V3, P1
    20e4:				840067c1	VMULA.f32 	V2, V0, V3, P1
    20e8:				820067c1	VMULA.f32 	V1, V0, V3, P1
    20ec:				840067c1	VMULA.f32 	V2, V0, V3, P1
    20f0:				820067c1	VMULA.f32 	V1, V0, V3, P1
    20f4:				840067c1	VMULA.f32 	V2, V0, V3, P1
    20f8:				820067c1	VMULA.f32 	V1, V0, V3, P1
    20fc:				840067c1	VMULA.f32 	V2, V0, V3, P1
    2100:				820067c1	VMULA.f32 	V1, V0, V3, P1
    2104:				840067c1	VMULA.f32 	V2, V0, V3, P1
    2108:				820067c1	VMULA.f32 	V1, V0, V3, P1
    210c:				840067c1	VMULA.f32 	V2, V0, V3, P1
    2110:				820067c1	VMULA.f32 	V1, V0, V3, P1
    2114:				4430010a	VSTI 	V2, [S12], #0, #2, P1, #0
    2118:				4238010a	VSTI 	V1, [S14], #0, #2, P1, #0
    211c:				c0000017	SEND

0000000000002120 <_ZL6chainsILi3ELi1EEvPU3AS6fS1_t.vector.thread>:
    2120:				82040155	PSET.b32 	P1, #0
    2124:				00100018	VLDI 	V0, [S4], #0, #0, #0
    2128:				08180018	VLDI 	V4, [S6], #0, #0, #0
    212c:				06200018	VLDI 	V3, [S8], #0, #0, #0
    2130:				04280018	VLDI 	V2, [S10], #0, #0, #0
    2134:				02300018	VLDI 	V1, [S12], #0, #0, #0
    2138:				c180631e	VLOOPV2_V310 	S3, #24, #1, #1
    213c:				860087c1	VMULA.f32 	V3, V0, V4, P1
    2140:				840087c1	VMULA.f32 	V2, V0, V4, P1
    2144:				820087c1	VMULA.f32 	V1, V0, V4, P1
    2148:				860087c1	VMULA.f32 	V3, V0, V4, P1
    214c:				840087c1	VMULA.f32 	V2, V0, V4, P1
    2150:				820087c1	VMULA.f32 	V1, V0, V4, P1
    2154:				860087c1	VMULA.f32 	V3, V0, V4, P1
    2158:				840087c1	VMULA.f32 	V2, V0, V4, P1
    215c:				820087c1	VMULA.f32 	V1, V0, V4, P1
    2160:				860087c1	VMULA.f32 	V3, V0, V4, P1
    2164:				840087c1	VMULA.f32 	V2, V0, V4, P1
    2168:				820087c1	VMULA.f32 	V1, V0, V4, P1
    216c:				860087c1	VMULA.f32 	V3, V0, V4, P1
    2170:				840087c1	VMULA.f32 	V2, V0, V4, P1
    2174:				820087c1	VMULA.f32 	V1, V0, V4, P1
    2178:				860087c1	VMULA.f32 	V3, V0, V4, P1
    217c:				840087c1	VMULA.f32 	V2, V0, V4, P1
    2180:				820087c1	VMULA.f32 	V1, V0, V4, P1
    2184:				860087c1	VMULA.f32 	V3, V0, V4, P1
    2188:				840087c1	VMULA.f32 	V2, V0, V4, P1
    218c:				820087c1	VMULA.f32 	V1, V0, V4, P1
    2190:				860087c1	VMULA.f32 	V3, V0, V4, P1
    2194:				840087c1	VMULA.f32 	V2, V0, V4, P1
    2198:				820087c1	VMULA.f32 	V1, V0, V4, P1
    219c:				4638010a	VSTI 	V3, [S14], #0, #2, P1, #0
    21a0:				4440010a	VSTI 	V2, [S16], #0, #2, P1, #0
    21a4:				4248010a	VSTI 	V1, [S18], #0, #2, P1, #0
    21a8:				c0000017	SEND

00000000000021ac <_ZL6chainsILi4ELi1EEvPU3AS6fS1_t.vector.thread>:
    21ac:				82040155	PSET.b32 	P1, #0
    21b0:				00100018	VLDI 	V0, [S4], #0, #0, #0
    21b4:				0a180018	VLDI 	V5, [S6], #0, #0, #0
    21b8:				08200018	VLDI 	V4, [S8], #0, #0, #0
    21bc:				06280018	VLDI 	V3, [S10], #0, #0, #0
    21c0:				04300018	VLDI 	V2, [S12], #0, #0, #0
    21c4:				02380018	VLDI 	V1, [S14], #0, #0, #0
    21c8:				c180831e	VLOOPV2_V310 	S3, #32, #1, #1
    21cc:				8800a7c1	VMULA.f32 	V4, V0, V5, P1
    21d0:				8600a7c1	VMULA.f32 	V3, V0, V5, P1
    21d4:				8400a7c1	VMULA.f32 	V2, V0, V5, P1
    21d8:				8200a7c1	VMULA.f32 	V1, V0, V5, P1
    21dc:				8800a7c1	VMULA.f32 	V4, V0, V5, P1
    21e0:				8600a7c1	VMULA.f32 	V3, V0, V5, P1
    21e4:				8400a7c1	VMULA.f32 	V2, V0, V5, P1
    21e8:				8200a7c1	VMULA.f32 	V1, V0, V5, P1
    21ec:				8800a7c1	VMULA.f32 	V4, V0, V5, P1
    21f0:				8600a7c1	VMULA.f32 	V3, V0, V5, P1
    21f4:				8400a7c1	VMULA.f32 	V2, V0, V5, P1
    21f8:				8200a7c1	VMULA.f32 	V1, V0, V5, P1
    21fc:				8800a7c1	VMULA.f32 	V4, V0, V5, P1
    2200:				8600a7c1	VMULA.f32 	V3, V0, V5, P1
    2204:				8400a7c1	VMULA.f32 	V2, V0, V5, P1
    2208:				8200a7c1	VMULA.f32 	V1, V0, V5, P1
    220c:				8800a7c1	VMULA.f32 	V4, V0, V5, P1
    2210:				8600a7c1	VMULA.f32 	V3, V0, V5, P1
    2214:				8400a7c1	VMULA.f32 	V2, V0, V5, P1
    2218:				8200a7c1	VMULA.f32 	V1, V0, V5, P1
    221c:				8800a7c1	VMULA.f32 	V4, V0, V5, P1
    2220:				8600a7c1	VMULA.f32 	V3, V0, V5, P1
    2224:				8400a7c1	VMULA.f32 	V2, V0, V5, P1
    2228:				8200a7c1	VMULA.f32 	V1, V0, V5, P1
    222c:				8800a7c1	VMULA.f32 	V4, V0, V5, P1
    2230:				8600a7c1	VMULA.f32 	V3, V0, V5, P1
    2234:				8400a7c1	VMULA.f32 	V2, V0, V5, P1
    2238:				8200a7c1	VMULA.f32 	V1, V0, V5, P1
    223c:				8800a7c1	VMULA.f32 	V4, V0, V5, P1
    2240:				8600a7c1	VMULA.f32 	V3, V0, V5, P1
    2244:				8400a7c1	VMULA.f32 	V2, V0, V5, P1
    2248:				8200a7c1	VMULA.f32 	V1, V0, V5, P1
    224c:				4840010a	VSTI 	V4, [S16], #0, #2, P1, #0
    2250:				4648010a	VSTI 	V3, [S18], #0, #2, P1, #0
    2254:				4450010a	VSTI 	V2, [S20], #0, #2, P1, #0
    2258:				4258010a	VSTI 	V1, [S22], #0, #2, P1, #0
    225c:				c0000017	SEND

0000000000002260 <_ZL6chainsILi5ELi1EEvPU3AS6fS1_t.vector.thread>:
    2260:				82040155	PSET.b32 	P1, #0
    2264:				00100018	VLDI 	V0, [S4], #0, #0, #0
    2268:				0c180018	VLDI 	V6, [S6], #0, #0, #0
    226c:				0a200018	VLDI 	V5, [S8], #0, #0, #0
    2270:				08280018	VLDI 	V4, [S10], #0, #0, #0
    2274:				06300018	VLDI 	V3, [S12], #0, #0, #0
    2278:				04380018	VLDI 	V2, [S14], #0, #0, #0
    227c:				02400018	VLDI 	V1, [S16], #0, #0, #0
    2280:				c180a31e	VLOOPV2_V310 	S3, #40, #1, #1
    2284:				8a00c7c1	VMULA.f32 	V5, V0, V6, P1
    2288:				8800c7c1	VMULA.f32 	V4, V0, V6, P1
    228c:				8600c7c1	VMULA.f32 	V3, V0, V6, P1
    2290:				8400c7c1	VMULA.f32 	V2, V0, V6, P1
    2294:				8200c7c1	VMULA.f32 	V1, V0, V6, P1
    2298:				8a00c7c1	VMULA.f32 	V5, V0, V6, P1
    229c:				8800c7c1	VMULA.f32 	V4, V0, V6, P1
    22a0:				8600c7c1	VMULA.f32 	V3, V0, V6, P1
    22a4:				8400c7c1	VMULA.f32 	V2, V0, V6, P1
    22a8:				8200c7c1	VMULA.f32 	V1, V0, V6, P1
    22ac:				8a00c7c1	VMULA.f32 	V5, V0, V6, P1
    22b0:				8800c7c1	VMULA.f32 	V4, V0, V6, P1
    22b4:				8600c7c1	VMULA.f32 	V3, V0, V6, P1
    22b8:				8400c7c1	VMULA.f32 	V2, V0, V6, P1
    22bc:				8200c7c1	VMULA.f32 	V1, V0, V6, P1
    22c0:				8a00c7c1	VMULA.f32 	V5, V0, V6, P1
    22c4:				8800c7c1	VMULA.f32 	V4, V0, V6, P1
    22c8:				8600c7c1	VMULA.f32 	V3, V0, V6, P1
    22cc:				8400c7c1	VMULA.f32 	V2, V0, V6, P1
    22d0:				8200c7c1	VMULA.f32 	V1, V0, V6, P1
    22d4:				8a00c7c1	VMULA.f32 	V5, V0, V6, P1
    22d8:				8800c7c1	VMULA.f32 	V4, V0, V6, P1
    22dc:				8600c7c1	VMULA.f32 	V3, V0, V6, P1
    22e0:				8400c7c1	VMULA.f32 	V2, V0, V6, P1
    22e4:				8200c7c1	VMULA.f32 	V1, V0, V6, P1
    22e8:				8a00c7c1	VMULA.f32 	V5, V0, V6, P1
    22ec:				8800c7c1	VMULA.f32 	V4, V0, V6, P1
    22f0:				8600c7c1	VMULA.f32 	V3, V0, V6, P1
    22f4:				8400c7c1	VMULA.f32 	V2, V0, V6, P1
    22f8:				8200c7c1	VMULA.f32 	V1, V0, V6, P1
    22fc:				8a00c7c1	VMULA.f32 	V5, V0, V6, P1
    2300:				8800c7c1	VMULA.f32 	V4, V0, V6, P1
    2304:				8600c7c1	VMULA.f32 	V3, V0, V6, P1
    2308:				8400c7c1	VMULA.f32 	V2, V0, V6, P1
    230c:				8200c7c1	VMULA.f32 	V1, V0, V6, P1
    2310:				8a00c7c1	VMULA.f32 	V5, V0, V6, P1
    2314:				8800c7c1	VMULA.f32 	V4, V0, V6, P1
    2318:				8600c7c1	VMULA.f32 	V3, V0, V6, P1
    231c:				8400c7c1	VMULA.f32 	V2, V0, V6, P1
    2320:				8200c7c1	VMULA.f32 	V1, V0, V6, P1
    2324:				4a48010a	VSTI 	V5, [S18], #0, #2, P1, #0
    2328:				4850010a	VSTI 	V4, [S20], #0, #2, P1, #0
    232c:				4658010a	VSTI 	V3, [S22], #0, #2, P1, #0
    2330:				4460010a	VSTI 	V2, [S24], #0, #2, P1, #0
    2334:				4268010a	VSTI 	V1, [S26], #0, #2, P1, #0
    2338:				c0000017	SEND

000000000000233c <_ZL6chainsILi6ELi1EEvPU3AS6fS1_t.vector.thread>:
    233c:				82040155	PSET.b32 	P1, #0
    2340:				00100018	VLDI 	V0, [S4], #0, #0, #0
    2344:				0e180018	VLDI 	V7, [S6], #0, #0, #0
    2348:				0c200018	VLDI 	V6, [S8], #0, #0, #0
    234c:				0a280018	VLDI 	V5, [S10], #0, #0, #0
    2350:				08300018	VLDI 	V4, [S12], #0, #0, #0
    2354:				06380018	VLDI 	V3, [S14], #0, #0, #0
    2358:				04400018	VLDI 	V2, [S16], #0, #0, #0
    235c:				02480018	VLDI 	V1, [S18], #0, #0, #0
    2360:				c180c31e	VLOOPV2_V310 	S3, #48, #1, #1
    2364:				8c00e7c1	VMULA.f32 	V6, V0, V7, P1
    2368:				8a00e7c1	VMULA.f32 	V5, V0, V7, P1
    236c:				8800e7c1	VMULA.f32 	V4, V0, V7, P1
    2370:				8600e7c1	VMULA.f32 	V3, V0, V7, P1
    2374:				8400e7c1	VMULA.f32 	V2, V0, V7, P1
    2378:				8200e7c1	VMULA.f32 	V1, V0, V7, P1
    237c:				8c00e7c1	VMULA.f32 	V6, V0, V7, P1
    2380:				8a00e7c1	VMULA.f32 	V5, V0, V7, P1
    2384:				8800e7c1	VMULA.f32 	V4, V0, V7, P1
    2388:				8600e7c1	VMULA.f32 	V3, V0, V7, P1
    238c:				8400e7c1	VMULA.f32 	V2, V0, V7, P1
    2390:				8200e7c1	VMULA.f32 	V1, V0, V7, P1
    2394:				8c00e7c1	VMULA.f32 	V6, V0, V7, P1
    2398:				8a00e7c1	VMULA.f32 	V5, V0, V7, P1
    239c:				8800e7c1	VMULA.f32 	V4, V0, V7, P1
    23a0:				8600e7c1	VMULA.f32 	V3, V0, V7, P1
    23a4:				8400e7c1	VMULA.f32 	V2, V0, V7, P1
    23a8:				8200e7c1	VMULA.f32 	V1, V0, V7, P1
    23ac:				8c00e7c1	VMULA.f32 	V6, V0, V7, P1
    23b0:				8a00e7c1	VMULA.f32 	V5, V0, V7, P1
    23b4:				8800e7c1	VMULA.f32 	V4, V0, V7, P1
    23b8:				8600e7c1	VMULA.f32 	V3, V0, V7, P1
    23bc:				8400e7c1	VMULA.f32 	V2, V0, V7, P1
    23c0:				8200e7c1	VMULA.f32 	V1, V0, V7, P1
    23c4:				8c00e7c1	VMULA.f32 	V6, V0, V7, P1
    23c8:				8a00e7c1	VMULA.f32 	V5, V0, V7, P1
    23cc:				8800e7c1	VMULA.f32 	V4, V0, V7, P1
    23d0:				8600e7c1	VMULA.f32 	V3, V0, V7, P1
    23d4:				8400e7c1	VMULA.f32 	V2, V0, V7, P1
    23d8:				8200e7c1	VMULA.f32 	V1, V0, V7, P1
    23dc:				8c00e7c1	VMULA.f32 	V6, V0, V7, P1
    23e0:				8a00e7c1	VMULA.f32 	V5, V0, V7, P1
    23e4:				8800e7c1	VMULA.f32 	V4, V0, V7, P1
    23e8:				8600e7c1	VMULA.f32 	V3, V0, V7, P1
    23ec:				8400e7c1	VMULA.f32 	V2, V0, V7, P1
    23f0:				8200e7c1	VMULA.f32 	V1, V0, V7, P1
    23f4:				8c00e7c1	VMULA.f32 	V6, V0, V7, P1
    23f8:				8a00e7c1	VMULA.f32 	V5, V0, V7, P1
    23fc:				8800e7c1	VMULA.f32 	V4, V0, V7, P1
    2400:				8600e7c1	VMULA.f32 	V3, V0, V7, P1
    2404:				8400e7c1	VMULA.f32 	V2, V0, V7, P1
    2408:				8200e7c1	VMULA.f32 	V1, V0, V7, P1
    240c:				8c00e7c1	VMULA.f32 	V6, V0, V7, P1
    2410:				8a00e7c1	VMULA.f32 	V5, V0, V7, P1
    2414:				8800e7c1	VMULA.f32 	V4, V0, V7, P1
    2418:				8600e7c1	VMULA.f32 	V3, V0, V7, P1
    241c:				8400e7c1	VMULA.f32 	V2, V0, V7, P1
    2420:				8200e7c1	VMULA.f32 	V1, V0, V7, P1
    2424:				4c50010a	VSTI 	V6, [S20], #0, #2, P1, #0
    2428:				4a58010a	VSTI 	V5, [S22], #0, #2, P1, #0
    242c:				4860010a	VSTI 	V4, [S24], #0, #2, P1, #0
    2430:				4668010a	VSTI 	V3, [S26], #0, #2, P1, #0
    2434:				4470010a	VSTI 	V2, [S28], #0, #2, P1, #0
    2438:				4278010a	VSTI 	V1, [S30], #0, #2, P1, #0
    243c:				c0000017	SEND

0000000000002440 <_ZL6chainsILi8ELi1EEvPU3AS6fS1_t.vector.thread>:
    2440:				82040155	PSET.b32 	P1, #0
    2444:				00100018	VLDI 	V0, [S4], #0, #0, #0
    2448:				12180018	VLDI 	V9, [S6], #0, #0, #0
    244c:				10200018	VLDI 	V8, [S8], #0, #0, #0
    2450:				0e280018	VLDI 	V7, [S10], #0, #0, #0
    2454:				0c300018	VLDI 	V6, [S12], #0, #0, #0
    2458:				0a380018	VLDI 	V5, [S14], #0, #0, #0
    245c:				08400018	VLDI 	V4, [S16], #0, #0, #0
    2460:				06480018	VLDI 	V3, [S18], #0, #0, #0
    2464:				04500018	VLDI 	V2, [S20], #0, #0, #0
    2468:				02580018	VLDI 	V1, [S22], #0, #0, #0
    246c:				c181031e	VLOOPV2_V310 	S3, #64, #1, #1
    2470:				900127c1	VMULA.f32 	V8, V0, V9, P1
    2474:				8e0127c1	VMULA.f32 	V7, V0, V9, P1
    2478:				8c0127c1	VMULA.f32 	V6, V0, V9, P1
    247c:				8a0127c1	VMULA.f32 	V5, V0, V9, P1
    2480:				880127c1	VMULA.f32 	V4, V0, V9, P1
    2484:				860127c1	VMULA.f32 	V3, V0, V9, P1
    2488:				840127c1	VMULA.f32 	V2, V0, V9, P1
    248c:				820127c1	VMULA.f32 	V1, V0, V9, P1
    2490:				900127c1	VMULA.f32 	V8, V0, V9, P1
    2494:				8e0127c1	VMULA.f32 	V7, V0, V9, P1
    2498:				8c0127c1	VMULA.f32 	V6, V0, V9, P1
    249c:				8a0127c1	VMULA.f32 	V5, V0, V9, P1
    24a0:				880127c1	VMULA.f32 	V4, V0, V9, P1
    24a4:				860127c1	VMULA.f32 	V3, V0, V9, P1
    24a8:				840127c1	VMULA.f32 	V2, V0, V9, P1
    24ac:				820127c1	VMULA.f32 	V1, V0, V9, P1
    24b0:				900127c1	VMULA.f32 	V8, V0, V9, P1
    24b4:				8e0127c1	VMULA.f32 	V7, V0, V9, P1
    24b8:				8c0127c1	VMULA.f32 	V6, V0, V9, P1
    24bc:				8a0127c1	VMULA.f32 	V5, V0, V9, P1
    24c0:				880127c1	VMULA.f32 	V4, V0, V9, P1
    24c4:				860127c1	VMULA.f32 	V3, V0, V9, P1
    24c8:				840127c1	VMULA.f32 	V2, V0, V9, P1
    24cc:				820127c1	VMULA.f32 	V1, V0, V9, P1
    24d0:				900127c1	VMULA.f32 	V8, V0, V9, P1
    24d4:				8e0127c1	VMULA.f32 	V7, V0, V9, P1
    24d8:				8c0127c1	VMULA.f32 	V6, V0, V9, P1
    24dc:				8a0127c1	VMULA.f32 	V5, V0, V9, P1
    24e0:				880127c1	VMULA.f32 	V4, V0, V9, P1
    24e4:				860127c1	VMULA.f32 	V3, V0, V9, P1
    24e8:				840127c1	VMULA.f32 	V2, V0, V9, P1
    24ec:				820127c1	VMULA.f32 	V1, V0, V9, P1
    24f0:				900127c1	VMULA.f32 	V8, V0, V9, P1
    24f4:				8e0127c1	VMULA.f32 	V7, V0, V9, P1
    24f8:				8c0127c1	VMULA.f32 	V6, V0, V9, P1
    24fc:				8a0127c1	VMULA.f32 	V5, V0, V9, P1
    2500:				880127c1	VMULA.f32 	V4, V0, V9, P1
    2504:				860127c1	VMULA.f32 	V3, V0, V9, P1
    2508:				840127c1	VMULA.f32 	V2, V0, V9, P1
    250c:				820127c1	VMULA.f32 	V1, V0, V9, P1
    2510:				900127c1	VMULA.f32 	V8, V0, V9, P1
    2514:				8e0127c1	VMULA.f32 	V7, V0, V9, P1
    2518:				8c0127c1	VMULA.f32 	V6, V0, V9, P1
    251c:				8a0127c1	VMULA.f32 	V5, V0, V9, P1
    2520:				880127c1	VMULA.f32 	V4, V0, V9, P1
    2524:				860127c1	VMULA.f32 	V3, V0, V9, P1
    2528:				840127c1	VMULA.f32 	V2, V0, V9, P1
    252c:				820127c1	VMULA.f32 	V1, V0, V9, P1
    2530:				900127c1	VMULA.f32 	V8, V0, V9, P1
    2534:				8e0127c1	VMULA.f32 	V7, V0, V9, P1
    2538:				8c0127c1	VMULA.f32 	V6, V0, V9, P1
    253c:				8a0127c1	VMULA.f32 	V5, V0, V9, P1
    2540:				880127c1	VMULA.f32 	V4, V0, V9, P1
    2544:				860127c1	VMULA.f32 	V3, V0, V9, P1
    2548:				840127c1	VMULA.f32 	V2, V0, V9, P1
    254c:				820127c1	VMULA.f32 	V1, V0, V9, P1
    2550:				900127c1	VMULA.f32 	V8, V0, V9, P1
    2554:				8e0127c1	VMULA.f32 	V7, V0, V9, P1
    2558:				8c0127c1	VMULA.f32 	V6, V0, V9, P1
    255c:				8a0127c1	VMULA.f32 	V5, V0, V9, P1
    2560:				880127c1	VMULA.f32 	V4, V0, V9, P1
    2564:				860127c1	VMULA.f32 	V3, V0, V9, P1
    2568:				840127c1	VMULA.f32 	V2, V0, V9, P1
    256c:				820127c1	VMULA.f32 	V1, V0, V9, P1
    2570:				5060010a	VSTI 	V8, [S24], #0, #2, P1, #0
    2574:				4e68010a	VSTI 	V7, [S26], #0, #2, P1, #0
    2578:				4c70010a	VSTI 	V6, [S28], #0, #2, P1, #0
    257c:				4a78010a	VSTI 	V5, [S30], #0, #2, P1, #0
    2580:				4880010a	VSTI 	V4, [S32], #0, #2, P1, #0
    2584:				4688010a	VSTI 	V3, [S34], #0, #2, P1, #0
    2588:				4490010a	VSTI 	V2, [S36], #0, #2, P1, #0
    258c:				4298010a	VSTI 	V1, [S38], #0, #2, P1, #0
    2590:				c0000017	SEND

0000000000002594 <_ZL6chainsILi12ELi1EEvPU3AS6fS1_t.vector.thread>:
    2594:				82040155	PSET.b32 	P1, #0
    2598:				00100018	VLDI 	V0, [S4], #0, #0, #0
    259c:				1a180018	VLDI 	V13, [S6], #0, #0, #0
    25a0:				18200018	VLDI 	V12, [S8], #0, #0, #0
    25a4:				16280018	VLDI 	V11, [S10], #0, #0, #0
    25a8:				14300018	VLDI 	V10, [S12], #0, #0, #0
    25ac:				12380018	VLDI 	V9, [S14], #0, #0, #0
    25b0:				10400018	VLDI 	V8, [S16], #0, #0, #0
    25b4:				0e480018	VLDI 	V7, [S18], #0, #0, #0
    25b8:				0c500018	VLDI 	V6, [S20], #0, #0, #0
    25bc:				0a580018	VLDI 	V5, [S22], #0, #0, #0
    25c0:				08600018	VLDI 	V4, [S24], #0, #0, #0
    25c4:				06680018	VLDI 	V3, [S26], #0, #0, #0
    25c8:				04700018	VLDI 	V2, [S28], #0, #0, #0
    25cc:				02780018	VLDI 	V1, [S30], #0, #0, #0
    25d0:				c181831e	VLOOPV2_V310 	S3, #96, #1, #1
    25d4:				9801a7c1	VMULA.f32 	V12, V0, V13, P1
    25d8:				9601a7c1	VMULA.f32 	V11, V0, V13, P1
    25dc:				9401a7c1	VMULA.f32 	V10, V0, V13, P1
    25e0:				9201a7c1	VMULA.f32 	V9, V0, V13, P1
    25e4:				9001a7c1	VMULA.f32 	V8, V0, V13, P1
    25e8:				8e01a7c1	VMULA.f32 	V7, V0, V13, P1
    25ec:				8c01a7c1	VMULA.f32 	V6, V0, V13, P1
    25f0:				8a01a7c1	VMULA.f32 	V5, V0, V13, P1
    25f4:				8801a7c1	VMULA.f32 	V4, V0, V13, P1
    25f8:				8601a7c1	VMULA.f32 	V3, V0, V13, P1
    25fc:				8401a7c1	VMULA.f32 	V2, V0, V13, P1
    2600:				8201a7c1	VMULA.f32 	V1, V0, V13, P1
    2604:				9801a7c1	VMULA.f32 	V12, V0, V13, P1
    2608:				9601a7c1	VMULA.f32 	V11, V0, V13, P1
    260c:				9401a7c1	VMULA.f32 	V10, V0, V13, P1
    2610:				9201a7c1	VMULA.f32 	V9, V0, V13, P1
    2614:				9001a7c1	VMULA.f32 	V8, V0, V13, P1
    2618:				8e01a7c1	VMULA.f32 	V7, V0, V13, P1
    261c:				8c01a7c1	VMULA.f32 	V6, V0, V13, P1
    2620:				8a01a7c1	VMULA.f32 	V5, V0, V13, P1
    2624:				8801a7c1	VMULA.f32 	V4, V0, V13, P1
    2628:				8601a7c1	VMULA.f32 	V3, V0, V13, P1
    262c:				8401a7c1	VMULA.f32 	V2, V0, V13, P1
    2630:				8201a7c1	VMULA.f32 	V1, V0, V13, P1
    2634:				9801a7c1	VMULA.f32 	V12, V0, V13, P1
    2638:				9601a7c1	VMULA.f32 	V11, V0, V13, P1
    263c:				9401a7c1	VMULA.f32 	V10, V0, V13, P1
    2640:				9201a7c1	VMULA.f32 	V9, V0, V13, P1
    2644:				9001a7c1	VMULA.f32 	V8, V0, V13, P1
    2648:				8e01a7c1	VMULA.f32 	V7, V0, V13, P1
    264c:				8c01a7c1	VMULA.f32 	V6, V0, V13, P1
    2650:				8a01a7c1	VMULA.f32 	V5, V0, V13, P1
    2654:				8801a7c1	VMULA.f32 	V4, V0, V13, P1
    2658:				8601a7c1	VMULA.f32 	V3, V0, V13, P1
    265c:				8401a7c1	VMULA.f32 	V2, V0, V13, P1
    2660:				8201a7c1	VMULA.f32 	V1, V0, V13, P1
    2664:				9801a7c1	VMULA.f32 	V12, V0, V13, P1
    2668:				9601a7c1	VMULA.f32 	V11, V0, V13, P1
    266c:				9401a7c1	VMULA.f32 	V10, V0, V13, P1
    2670:				9201a7c1	VMULA.f32 	V9, V0, V13, P1
    2674:				9001a7c1	VMULA.f32 	V8, V0, V13, P1
    2678:				8e01a7c1	VMULA.f32 	V7, V0, V13, P1
    267c:				8c01a7c1	VMULA.f32 	V6, V0, V13, P1
    2680:				8a01a7c1	VMULA.f32 	V5, V0, V13, P1
    2684:				8801a7c1	VMULA.f32 	V4, V0, V13, P1
    2688:				8601a7c1	VMULA.f32 	V3, V0, V13, P1
    268c:				8401a7c1	VMULA.f32 	V2, V0, V13, P1
    2690:				8201a7c1	VMULA.f32 	V1, V0, V13, P1
    2694:				9801a7c1	VMULA.f32 	V12, V0, V13, P1
    2698:				9601a7c1	VMULA.f32 	V11, V0, V13, P1
    269c:				9401a7c1	VMULA.f32 	V10, V0, V13, P1
    26a0:				9201a7c1	VMULA.f32 	V9, V0, V13, P1
    26a4:				9001a7c1	VMULA.f32 	V8, V0, V13, P1
    26a8:				8e01a7c1	VMULA.f32 	V7, V0, V13, P1
    26ac:				8c01a7c1	VMULA.f32 	V6, V0, V13, P1
    26b0:				8a01a7c1	VMULA.f32 	V5, V0, V13, P1
    26b4:				8801a7c1	VMULA.f32 	V4, V0, V13, P1
    26b8:				8601a7c1	VMULA.f32 	V3, V0, V13, P1
    26bc:				8401a7c1	VMULA.f32 	V2, V0, V13, P1
    26c0:				8201a7c1	VMULA.f32 	V1, V0, V13, P1
    26c4:				9801a7c1	VMULA.f32 	V12, V0, V13, P1
    26c8:				9601a7c1	VMULA.f32 	V11, V0, V13, P1
    26cc:				9401a7c1	VMULA.f32 	V10, V0, V13, P1
    26d0:				9201a7c1	VMULA.f32 	V9, V0, V13, P1
    26d4:				9001a7c1	VMULA.f32 	V8, V0, V13, P1
    26d8:				8e01a7c1	VMULA.f32 	V7, V0, V13, P1
    26dc:				8c01a7c1	VMULA.f32 	V6, V0, V13, P1
    26e0:				8a01a7c1	VMULA.f32 	V5, V0, V13, P1
    26e4:				8801a7c1	VMULA.f32 	V4, V0, V13, P1
    26e8:				8601a7c1	VMULA.f32 	V3, V0, V13, P1
    26ec:				8401a7c1	VMULA.f32 	V2, V0, V13, P1
    26f0:				8201a7c1	VMULA.f32 	V1, V0, V13, P1
    26f4:				9801a7c1	VMULA.f32 	V12, V0, V13, P1
    26f8:				9601a7c1	VMULA.f32 	V11, V0, V13, P1
    26fc:				9401a7c1	VMULA.f32 	V10, V0, V13, P1
    2700:				9201a7c1	VMULA.f32 	V9, V0, V13, P1
    2704:				9001a7c1	VMULA.f32 	V8, V0, V13, P1
    2708:				8e01a7c1	VMULA.f32 	V7, V0, V13, P1
    270c:				8c01a7c1	VMULA.f32 	V6, V0, V13, P1
    2710:				8a01a7c1	VMULA.f32 	V5, V0, V13, P1
    2714:				8801a7c1	VMULA.f32 	V4, V0, V13, P1
    2718:				8601a7c1	VMULA.f32 	V3, V0, V13, P1
    271c:				8401a7c1	VMULA.f32 	V2, V0, V13, P1
    2720:				8201a7c1	VMULA.f32 	V1, V0, V13, P1
    2724:				9801a7c1	VMULA.f32 	V12, V0, V13, P1
    2728:				9601a7c1	VMULA.f32 	V11, V0, V13, P1
    272c:				9401a7c1	VMULA.f32 	V10, V0, V13, P1
    2730:				9201a7c1	VMULA.f32 	V9, V0, V13, P1
    2734:				9001a7c1	VMULA.f32 	V8, V0, V13, P1
    2738:				8e01a7c1	VMULA.f32 	V7, V0, V13, P1
    273c:				8c01a7c1	VMULA.f32 	V6, V0, V13, P1
    2740:				8a01a7c1	VMULA.f32 	V5, V0, V13, P1
    2744:				8801a7c1	VMULA.f32 	V4, V0, V13, P1
    2748:				8601a7c1	VMULA.f32 	V3, V0, V13, P1
    274c:				8401a7c1	VMULA.f32 	V2, V0, V13, P1
    2750:				8201a7c1	VMULA.f32 	V1, V0, V13, P1
    2754:				5880010a	VSTI 	V12, [S32], #0, #2, P1, #0
    2758:				5688010a	VSTI 	V11, [S34], #0, #2, P1, #0
    275c:				5490010a	VSTI 	V10, [S36], #0, #2, P1, #0
    2760:				5298010a	VSTI 	V9, [S38], #0, #2, P1, #0
    2764:				50a0010a	VSTI 	V8, [S40], #0, #2, P1, #0
    2768:				4ea8010a	VSTI 	V7, [S42], #0, #2, P1, #0
    276c:				4cb0010a	VSTI 	V6, [S44], #0, #2, P1, #0
    2770:				4ab8010a	VSTI 	V5, [S46], #0, #2, P1, #0
    2774:				48c0010a	VSTI 	V4, [S48], #0, #2, P1, #0
    2778:				46c8010a	VSTI 	V3, [S50], #0, #2, P1, #0
    277c:				44d0010a	VSTI 	V2, [S52], #0, #2, P1, #0
    2780:				42d8010a	VSTI 	V1, [S54], #0, #2, P1, #0
    2784:				c0000017	SEND

0000000000002788 <_ZL6chainsILi16ELi1EEvPU3AS6fS1_t.vector.thread>:
    2788:				0c100018	VLDI 	V6, [S4], #0, #0, #0
    278c:				22180018	VLDI 	V17, [S6], #0, #0, #0
    2790:				82040155	PSET.b32 	P1, #0
    2794:				20200018	VLDI 	V16, [S8], #0, #0, #0
    2798:				1e280018	VLDI 	V15, [S10], #0, #0, #0
    279c:				1c300018	VLDI 	V14, [S12], #0, #0, #0
    27a0:				1a380018	VLDI 	V13, [S14], #0, #0, #0
    27a4:				18400018	VLDI 	V12, [S16], #0, #0, #0
    27a8:				16480018	VLDI 	V11, [S18], #0, #0, #0
    27ac:				14500018	VLDI 	V10, [S20], #0, #0, #0
    27b0:				12580018	VLDI 	V9, [S22], #0, #0, #0
    27b4:				10600018	VLDI 	V8, [S24], #0, #0, #0
    27b8:				0e680018	VLDI 	V7, [S26], #0, #0, #0
    27bc:				0a700018	VLDI 	V5, [S28], #0, #0, #0
    27c0:				08780018	VLDI 	V4, [S30], #0, #0, #0
    27c4:				06800018	VLDI 	V3, [S32], #0, #0, #0
    27c8:				04880018	VLDI 	V2, [S34], #0, #0, #0
    27cc:				02900018	VLDI 	V1, [S36], #0, #0, #0
    27d0:				00980018	VLDI 	V0, [S38], #0, #0, #0
    27d4:				c101059e	VLOOPV2_V310 	S2, #65, #2, #1
    27d8:				c181031e	VLOOPV2_V310 	S3, #64, #1, #1
    27dc:				a06227c1	VMULA.f32 	V16, V6, V17, P1
    27e0:				9e6227c1	VMULA.f32 	V15, V6, V17, P1
    27e4:				9c6227c1	VMULA.f32 	V14, V6, V17, P1
    27e8:				9a6227c1	VMULA.f32 	V13, V6, V17, P1
    27ec:				986227c1	VMULA.f32 	V12, V6, V17, P1
    27f0:				966227c1	VMULA.f32 	V11, V6, V17, P1
    27f4:				946227c1	VMULA.f32 	V10, V6, V17, P1
    27f8:				926227c1	VMULA.f32 	V9, V6, V17, P1
    27fc:				906227c1	VMULA.f32 	V8, V6, V17, P1
    2800:				8e6227c1	VMULA.f32 	V7, V6, V17, P1
    2804:				8a6227c1	VMULA.f32 	V5, V6, V17, P1
    2808:				886227c1	VMULA.f32 	V4, V6, V17, P1
    280c:				866227c1	VMULA.f32 	V3, V6, V17, P1
    2810:				846227c1	VMULA.f32 	V2, V6, V17, P1
    2814:				826227c1	VMULA.f32 	V1, V6, V17, P1
    2818:				806227c1	VMULA.f32 	V0, V6, V17, P1
    281c:				a06227c1	VMULA.f32 	V16, V6, V17, P1
    2820:				9e6227c1	VMULA.f32 	V15, V6, V17, P1
    2824:				9c6227c1	VMULA.f32 	V14, V6, V17, P1
    2828:				9a6227c1	VMULA.f32 	V13, V6, V17, P1
    282c:				986227c1	VMULA.f32 	V12, V6, V17, P1
    2830:				966227c1	VMULA.f32 	V11, V6, V17, P1
    2834:				946227c1	VMULA.f32 	V10, V6, V17, P1
    2838:				926227c1	VMULA.f32 	V9, V6, V17, P1
    283c:				906227c1	VMULA.f32 	V8, V6, V17, P1
    2840:				8e6227c1	VMULA.f32 	V7, V6, V17, P1
    2844:				8a6227c1	VMULA.f32 	V5, V6, V17, P1
    2848:				886227c1	VMULA.f32 	V4, V6, V17, P1
    284c:				866227c1	VMULA.f32 	V3, V6, V17, P1
    2850:				846227c1	VMULA.f32 	V2, V6, V17, P1
    2854:				826227c1	VMULA.f32 	V1, V6, V17, P1
    2858:				806227c1	VMULA.f32 	V0, V6, V17, P1
    285c:				a06227c1	VMULA.f32 	V16, V6, V17, P1
    2860:				9e6227c1	VMULA.f32 	V15, V6, V17, P1
    2864:				9c6227c1	VMULA.f32 	V14, V6, V17, P1
    2868:				9a6227c1	VMULA.f32 	V13, V6, V17, P1
    286c:				986227c1	VMULA.f32 	V12, V6, V17, P1
    2870:				966227c1	VMULA.f32 	V11, V6, V17, P1
    2874:				946227c1	VMULA.f32 	V10, V6, V17, P1
    2878:				926227c1	VMULA.f32 	V9, V6, V17, P1
    287c:				906227c1	VMULA.f32 	V8, V6, V17, P1
    2880:				8e6227c1	VMULA.f32 	V7, V6, V17, P1
    2884:				8a6227c1	VMULA.f32 	V5, V6, V17, P1
    2888:				886227c1	VMULA.f32 	V4, V6, V17, P1
    288c:				866227c1	VMULA.f32 	V3, V6, V17, P1
    2890:				846227c1	VMULA.f32 	V2, V6, V17, P1
    2894:				826227c1	VMULA.f32 	V1, V6, V17, P1
    2898:				806227c1	VMULA.f32 	V0, V6, V17, P1
    289c:				a06227c1	VMULA.f32 	V16, V6, V17, P1
    28a0:				9e6227c1	VMULA.f32 	V15, V6, V17, P1
    28a4:				9c6227c1	VMULA.f32 	V14, V6, V17, P1
    28a8:				9a6227c1	VMULA.f32 	V13, V6, V17, P1
    28ac:				986227c1	VMULA.f32 	V12, V6, V17, P1
    28b0:				966227c1	VMULA.f32 	V11, V6, V17, P1
    28b4:				946227c1	VMULA.f32 	V10, V6, V17, P1
    28b8:				926227c1	VMULA.f32 	V9, V6, V17, P1
    28bc:				906227c1	VMULA.f32 	V8, V6, V17, P1
    28c0:				8e6227c1	VMULA.f32 	V7, V6, V17, P1
    28c4:				8a6227c1	VMULA.f32 	V5, V6, V17, P1
    28c8:				886227c1	VMULA.f32 	V4, V6, V17, P1
    28cc:				866227c1	VMULA.f32 	V3, V6, V17, P1
    28d0:				846227c1	VMULA.f32 	V2, V6, V17, P1
    28d4:				826227c1	VMULA.f32 	V1, V6, V17, P1
    28d8:				806227c1	VMULA.f32 	V0, V6, V17, P1
    28dc:				c054010d	SMOVI 		S64, #10752
    28e0:				60a0010a	VSTI 	V16, [S40], #0, #2, P1, #0
    28e4:				5ea8010a	VSTI 	V15, [S42], #0, #2, P1, #0
    28e8:				5cb0010a	VSTI 	V14, [S44], #0, #2, P1, #0
    28ec:				5ab8010a	VSTI 	V13, [S46], #0, #2, P1, #0
    28f0:				58c0010a	VSTI 	V12, [S48], #0, #2, P1, #0
    28f4:				56c8010a	VSTI 	V11, [S50], #0, #2, P1, #0
    28f8:				54d0010a	VSTI 	V10, [S52], #0, #2, P1, #0
    28fc:				52d8010a	VSTI 	V9, [S54], #0, #2, P1, #0
    2900:				50e0010a	VSTI 	V8, [S56], #0, #2, P1, #0
    2904:				4ee8010a	VSTI 	V7, [S58], #0, #2, P1, #0
    2908:				4b00010a	VSTI 	V5, [S64], #0, #2, P1, #0
    290c:				c056010d	SMOVI 		S64, #11008
    2910:				4900010a	VSTI 	V4, [S64], #0, #2, P1, #0
    2914:				c058010d	SMOVI 		S64, #11264
    2918:				4700010a	VSTI 	V3, [S64], #0, #2, P1, #0
    291c:				c05a010d	SMOVI 		S64, #11520
    2920:				4500010a	VSTI 	V2, [S64], #0, #2, P1, #0
    2924:				c05c010d	SMOVI 		S64, #11776
    2928:				4300010a	VSTI 	V1, [S64], #0, #2, P1, #0
    292c:				c05e010d	SMOVI 		S64, #12032
    2930:				4100010a	VSTI 	V0, [S64], #0, #2, P1, #0
    2934:				c0000017	SEND

0000000000002938 <_ZL6chainsILi1ELi2EEvPU3AS6fS1_t.vector.thread>:
    2938:				82040155	PSET.b32 	P1, #0
    293c:				00100018	VLDI 	V0, [S4], #0, #0, #0
    2940:				02180018	VLDI 	V1, [S6], #0, #0, #0
    2944:				c180231e	VLOOPV2_V310 	S3, #8, #1, #1
    2948:				821007c0	VMUL.f32 	V1, V1, V0, P1
    294c:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2950:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2954:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2958:				821007c0	VMUL.f32 	V1, V1, V0, P1
    295c:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2960:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2964:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2968:				4220010a	VSTI 	V1, [S8], #0, #2, P1, #0
    296c:				c0000017	SEND

0000000000002970 <_ZL6chainsILi2ELi2EEvPU3AS6fS1_t.vector.thread>:
    2970:				82040155	PSET.b32 	P1, #0
    2974:				00100018	VLDI 	V0, [S4], #0, #0, #0
    2978:				04180018	VLDI 	V2, [S6], #0, #0, #0
    297c:				02200018	VLDI 	V1, [S8], #0, #0, #0
    2980:				c180431e	VLOOPV2_V310 	S3, #16, #1, #1
    2984:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2988:				821007c0	VMUL.f32 	V1, V1, V0, P1
    298c:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2990:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2994:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2998:				821007c0	VMUL.f32 	V1, V1, V0, P1
    299c:				842007c0	VMUL.f32 	V2, V2, V0, P1
    29a0:				821007c0	VMUL.f32 	V1, V1, V0, P1
    29a4:				842007c0	VMUL.f32 	V2, V2, V0, P1
    29a8:				821007c0	VMUL.f32 	V1, V1, V0, P1
    29ac:				842007c0	VMUL.f32 	V2, V2, V0, P1
    29b0:				821007c0	VMUL.f32 	V1, V1, V0, P1
    29b4:				842007c0	VMUL.f32 	V2, V2, V0, P1
    29b8:				821007c0	VMUL.f32 	V1, V1, V0, P1
    29bc:				842007c0	VMUL.f32 	V2, V2, V0, P1
    29c0:				821007c0	VMUL.f32 	V1, V1, V0, P1
    29c4:				4428010a	VSTI 	V2, [S10], #0, #2, P1, #0
    29c8:				4230010a	VSTI 	V1, [S12], #0, #2, P1, #0
    29cc:				c0000017	SEND

00000000000029d0 <_ZL6chainsILi3ELi2EEvPU3AS6fS1_t.vector.thread>:
    29d0:				82040155	PSET.b32 	P1, #0
    29d4:				00100018	VLDI 	V0, [S4], #0, #0, #0
    29d8:				06180018	VLDI 	V3, [S6], #0, #0, #0
    29dc:				04200018	VLDI 	V2, [S8], #0, #0, #0
    29e0:				02280018	VLDI 	V1, [S10], #0, #0, #0
    29e4:				c180631e	VLOOPV2_V310 	S3, #24, #1, #1
    29e8:				863007c0	VMUL.f32 	V3, V3, V0, P1
    29ec:				842007c0	VMUL.f32 	V2, V2, V0, P1
    29f0:				821007c0	VMUL.f32 	V1, V1, V0, P1
    29f4:				863007c0	VMUL.f32 	V3, V3, V0, P1
    29f8:				842007c0	VMUL.f32 	V2, V2, V0, P1
    29fc:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2a00:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2a04:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2a08:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2a0c:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2a10:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2a14:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2a18:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2a1c:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2a20:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2a24:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2a28:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2a2c:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2a30:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2a34:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2a38:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2a3c:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2a40:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2a44:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2a48:				4630010a	VSTI 	V3, [S12], #0, #2, P1, #0
    2a4c:				4438010a	VSTI 	V2, [S14], #0, #2, P1, #0
    2a50:				4240010a	VSTI 	V1, [S16], #0, #2, P1, #0
    2a54:				c0000017	SEND

0000000000002a58 <_ZL6chainsILi4ELi2EEvPU3AS6fS1_t.vector.thread>:
    2a58:				82040155	PSET.b32 	P1, #0
    2a5c:				00100018	VLDI 	V0, [S4], #0, #0, #0
    2a60:				08180018	VLDI 	V4, [S6], #0, #0, #0
    2a64:				06200018	VLDI 	V3, [S8], #0, #0, #0
    2a68:				04280018	VLDI 	V2, [S10], #0, #0, #0
    2a6c:				02300018	VLDI 	V1, [S12], #0, #0, #0
    2a70:				c180831e	VLOOPV2_V310 	S3, #32, #1, #1
    2a74:				884007c0	VMUL.f32 	V4, V4, V0, P1
    2a78:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2a7c:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2a80:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2a84:				884007c0	VMUL.f32 	V4, V4, V0, P1
    2a88:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2a8c:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2a90:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2a94:				884007c0	VMUL.f32 	V4, V4, V0, P1
    2a98:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2a9c:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2aa0:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2aa4:				884007c0	VMUL.f32 	V4, V4, V0, P1
    2aa8:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2aac:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2ab0:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2ab4:				884007c0	VMUL.f32 	V4, V4, V0, P1
    2ab8:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2abc:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2ac0:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2ac4:				884007c0	VMUL.f32 	V4, V4, V0, P1
    2ac8:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2acc:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2ad0:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2ad4:				884007c0	VMUL.f32 	V4, V4, V0, P1
    2ad8:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2adc:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2ae0:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2ae4:				884007c0	VMUL.f32 	V4, V4, V0, P1
    2ae8:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2aec:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2af0:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2af4:				4838010a	VSTI 	V4, [S14], #0, #2, P1, #0
    2af8:				4640010a	VSTI 	V3, [S16], #0, #2, P1, #0
    2afc:				4448010a	VSTI 	V2, [S18], #0, #2, P1, #0
    2b00:				4250010a	VSTI 	V1, [S20], #0, #2, P1, #0
    2b04:				c0000017	SEND

0000000000002b08 <_ZL6chainsILi5ELi2EEvPU3AS6fS1_t.vector.thread>:
    2b08:				82040155	PSET.b32 	P1, #0
    2b0c:				00100018	VLDI 	V0, [S4], #0, #0, #0
    2b10:				0a180018	VLDI 	V5, [S6], #0, #0, #0
    2b14:				08200018	VLDI 	V4, [S8], #0, #0, #0
    2b18:				06280018	VLDI 	V3, [S10], #0, #0, #0
    2b1c:				04300018	VLDI 	V2, [S12], #0, #0, #0
    2b20:				02380018	VLDI 	V1, [S14], #0, #0, #0
    2b24:				c180a31e	VLOOPV2_V310 	S3, #40, #1, #1
    2b28:				8a5007c0	VMUL.f32 	V5, V5, V0, P1
    2b2c:				884007c0	VMUL.f32 	V4, V4, V0, P1
    2b30:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2b34:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2b38:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2b3c:				8a5007c0	VMUL.f32 	V5, V5, V0, P1
    2b40:				884007c0	VMUL.f32 	V4, V4, V0, P1
    2b44:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2b48:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2b4c:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2b50:				8a5007c0	VMUL.f32 	V5, V5, V0, P1
    2b54:				884007c0	VMUL.f32 	V4, V4, V0, P1
    2b58:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2b5c:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2b60:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2b64:				8a5007c0	VMUL.f32 	V5, V5, V0, P1
    2b68:				884007c0	VMUL.f32 	V4, V4, V0, P1
    2b6c:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2b70:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2b74:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2b78:				8a5007c0	VMUL.f32 	V5, V5, V0, P1
    2b7c:				884007c0	VMUL.f32 	V4, V4, V0, P1
    2b80:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2b84:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2b88:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2b8c:				8a5007c0	VMUL.f32 	V5, V5, V0, P1
    2b90:				884007c0	VMUL.f32 	V4, V4, V0, P1
    2b94:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2b98:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2b9c:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2ba0:				8a5007c0	VMUL.f32 	V5, V5, V0, P1
    2ba4:				884007c0	VMUL.f32 	V4, V4, V0, P1
    2ba8:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2bac:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2bb0:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2bb4:				8a5007c0	VMUL.f32 	V5, V5, V0, P1
    2bb8:				884007c0	VMUL.f32 	V4, V4, V0, P1
    2bbc:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2bc0:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2bc4:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2bc8:				4a40010a	VSTI 	V5, [S16], #0, #2, P1, #0
    2bcc:				4848010a	VSTI 	V4, [S18], #0, #2, P1, #0
    2bd0:				4650010a	VSTI 	V3, [S20], #0, #2, P1, #0
    2bd4:				4458010a	VSTI 	V2, [S22], #0, #2, P1, #0
    2bd8:				4260010a	VSTI 	V1, [S24], #0, #2, P1, #0
    2bdc:				c0000017	SEND

0000000000002be0 <_ZL6chainsILi6ELi2EEvPU3AS6fS1_t.vector.thread>:
    2be0:				82040155	PSET.b32 	P1, #0
    2be4:				00100018	VLDI 	V0, [S4], #0, #0, #0
    2be8:				0c180018	VLDI 	V6, [S6], #0, #0, #0
    2bec:				0a200018	VLDI 	V5, [S8], #0, #0, #0
    2bf0:				08280018	VLDI 	V4, [S10], #0, #0, #0
    2bf4:				06300018	VLDI 	V3, [S12], #0, #0, #0
    2bf8:				04380018	VLDI 	V2, [S14], #0, #0, #0
    2bfc:				02400018	VLDI 	V1, [S16], #0, #0, #0
    2c00:				c180c31e	VLOOPV2_V310 	S3, #48, #1, #1
    2c04:				8c6007c0	VMUL.f32 	V6, V6, V0, P1
    2c08:				8a5007c0	VMUL.f32 	V5, V5, V0, P1
    2c0c:				884007c0	VMUL.f32 	V4, V4, V0, P1
    2c10:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2c14:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2c18:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2c1c:				8c6007c0	VMUL.f32 	V6, V6, V0, P1
    2c20:				8a5007c0	VMUL.f32 	V5, V5, V0, P1
    2c24:				884007c0	VMUL.f32 	V4, V4, V0, P1
    2c28:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2c2c:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2c30:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2c34:				8c6007c0	VMUL.f32 	V6, V6, V0, P1
    2c38:				8a5007c0	VMUL.f32 	V5, V5, V0, P1
    2c3c:				884007c0	VMUL.f32 	V4, V4, V0, P1
    2c40:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2c44:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2c48:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2c4c:				8c6007c0	VMUL.f32 	V6, V6, V0, P1
    2c50:				8a5007c0	VMUL.f32 	V5, V5, V0, P1
    2c54:				884007c0	VMUL.f32 	V4, V4, V0, P1
    2c58:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2c5c:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2c60:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2c64:				8c6007c0	VMUL.f32 	V6, V6, V0, P1
    2c68:				8a5007c0	VMUL.f32 	V5, V5, V0, P1
    2c6c:				884007c0	VMUL.f32 	V4, V4, V0, P1
    2c70:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2c74:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2c78:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2c7c:				8c6007c0	VMUL.f32 	V6, V6, V0, P1
    2c80:				8a5007c0	VMUL.f32 	V5, V5, V0, P1
    2c84:				884007c0	VMUL.f32 	V4, V4, V0, P1
    2c88:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2c8c:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2c90:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2c94:				8c6007c0	VMUL.f32 	V6, V6, V0, P1
    2c98:				8a5007c0	VMUL.f32 	V5, V5, V0, P1
    2c9c:				884007c0	VMUL.f32 	V4, V4, V0, P1
    2ca0:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2ca4:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2ca8:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2cac:				8c6007c0	VMUL.f32 	V6, V6, V0, P1
    2cb0:				8a5007c0	VMUL.f32 	V5, V5, V0, P1
    2cb4:				884007c0	VMUL.f32 	V4, V4, V0, P1
    2cb8:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2cbc:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2cc0:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2cc4:				4c48010a	VSTI 	V6, [S18], #0, #2, P1, #0
    2cc8:				4a50010a	VSTI 	V5, [S20], #0, #2, P1, #0
    2ccc:				4858010a	VSTI 	V4, [S22], #0, #2, P1, #0
    2cd0:				4660010a	VSTI 	V3, [S24], #0, #2, P1, #0
    2cd4:				4468010a	VSTI 	V2, [S26], #0, #2, P1, #0
    2cd8:				4270010a	VSTI 	V1, [S28], #0, #2, P1, #0
    2cdc:				c0000017	SEND

0000000000002ce0 <_ZL6chainsILi8ELi2EEvPU3AS6fS1_t.vector.thread>:
    2ce0:				82040155	PSET.b32 	P1, #0
    2ce4:				00100018	VLDI 	V0, [S4], #0, #0, #0
    2ce8:				10180018	VLDI 	V8, [S6], #0, #0, #0
    2cec:				0e200018	VLDI 	V7, [S8], #0, #0, #0
    2cf0:				0c280018	VLDI 	V6, [S10], #0, #0, #0
    2cf4:				0a300018	VLDI 	V5, [S12], #0, #0, #0
    2cf8:				08380018	VLDI 	V4, [S14], #0, #0, #0
    2cfc:				06400018	VLDI 	V3, [S16], #0, #0, #0
    2d00:				04480018	VLDI 	V2, [S18], #0, #0, #0
    2d04:				02500018	VLDI 	V1, [S20], #0, #0, #0
    2d08:				c181031e	VLOOPV2_V310 	S3, #64, #1, #1
    2d0c:				908007c0	VMUL.f32 	V8, V8, V0, P1
    2d10:				8e7007c0	VMUL.f32 	V7, V7, V0, P1
    2d14:				8c6007c0	VMUL.f32 	V6, V6, V0, P1
    2d18:				8a5007c0	VMUL.f32 	V5, V5, V0, P1
    2d1c:				884007c0	VMUL.f32 	V4, V4, V0, P1
    2d20:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2d24:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2d28:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2d2c:				908007c0	VMUL.f32 	V8, V8, V0, P1
    2d30:				8e7007c0	VMUL.f32 	V7, V7, V0, P1
    2d34:				8c6007c0	VMUL.f32 	V6, V6, V0, P1
    2d38:				8a5007c0	VMUL.f32 	V5, V5, V0, P1
    2d3c:				884007c0	VMUL.f32 	V4, V4, V0, P1
    2d40:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2d44:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2d48:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2d4c:				908007c0	VMUL.f32 	V8, V8, V0, P1
    2d50:				8e7007c0	VMUL.f32 	V7, V7, V0, P1
    2d54:				8c6007c0	VMUL.f32 	V6, V6, V0, P1
    2d58:				8a5007c0	VMUL.f32 	V5, V5, V0, P1
    2d5c:				884007c0	VMUL.f32 	V4, V4, V0, P1
    2d60:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2d64:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2d68:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2d6c:				908007c0	VMUL.f32 	V8, V8, V0, P1
    2d70:				8e7007c0	VMUL.f32 	V7, V7, V0, P1
    2d74:				8c6007c0	VMUL.f32 	V6, V6, V0, P1
    2d78:				8a5007c0	VMUL.f32 	V5, V5, V0, P1
    2d7c:				884007c0	VMUL.f32 	V4, V4, V0, P1
    2d80:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2d84:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2d88:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2d8c:				908007c0	VMUL.f32 	V8, V8, V0, P1
    2d90:				8e7007c0	VMUL.f32 	V7, V7, V0, P1
    2d94:				8c6007c0	VMUL.f32 	V6, V6, V0, P1
    2d98:				8a5007c0	VMUL.f32 	V5, V5, V0, P1
    2d9c:				884007c0	VMUL.f32 	V4, V4, V0, P1
    2da0:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2da4:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2da8:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2dac:				908007c0	VMUL.f32 	V8, V8, V0, P1
    2db0:				8e7007c0	VMUL.f32 	V7, V7, V0, P1
    2db4:				8c6007c0	VMUL.f32 	V6, V6, V0, P1
    2db8:				8a5007c0	VMUL.f32 	V5, V5, V0, P1
    2dbc:				884007c0	VMUL.f32 	V4, V4, V0, P1
    2dc0:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2dc4:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2dc8:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2dcc:				908007c0	VMUL.f32 	V8, V8, V0, P1
    2dd0:				8e7007c0	VMUL.f32 	V7, V7, V0, P1
    2dd4:				8c6007c0	VMUL.f32 	V6, V6, V0, P1
    2dd8:				8a5007c0	VMUL.f32 	V5, V5, V0, P1
    2ddc:				884007c0	VMUL.f32 	V4, V4, V0, P1
    2de0:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2de4:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2de8:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2dec:				908007c0	VMUL.f32 	V8, V8, V0, P1
    2df0:				8e7007c0	VMUL.f32 	V7, V7, V0, P1
    2df4:				8c6007c0	VMUL.f32 	V6, V6, V0, P1
    2df8:				8a5007c0	VMUL.f32 	V5, V5, V0, P1
    2dfc:				884007c0	VMUL.f32 	V4, V4, V0, P1
    2e00:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2e04:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2e08:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2e0c:				5058010a	VSTI 	V8, [S22], #0, #2, P1, #0
    2e10:				4e60010a	VSTI 	V7, [S24], #0, #2, P1, #0
    2e14:				4c68010a	VSTI 	V6, [S26], #0, #2, P1, #0
    2e18:				4a70010a	VSTI 	V5, [S28], #0, #2, P1, #0
    2e1c:				4878010a	VSTI 	V4, [S30], #0, #2, P1, #0
    2e20:				4680010a	VSTI 	V3, [S32], #0, #2, P1, #0
    2e24:				4488010a	VSTI 	V2, [S34], #0, #2, P1, #0
    2e28:				4290010a	VSTI 	V1, [S36], #0, #2, P1, #0
    2e2c:				c0000017	SEND

0000000000002e30 <_ZL6chainsILi12ELi2EEvPU3AS6fS1_t.vector.thread>:
    2e30:				82040155	PSET.b32 	P1, #0
    2e34:				00100018	VLDI 	V0, [S4], #0, #0, #0
    2e38:				18180018	VLDI 	V12, [S6], #0, #0, #0
    2e3c:				16200018	VLDI 	V11, [S8], #0, #0, #0
    2e40:				14280018	VLDI 	V10, [S10], #0, #0, #0
    2e44:				12300018	VLDI 	V9, [S12], #0, #0, #0
    2e48:				10380018	VLDI 	V8, [S14], #0, #0, #0
    2e4c:				0e400018	VLDI 	V7, [S16], #0, #0, #0
    2e50:				0c480018	VLDI 	V6, [S18], #0, #0, #0
    2e54:				0a500018	VLDI 	V5, [S20], #0, #0, #0
    2e58:				08580018	VLDI 	V4, [S22], #0, #0, #0
    2e5c:				06600018	VLDI 	V3, [S24], #0, #0, #0
    2e60:				04680018	VLDI 	V2, [S26], #0, #0, #0
    2e64:				02700018	VLDI 	V1, [S28], #0, #0, #0
    2e68:				c181831e	VLOOPV2_V310 	S3, #96, #1, #1
    2e6c:				98c007c0	VMUL.f32 	V12, V12, V0, P1
    2e70:				96b007c0	VMUL.f32 	V11, V11, V0, P1
    2e74:				94a007c0	VMUL.f32 	V10, V10, V0, P1
    2e78:				929007c0	VMUL.f32 	V9, V9, V0, P1
    2e7c:				908007c0	VMUL.f32 	V8, V8, V0, P1
    2e80:				8e7007c0	VMUL.f32 	V7, V7, V0, P1
    2e84:				8c6007c0	VMUL.f32 	V6, V6, V0, P1
    2e88:				8a5007c0	VMUL.f32 	V5, V5, V0, P1
    2e8c:				884007c0	VMUL.f32 	V4, V4, V0, P1
    2e90:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2e94:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2e98:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2e9c:				98c007c0	VMUL.f32 	V12, V12, V0, P1
    2ea0:				96b007c0	VMUL.f32 	V11, V11, V0, P1
    2ea4:				94a007c0	VMUL.f32 	V10, V10, V0, P1
    2ea8:				929007c0	VMUL.f32 	V9, V9, V0, P1
    2eac:				908007c0	VMUL.f32 	V8, V8, V0, P1
    2eb0:				8e7007c0	VMUL.f32 	V7, V7, V0, P1
    2eb4:				8c6007c0	VMUL.f32 	V6, V6, V0, P1
    2eb8:				8a5007c0	VMUL.f32 	V5, V5, V0, P1
    2ebc:				884007c0	VMUL.f32 	V4, V4, V0, P1
    2ec0:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2ec4:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2ec8:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2ecc:				98c007c0	VMUL.f32 	V12, V12, V0, P1
    2ed0:				96b007c0	VMUL.f32 	V11, V11, V0, P1
    2ed4:				94a007c0	VMUL.f32 	V10, V10, V0, P1
    2ed8:				929007c0	VMUL.f32 	V9, V9, V0, P1
    2edc:				908007c0	VMUL.f32 	V8, V8, V0, P1
    2ee0:				8e7007c0	VMUL.f32 	V7, V7, V0, P1
    2ee4:				8c6007c0	VMUL.f32 	V6, V6, V0, P1
    2ee8:				8a5007c0	VMUL.f32 	V5, V5, V0, P1
    2eec:				884007c0	VMUL.f32 	V4, V4, V0, P1
    2ef0:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2ef4:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2ef8:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2efc:				98c007c0	VMUL.f32 	V12, V12, V0, P1
    2f00:				96b007c0	VMUL.f32 	V11, V11, V0, P1
    2f04:				94a007c0	VMUL.f32 	V10, V10, V0, P1
    2f08:				929007c0	VMUL.f32 	V9, V9, V0, P1
    2f0c:				908007c0	VMUL.f32 	V8, V8, V0, P1
    2f10:				8e7007c0	VMUL.f32 	V7, V7, V0, P1
    2f14:				8c6007c0	VMUL.f32 	V6, V6, V0, P1
    2f18:				8a5007c0	VMUL.f32 	V5, V5, V0, P1
    2f1c:				884007c0	VMUL.f32 	V4, V4, V0, P1
    2f20:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2f24:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2f28:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2f2c:				98c007c0	VMUL.f32 	V12, V12, V0, P1
    2f30:				96b007c0	VMUL.f32 	V11, V11, V0, P1
    2f34:				94a007c0	VMUL.f32 	V10, V10, V0, P1
    2f38:				929007c0	VMUL.f32 	V9, V9, V0, P1
    2f3c:				908007c0	VMUL.f32 	V8, V8, V0, P1
    2f40:				8e7007c0	VMUL.f32 	V7, V7, V0, P1
    2f44:				8c6007c0	VMUL.f32 	V6, V6, V0, P1
    2f48:				8a5007c0	VMUL.f32 	V5, V5, V0, P1
    2f4c:				884007c0	VMUL.f32 	V4, V4, V0, P1
    2f50:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2f54:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2f58:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2f5c:				98c007c0	VMUL.f32 	V12, V12, V0, P1
    2f60:				96b007c0	VMUL.f32 	V11, V11, V0, P1
    2f64:				94a007c0	VMUL.f32 	V10, V10, V0, P1
    2f68:				929007c0	VMUL.f32 	V9, V9, V0, P1
    2f6c:				908007c0	VMUL.f32 	V8, V8, V0, P1
    2f70:				8e7007c0	VMUL.f32 	V7, V7, V0, P1
    2f74:				8c6007c0	VMUL.f32 	V6, V6, V0, P1
    2f78:				8a5007c0	VMUL.f32 	V5, V5, V0, P1
    2f7c:				884007c0	VMUL.f32 	V4, V4, V0, P1
    2f80:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2f84:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2f88:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2f8c:				98c007c0	VMUL.f32 	V12, V12, V0, P1
    2f90:				96b007c0	VMUL.f32 	V11, V11, V0, P1
    2f94:				94a007c0	VMUL.f32 	V10, V10, V0, P1
    2f98:				929007c0	VMUL.f32 	V9, V9, V0, P1
    2f9c:				908007c0	VMUL.f32 	V8, V8, V0, P1
    2fa0:				8e7007c0	VMUL.f32 	V7, V7, V0, P1
    2fa4:				8c6007c0	VMUL.f32 	V6, V6, V0, P1
    2fa8:				8a5007c0	VMUL.f32 	V5, V5, V0, P1
    2fac:				884007c0	VMUL.f32 	V4, V4, V0, P1
    2fb0:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2fb4:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2fb8:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2fbc:				98c007c0	VMUL.f32 	V12, V12, V0, P1
    2fc0:				96b007c0	VMUL.f32 	V11, V11, V0, P1
    2fc4:				94a007c0	VMUL.f32 	V10, V10, V0, P1
    2fc8:				929007c0	VMUL.f32 	V9, V9, V0, P1
    2fcc:				908007c0	VMUL.f32 	V8, V8, V0, P1
    2fd0:				8e7007c0	VMUL.f32 	V7, V7, V0, P1
    2fd4:				8c6007c0	VMUL.f32 	V6, V6, V0, P1
    2fd8:				8a5007c0	VMUL.f32 	V5, V5, V0, P1
    2fdc:				884007c0	VMUL.f32 	V4, V4, V0, P1
    2fe0:				863007c0	VMUL.f32 	V3, V3, V0, P1
    2fe4:				842007c0	VMUL.f32 	V2, V2, V0, P1
    2fe8:				821007c0	VMUL.f32 	V1, V1, V0, P1
    2fec:				5878010a	VSTI 	V12, [S30], #0, #2, P1, #0
    2ff0:				5680010a	VSTI 	V11, [S32], #0, #2, P1, #0
    2ff4:				5488010a	VSTI 	V10, [S34], #0, #2, P1, #0
    2ff8:				5290010a	VSTI 	V9, [S36], #0, #2, P1, #0
    2ffc:				5098010a	VSTI 	V8, [S38], #0, #2, P1, #0
    3000:				4ea0010a	VSTI 	V7, [S40], #0, #2, P1, #0
    3004:				4ca8010a	VSTI 	V6, [S42], #0, #2, P1, #0
    3008:				4ab0010a	VSTI 	V5, [S44], #0, #2, P1, #0
    300c:				48b8010a	VSTI 	V4, [S46], #0, #2, P1, #0
    3010:				46c0010a	VSTI 	V3, [S48], #0, #2, P1, #0
    3014:				44c8010a	VSTI 	V2, [S50], #0, #2, P1, #0
    3018:				42d0010a	VSTI 	V1, [S52], #0, #2, P1, #0
    301c:				c0000017	SEND

0000000000003020 <_ZL6chainsILi8ELi3EEvPU3AS6fS1_t.vector.thread>:
    3020:				82040155	PSET.b32 	P1, #0
    3024:				00100018	VLDI 	V0, [S4], #0, #0, #0
    3028:				02180018	VLDI 	V1, [S6], #0, #0, #0
    302c:				12200018	VLDI 	V9, [S8], #0, #0, #0
    3030:				10280018	VLDI 	V8, [S10], #0, #0, #0
    3034:				0e300018	VLDI 	V7, [S12], #0, #0, #0
    3038:				0c380018	VLDI 	V6, [S14], #0, #0, #0
    303c:				0a400018	VLDI 	V5, [S16], #0, #0, #0
    3040:				08480018	VLDI 	V4, [S18], #0, #0, #0
    3044:				06500018	VLDI 	V3, [S20], #0, #0, #0
    3048:				04580018	VLDI 	V2, [S22], #0, #0, #0
    304c:				c181031e	VLOOPV2_V310 	S3, #64, #1, #1
    3050:				92980780	VADD.f32 	V9, V9, V0, P1
    3054:				908027c0	VMUL.f32 	V8, V8, V1, P1
    3058:				8e780780	VADD.f32 	V7, V7, V0, P1
    305c:				8c6027c0	VMUL.f32 	V6, V6, V1, P1
    3060:				8a580780	VADD.f32 	V5, V5, V0, P1
    3064:				884027c0	VMUL.f32 	V4, V4, V1, P1
    3068:				86380780	VADD.f32 	V3, V3, V0, P1
    306c:				842027c0	VMUL.f32 	V2, V2, V1, P1
    3070:				92980780	VADD.f32 	V9, V9, V0, P1
    3074:				908027c0	VMUL.f32 	V8, V8, V1, P1
    3078:				8e780780	VADD.f32 	V7, V7, V0, P1
    307c:				8c6027c0	VMUL.f32 	V6, V6, V1, P1
    3080:				8a580780	VADD.f32 	V5, V5, V0, P1
    3084:				884027c0	VMUL.f32 	V4, V4, V1, P1
    3088:				86380780	VADD.f32 	V3, V3, V0, P1
    308c:				842027c0	VMUL.f32 	V2, V2, V1, P1
    3090:				92980780	VADD.f32 	V9, V9, V0, P1
    3094:				908027c0	VMUL.f32 	V8, V8, V1, P1
    3098:				8e780780	VADD.f32 	V7, V7, V0, P1
    309c:				8c6027c0	VMUL.f32 	V6, V6, V1, P1
    30a0:				8a580780	VADD.f32 	V5, V5, V0, P1
    30a4:				884027c0	VMUL.f32 	V4, V4, V1, P1
    30a8:				86380780	VADD.f32 	V3, V3, V0, P1
    30ac:				842027c0	VMUL.f32 	V2, V2, V1, P1
    30b0:				92980780	VADD.f32 	V9, V9, V0, P1
    30b4:				908027c0	VMUL.f32 	V8, V8, V1, P1
    30b8:				8e780780	VADD.f32 	V7, V7, V0, P1
    30bc:				8c6027c0	VMUL.f32 	V6, V6, V1, P1
    30c0:				8a580780	VADD.f32 	V5, V5, V0, P1
    30c4:				884027c0	VMUL.f32 	V4, V4, V1, P1
    30c8:				86380780	VADD.f32 	V3, V3, V0, P1
    30cc:				842027c0	VMUL.f32 	V2, V2, V1, P1
    30d0:				92980780	VADD.f32 	V9, V9, V0, P1
    30d4:				908027c0	VMUL.f32 	V8, V8, V1, P1
    30d8:				8e780780	VADD.f32 	V7, V7, V0, P1
    30dc:				8c6027c0	VMUL.f32 	V6, V6, V1, P1
    30e0:				8a580780	VADD.f32 	V5, V5, V0, P1
    30e4:				884027c0	VMUL.f32 	V4, V4, V1, P1
    30e8:				86380780	VADD.f32 	V3, V3, V0, P1
    30ec:				842027c0	VMUL.f32 	V2, V2, V1, P1
    30f0:				92980780	VADD.f32 	V9, V9, V0, P1
    30f4:				908027c0	VMUL.f32 	V8, V8, V1, P1
    30f8:				8e780780	VADD.f32 	V7, V7, V0, P1
    30fc:				8c6027c0	VMUL.f32 	V6, V6, V1, P1
    3100:				8a580780	VADD.f32 	V5, V5, V0, P1
    3104:				884027c0	VMUL.f32 	V4, V4, V1, P1
    3108:				86380780	VADD.f32 	V3, V3, V0, P1
    310c:				842027c0	VMUL.f32 	V2, V2, V1, P1
    3110:				92980780	VADD.f32 	V9, V9, V0, P1
    3114:				908027c0	VMUL.f32 	V8, V8, V1, P1
    3118:				8e780780	VADD.f32 	V7, V7, V0, P1
    311c:				8c6027c0	VMUL.f32 	V6, V6, V1, P1
    3120:				8a580780	VADD.f32 	V5, V5, V0, P1
    3124:				884027c0	VMUL.f32 	V4, V4, V1, P1
    3128:				86380780	VADD.f32 	V3, V3, V0, P1
    312c:				842027c0	VMUL.f32 	V2, V2, V1, P1
    3130:				92980780	VADD.f32 	V9, V9, V0, P1
    3134:				908027c0	VMUL.f32 	V8, V8, V1, P1
    3138:				8e780780	VADD.f32 	V7, V7, V0, P1
    313c:				8c6027c0	VMUL.f32 	V6, V6, V1, P1
    3140:				8a580780	VADD.f32 	V5, V5, V0, P1
    3144:				884027c0	VMUL.f32 	V4, V4, V1, P1
    3148:				86380780	VADD.f32 	V3, V3, V0, P1
    314c:				842027c0	VMUL.f32 	V2, V2, V1, P1
    3150:				5260010a	VSTI 	V9, [S24], #0, #2, P1, #0
    3154:				5068010a	VSTI 	V8, [S26], #0, #2, P1, #0
    3158:				4e70010a	VSTI 	V7, [S28], #0, #2, P1, #0
    315c:				4c78010a	VSTI 	V6, [S30], #0, #2, P1, #0
    3160:				4a80010a	VSTI 	V5, [S32], #0, #2, P1, #0
    3164:				4888010a	VSTI 	V4, [S34], #0, #2, P1, #0
    3168:				4690010a	VSTI 	V3, [S36], #0, #2, P1, #0
    316c:				4498010a	VSTI 	V2, [S38], #0, #2, P1, #0
    3170:				c0000017	SEND

0000000000003174 <_ZL6chainsILi16ELi2EEvPU3AS6fS1_t.vector.thread>:
    3174:				00100018	VLDI 	V0, [S4], #0, #0, #0
    3178:				20180018	VLDI 	V16, [S6], #0, #0, #0
    317c:				82040155	PSET.b32 	P1, #0
    3180:				1e200018	VLDI 	V15, [S8], #0, #0, #0
    3184:				1c280018	VLDI 	V14, [S10], #0, #0, #0
    3188:				1a300018	VLDI 	V13, [S12], #0, #0, #0
    318c:				18380018	VLDI 	V12, [S14], #0, #0, #0
    3190:				16400018	VLDI 	V11, [S16], #0, #0, #0
    3194:				14480018	VLDI 	V10, [S18], #0, #0, #0
    3198:				12500018	VLDI 	V9, [S20], #0, #0, #0
    319c:				10580018	VLDI 	V8, [S22], #0, #0, #0
    31a0:				0e600018	VLDI 	V7, [S24], #0, #0, #0
    31a4:				0c680018	VLDI 	V6, [S26], #0, #0, #0
    31a8:				0a700018	VLDI 	V5, [S28], #0, #0, #0
    31ac:				08780018	VLDI 	V4, [S30], #0, #0, #0
    31b0:				06800018	VLDI 	V3, [S32], #0, #0, #0
    31b4:				04880018	VLDI 	V2, [S34], #0, #0, #0
    31b8:				02900018	VLDI 	V1, [S36], #0, #0, #0
    31bc:				c101059e	VLOOPV2_V310 	S2, #65, #2, #1
    31c0:				c181031e	VLOOPV2_V310 	S3, #64, #1, #1
    31c4:				a10007c0	VMUL.f32 	V16, V16, V0, P1
    31c8:				9ef007c0	VMUL.f32 	V15, V15, V0, P1
    31cc:				9ce007c0	VMUL.f32 	V14, V14, V0, P1
    31d0:				9ad007c0	VMUL.f32 	V13, V13, V0, P1
    31d4:				98c007c0	VMUL.f32 	V12, V12, V0, P1
    31d8:				96b007c0	VMUL.f32 	V11, V11, V0, P1
    31dc:				94a007c0	VMUL.f32 	V10, V10, V0, P1
    31e0:				929007c0	VMUL.f32 	V9, V9, V0, P1
    31e4:				908007c0	VMUL.f32 	V8, V8, V0, P1
    31e8:				8e7007c0	VMUL.f32 	V7, V7, V0, P1
    31ec:				8c6007c0	VMUL.f32 	V6, V6, V0, P1
    31f0:				8a5007c0	VMUL.f32 	V5, V5, V0, P1
    31f4:				884007c0	VMUL.f32 	V4, V4, V0, P1
    31f8:				863007c0	VMUL.f32 	V3, V3, V0, P1
    31fc:				842007c0	VMUL.f32 	V2, V2, V0, P1
    3200:				821007c0	VMUL.f32 	V1, V1, V0, P1
    3204:				a10007c0	VMUL.f32 	V16, V16, V0, P1
    3208:				9ef007c0	VMUL.f32 	V15, V15, V0, P1
    320c:				9ce007c0	VMUL.f32 	V14, V14, V0, P1
    3210:				9ad007c0	VMUL.f32 	V13, V13, V0, P1
    3214:				98c007c0	VMUL.f32 	V12, V12, V0, P1
    3218:				96b007c0	VMUL.f32 	V11, V11, V0, P1
    321c:				94a007c0	VMUL.f32 	V10, V10, V0, P1
    3220:				929007c0	VMUL.f32 	V9, V9, V0, P1
    3224:				908007c0	VMUL.f32 	V8, V8, V0, P1
    3228:				8e7007c0	VMUL.f32 	V7, V7, V0, P1
    322c:				8c6007c0	VMUL.f32 	V6, V6, V0, P1
    3230:				8a5007c0	VMUL.f32 	V5, V5, V0, P1
    3234:				884007c0	VMUL.f32 	V4, V4, V0, P1
    3238:				863007c0	VMUL.f32 	V3, V3, V0, P1
    323c:				842007c0	VMUL.f32 	V2, V2, V0, P1
    3240:				821007c0	VMUL.f32 	V1, V1, V0, P1
    3244:				a10007c0	VMUL.f32 	V16, V16, V0, P1
    3248:				9ef007c0	VMUL.f32 	V15, V15, V0, P1
    324c:				9ce007c0	VMUL.f32 	V14, V14, V0, P1
    3250:				9ad007c0	VMUL.f32 	V13, V13, V0, P1
    3254:				98c007c0	VMUL.f32 	V12, V12, V0, P1
    3258:				96b007c0	VMUL.f32 	V11, V11, V0, P1
    325c:				94a007c0	VMUL.f32 	V10, V10, V0, P1
    3260:				929007c0	VMUL.f32 	V9, V9, V0, P1
    3264:				908007c0	VMUL.f32 	V8, V8, V0, P1
    3268:				8e7007c0	VMUL.f32 	V7, V7, V0, P1
    326c:				8c6007c0	VMUL.f32 	V6, V6, V0, P1
    3270:				8a5007c0	VMUL.f32 	V5, V5, V0, P1
    3274:				884007c0	VMUL.f32 	V4, V4, V0, P1
    3278:				863007c0	VMUL.f32 	V3, V3, V0, P1
    327c:				842007c0	VMUL.f32 	V2, V2, V0, P1
    3280:				821007c0	VMUL.f32 	V1, V1, V0, P1
    3284:				a10007c0	VMUL.f32 	V16, V16, V0, P1
    3288:				9ef007c0	VMUL.f32 	V15, V15, V0, P1
    328c:				9ce007c0	VMUL.f32 	V14, V14, V0, P1
    3290:				9ad007c0	VMUL.f32 	V13, V13, V0, P1
    3294:				98c007c0	VMUL.f32 	V12, V12, V0, P1
    3298:				96b007c0	VMUL.f32 	V11, V11, V0, P1
    329c:				94a007c0	VMUL.f32 	V10, V10, V0, P1
    32a0:				929007c0	VMUL.f32 	V9, V9, V0, P1
    32a4:				908007c0	VMUL.f32 	V8, V8, V0, P1
    32a8:				8e7007c0	VMUL.f32 	V7, V7, V0, P1
    32ac:				8c6007c0	VMUL.f32 	V6, V6, V0, P1
    32b0:				8a5007c0	VMUL.f32 	V5, V5, V0, P1
    32b4:				884007c0	VMUL.f32 	V4, V4, V0, P1
    32b8:				863007c0	VMUL.f32 	V3, V3, V0, P1
    32bc:				842007c0	VMUL.f32 	V2, V2, V0, P1
    32c0:				821007c0	VMUL.f32 	V1, V1, V0, P1
    32c4:				c056010d	SMOVI 		S64, #11008
    32c8:				6098010a	VSTI 	V16, [S38], #0, #2, P1, #0
    32cc:				5ea0010a	VSTI 	V15, [S40], #0, #2, P1, #0
    32d0:				5ca8010a	VSTI 	V14, [S42], #0, #2, P1, #0
    32d4:				5ab0010a	VSTI 	V13, [S44], #0, #2, P1, #0
    32d8:				58b8010a	VSTI 	V12, [S46], #0, #2, P1, #0
    32dc:				56c0010a	VSTI 	V11, [S48], #0, #2, P1, #0
    32e0:				54c8010a	VSTI 	V10, [S50], #0, #2, P1, #0
    32e4:				52d0010a	VSTI 	V9, [S52], #0, #2, P1, #0
    32e8:				50d8010a	VSTI 	V8, [S54], #0, #2, P1, #0
    32ec:				4ee0010a	VSTI 	V7, [S56], #0, #2, P1, #0
    32f0:				4ce8010a	VSTI 	V6, [S58], #0, #2, P1, #0
    32f4:				4b00010a	VSTI 	V5, [S64], #0, #2, P1, #0
    32f8:				c058010d	SMOVI 		S64, #11264
    32fc:				4900010a	VSTI 	V4, [S64], #0, #2, P1, #0
    3300:				c05a010d	SMOVI 		S64, #11520
    3304:				4700010a	VSTI 	V3, [S64], #0, #2, P1, #0
    3308:				c05c010d	SMOVI 		S64, #11776
    330c:				4500010a	VSTI 	V2, [S64], #0, #2, P1, #0
    3310:				c05e010d	SMOVI 		S64, #12032
    3314:				4300010a	VSTI 	V1, [S64], #0, #2, P1, #0
    3318:				c0000017	SEND

000000000000331c <_ZL6chainsILi16ELi0EEvPU3AS6fS1_t.vector.thread>:
    331c:				00100018	VLDI 	V0, [S4], #0, #0, #0
    3320:				20180018	VLDI 	V16, [S6], #0, #0, #0
    3324:				82040155	PSET.b32 	P1, #0
    3328:				1e200018	VLDI 	V15, [S8], #0, #0, #0
    332c:				1c280018	VLDI 	V14, [S10], #0, #0, #0
    3330:				1a300018	VLDI 	V13, [S12], #0, #0, #0
    3334:				18380018	VLDI 	V12, [S14], #0, #0, #0
    3338:				16400018	VLDI 	V11, [S16], #0, #0, #0
    333c:				14480018	VLDI 	V10, [S18], #0, #0, #0
    3340:				12500018	VLDI 	V9, [S20], #0, #0, #0
    3344:				10580018	VLDI 	V8, [S22], #0, #0, #0
    3348:				0e600018	VLDI 	V7, [S24], #0, #0, #0
    334c:				0c680018	VLDI 	V6, [S26], #0, #0, #0
    3350:				0a700018	VLDI 	V5, [S28], #0, #0, #0
    3354:				08780018	VLDI 	V4, [S30], #0, #0, #0
    3358:				06800018	VLDI 	V3, [S32], #0, #0, #0
    335c:				04880018	VLDI 	V2, [S34], #0, #0, #0
    3360:				02900018	VLDI 	V1, [S36], #0, #0, #0
    3364:				c101059e	VLOOPV2_V310 	S2, #65, #2, #1
    3368:				c181031e	VLOOPV2_V310 	S3, #64, #1, #1
    336c:				a1080780	VADD.f32 	V16, V16, V0, P1
    3370:				9ef80780	VADD.f32 	V15, V15, V0, P1
    3374:				9ce80780	VADD.f32 	V14, V14, V0, P1
    3378:				9ad80780	VADD.f32 	V13, V13, V0, P1
    337c:				98c80780	VADD.f32 	V12, V12, V0, P1
    3380:				96b80780	VADD.f32 	V11, V11, V0, P1
    3384:				94a80780	VADD.f32 	V10, V10, V0, P1
    3388:				92980780	VADD.f32 	V9, V9, V0, P1
    338c:				90880780	VADD.f32 	V8, V8, V0, P1
    3390:				8e780780	VADD.f32 	V7, V7, V0, P1
    3394:				8c680780	VADD.f32 	V6, V6, V0, P1
    3398:				8a580780	VADD.f32 	V5, V5, V0, P1
    339c:				88480780	VADD.f32 	V4, V4, V0, P1
    33a0:				86380780	VADD.f32 	V3, V3, V0, P1
    33a4:				84280780	VADD.f32 	V2, V2, V0, P1
    33a8:				82180780	VADD.f32 	V1, V1, V0, P1
    33ac:				a1080780	VADD.f32 	V16, V16, V0, P1
    33b0:				9ef80780	VADD.f32 	V15, V15, V0, P1
    33b4:				9ce80780	VADD.f32 	V14, V14, V0, P1
    33b8:				9ad80780	VADD.f32 	V13, V13, V0, P1
    33bc:				98c80780	VADD.f32 	V12, V12, V0, P1
    33c0:				96b80780	VADD.f32 	V11, V11, V0, P1
    33c4:				94a80780	VADD.f32 	V10, V10, V0, P1
    33c8:				92980780	VADD.f32 	V9, V9, V0, P1
    33cc:				90880780	VADD.f32 	V8, V8, V0, P1
    33d0:				8e780780	VADD.f32 	V7, V7, V0, P1
    33d4:				8c680780	VADD.f32 	V6, V6, V0, P1
    33d8:				8a580780	VADD.f32 	V5, V5, V0, P1
    33dc:				88480780	VADD.f32 	V4, V4, V0, P1
    33e0:				86380780	VADD.f32 	V3, V3, V0, P1
    33e4:				84280780	VADD.f32 	V2, V2, V0, P1
    33e8:				82180780	VADD.f32 	V1, V1, V0, P1
    33ec:				a1080780	VADD.f32 	V16, V16, V0, P1
    33f0:				9ef80780	VADD.f32 	V15, V15, V0, P1
    33f4:				9ce80780	VADD.f32 	V14, V14, V0, P1
    33f8:				9ad80780	VADD.f32 	V13, V13, V0, P1
    33fc:				98c80780	VADD.f32 	V12, V12, V0, P1
    3400:				96b80780	VADD.f32 	V11, V11, V0, P1
    3404:				94a80780	VADD.f32 	V10, V10, V0, P1
    3408:				92980780	VADD.f32 	V9, V9, V0, P1
    340c:				90880780	VADD.f32 	V8, V8, V0, P1
    3410:				8e780780	VADD.f32 	V7, V7, V0, P1
    3414:				8c680780	VADD.f32 	V6, V6, V0, P1
    3418:				8a580780	VADD.f32 	V5, V5, V0, P1
    341c:				88480780	VADD.f32 	V4, V4, V0, P1
    3420:				86380780	VADD.f32 	V3, V3, V0, P1
    3424:				84280780	VADD.f32 	V2, V2, V0, P1
    3428:				82180780	VADD.f32 	V1, V1, V0, P1
    342c:				a1080780	VADD.f32 	V16, V16, V0, P1
    3430:				9ef80780	VADD.f32 	V15, V15, V0, P1
    3434:				9ce80780	VADD.f32 	V14, V14, V0, P1
    3438:				9ad80780	VADD.f32 	V13, V13, V0, P1
    343c:				98c80780	VADD.f32 	V12, V12, V0, P1
    3440:				96b80780	VADD.f32 	V11, V11, V0, P1
    3444:				94a80780	VADD.f32 	V10, V10, V0, P1
    3448:				92980780	VADD.f32 	V9, V9, V0, P1
    344c:				90880780	VADD.f32 	V8, V8, V0, P1
    3450:				8e780780	VADD.f32 	V7, V7, V0, P1
    3454:				8c680780	VADD.f32 	V6, V6, V0, P1
    3458:				8a580780	VADD.f32 	V5, V5, V0, P1
    345c:				88480780	VADD.f32 	V4, V4, V0, P1
    3460:				86380780	VADD.f32 	V3, V3, V0, P1
    3464:				84280780	VADD.f32 	V2, V2, V0, P1
    3468:				82180780	VADD.f32 	V1, V1, V0, P1
    346c:				c056010d	SMOVI 		S64, #11008
    3470:				6098010a	VSTI 	V16, [S38], #0, #2, P1, #0
    3474:				5ea0010a	VSTI 	V15, [S40], #0, #2, P1, #0
    3478:				5ca8010a	VSTI 	V14, [S42], #0, #2, P1, #0
    347c:				5ab0010a	VSTI 	V13, [S44], #0, #2, P1, #0
    3480:				58b8010a	VSTI 	V12, [S46], #0, #2, P1, #0
    3484:				56c0010a	VSTI 	V11, [S48], #0, #2, P1, #0
    3488:				54c8010a	VSTI 	V10, [S50], #0, #2, P1, #0
    348c:				52d0010a	VSTI 	V9, [S52], #0, #2, P1, #0
    3490:				50d8010a	VSTI 	V8, [S54], #0, #2, P1, #0
    3494:				4ee0010a	VSTI 	V7, [S56], #0, #2, P1, #0
    3498:				4ce8010a	VSTI 	V6, [S58], #0, #2, P1, #0
    349c:				4b00010a	VSTI 	V5, [S64], #0, #2, P1, #0
    34a0:				c058010d	SMOVI 		S64, #11264
    34a4:				4900010a	VSTI 	V4, [S64], #0, #2, P1, #0
    34a8:				c05a010d	SMOVI 		S64, #11520
    34ac:				4700010a	VSTI 	V3, [S64], #0, #2, P1, #0
    34b0:				c05c010d	SMOVI 		S64, #11776
    34b4:				4500010a	VSTI 	V2, [S64], #0, #2, P1, #0
    34b8:				c05e010d	SMOVI 		S64, #12032
    34bc:				4300010a	VSTI 	V1, [S64], #0, #2, P1, #0
    34c0:				c0000017	SEND

00000000000034c4 <_ZL6chainsILi12ELi0EEvPU3AS6fS1_t.vector.thread>:
    34c4:				82040155	PSET.b32 	P1, #0
    34c8:				00100018	VLDI 	V0, [S4], #0, #0, #0
    34cc:				18180018	VLDI 	V12, [S6], #0, #0, #0
    34d0:				16200018	VLDI 	V11, [S8], #0, #0, #0
    34d4:				14280018	VLDI 	V10, [S10], #0, #0, #0
    34d8:				12300018	VLDI 	V9, [S12], #0, #0, #0
    34dc:				10380018	VLDI 	V8, [S14], #0, #0, #0
    34e0:				0e400018	VLDI 	V7, [S16], #0, #0, #0
    34e4:				0c480018	VLDI 	V6, [S18], #0, #0, #0
    34e8:				0a500018	VLDI 	V5, [S20], #0, #0, #0
    34ec:				08580018	VLDI 	V4, [S22], #0, #0, #0
    34f0:				06600018	VLDI 	V3, [S24], #0, #0, #0
    34f4:				04680018	VLDI 	V2, [S26], #0, #0, #0
    34f8:				02700018	VLDI 	V1, [S28], #0, #0, #0
    34fc:				c181831e	VLOOPV2_V310 	S3, #96, #1, #1
    3500:				98c80780	VADD.f32 	V12, V12, V0, P1
    3504:				96b80780	VADD.f32 	V11, V11, V0, P1
    3508:				94a80780	VADD.f32 	V10, V10, V0, P1
    350c:				92980780	VADD.f32 	V9, V9, V0, P1
    3510:				90880780	VADD.f32 	V8, V8, V0, P1
    3514:				8e780780	VADD.f32 	V7, V7, V0, P1
    3518:				8c680780	VADD.f32 	V6, V6, V0, P1
    351c:				8a580780	VADD.f32 	V5, V5, V0, P1
    3520:				88480780	VADD.f32 	V4, V4, V0, P1
    3524:				86380780	VADD.f32 	V3, V3, V0, P1
    3528:				84280780	VADD.f32 	V2, V2, V0, P1
    352c:				82180780	VADD.f32 	V1, V1, V0, P1
    3530:				98c80780	VADD.f32 	V12, V12, V0, P1
    3534:				96b80780	VADD.f32 	V11, V11, V0, P1
    3538:				94a80780	VADD.f32 	V10, V10, V0, P1
    353c:				92980780	VADD.f32 	V9, V9, V0, P1
    3540:				90880780	VADD.f32 	V8, V8, V0, P1
    3544:				8e780780	VADD.f32 	V7, V7, V0, P1
    3548:				8c680780	VADD.f32 	V6, V6, V0, P1
    354c:				8a580780	VADD.f32 	V5, V5, V0, P1
    3550:				88480780	VADD.f32 	V4, V4, V0, P1
    3554:				86380780	VADD.f32 	V3, V3, V0, P1
    3558:				84280780	VADD.f32 	V2, V2, V0, P1
    355c:				82180780	VADD.f32 	V1, V1, V0, P1
    3560:				98c80780	VADD.f32 	V12, V12, V0, P1
    3564:				96b80780	VADD.f32 	V11, V11, V0, P1
    3568:				94a80780	VADD.f32 	V10, V10, V0, P1
    356c:				92980780	VADD.f32 	V9, V9, V0, P1
    3570:				90880780	VADD.f32 	V8, V8, V0, P1
    3574:				8e780780	VADD.f32 	V7, V7, V0, P1
    3578:				8c680780	VADD.f32 	V6, V6, V0, P1
    357c:				8a580780	VADD.f32 	V5, V5, V0, P1
    3580:				88480780	VADD.f32 	V4, V4, V0, P1
    3584:				86380780	VADD.f32 	V3, V3, V0, P1
    3588:				84280780	VADD.f32 	V2, V2, V0, P1
    358c:				82180780	VADD.f32 	V1, V1, V0, P1
    3590:				98c80780	VADD.f32 	V12, V12, V0, P1
    3594:				96b80780	VADD.f32 	V11, V11, V0, P1
    3598:				94a80780	VADD.f32 	V10, V10, V0, P1
    359c:				92980780	VADD.f32 	V9, V9, V0, P1
    35a0:				90880780	VADD.f32 	V8, V8, V0, P1
    35a4:				8e780780	VADD.f32 	V7, V7, V0, P1
    35a8:				8c680780	VADD.f32 	V6, V6, V0, P1
    35ac:				8a580780	VADD.f32 	V5, V5, V0, P1
    35b0:				88480780	VADD.f32 	V4, V4, V0, P1
    35b4:				86380780	VADD.f32 	V3, V3, V0, P1
    35b8:				84280780	VADD.f32 	V2, V2, V0, P1
    35bc:				82180780	VADD.f32 	V1, V1, V0, P1
    35c0:				98c80780	VADD.f32 	V12, V12, V0, P1
    35c4:				96b80780	VADD.f32 	V11, V11, V0, P1
    35c8:				94a80780	VADD.f32 	V10, V10, V0, P1
    35cc:				92980780	VADD.f32 	V9, V9, V0, P1
    35d0:				90880780	VADD.f32 	V8, V8, V0, P1
    35d4:				8e780780	VADD.f32 	V7, V7, V0, P1
    35d8:				8c680780	VADD.f32 	V6, V6, V0, P1
    35dc:				8a580780	VADD.f32 	V5, V5, V0, P1
    35e0:				88480780	VADD.f32 	V4, V4, V0, P1
    35e4:				86380780	VADD.f32 	V3, V3, V0, P1
    35e8:				84280780	VADD.f32 	V2, V2, V0, P1
    35ec:				82180780	VADD.f32 	V1, V1, V0, P1
    35f0:				98c80780	VADD.f32 	V12, V12, V0, P1
    35f4:				96b80780	VADD.f32 	V11, V11, V0, P1
    35f8:				94a80780	VADD.f32 	V10, V10, V0, P1
    35fc:				92980780	VADD.f32 	V9, V9, V0, P1
    3600:				90880780	VADD.f32 	V8, V8, V0, P1
    3604:				8e780780	VADD.f32 	V7, V7, V0, P1
    3608:				8c680780	VADD.f32 	V6, V6, V0, P1
    360c:				8a580780	VADD.f32 	V5, V5, V0, P1
    3610:				88480780	VADD.f32 	V4, V4, V0, P1
    3614:				86380780	VADD.f32 	V3, V3, V0, P1
    3618:				84280780	VADD.f32 	V2, V2, V0, P1
    361c:				82180780	VADD.f32 	V1, V1, V0, P1
    3620:				98c80780	VADD.f32 	V12, V12, V0, P1
    3624:				96b80780	VADD.f32 	V11, V11, V0, P1
    3628:				94a80780	VADD.f32 	V10, V10, V0, P1
    362c:				92980780	VADD.f32 	V9, V9, V0, P1
    3630:				90880780	VADD.f32 	V8, V8, V0, P1
    3634:				8e780780	VADD.f32 	V7, V7, V0, P1
    3638:				8c680780	VADD.f32 	V6, V6, V0, P1
    363c:				8a580780	VADD.f32 	V5, V5, V0, P1
    3640:				88480780	VADD.f32 	V4, V4, V0, P1
    3644:				86380780	VADD.f32 	V3, V3, V0, P1
    3648:				84280780	VADD.f32 	V2, V2, V0, P1
    364c:				82180780	VADD.f32 	V1, V1, V0, P1
    3650:				98c80780	VADD.f32 	V12, V12, V0, P1
    3654:				96b80780	VADD.f32 	V11, V11, V0, P1
    3658:				94a80780	VADD.f32 	V10, V10, V0, P1
    365c:				92980780	VADD.f32 	V9, V9, V0, P1
    3660:				90880780	VADD.f32 	V8, V8, V0, P1
    3664:				8e780780	VADD.f32 	V7, V7, V0, P1
    3668:				8c680780	VADD.f32 	V6, V6, V0, P1
    366c:				8a580780	VADD.f32 	V5, V5, V0, P1
    3670:				88480780	VADD.f32 	V4, V4, V0, P1
    3674:				86380780	VADD.f32 	V3, V3, V0, P1
    3678:				84280780	VADD.f32 	V2, V2, V0, P1
    367c:				82180780	VADD.f32 	V1, V1, V0, P1
    3680:				5878010a	VSTI 	V12, [S30], #0, #2, P1, #0
    3684:				5680010a	VSTI 	V11, [S32], #0, #2, P1, #0
    3688:				5488010a	VSTI 	V10, [S34], #0, #2, P1, #0
    368c:				5290010a	VSTI 	V9, [S36], #0, #2, P1, #0
    3690:				5098010a	VSTI 	V8, [S38], #0, #2, P1, #0
    3694:				4ea0010a	VSTI 	V7, [S40], #0, #2, P1, #0
    3698:				4ca8010a	VSTI 	V6, [S42], #0, #2, P1, #0
    369c:				4ab0010a	VSTI 	V5, [S44], #0, #2, P1, #0
    36a0:				48b8010a	VSTI 	V4, [S46], #0, #2, P1, #0
    36a4:				46c0010a	VSTI 	V3, [S48], #0, #2, P1, #0
    36a8:				44c8010a	VSTI 	V2, [S50], #0, #2, P1, #0
    36ac:				42d0010a	VSTI 	V1, [S52], #0, #2, P1, #0
    36b0:				c0000017	SEND

00000000000036b4 <_ZL6chainsILi8ELi0EEvPU3AS6fS1_t.vector.thread>:
    36b4:				82040155	PSET.b32 	P1, #0
    36b8:				00100018	VLDI 	V0, [S4], #0, #0, #0
    36bc:				10180018	VLDI 	V8, [S6], #0, #0, #0
    36c0:				0e200018	VLDI 	V7, [S8], #0, #0, #0
    36c4:				0c280018	VLDI 	V6, [S10], #0, #0, #0
    36c8:				0a300018	VLDI 	V5, [S12], #0, #0, #0
    36cc:				08380018	VLDI 	V4, [S14], #0, #0, #0
    36d0:				06400018	VLDI 	V3, [S16], #0, #0, #0
    36d4:				04480018	VLDI 	V2, [S18], #0, #0, #0
    36d8:				02500018	VLDI 	V1, [S20], #0, #0, #0
    36dc:				c181031e	VLOOPV2_V310 	S3, #64, #1, #1
    36e0:				90880780	VADD.f32 	V8, V8, V0, P1
    36e4:				8e780780	VADD.f32 	V7, V7, V0, P1
    36e8:				8c680780	VADD.f32 	V6, V6, V0, P1
    36ec:				8a580780	VADD.f32 	V5, V5, V0, P1
    36f0:				88480780	VADD.f32 	V4, V4, V0, P1
    36f4:				86380780	VADD.f32 	V3, V3, V0, P1
    36f8:				84280780	VADD.f32 	V2, V2, V0, P1
    36fc:				82180780	VADD.f32 	V1, V1, V0, P1
    3700:				90880780	VADD.f32 	V8, V8, V0, P1
    3704:				8e780780	VADD.f32 	V7, V7, V0, P1
    3708:				8c680780	VADD.f32 	V6, V6, V0, P1
    370c:				8a580780	VADD.f32 	V5, V5, V0, P1
    3710:				88480780	VADD.f32 	V4, V4, V0, P1
    3714:				86380780	VADD.f32 	V3, V3, V0, P1
    3718:				84280780	VADD.f32 	V2, V2, V0, P1
    371c:				82180780	VADD.f32 	V1, V1, V0, P1
    3720:				90880780	VADD.f32 	V8, V8, V0, P1
    3724:				8e780780	VADD.f32 	V7, V7, V0, P1
    3728:				8c680780	VADD.f32 	V6, V6, V0, P1
    372c:				8a580780	VADD.f32 	V5, V5, V0, P1
    3730:				88480780	VADD.f32 	V4, V4, V0, P1
    3734:				86380780	VADD.f32 	V3, V3, V0, P1
    3738:				84280780	VADD.f32 	V2, V2, V0, P1
    373c:				82180780	VADD.f32 	V1, V1, V0, P1
    3740:				90880780	VADD.f32 	V8, V8, V0, P1
    3744:				8e780780	VADD.f32 	V7, V7, V0, P1
    3748:				8c680780	VADD.f32 	V6, V6, V0, P1
    374c:				8a580780	VADD.f32 	V5, V5, V0, P1
    3750:				88480780	VADD.f32 	V4, V4, V0, P1
    3754:				86380780	VADD.f32 	V3, V3, V0, P1
    3758:				84280780	VADD.f32 	V2, V2, V0, P1
    375c:				82180780	VADD.f32 	V1, V1, V0, P1
    3760:				90880780	VADD.f32 	V8, V8, V0, P1
    3764:				8e780780	VADD.f32 	V7, V7, V0, P1
    3768:				8c680780	VADD.f32 	V6, V6, V0, P1
    376c:				8a580780	VADD.f32 	V5, V5, V0, P1
    3770:				88480780	VADD.f32 	V4, V4, V0, P1
    3774:				86380780	VADD.f32 	V3, V3, V0, P1
    3778:				84280780	VADD.f32 	V2, V2, V0, P1
    377c:				82180780	VADD.f32 	V1, V1, V0, P1
    3780:				90880780	VADD.f32 	V8, V8, V0, P1
    3784:				8e780780	VADD.f32 	V7, V7, V0, P1
    3788:				8c680780	VADD.f32 	V6, V6, V0, P1
    378c:				8a580780	VADD.f32 	V5, V5, V0, P1
    3790:				88480780	VADD.f32 	V4, V4, V0, P1
    3794:				86380780	VADD.f32 	V3, V3, V0, P1
    3798:				84280780	VADD.f32 	V2, V2, V0, P1
    379c:				82180780	VADD.f32 	V1, V1, V0, P1
    37a0:				90880780	VADD.f32 	V8, V8, V0, P1
    37a4:				8e780780	VADD.f32 	V7, V7, V0, P1
    37a8:				8c680780	VADD.f32 	V6, V6, V0, P1
    37ac:				8a580780	VADD.f32 	V5, V5, V0, P1
    37b0:				88480780	VADD.f32 	V4, V4, V0, P1
    37b4:				86380780	VADD.f32 	V3, V3, V0, P1
    37b8:				84280780	VADD.f32 	V2, V2, V0, P1
    37bc:				82180780	VADD.f32 	V1, V1, V0, P1
    37c0:				90880780	VADD.f32 	V8, V8, V0, P1
    37c4:				8e780780	VADD.f32 	V7, V7, V0, P1
    37c8:				8c680780	VADD.f32 	V6, V6, V0, P1
    37cc:				8a580780	VADD.f32 	V5, V5, V0, P1
    37d0:				88480780	VADD.f32 	V4, V4, V0, P1
    37d4:				86380780	VADD.f32 	V3, V3, V0, P1
    37d8:				84280780	VADD.f32 	V2, V2, V0, P1
    37dc:				82180780	VADD.f32 	V1, V1, V0, P1
    37e0:				5058010a	VSTI 	V8, [S22], #0, #2, P1, #0
    37e4:				4e60010a	VSTI 	V7, [S24], #0, #2, P1, #0
    37e8:				4c68010a	VSTI 	V6, [S26], #0, #2, P1, #0
    37ec:				4a70010a	VSTI 	V5, [S28], #0, #2, P1, #0
    37f0:				4878010a	VSTI 	V4, [S30], #0, #2, P1, #0
    37f4:				4680010a	VSTI 	V3, [S32], #0, #2, P1, #0
    37f8:				4488010a	VSTI 	V2, [S34], #0, #2, P1, #0
    37fc:				4290010a	VSTI 	V1, [S36], #0, #2, P1, #0
    3800:				c0000017	SEND

0000000000003804 <_ZL6chainsILi6ELi0EEvPU3AS6fS1_t.vector.thread>:
    3804:				82040155	PSET.b32 	P1, #0
    3808:				00100018	VLDI 	V0, [S4], #0, #0, #0
    380c:				0c180018	VLDI 	V6, [S6], #0, #0, #0
    3810:				0a200018	VLDI 	V5, [S8], #0, #0, #0
    3814:				08280018	VLDI 	V4, [S10], #0, #0, #0
    3818:				06300018	VLDI 	V3, [S12], #0, #0, #0
    381c:				04380018	VLDI 	V2, [S14], #0, #0, #0
    3820:				02400018	VLDI 	V1, [S16], #0, #0, #0
    3824:				c180c31e	VLOOPV2_V310 	S3, #48, #1, #1
    3828:				8c680780	VADD.f32 	V6, V6, V0, P1
    382c:				8a580780	VADD.f32 	V5, V5, V0, P1
    3830:				88480780	VADD.f32 	V4, V4, V0, P1
    3834:				86380780	VADD.f32 	V3, V3, V0, P1
    3838:				84280780	VADD.f32 	V2, V2, V0, P1
    383c:				82180780	VADD.f32 	V1, V1, V0, P1
    3840:				8c680780	VADD.f32 	V6, V6, V0, P1
    3844:				8a580780	VADD.f32 	V5, V5, V0, P1
    3848:				88480780	VADD.f32 	V4, V4, V0, P1
    384c:				86380780	VADD.f32 	V3, V3, V0, P1
    3850:				84280780	VADD.f32 	V2, V2, V0, P1
    3854:				82180780	VADD.f32 	V1, V1, V0, P1
    3858:				8c680780	VADD.f32 	V6, V6, V0, P1
    385c:				8a580780	VADD.f32 	V5, V5, V0, P1
    3860:				88480780	VADD.f32 	V4, V4, V0, P1
    3864:				86380780	VADD.f32 	V3, V3, V0, P1
    3868:				84280780	VADD.f32 	V2, V2, V0, P1
    386c:				82180780	VADD.f32 	V1, V1, V0, P1
    3870:				8c680780	VADD.f32 	V6, V6, V0, P1
    3874:				8a580780	VADD.f32 	V5, V5, V0, P1
    3878:				88480780	VADD.f32 	V4, V4, V0, P1
    387c:				86380780	VADD.f32 	V3, V3, V0, P1
    3880:				84280780	VADD.f32 	V2, V2, V0, P1
    3884:				82180780	VADD.f32 	V1, V1, V0, P1
    3888:				8c680780	VADD.f32 	V6, V6, V0, P1
    388c:				8a580780	VADD.f32 	V5, V5, V0, P1
    3890:				88480780	VADD.f32 	V4, V4, V0, P1
    3894:				86380780	VADD.f32 	V3, V3, V0, P1
    3898:				84280780	VADD.f32 	V2, V2, V0, P1
    389c:				82180780	VADD.f32 	V1, V1, V0, P1
    38a0:				8c680780	VADD.f32 	V6, V6, V0, P1
    38a4:				8a580780	VADD.f32 	V5, V5, V0, P1
    38a8:				88480780	VADD.f32 	V4, V4, V0, P1
    38ac:				86380780	VADD.f32 	V3, V3, V0, P1
    38b0:				84280780	VADD.f32 	V2, V2, V0, P1
    38b4:				82180780	VADD.f32 	V1, V1, V0, P1
    38b8:				8c680780	VADD.f32 	V6, V6, V0, P1
    38bc:				8a580780	VADD.f32 	V5, V5, V0, P1
    38c0:				88480780	VADD.f32 	V4, V4, V0, P1
    38c4:				86380780	VADD.f32 	V3, V3, V0, P1
    38c8:				84280780	VADD.f32 	V2, V2, V0, P1
    38cc:				82180780	VADD.f32 	V1, V1, V0, P1
    38d0:				8c680780	VADD.f32 	V6, V6, V0, P1
    38d4:				8a580780	VADD.f32 	V5, V5, V0, P1
    38d8:				88480780	VADD.f32 	V4, V4, V0, P1
    38dc:				86380780	VADD.f32 	V3, V3, V0, P1
    38e0:				84280780	VADD.f32 	V2, V2, V0, P1
    38e4:				82180780	VADD.f32 	V1, V1, V0, P1
    38e8:				4c48010a	VSTI 	V6, [S18], #0, #2, P1, #0
    38ec:				4a50010a	VSTI 	V5, [S20], #0, #2, P1, #0
    38f0:				4858010a	VSTI 	V4, [S22], #0, #2, P1, #0
    38f4:				4660010a	VSTI 	V3, [S24], #0, #2, P1, #0
    38f8:				4468010a	VSTI 	V2, [S26], #0, #2, P1, #0
    38fc:				4270010a	VSTI 	V1, [S28], #0, #2, P1, #0
    3900:				c0000017	SEND

0000000000003904 <_ZL6chainsILi5ELi0EEvPU3AS6fS1_t.vector.thread>:
    3904:				82040155	PSET.b32 	P1, #0
    3908:				00100018	VLDI 	V0, [S4], #0, #0, #0
    390c:				0a180018	VLDI 	V5, [S6], #0, #0, #0
    3910:				08200018	VLDI 	V4, [S8], #0, #0, #0
    3914:				06280018	VLDI 	V3, [S10], #0, #0, #0
    3918:				04300018	VLDI 	V2, [S12], #0, #0, #0
    391c:				02380018	VLDI 	V1, [S14], #0, #0, #0
    3920:				c180a31e	VLOOPV2_V310 	S3, #40, #1, #1
    3924:				8a580780	VADD.f32 	V5, V5, V0, P1
    3928:				88480780	VADD.f32 	V4, V4, V0, P1
    392c:				86380780	VADD.f32 	V3, V3, V0, P1
    3930:				84280780	VADD.f32 	V2, V2, V0, P1
    3934:				82180780	VADD.f32 	V1, V1, V0, P1
    3938:				8a580780	VADD.f32 	V5, V5, V0, P1
    393c:				88480780	VADD.f32 	V4, V4, V0, P1
    3940:				86380780	VADD.f32 	V3, V3, V0, P1
    3944:				84280780	VADD.f32 	V2, V2, V0, P1
    3948:				82180780	VADD.f32 	V1, V1, V0, P1
    394c:				8a580780	VADD.f32 	V5, V5, V0, P1
    3950:				88480780	VADD.f32 	V4, V4, V0, P1
    3954:				86380780	VADD.f32 	V3, V3, V0, P1
    3958:				84280780	VADD.f32 	V2, V2, V0, P1
    395c:				82180780	VADD.f32 	V1, V1, V0, P1
    3960:				8a580780	VADD.f32 	V5, V5, V0, P1
    3964:				88480780	VADD.f32 	V4, V4, V0, P1
    3968:				86380780	VADD.f32 	V3, V3, V0, P1
    396c:				84280780	VADD.f32 	V2, V2, V0, P1
    3970:				82180780	VADD.f32 	V1, V1, V0, P1
    3974:				8a580780	VADD.f32 	V5, V5, V0, P1
    3978:				88480780	VADD.f32 	V4, V4, V0, P1
    397c:				86380780	VADD.f32 	V3, V3, V0, P1
    3980:				84280780	VADD.f32 	V2, V2, V0, P1
    3984:				82180780	VADD.f32 	V1, V1, V0, P1
    3988:				8a580780	VADD.f32 	V5, V5, V0, P1
    398c:				88480780	VADD.f32 	V4, V4, V0, P1
    3990:				86380780	VADD.f32 	V3, V3, V0, P1
    3994:				84280780	VADD.f32 	V2, V2, V0, P1
    3998:				82180780	VADD.f32 	V1, V1, V0, P1
    399c:				8a580780	VADD.f32 	V5, V5, V0, P1
    39a0:				88480780	VADD.f32 	V4, V4, V0, P1
    39a4:				86380780	VADD.f32 	V3, V3, V0, P1
    39a8:				84280780	VADD.f32 	V2, V2, V0, P1
    39ac:				82180780	VADD.f32 	V1, V1, V0, P1
    39b0:				8a580780	VADD.f32 	V5, V5, V0, P1
    39b4:				88480780	VADD.f32 	V4, V4, V0, P1
    39b8:				86380780	VADD.f32 	V3, V3, V0, P1
    39bc:				84280780	VADD.f32 	V2, V2, V0, P1
    39c0:				82180780	VADD.f32 	V1, V1, V0, P1
    39c4:				4a40010a	VSTI 	V5, [S16], #0, #2, P1, #0
    39c8:				4848010a	VSTI 	V4, [S18], #0, #2, P1, #0
    39cc:				4650010a	VSTI 	V3, [S20], #0, #2, P1, #0
    39d0:				4458010a	VSTI 	V2, [S22], #0, #2, P1, #0
    39d4:				4260010a	VSTI 	V1, [S24], #0, #2, P1, #0
    39d8:				c0000017	SEND

00000000000039dc <_ZL6chainsILi4ELi0EEvPU3AS6fS1_t.vector.thread>:
    39dc:				82040155	PSET.b32 	P1, #0
    39e0:				00100018	VLDI 	V0, [S4], #0, #0, #0
    39e4:				08180018	VLDI 	V4, [S6], #0, #0, #0
    39e8:				06200018	VLDI 	V3, [S8], #0, #0, #0
    39ec:				04280018	VLDI 	V2, [S10], #0, #0, #0
    39f0:				02300018	VLDI 	V1, [S12], #0, #0, #0
    39f4:				c180831e	VLOOPV2_V310 	S3, #32, #1, #1
    39f8:				88480780	VADD.f32 	V4, V4, V0, P1
    39fc:				86380780	VADD.f32 	V3, V3, V0, P1
    3a00:				84280780	VADD.f32 	V2, V2, V0, P1
    3a04:				82180780	VADD.f32 	V1, V1, V0, P1
    3a08:				88480780	VADD.f32 	V4, V4, V0, P1
    3a0c:				86380780	VADD.f32 	V3, V3, V0, P1
    3a10:				84280780	VADD.f32 	V2, V2, V0, P1
    3a14:				82180780	VADD.f32 	V1, V1, V0, P1
    3a18:				88480780	VADD.f32 	V4, V4, V0, P1
    3a1c:				86380780	VADD.f32 	V3, V3, V0, P1
    3a20:				84280780	VADD.f32 	V2, V2, V0, P1
    3a24:				82180780	VADD.f32 	V1, V1, V0, P1
    3a28:				88480780	VADD.f32 	V4, V4, V0, P1
    3a2c:				86380780	VADD.f32 	V3, V3, V0, P1
    3a30:				84280780	VADD.f32 	V2, V2, V0, P1
    3a34:				82180780	VADD.f32 	V1, V1, V0, P1
    3a38:				88480780	VADD.f32 	V4, V4, V0, P1
    3a3c:				86380780	VADD.f32 	V3, V3, V0, P1
    3a40:				84280780	VADD.f32 	V2, V2, V0, P1
    3a44:				82180780	VADD.f32 	V1, V1, V0, P1
    3a48:				88480780	VADD.f32 	V4, V4, V0, P1
    3a4c:				86380780	VADD.f32 	V3, V3, V0, P1
    3a50:				84280780	VADD.f32 	V2, V2, V0, P1
    3a54:				82180780	VADD.f32 	V1, V1, V0, P1
    3a58:				88480780	VADD.f32 	V4, V4, V0, P1
    3a5c:				86380780	VADD.f32 	V3, V3, V0, P1
    3a60:				84280780	VADD.f32 	V2, V2, V0, P1
    3a64:				82180780	VADD.f32 	V1, V1, V0, P1
    3a68:				88480780	VADD.f32 	V4, V4, V0, P1
    3a6c:				86380780	VADD.f32 	V3, V3, V0, P1
    3a70:				84280780	VADD.f32 	V2, V2, V0, P1
    3a74:				82180780	VADD.f32 	V1, V1, V0, P1
    3a78:				4838010a	VSTI 	V4, [S14], #0, #2, P1, #0
    3a7c:				4640010a	VSTI 	V3, [S16], #0, #2, P1, #0
    3a80:				4448010a	VSTI 	V2, [S18], #0, #2, P1, #0
    3a84:				4250010a	VSTI 	V1, [S20], #0, #2, P1, #0
    3a88:				c0000017	SEND

0000000000003a8c <_ZL6chainsILi3ELi0EEvPU3AS6fS1_t.vector.thread>:
    3a8c:				82040155	PSET.b32 	P1, #0
    3a90:				00100018	VLDI 	V0, [S4], #0, #0, #0
    3a94:				06180018	VLDI 	V3, [S6], #0, #0, #0
    3a98:				04200018	VLDI 	V2, [S8], #0, #0, #0
    3a9c:				02280018	VLDI 	V1, [S10], #0, #0, #0
    3aa0:				c180631e	VLOOPV2_V310 	S3, #24, #1, #1
    3aa4:				86380780	VADD.f32 	V3, V3, V0, P1
    3aa8:				84280780	VADD.f32 	V2, V2, V0, P1
    3aac:				82180780	VADD.f32 	V1, V1, V0, P1
    3ab0:				86380780	VADD.f32 	V3, V3, V0, P1
    3ab4:				84280780	VADD.f32 	V2, V2, V0, P1
    3ab8:				82180780	VADD.f32 	V1, V1, V0, P1
    3abc:				86380780	VADD.f32 	V3, V3, V0, P1
    3ac0:				84280780	VADD.f32 	V2, V2, V0, P1
    3ac4:				82180780	VADD.f32 	V1, V1, V0, P1
    3ac8:				86380780	VADD.f32 	V3, V3, V0, P1
    3acc:				84280780	VADD.f32 	V2, V2, V0, P1
    3ad0:				82180780	VADD.f32 	V1, V1, V0, P1
    3ad4:				86380780	VADD.f32 	V3, V3, V0, P1
    3ad8:				84280780	VADD.f32 	V2, V2, V0, P1
    3adc:				82180780	VADD.f32 	V1, V1, V0, P1
    3ae0:				86380780	VADD.f32 	V3, V3, V0, P1
    3ae4:				84280780	VADD.f32 	V2, V2, V0, P1
    3ae8:				82180780	VADD.f32 	V1, V1, V0, P1
    3aec:				86380780	VADD.f32 	V3, V3, V0, P1
    3af0:				84280780	VADD.f32 	V2, V2, V0, P1
    3af4:				82180780	VADD.f32 	V1, V1, V0, P1
    3af8:				86380780	VADD.f32 	V3, V3, V0, P1
    3afc:				84280780	VADD.f32 	V2, V2, V0, P1
    3b00:				82180780	VADD.f32 	V1, V1, V0, P1
    3b04:				4630010a	VSTI 	V3, [S12], #0, #2, P1, #0
    3b08:				4438010a	VSTI 	V2, [S14], #0, #2, P1, #0
    3b0c:				4240010a	VSTI 	V1, [S16], #0, #2, P1, #0
    3b10:				c0000017	SEND

0000000000003b14 <_ZL6chainsILi2ELi0EEvPU3AS6fS1_t.vector.thread>:
    3b14:				82040155	PSET.b32 	P1, #0
    3b18:				00100018	VLDI 	V0, [S4], #0, #0, #0
    3b1c:				04180018	VLDI 	V2, [S6], #0, #0, #0
    3b20:				02200018	VLDI 	V1, [S8], #0, #0, #0
    3b24:				c180431e	VLOOPV2_V310 	S3, #16, #1, #1
    3b28:				84280780	VADD.f32 	V2, V2, V0, P1
    3b2c:				82180780	VADD.f32 	V1, V1, V0, P1
    3b30:				84280780	VADD.f32 	V2, V2, V0, P1
    3b34:				82180780	VADD.f32 	V1, V1, V0, P1
    3b38:				84280780	VADD.f32 	V2, V2, V0, P1
    3b3c:				82180780	VADD.f32 	V1, V1, V0, P1
    3b40:				84280780	VADD.f32 	V2, V2, V0, P1
    3b44:				82180780	VADD.f32 	V1, V1, V0, P1
    3b48:				84280780	VADD.f32 	V2, V2, V0, P1
    3b4c:				82180780	VADD.f32 	V1, V1, V0, P1
    3b50:				84280780	VADD.f32 	V2, V2, V0, P1
    3b54:				82180780	VADD.f32 	V1, V1, V0, P1
    3b58:				84280780	VADD.f32 	V2, V2, V0, P1
    3b5c:				82180780	VADD.f32 	V1, V1, V0, P1
    3b60:				84280780	VADD.f32 	V2, V2, V0, P1
    3b64:				82180780	VADD.f32 	V1, V1, V0, P1
    3b68:				4428010a	VSTI 	V2, [S10], #0, #2, P1, #0
    3b6c:				4230010a	VSTI 	V1, [S12], #0, #2, P1, #0
    3b70:				c0000017	SEND

0000000000003b74 <_ZL6chainsILi1ELi0EEvPU3AS6fS1_t.vector.thread>:
    3b74:				82040155	PSET.b32 	P1, #0
    3b78:				00100018	VLDI 	V0, [S4], #0, #0, #0
    3b7c:				02180018	VLDI 	V1, [S6], #0, #0, #0
    3b80:				c180231e	VLOOPV2_V310 	S3, #8, #1, #1
    3b84:				82180780	VADD.f32 	V1, V1, V0, P1
    3b88:				82180780	VADD.f32 	V1, V1, V0, P1
    3b8c:				82180780	VADD.f32 	V1, V1, V0, P1
    3b90:				82180780	VADD.f32 	V1, V1, V0, P1
    3b94:				82180780	VADD.f32 	V1, V1, V0, P1
    3b98:				82180780	VADD.f32 	V1, V1, V0, P1
    3b9c:				82180780	VADD.f32 	V1, V1, V0, P1
    3ba0:				82180780	VADD.f32 	V1, V1, V0, P1
    3ba4:				4220010a	VSTI 	V1, [S8], #0, #2, P1, #0
    3ba8:				c0000017	SEND

0000000000003bac <_ZL6chainsILi12ELi3EEvPU3AS6fS1_t.vector.thread>:
    3bac:				82040155	PSET.b32 	P1, #0
    3bb0:				00100018	VLDI 	V0, [S4], #0, #0, #0
    3bb4:				02180018	VLDI 	V1, [S6], #0, #0, #0
    3bb8:				1a200018	VLDI 	V13, [S8], #0, #0, #0
    3bbc:				18280018	VLDI 	V12, [S10], #0, #0, #0
    3bc0:				16300018	VLDI 	V11, [S12], #0, #0, #0
    3bc4:				14380018	VLDI 	V10, [S14], #0, #0, #0
    3bc8:				12400018	VLDI 	V9, [S16], #0, #0, #0
    3bcc:				10480018	VLDI 	V8, [S18], #0, #0, #0
    3bd0:				0e500018	VLDI 	V7, [S20], #0, #0, #0
    3bd4:				0c580018	VLDI 	V6, [S22], #0, #0, #0
    3bd8:				0a600018	VLDI 	V5, [S24], #0, #0, #0
    3bdc:				08680018	VLDI 	V4, [S26], #0, #0, #0
    3be0:				06700018	VLDI 	V3, [S28], #0, #0, #0
    3be4:				04780018	VLDI 	V2, [S30], #0, #0, #0
    3be8:				c181831e	VLOOPV2_V310 	S3, #96, #1, #1
    3bec:				9ad80780	VADD.f32 	V13, V13, V0, P1
    3bf0:				98c027c0	VMUL.f32 	V12, V12, V1, P1
    3bf4:				96b80780	VADD.f32 	V11, V11, V0, P1
    3bf8:				94a027c0	VMUL.f32 	V10, V10, V1, P1
    3bfc:				92980780	VADD.f32 	V9, V9, V0, P1
    3c00:				908027c0	VMUL.f32 	V8, V8, V1, P1
    3c04:				8e780780	VADD.f32 	V7, V7, V0, P1
    3c08:				8c6027c0	VMUL.f32 	V6, V6, V1, P1
    3c0c:				8a580780	VADD.f32 	V5, V5, V0, P1
    3c10:				884027c0	VMUL.f32 	V4, V4, V1, P1
    3c14:				86380780	VADD.f32 	V3, V3, V0, P1
    3c18:				842027c0	VMUL.f32 	V2, V2, V1, P1
    3c1c:				9ad80780	VADD.f32 	V13, V13, V0, P1
    3c20:				98c027c0	VMUL.f32 	V12, V12, V1, P1
    3c24:				96b80780	VADD.f32 	V11, V11, V0, P1
    3c28:				94a027c0	VMUL.f32 	V10, V10, V1, P1
    3c2c:				92980780	VADD.f32 	V9, V9, V0, P1
    3c30:				908027c0	VMUL.f32 	V8, V8, V1, P1
    3c34:				8e780780	VADD.f32 	V7, V7, V0, P1
    3c38:				8c6027c0	VMUL.f32 	V6, V6, V1, P1
    3c3c:				8a580780	VADD.f32 	V5, V5, V0, P1
    3c40:				884027c0	VMUL.f32 	V4, V4, V1, P1
    3c44:				86380780	VADD.f32 	V3, V3, V0, P1
    3c48:				842027c0	VMUL.f32 	V2, V2, V1, P1
    3c4c:				9ad80780	VADD.f32 	V13, V13, V0, P1
    3c50:				98c027c0	VMUL.f32 	V12, V12, V1, P1
    3c54:				96b80780	VADD.f32 	V11, V11, V0, P1
    3c58:				94a027c0	VMUL.f32 	V10, V10, V1, P1
    3c5c:				92980780	VADD.f32 	V9, V9, V0, P1
    3c60:				908027c0	VMUL.f32 	V8, V8, V1, P1
    3c64:				8e780780	VADD.f32 	V7, V7, V0, P1
    3c68:				8c6027c0	VMUL.f32 	V6, V6, V1, P1
    3c6c:				8a580780	VADD.f32 	V5, V5, V0, P1
    3c70:				884027c0	VMUL.f32 	V4, V4, V1, P1
    3c74:				86380780	VADD.f32 	V3, V3, V0, P1
    3c78:				842027c0	VMUL.f32 	V2, V2, V1, P1
    3c7c:				9ad80780	VADD.f32 	V13, V13, V0, P1
    3c80:				98c027c0	VMUL.f32 	V12, V12, V1, P1
    3c84:				96b80780	VADD.f32 	V11, V11, V0, P1
    3c88:				94a027c0	VMUL.f32 	V10, V10, V1, P1
    3c8c:				92980780	VADD.f32 	V9, V9, V0, P1
    3c90:				908027c0	VMUL.f32 	V8, V8, V1, P1
    3c94:				8e780780	VADD.f32 	V7, V7, V0, P1
    3c98:				8c6027c0	VMUL.f32 	V6, V6, V1, P1
    3c9c:				8a580780	VADD.f32 	V5, V5, V0, P1
    3ca0:				884027c0	VMUL.f32 	V4, V4, V1, P1
    3ca4:				86380780	VADD.f32 	V3, V3, V0, P1
    3ca8:				842027c0	VMUL.f32 	V2, V2, V1, P1
    3cac:				9ad80780	VADD.f32 	V13, V13, V0, P1
    3cb0:				98c027c0	VMUL.f32 	V12, V12, V1, P1
    3cb4:				96b80780	VADD.f32 	V11, V11, V0, P1
    3cb8:				94a027c0	VMUL.f32 	V10, V10, V1, P1
    3cbc:				92980780	VADD.f32 	V9, V9, V0, P1
    3cc0:				908027c0	VMUL.f32 	V8, V8, V1, P1
    3cc4:				8e780780	VADD.f32 	V7, V7, V0, P1
    3cc8:				8c6027c0	VMUL.f32 	V6, V6, V1, P1
    3ccc:				8a580780	VADD.f32 	V5, V5, V0, P1
    3cd0:				884027c0	VMUL.f32 	V4, V4, V1, P1
    3cd4:				86380780	VADD.f32 	V3, V3, V0, P1
    3cd8:				842027c0	VMUL.f32 	V2, V2, V1, P1
    3cdc:				9ad80780	VADD.f32 	V13, V13, V0, P1
    3ce0:				98c027c0	VMUL.f32 	V12, V12, V1, P1
    3ce4:				96b80780	VADD.f32 	V11, V11, V0, P1
    3ce8:				94a027c0	VMUL.f32 	V10, V10, V1, P1
    3cec:				92980780	VADD.f32 	V9, V9, V0, P1
    3cf0:				908027c0	VMUL.f32 	V8, V8, V1, P1
    3cf4:				8e780780	VADD.f32 	V7, V7, V0, P1
    3cf8:				8c6027c0	VMUL.f32 	V6, V6, V1, P1
    3cfc:				8a580780	VADD.f32 	V5, V5, V0, P1
    3d00:				884027c0	VMUL.f32 	V4, V4, V1, P1
    3d04:				86380780	VADD.f32 	V3, V3, V0, P1
    3d08:				842027c0	VMUL.f32 	V2, V2, V1, P1
    3d0c:				9ad80780	VADD.f32 	V13, V13, V0, P1
    3d10:				98c027c0	VMUL.f32 	V12, V12, V1, P1
    3d14:				96b80780	VADD.f32 	V11, V11, V0, P1
    3d18:				94a027c0	VMUL.f32 	V10, V10, V1, P1
    3d1c:				92980780	VADD.f32 	V9, V9, V0, P1
    3d20:				908027c0	VMUL.f32 	V8, V8, V1, P1
    3d24:				8e780780	VADD.f32 	V7, V7, V0, P1
    3d28:				8c6027c0	VMUL.f32 	V6, V6, V1, P1
    3d2c:				8a580780	VADD.f32 	V5, V5, V0, P1
    3d30:				884027c0	VMUL.f32 	V4, V4, V1, P1
    3d34:				86380780	VADD.f32 	V3, V3, V0, P1
    3d38:				842027c0	VMUL.f32 	V2, V2, V1, P1
    3d3c:				9ad80780	VADD.f32 	V13, V13, V0, P1
    3d40:				98c027c0	VMUL.f32 	V12, V12, V1, P1
    3d44:				96b80780	VADD.f32 	V11, V11, V0, P1
    3d48:				94a027c0	VMUL.f32 	V10, V10, V1, P1
    3d4c:				92980780	VADD.f32 	V9, V9, V0, P1
    3d50:				908027c0	VMUL.f32 	V8, V8, V1, P1
    3d54:				8e780780	VADD.f32 	V7, V7, V0, P1
    3d58:				8c6027c0	VMUL.f32 	V6, V6, V1, P1
    3d5c:				8a580780	VADD.f32 	V5, V5, V0, P1
    3d60:				884027c0	VMUL.f32 	V4, V4, V1, P1
    3d64:				86380780	VADD.f32 	V3, V3, V0, P1
    3d68:				842027c0	VMUL.f32 	V2, V2, V1, P1
    3d6c:				5a80010a	VSTI 	V13, [S32], #0, #2, P1, #0
    3d70:				5888010a	VSTI 	V12, [S34], #0, #2, P1, #0
    3d74:				5690010a	VSTI 	V11, [S36], #0, #2, P1, #0
    3d78:				5498010a	VSTI 	V10, [S38], #0, #2, P1, #0
    3d7c:				52a0010a	VSTI 	V9, [S40], #0, #2, P1, #0
    3d80:				50a8010a	VSTI 	V8, [S42], #0, #2, P1, #0
    3d84:				4eb0010a	VSTI 	V7, [S44], #0, #2, P1, #0
    3d88:				4cb8010a	VSTI 	V6, [S46], #0, #2, P1, #0
    3d8c:				4ac0010a	VSTI 	V5, [S48], #0, #2, P1, #0
    3d90:				48c8010a	VSTI 	V4, [S50], #0, #2, P1, #0
    3d94:				46d0010a	VSTI 	V3, [S52], #0, #2, P1, #0
    3d98:				44d8010a	VSTI 	V2, [S54], #0, #2, P1, #0
    3d9c:				c0000017	SEND

0000000000003da0 <_ZL6chainsILi16ELi3EEvPU3AS6fS1_t.vector.thread>:
    3da0:				00100018	VLDI 	V0, [S4], #0, #0, #0
    3da4:				02180018	VLDI 	V1, [S6], #0, #0, #0
    3da8:				82040155	PSET.b32 	P1, #0
    3dac:				22200018	VLDI 	V17, [S8], #0, #0, #0
    3db0:				20280018	VLDI 	V16, [S10], #0, #0, #0
    3db4:				1e300018	VLDI 	V15, [S12], #0, #0, #0
    3db8:				1c380018	VLDI 	V14, [S14], #0, #0, #0
    3dbc:				1a400018	VLDI 	V13, [S16], #0, #0, #0
    3dc0:				18480018	VLDI 	V12, [S18], #0, #0, #0
    3dc4:				16500018	VLDI 	V11, [S20], #0, #0, #0
    3dc8:				14580018	VLDI 	V10, [S22], #0, #0, #0
    3dcc:				12600018	VLDI 	V9, [S24], #0, #0, #0
    3dd0:				10680018	VLDI 	V8, [S26], #0, #0, #0
    3dd4:				0e700018	VLDI 	V7, [S28], #0, #0, #0
    3dd8:				0c780018	VLDI 	V6, [S30], #0, #0, #0
    3ddc:				0a800018	VLDI 	V5, [S32], #0, #0, #0
    3de0:				08880018	VLDI 	V4, [S34], #0, #0, #0
    3de4:				06900018	VLDI 	V3, [S36], #0, #0, #0
    3de8:				04980018	VLDI 	V2, [S38], #0, #0, #0
    3dec:				c100859e	VLOOPV2_V310 	S2, #33, #2, #1
    3df0:				c180831e	VLOOPV2_V310 	S3, #32, #1, #1
    3df4:				a3180780	VADD.f32 	V17, V17, V0, P1
    3df8:				a10027c0	VMUL.f32 	V16, V16, V1, P1
    3dfc:				9ef80780	VADD.f32 	V15, V15, V0, P1
    3e00:				9ce027c0	VMUL.f32 	V14, V14, V1, P1
    3e04:				9ad80780	VADD.f32 	V13, V13, V0, P1
    3e08:				98c027c0	VMUL.f32 	V12, V12, V1, P1
    3e0c:				96b80780	VADD.f32 	V11, V11, V0, P1
    3e10:				94a027c0	VMUL.f32 	V10, V10, V1, P1
    3e14:				92980780	VADD.f32 	V9, V9, V0, P1
    3e18:				908027c0	VMUL.f32 	V8, V8, V1, P1
    3e1c:				8e780780	VADD.f32 	V7, V7, V0, P1
    3e20:				8c6027c0	VMUL.f32 	V6, V6, V1, P1
    3e24:				8a580780	VADD.f32 	V5, V5, V0, P1
    3e28:				884027c0	VMUL.f32 	V4, V4, V1, P1
    3e2c:				86380780	VADD.f32 	V3, V3, V0, P1
    3e30:				842027c0	VMUL.f32 	V2, V2, V1, P1
    3e34:				a3180780	VADD.f32 	V17, V17, V0, P1
    3e38:				a10027c0	VMUL.f32 	V16, V16, V1, P1
    3e3c:				9ef80780	VADD.f32 	V15, V15, V0, P1
    3e40:				9ce027c0	VMUL.f32 	V14, V14, V1, P1
    3e44:				9ad80780	VADD.f32 	V13, V13, V0, P1
    3e48:				98c027c0	VMUL.f32 	V12, V12, V1, P1
    3e4c:				96b80780	VADD.f32 	V11, V11, V0, P1
    3e50:				94a027c0	VMUL.f32 	V10, V10, V1, P1
    3e54:				92980780	VADD.f32 	V9, V9, V0, P1
    3e58:				908027c0	VMUL.f32 	V8, V8, V1, P1
    3e5c:				8e780780	VADD.f32 	V7, V7, V0, P1
    3e60:				8c6027c0	VMUL.f32 	V6, V6, V1, P1
    3e64:				8a580780	VADD.f32 	V5, V5, V0, P1
    3e68:				884027c0	VMUL.f32 	V4, V4, V1, P1
    3e6c:				86380780	VADD.f32 	V3, V3, V0, P1
    3e70:				842027c0	VMUL.f32 	V2, V2, V1, P1
    3e74:				c054010d	SMOVI 		S64, #10752
    3e78:				62a0010a	VSTI 	V17, [S40], #0, #2, P1, #0
    3e7c:				60a8010a	VSTI 	V16, [S42], #0, #2, P1, #0
    3e80:				5eb0010a	VSTI 	V15, [S44], #0, #2, P1, #0
    3e84:				5cb8010a	VSTI 	V14, [S46], #0, #2, P1, #0
    3e88:				5ac0010a	VSTI 	V13, [S48], #0, #2, P1, #0
    3e8c:				58c8010a	VSTI 	V12, [S50], #0, #2, P1, #0
    3e90:				56d0010a	VSTI 	V11, [S52], #0, #2, P1, #0
    3e94:				54d8010a	VSTI 	V10, [S54], #0, #2, P1, #0
    3e98:				52e0010a	VSTI 	V9, [S56], #0, #2, P1, #0
    3e9c:				50e8010a	VSTI 	V8, [S58], #0, #2, P1, #0
    3ea0:				4f00010a	VSTI 	V7, [S64], #0, #2, P1, #0
    3ea4:				c056010d	SMOVI 		S64, #11008
    3ea8:				4d00010a	VSTI 	V6, [S64], #0, #2, P1, #0
    3eac:				c058010d	SMOVI 		S64, #11264
    3eb0:				4b00010a	VSTI 	V5, [S64], #0, #2, P1, #0
    3eb4:				c05a010d	SMOVI 		S64, #11520
    3eb8:				4900010a	VSTI 	V4, [S64], #0, #2, P1, #0
    3ebc:				c05c010d	SMOVI 		S64, #11776
    3ec0:				4700010a	VSTI 	V3, [S64], #0, #2, P1, #0
    3ec4:				c05e010d	SMOVI 		S64, #12032
    3ec8:				4500010a	VSTI 	V2, [S64], #0, #2, P1, #0
    3ecc:				c0000017	SEND

0000000000003ed0 <_ZL6chainsILi8ELi4EEvPU3AS6fS1_t.vector.thread>:
    3ed0:				82040155	PSET.b32 	P1, #0
    3ed4:				00100018	VLDI 	V0, [S4], #0, #0, #0
    3ed8:				0a180018	VLDI 	V5, [S6], #0, #0, #0
    3edc:				12200018	VLDI 	V9, [S8], #0, #0, #0
    3ee0:				08280018	VLDI 	V4, [S10], #0, #0, #0
    3ee4:				10300018	VLDI 	V8, [S12], #0, #0, #0
    3ee8:				06380018	VLDI 	V3, [S14], #0, #0, #0
    3eec:				0e400018	VLDI 	V7, [S16], #0, #0, #0
    3ef0:				04480018	VLDI 	V2, [S18], #0, #0, #0
    3ef4:				0c500018	VLDI 	V6, [S20], #0, #0, #0
    3ef8:				02580018	VLDI 	V1, [S22], #0, #0, #0
    3efc:				c181031e	VLOOPV2_V310 	S3, #64, #1, #1
    3f00:				8800a7c1	VMULA.f32 	V4, V0, V5, P1
    3f04:				8600a7c1	VMULA.f32 	V3, V0, V5, P1
    3f08:				8400a7c1	VMULA.f32 	V2, V0, V5, P1
    3f0c:				8200a7c1	VMULA.f32 	V1, V0, V5, P1
    3f10:				92980780	VADD.f32 	V9, V9, V0, P1
    3f14:				90880780	VADD.f32 	V8, V8, V0, P1
    3f18:				8e780780	VADD.f32 	V7, V7, V0, P1
    3f1c:				8c680780	VADD.f32 	V6, V6, V0, P1
    3f20:				92980780	VADD.f32 	V9, V9, V0, P1
    3f24:				90880780	VADD.f32 	V8, V8, V0, P1
    3f28:				8800a7c1	VMULA.f32 	V4, V0, V5, P1
    3f2c:				8600a7c1	VMULA.f32 	V3, V0, V5, P1
    3f30:				8400a7c1	VMULA.f32 	V2, V0, V5, P1
    3f34:				8200a7c1	VMULA.f32 	V1, V0, V5, P1
    3f38:				8e780780	VADD.f32 	V7, V7, V0, P1
    3f3c:				8c680780	VADD.f32 	V6, V6, V0, P1
    3f40:				92980780	VADD.f32 	V9, V9, V0, P1
    3f44:				90880780	VADD.f32 	V8, V8, V0, P1
    3f48:				8800a7c1	VMULA.f32 	V4, V0, V5, P1
    3f4c:				8600a7c1	VMULA.f32 	V3, V0, V5, P1
    3f50:				8400a7c1	VMULA.f32 	V2, V0, V5, P1
    3f54:				8200a7c1	VMULA.f32 	V1, V0, V5, P1
    3f58:				8e780780	VADD.f32 	V7, V7, V0, P1
    3f5c:				8c680780	VADD.f32 	V6, V6, V0, P1
    3f60:				92980780	VADD.f32 	V9, V9, V0, P1
    3f64:				90880780	VADD.f32 	V8, V8, V0, P1
    3f68:				8800a7c1	VMULA.f32 	V4, V0, V5, P1
    3f6c:				8600a7c1	VMULA.f32 	V3, V0, V5, P1
    3f70:				8400a7c1	VMULA.f32 	V2, V0, V5, P1
    3f74:				8200a7c1	VMULA.f32 	V1, V0, V5, P1
    3f78:				8e780780	VADD.f32 	V7, V7, V0, P1
    3f7c:				8c680780	VADD.f32 	V6, V6, V0, P1
    3f80:				92980780	VADD.f32 	V9, V9, V0, P1
    3f84:				90880780	VADD.f32 	V8, V8, V0, P1
    3f88:				8e780780	VADD.f32 	V7, V7, V0, P1
    3f8c:				8c680780	VADD.f32 	V6, V6, V0, P1
    3f90:				92980780	VADD.f32 	V9, V9, V0, P1
    3f94:				90880780	VADD.f32 	V8, V8, V0, P1
    3f98:				8800a7c1	VMULA.f32 	V4, V0, V5, P1
    3f9c:				8600a7c1	VMULA.f32 	V3, V0, V5, P1
    3fa0:				8400a7c1	VMULA.f32 	V2, V0, V5, P1
    3fa4:				8200a7c1	VMULA.f32 	V1, V0, V5, P1
    3fa8:				8e780780	VADD.f32 	V7, V7, V0, P1
    3fac:				8c680780	VADD.f32 	V6, V6, V0, P1
    3fb0:				92980780	VADD.f32 	V9, V9, V0, P1
    3fb4:				90880780	VADD.f32 	V8, V8, V0, P1
    3fb8:				8800a7c1	VMULA.f32 	V4, V0, V5, P1
    3fbc:				8600a7c1	VMULA.f32 	V3, V0, V5, P1
    3fc0:				8400a7c1	VMULA.f32 	V2, V0, V5, P1
    3fc4:				8200a7c1	VMULA.f32 	V1, V0, V5, P1
    3fc8:				8e780780	VADD.f32 	V7, V7, V0, P1
    3fcc:				8c680780	VADD.f32 	V6, V6, V0, P1
    3fd0:				92980780	VADD.f32 	V9, V9, V0, P1
    3fd4:				90880780	VADD.f32 	V8, V8, V0, P1
    3fd8:				8800a7c1	VMULA.f32 	V4, V0, V5, P1
    3fdc:				8600a7c1	VMULA.f32 	V3, V0, V5, P1
    3fe0:				8400a7c1	VMULA.f32 	V2, V0, V5, P1
    3fe4:				8200a7c1	VMULA.f32 	V1, V0, V5, P1
    3fe8:				8e780780	VADD.f32 	V7, V7, V0, P1
    3fec:				8c680780	VADD.f32 	V6, V6, V0, P1
    3ff0:				8800a7c1	VMULA.f32 	V4, V0, V5, P1
    3ff4:				8600a7c1	VMULA.f32 	V3, V0, V5, P1
    3ff8:				8400a7c1	VMULA.f32 	V2, V0, V5, P1
    3ffc:				8200a7c1	VMULA.f32 	V1, V0, V5, P1
    4000:				5260010a	VSTI 	V9, [S24], #0, #2, P1, #0
    4004:				4868010a	VSTI 	V4, [S26], #0, #2, P1, #0
    4008:				5070010a	VSTI 	V8, [S28], #0, #2, P1, #0
    400c:				4678010a	VSTI 	V3, [S30], #0, #2, P1, #0
    4010:				4e80010a	VSTI 	V7, [S32], #0, #2, P1, #0
    4014:				4488010a	VSTI 	V2, [S34], #0, #2, P1, #0
    4018:				4c90010a	VSTI 	V6, [S36], #0, #2, P1, #0
    401c:				4298010a	VSTI 	V1, [S38], #0, #2, P1, #0
    4020:				c0000017	SEND

0000000000004024 <_ZL6chainsILi12ELi4EEvPU3AS6fS1_t.vector.thread>:
    4024:				82040155	PSET.b32 	P1, #0
    4028:				00100018	VLDI 	V0, [S4], #0, #0, #0
    402c:				0e180018	VLDI 	V7, [S6], #0, #0, #0
    4030:				1a200018	VLDI 	V13, [S8], #0, #0, #0
    4034:				0c280018	VLDI 	V6, [S10], #0, #0, #0
    4038:				18300018	VLDI 	V12, [S12], #0, #0, #0
    403c:				0a380018	VLDI 	V5, [S14], #0, #0, #0
    4040:				16400018	VLDI 	V11, [S16], #0, #0, #0
    4044:				08480018	VLDI 	V4, [S18], #0, #0, #0
    4048:				14500018	VLDI 	V10, [S20], #0, #0, #0
    404c:				06580018	VLDI 	V3, [S22], #0, #0, #0
    4050:				12600018	VLDI 	V9, [S24], #0, #0, #0
    4054:				04680018	VLDI 	V2, [S26], #0, #0, #0
    4058:				10700018	VLDI 	V8, [S28], #0, #0, #0
    405c:				02780018	VLDI 	V1, [S30], #0, #0, #0
    4060:				c181831e	VLOOPV2_V310 	S3, #96, #1, #1
    4064:				8c00e7c1	VMULA.f32 	V6, V0, V7, P1
    4068:				8a00e7c1	VMULA.f32 	V5, V0, V7, P1
    406c:				8800e7c1	VMULA.f32 	V4, V0, V7, P1
    4070:				8600e7c1	VMULA.f32 	V3, V0, V7, P1
    4074:				8400e7c1	VMULA.f32 	V2, V0, V7, P1
    4078:				8200e7c1	VMULA.f32 	V1, V0, V7, P1
    407c:				9ad80780	VADD.f32 	V13, V13, V0, P1
    4080:				98c80780	VADD.f32 	V12, V12, V0, P1
    4084:				96b80780	VADD.f32 	V11, V11, V0, P1
    4088:				94a80780	VADD.f32 	V10, V10, V0, P1
    408c:				92980780	VADD.f32 	V9, V9, V0, P1
    4090:				90880780	VADD.f32 	V8, V8, V0, P1
    4094:				8c00e7c1	VMULA.f32 	V6, V0, V7, P1
    4098:				8a00e7c1	VMULA.f32 	V5, V0, V7, P1
    409c:				8800e7c1	VMULA.f32 	V4, V0, V7, P1
    40a0:				8600e7c1	VMULA.f32 	V3, V0, V7, P1
    40a4:				8400e7c1	VMULA.f32 	V2, V0, V7, P1
    40a8:				8200e7c1	VMULA.f32 	V1, V0, V7, P1
    40ac:				9ad80780	VADD.f32 	V13, V13, V0, P1
    40b0:				98c80780	VADD.f32 	V12, V12, V0, P1
    40b4:				96b80780	VADD.f32 	V11, V11, V0, P1
    40b8:				94a80780	VADD.f32 	V10, V10, V0, P1
    40bc:				92980780	VADD.f32 	V9, V9, V0, P1
    40c0:				90880780	VADD.f32 	V8, V8, V0, P1
    40c4:				9ad80780	VADD.f32 	V13, V13, V0, P1
    40c8:				98c80780	VADD.f32 	V12, V12, V0, P1
    40cc:				8c00e7c1	VMULA.f32 	V6, V0, V7, P1
    40d0:				8a00e7c1	VMULA.f32 	V5, V0, V7, P1
    40d4:				8800e7c1	VMULA.f32 	V4, V0, V7, P1
    40d8:				8600e7c1	VMULA.f32 	V3, V0, V7, P1
    40dc:				8400e7c1	VMULA.f32 	V2, V0, V7, P1
    40e0:				8200e7c1	VMULA.f32 	V1, V0, V7, P1
    40e4:				96b80780	VADD.f32 	V11, V11, V0, P1
    40e8:				94a80780	VADD.f32 	V10, V10, V0, P1
    40ec:				92980780	VADD.f32 	V9, V9, V0, P1
    40f0:				90880780	VADD.f32 	V8, V8, V0, P1
    40f4:				9ad80780	VADD.f32 	V13, V13, V0, P1
    40f8:				98c80780	VADD.f32 	V12, V12, V0, P1
    40fc:				96b80780	VADD.f32 	V11, V11, V0, P1
    4100:				94a80780	VADD.f32 	V10, V10, V0, P1
    4104:				8c00e7c1	VMULA.f32 	V6, V0, V7, P1
    4108:				8a00e7c1	VMULA.f32 	V5, V0, V7, P1
    410c:				8800e7c1	VMULA.f32 	V4, V0, V7, P1
    4110:				8600e7c1	VMULA.f32 	V3, V0, V7, P1
    4114:				8400e7c1	VMULA.f32 	V2, V0, V7, P1
    4118:				8200e7c1	VMULA.f32 	V1, V0, V7, P1
    411c:				92980780	VADD.f32 	V9, V9, V0, P1
    4120:				90880780	VADD.f32 	V8, V8, V0, P1
    4124:				9ad80780	VADD.f32 	V13, V13, V0, P1
    4128:				98c80780	VADD.f32 	V12, V12, V0, P1
    412c:				96b80780	VADD.f32 	V11, V11, V0, P1
    4130:				94a80780	VADD.f32 	V10, V10, V0, P1
    4134:				92980780	VADD.f32 	V9, V9, V0, P1
    4138:				90880780	VADD.f32 	V8, V8, V0, P1
    413c:				8c00e7c1	VMULA.f32 	V6, V0, V7, P1
    4140:				8a00e7c1	VMULA.f32 	V5, V0, V7, P1
    4144:				8800e7c1	VMULA.f32 	V4, V0, V7, P1
    4148:				8600e7c1	VMULA.f32 	V3, V0, V7, P1
    414c:				8400e7c1	VMULA.f32 	V2, V0, V7, P1
    4150:				8200e7c1	VMULA.f32 	V1, V0, V7, P1
    4154:				9ad80780	VADD.f32 	V13, V13, V0, P1
    4158:				98c80780	VADD.f32 	V12, V12, V0, P1
    415c:				96b80780	VADD.f32 	V11, V11, V0, P1
    4160:				94a80780	VADD.f32 	V10, V10, V0, P1
    4164:				92980780	VADD.f32 	V9, V9, V0, P1
    4168:				90880780	VADD.f32 	V8, V8, V0, P1
    416c:				9ad80780	VADD.f32 	V13, V13, V0, P1
    4170:				98c80780	VADD.f32 	V12, V12, V0, P1
    4174:				8c00e7c1	VMULA.f32 	V6, V0, V7, P1
    4178:				8a00e7c1	VMULA.f32 	V5, V0, V7, P1
    417c:				8800e7c1	VMULA.f32 	V4, V0, V7, P1
    4180:				8600e7c1	VMULA.f32 	V3, V0, V7, P1
    4184:				8400e7c1	VMULA.f32 	V2, V0, V7, P1
    4188:				8200e7c1	VMULA.f32 	V1, V0, V7, P1
    418c:				96b80780	VADD.f32 	V11, V11, V0, P1
    4190:				94a80780	VADD.f32 	V10, V10, V0, P1
    4194:				92980780	VADD.f32 	V9, V9, V0, P1
    4198:				90880780	VADD.f32 	V8, V8, V0, P1
    419c:				9ad80780	VADD.f32 	V13, V13, V0, P1
    41a0:				98c80780	VADD.f32 	V12, V12, V0, P1
    41a4:				96b80780	VADD.f32 	V11, V11, V0, P1
    41a8:				94a80780	VADD.f32 	V10, V10, V0, P1
    41ac:				8c00e7c1	VMULA.f32 	V6, V0, V7, P1
    41b0:				8a00e7c1	VMULA.f32 	V5, V0, V7, P1
    41b4:				8800e7c1	VMULA.f32 	V4, V0, V7, P1
    41b8:				8600e7c1	VMULA.f32 	V3, V0, V7, P1
    41bc:				8400e7c1	VMULA.f32 	V2, V0, V7, P1
    41c0:				8200e7c1	VMULA.f32 	V1, V0, V7, P1
    41c4:				92980780	VADD.f32 	V9, V9, V0, P1
    41c8:				90880780	VADD.f32 	V8, V8, V0, P1
    41cc:				8c00e7c1	VMULA.f32 	V6, V0, V7, P1
    41d0:				8a00e7c1	VMULA.f32 	V5, V0, V7, P1
    41d4:				8800e7c1	VMULA.f32 	V4, V0, V7, P1
    41d8:				8600e7c1	VMULA.f32 	V3, V0, V7, P1
    41dc:				8400e7c1	VMULA.f32 	V2, V0, V7, P1
    41e0:				8200e7c1	VMULA.f32 	V1, V0, V7, P1
    41e4:				5a80010a	VSTI 	V13, [S32], #0, #2, P1, #0
    41e8:				4c88010a	VSTI 	V6, [S34], #0, #2, P1, #0
    41ec:				5890010a	VSTI 	V12, [S36], #0, #2, P1, #0
    41f0:				4a98010a	VSTI 	V5, [S38], #0, #2, P1, #0
    41f4:				56a0010a	VSTI 	V11, [S40], #0, #2, P1, #0
    41f8:				48a8010a	VSTI 	V4, [S42], #0, #2, P1, #0
    41fc:				54b0010a	VSTI 	V10, [S44], #0, #2, P1, #0
    4200:				46b8010a	VSTI 	V3, [S46], #0, #2, P1, #0
    4204:				52c0010a	VSTI 	V9, [S48], #0, #2, P1, #0
    4208:				44c8010a	VSTI 	V2, [S50], #0, #2, P1, #0
    420c:				50d0010a	VSTI 	V8, [S52], #0, #2, P1, #0
    4210:				42d8010a	VSTI 	V1, [S54], #0, #2, P1, #0
    4214:				c0000017	SEND

0000000000004218 <_ZL6chainsILi8ELi5EEvPU3AS6fS1_t.vector.thread>:
    4218:				82040155	PSET.b32 	P1, #0
    421c:				00100018	VLDI 	V0, [S4], #0, #0, #0
    4220:				0a180018	VLDI 	V5, [S6], #0, #0, #0
    4224:				12200018	VLDI 	V9, [S8], #0, #0, #0
    4228:				08280018	VLDI 	V4, [S10], #0, #0, #0
    422c:				10300018	VLDI 	V8, [S12], #0, #0, #0
    4230:				06380018	VLDI 	V3, [S14], #0, #0, #0
    4234:				0e400018	VLDI 	V7, [S16], #0, #0, #0
    4238:				04480018	VLDI 	V2, [S18], #0, #0, #0
    423c:				0c500018	VLDI 	V6, [S20], #0, #0, #0
    4240:				02580018	VLDI 	V1, [S22], #0, #0, #0
    4244:				c181031e	VLOOPV2_V310 	S3, #64, #1, #1
    4248:				8800a7c1	VMULA.f32 	V4, V0, V5, P1
    424c:				8600a7c1	VMULA.f32 	V3, V0, V5, P1
    4250:				8400a7c1	VMULA.f32 	V2, V0, V5, P1
    4254:				8200a7c1	VMULA.f32 	V1, V0, V5, P1
    4258:				9290a7c0	VMUL.f32 	V9, V9, V5, P1
    425c:				9080a7c0	VMUL.f32 	V8, V8, V5, P1
    4260:				8e70a7c0	VMUL.f32 	V7, V7, V5, P1
    4264:				8c60a7c0	VMUL.f32 	V6, V6, V5, P1
    4268:				9290a7c0	VMUL.f32 	V9, V9, V5, P1
    426c:				9080a7c0	VMUL.f32 	V8, V8, V5, P1
    4270:				8800a7c1	VMULA.f32 	V4, V0, V5, P1
    4274:				8600a7c1	VMULA.f32 	V3, V0, V5, P1
    4278:				8400a7c1	VMULA.f32 	V2, V0, V5, P1
    427c:				8200a7c1	VMULA.f32 	V1, V0, V5, P1
    4280:				8e70a7c0	VMUL.f32 	V7, V7, V5, P1
    4284:				8c60a7c0	VMUL.f32 	V6, V6, V5, P1
    4288:				9290a7c0	VMUL.f32 	V9, V9, V5, P1
    428c:				9080a7c0	VMUL.f32 	V8, V8, V5, P1
    4290:				8800a7c1	VMULA.f32 	V4, V0, V5, P1
    4294:				8600a7c1	VMULA.f32 	V3, V0, V5, P1
    4298:				8400a7c1	VMULA.f32 	V2, V0, V5, P1
    429c:				8200a7c1	VMULA.f32 	V1, V0, V5, P1
    42a0:				8e70a7c0	VMUL.f32 	V7, V7, V5, P1
    42a4:				8c60a7c0	VMUL.f32 	V6, V6, V5, P1
    42a8:				9290a7c0	VMUL.f32 	V9, V9, V5, P1
    42ac:				9080a7c0	VMUL.f32 	V8, V8, V5, P1
    42b0:				8800a7c1	VMULA.f32 	V4, V0, V5, P1
    42b4:				8600a7c1	VMULA.f32 	V3, V0, V5, P1
    42b8:				8400a7c1	VMULA.f32 	V2, V0, V5, P1
    42bc:				8200a7c1	VMULA.f32 	V1, V0, V5, P1
    42c0:				8e70a7c0	VMUL.f32 	V7, V7, V5, P1
    42c4:				8c60a7c0	VMUL.f32 	V6, V6, V5, P1
    42c8:				9290a7c0	VMUL.f32 	V9, V9, V5, P1
    42cc:				9080a7c0	VMUL.f32 	V8, V8, V5, P1
    42d0:				8e70a7c0	VMUL.f32 	V7, V7, V5, P1
    42d4:				8c60a7c0	VMUL.f32 	V6, V6, V5, P1
    42d8:				9290a7c0	VMUL.f32 	V9, V9, V5, P1
    42dc:				9080a7c0	VMUL.f32 	V8, V8, V5, P1
    42e0:				8800a7c1	VMULA.f32 	V4, V0, V5, P1
    42e4:				8600a7c1	VMULA.f32 	V3, V0, V5, P1
    42e8:				8400a7c1	VMULA.f32 	V2, V0, V5, P1
    42ec:				8200a7c1	VMULA.f32 	V1, V0, V5, P1
    42f0:				8e70a7c0	VMUL.f32 	V7, V7, V5, P1
    42f4:				8c60a7c0	VMUL.f32 	V6, V6, V5, P1
    42f8:				9290a7c0	VMUL.f32 	V9, V9, V5, P1
    42fc:				9080a7c0	VMUL.f32 	V8, V8, V5, P1
    4300:				8800a7c1	VMULA.f32 	V4, V0, V5, P1
    4304:				8600a7c1	VMULA.f32 	V3, V0, V5, P1
    4308:				8400a7c1	VMULA.f32 	V2, V0, V5, P1
    430c:				8200a7c1	VMULA.f32 	V1, V0, V5, P1
    4310:				8e70a7c0	VMUL.f32 	V7, V7, V5, P1
    4314:				8c60a7c0	VMUL.f32 	V6, V6, V5, P1
    4318:				9290a7c0	VMUL.f32 	V9, V9, V5, P1
    431c:				9080a7c0	VMUL.f32 	V8, V8, V5, P1
    4320:				8800a7c1	VMULA.f32 	V4, V0, V5, P1
    4324:				8600a7c1	VMULA.f32 	V3, V0, V5, P1
    4328:				8400a7c1	VMULA.f32 	V2, V0, V5, P1
    432c:				8200a7c1	VMULA.f32 	V1, V0, V5, P1
    4330:				8e70a7c0	VMUL.f32 	V7, V7, V5, P1
    4334:				8c60a7c0	VMUL.f32 	V6, V6, V5, P1
    4338:				8800a7c1	VMULA.f32 	V4, V0, V5, P1
    433c:				8600a7c1	VMULA.f32 	V3, V0, V5, P1
    4340:				8400a7c1	VMULA.f32 	V2, V0, V5, P1
    4344:				8200a7c1	VMULA.f32 	V1, V0, V5, P1
    4348:				5260010a	VSTI 	V9, [S24], #0, #2, P1, #0
    434c:				4868010a	VSTI 	V4, [S26], #0, #2, P1, #0
    4350:				5070010a	VSTI 	V8, [S28], #0, #2, P1, #0
    4354:				4678010a	VSTI 	V3, [S30], #0, #2, P1, #0
    4358:				4e80010a	VSTI 	V7, [S32], #0, #2, P1, #0
    435c:				4488010a	VSTI 	V2, [S34], #0, #2, P1, #0
    4360:				4c90010a	VSTI 	V6, [S36], #0, #2, P1, #0
    4364:				4298010a	VSTI 	V1, [S38], #0, #2, P1, #0
    4368:				c0000017	SEND

000000000000436c <_ZL6chainsILi12ELi5EEvPU3AS6fS1_t.vector.thread>:
    436c:				82040155	PSET.b32 	P1, #0
    4370:				00100018	VLDI 	V0, [S4], #0, #0, #0
    4374:				0e180018	VLDI 	V7, [S6], #0, #0, #0
    4378:				1a200018	VLDI 	V13, [S8], #0, #0, #0
    437c:				0c280018	VLDI 	V6, [S10], #0, #0, #0
    4380:				18300018	VLDI 	V12, [S12], #0, #0, #0
    4384:				0a380018	VLDI 	V5, [S14], #0, #0, #0
    4388:				16400018	VLDI 	V11, [S16], #0, #0, #0
    438c:				08480018	VLDI 	V4, [S18], #0, #0, #0
    4390:				14500018	VLDI 	V10, [S20], #0, #0, #0
    4394:				06580018	VLDI 	V3, [S22], #0, #0, #0
    4398:				12600018	VLDI 	V9, [S24], #0, #0, #0
    439c:				04680018	VLDI 	V2, [S26], #0, #0, #0
    43a0:				10700018	VLDI 	V8, [S28], #0, #0, #0
    43a4:				02780018	VLDI 	V1, [S30], #0, #0, #0
    43a8:				c181831e	VLOOPV2_V310 	S3, #96, #1, #1
    43ac:				8c00e7c1	VMULA.f32 	V6, V0, V7, P1
    43b0:				8a00e7c1	VMULA.f32 	V5, V0, V7, P1
    43b4:				8800e7c1	VMULA.f32 	V4, V0, V7, P1
    43b8:				8600e7c1	VMULA.f32 	V3, V0, V7, P1
    43bc:				8400e7c1	VMULA.f32 	V2, V0, V7, P1
    43c0:				8200e7c1	VMULA.f32 	V1, V0, V7, P1
    43c4:				9ad0e7c0	VMUL.f32 	V13, V13, V7, P1
    43c8:				98c0e7c0	VMUL.f32 	V12, V12, V7, P1
    43cc:				96b0e7c0	VMUL.f32 	V11, V11, V7, P1
    43d0:				94a0e7c0	VMUL.f32 	V10, V10, V7, P1
    43d4:				9290e7c0	VMUL.f32 	V9, V9, V7, P1
    43d8:				9080e7c0	VMUL.f32 	V8, V8, V7, P1
    43dc:				8c00e7c1	VMULA.f32 	V6, V0, V7, P1
    43e0:				8a00e7c1	VMULA.f32 	V5, V0, V7, P1
    43e4:				8800e7c1	VMULA.f32 	V4, V0, V7, P1
    43e8:				8600e7c1	VMULA.f32 	V3, V0, V7, P1
    43ec:				8400e7c1	VMULA.f32 	V2, V0, V7, P1
    43f0:				8200e7c1	VMULA.f32 	V1, V0, V7, P1
    43f4:				9ad0e7c0	VMUL.f32 	V13, V13, V7, P1
    43f8:				98c0e7c0	VMUL.f32 	V12, V12, V7, P1
    43fc:				96b0e7c0	VMUL.f32 	V11, V11, V7, P1
    4400:				94a0e7c0	VMUL.f32 	V10, V10, V7, P1
    4404:				9290e7c0	VMUL.f32 	V9, V9, V7, P1
    4408:				9080e7c0	VMUL.f32 	V8, V8, V7, P1
    440c:				9ad0e7c0	VMUL.f32 	V13, V13, V7, P1
    4410:				98c0e7c0	VMUL.f32 	V12, V12, V7, P1
    4414:				8c00e7c1	VMULA.f32 	V6, V0, V7, P1
    4418:				8a00e7c1	VMULA.f32 	V5, V0, V7, P1
    441c:				8800e7c1	VMULA.f32 	V4, V0, V7, P1
    4420:				8600e7c1	VMULA.f32 	V3, V0, V7, P1
    4424:				8400e7c1	VMULA.f32 	V2, V0, V7, P1
    4428:				8200e7c1	VMULA.f32 	V1, V0, V7, P1
    442c:				96b0e7c0	VMUL.f32 	V11, V11, V7, P1
    4430:				94a0e7c0	VMUL.f32 	V10, V10, V7, P1
    4434:				9290e7c0	VMUL.f32 	V9, V9, V7, P1
    4438:				9080e7c0	VMUL.f32 	V8, V8, V7, P1
    443c:				9ad0e7c0	VMUL.f32 	V13, V13, V7, P1
    4440:				98c0e7c0	VMUL.f32 	V12, V12, V7, P1
    4444:				96b0e7c0	VMUL.f32 	V11, V11, V7, P1
    4448:				94a0e7c0	VMUL.f32 	V10, V10, V7, P1
    444c:				8c00e7c1	VMULA.f32 	V6, V0, V7, P1
    4450:				8a00e7c1	VMULA.f32 	V5, V0, V7, P1
    4454:				8800e7c1	VMULA.f32 	V4, V0, V7, P1
    4458:				8600e7c1	VMULA.f32 	V3, V0, V7, P1
    445c:				8400e7c1	VMULA.f32 	V2, V0, V7, P1
    4460:				8200e7c1	VMULA.f32 	V1, V0, V7, P1
    4464:				9290e7c0	VMUL.f32 	V9, V9, V7, P1
    4468:				9080e7c0	VMUL.f32 	V8, V8, V7, P1
    446c:				9ad0e7c0	VMUL.f32 	V13, V13, V7, P1
    4470:				98c0e7c0	VMUL.f32 	V12, V12, V7, P1
    4474:				96b0e7c0	VMUL.f32 	V11, V11, V7, P1
    4478:				94a0e7c0	VMUL.f32 	V10, V10, V7, P1
    447c:				9290e7c0	VMUL.f32 	V9, V9, V7, P1
    4480:				9080e7c0	VMUL.f32 	V8, V8, V7, P1
    4484:				8c00e7c1	VMULA.f32 	V6, V0, V7, P1
    4488:				8a00e7c1	VMULA.f32 	V5, V0, V7, P1
    448c:				8800e7c1	VMULA.f32 	V4, V0, V7, P1
    4490:				8600e7c1	VMULA.f32 	V3, V0, V7, P1
    4494:				8400e7c1	VMULA.f32 	V2, V0, V7, P1
    4498:				8200e7c1	VMULA.f32 	V1, V0, V7, P1
    449c:				9ad0e7c0	VMUL.f32 	V13, V13, V7, P1
    44a0:				98c0e7c0	VMUL.f32 	V12, V12, V7, P1
    44a4:				96b0e7c0	VMUL.f32 	V11, V11, V7, P1
    44a8:				94a0e7c0	VMUL.f32 	V10, V10, V7, P1
    44ac:				9290e7c0	VMUL.f32 	V9, V9, V7, P1
    44b0:				9080e7c0	VMUL.f32 	V8, V8, V7, P1
    44b4:				9ad0e7c0	VMUL.f32 	V13, V13, V7, P1
    44b8:				98c0e7c0	VMUL.f32 	V12, V12, V7, P1
    44bc:				8c00e7c1	VMULA.f32 	V6, V0, V7, P1
    44c0:				8a00e7c1	VMULA.f32 	V5, V0, V7, P1
    44c4:				8800e7c1	VMULA.f32 	V4, V0, V7, P1
    44c8:				8600e7c1	VMULA.f32 	V3, V0, V7, P1
    44cc:				8400e7c1	VMULA.f32 	V2, V0, V7, P1
    44d0:				8200e7c1	VMULA.f32 	V1, V0, V7, P1
    44d4:				96b0e7c0	VMUL.f32 	V11, V11, V7, P1
    44d8:				94a0e7c0	VMUL.f32 	V10, V10, V7, P1
    44dc:				9290e7c0	VMUL.f32 	V9, V9, V7, P1
    44e0:				9080e7c0	VMUL.f32 	V8, V8, V7, P1
    44e4:				9ad0e7c0	VMUL.f32 	V13, V13, V7, P1
    44e8:				98c0e7c0	VMUL.f32 	V12, V12, V7, P1
    44ec:				96b0e7c0	VMUL.f32 	V11, V11, V7, P1
    44f0:				94a0e7c0	VMUL.f32 	V10, V10, V7, P1
    44f4:				8c00e7c1	VMULA.f32 	V6, V0, V7, P1
    44f8:				8a00e7c1	VMULA.f32 	V5, V0, V7, P1
    44fc:				8800e7c1	VMULA.f32 	V4, V0, V7, P1
    4500:				8600e7c1	VMULA.f32 	V3, V0, V7, P1
    4504:				8400e7c1	VMULA.f32 	V2, V0, V7, P1
    4508:				8200e7c1	VMULA.f32 	V1, V0, V7, P1
    450c:				9290e7c0	VMUL.f32 	V9, V9, V7, P1
    4510:				9080e7c0	VMUL.f32 	V8, V8, V7, P1
    4514:				8c00e7c1	VMULA.f32 	V6, V0, V7, P1
    4518:				8a00e7c1	VMULA.f32 	V5, V0, V7, P1
    451c:				8800e7c1	VMULA.f32 	V4, V0, V7, P1
    4520:				8600e7c1	VMULA.f32 	V3, V0, V7, P1
    4524:				8400e7c1	VMULA.f32 	V2, V0, V7, P1
    4528:				8200e7c1	VMULA.f32 	V1, V0, V7, P1
    452c:				5a80010a	VSTI 	V13, [S32], #0, #2, P1, #0
    4530:				4c88010a	VSTI 	V6, [S34], #0, #2, P1, #0
    4534:				5890010a	VSTI 	V12, [S36], #0, #2, P1, #0
    4538:				4a98010a	VSTI 	V5, [S38], #0, #2, P1, #0
    453c:				56a0010a	VSTI 	V11, [S40], #0, #2, P1, #0
    4540:				48a8010a	VSTI 	V4, [S42], #0, #2, P1, #0
    4544:				54b0010a	VSTI 	V10, [S44], #0, #2, P1, #0
    4548:				46b8010a	VSTI 	V3, [S46], #0, #2, P1, #0
    454c:				52c0010a	VSTI 	V9, [S48], #0, #2, P1, #0
    4550:				44c8010a	VSTI 	V2, [S50], #0, #2, P1, #0
    4554:				50d0010a	VSTI 	V8, [S52], #0, #2, P1, #0
    4558:				42d8010a	VSTI 	V1, [S54], #0, #2, P1, #0
    455c:				c0000017	SEND

0000000000004560 <_ZL6chainsILi16ELi5EEvPU3AS6fS1_t.vector.thread>:
    4560:				06100018	VLDI 	V3, [S4], #0, #0, #0
    4564:				12180018	VLDI 	V9, [S6], #0, #0, #0
    4568:				82040155	PSET.b32 	P1, #0
    456c:				22200018	VLDI 	V17, [S8], #0, #0, #0
    4570:				10280018	VLDI 	V8, [S10], #0, #0, #0
    4574:				20300018	VLDI 	V16, [S12], #0, #0, #0
    4578:				0e380018	VLDI 	V7, [S14], #0, #0, #0
    457c:				1e400018	VLDI 	V15, [S16], #0, #0, #0
    4580:				0c480018	VLDI 	V6, [S18], #0, #0, #0
    4584:				1c500018	VLDI 	V14, [S20], #0, #0, #0
    4588:				0a580018	VLDI 	V5, [S22], #0, #0, #0
    458c:				1a600018	VLDI 	V13, [S24], #0, #0, #0
    4590:				08680018	VLDI 	V4, [S26], #0, #0, #0
    4594:				18700018	VLDI 	V12, [S28], #0, #0, #0
    4598:				04780018	VLDI 	V2, [S30], #0, #0, #0
    459c:				16800018	VLDI 	V11, [S32], #0, #0, #0
    45a0:				02880018	VLDI 	V1, [S34], #0, #0, #0
    45a4:				14900018	VLDI 	V10, [S36], #0, #0, #0
    45a8:				00980018	VLDI 	V0, [S38], #0, #0, #0
    45ac:				c100859e	VLOOPV2_V310 	S2, #33, #2, #1
    45b0:				c180831e	VLOOPV2_V310 	S3, #32, #1, #1
    45b4:				903127c1	VMULA.f32 	V8, V3, V9, P1
    45b8:				8e3127c1	VMULA.f32 	V7, V3, V9, P1
    45bc:				8c3127c1	VMULA.f32 	V6, V3, V9, P1
    45c0:				8a3127c1	VMULA.f32 	V5, V3, V9, P1
    45c4:				883127c1	VMULA.f32 	V4, V3, V9, P1
    45c8:				843127c1	VMULA.f32 	V2, V3, V9, P1
    45cc:				823127c1	VMULA.f32 	V1, V3, V9, P1
    45d0:				803127c1	VMULA.f32 	V0, V3, V9, P1
    45d4:				a31127c0	VMUL.f32 	V17, V17, V9, P1
    45d8:				a10127c0	VMUL.f32 	V16, V16, V9, P1
    45dc:				9ef127c0	VMUL.f32 	V15, V15, V9, P1
    45e0:				9ce127c0	VMUL.f32 	V14, V14, V9, P1
    45e4:				9ad127c0	VMUL.f32 	V13, V13, V9, P1
    45e8:				98c127c0	VMUL.f32 	V12, V12, V9, P1
    45ec:				96b127c0	VMUL.f32 	V11, V11, V9, P1
    45f0:				94a127c0	VMUL.f32 	V10, V10, V9, P1
    45f4:				a31127c0	VMUL.f32 	V17, V17, V9, P1
    45f8:				a10127c0	VMUL.f32 	V16, V16, V9, P1
    45fc:				9ef127c0	VMUL.f32 	V15, V15, V9, P1
    4600:				9ce127c0	VMUL.f32 	V14, V14, V9, P1
    4604:				9ad127c0	VMUL.f32 	V13, V13, V9, P1
    4608:				98c127c0	VMUL.f32 	V12, V12, V9, P1
    460c:				96b127c0	VMUL.f32 	V11, V11, V9, P1
    4610:				94a127c0	VMUL.f32 	V10, V10, V9, P1
    4614:				903127c1	VMULA.f32 	V8, V3, V9, P1
    4618:				8e3127c1	VMULA.f32 	V7, V3, V9, P1
    461c:				8c3127c1	VMULA.f32 	V6, V3, V9, P1
    4620:				8a3127c1	VMULA.f32 	V5, V3, V9, P1
    4624:				883127c1	VMULA.f32 	V4, V3, V9, P1
    4628:				843127c1	VMULA.f32 	V2, V3, V9, P1
    462c:				823127c1	VMULA.f32 	V1, V3, V9, P1
    4630:				803127c1	VMULA.f32 	V0, V3, V9, P1
    4634:				c054010d	SMOVI 		S64, #10752
    4638:				62a0010a	VSTI 	V17, [S40], #0, #2, P1, #0
    463c:				50a8010a	VSTI 	V8, [S42], #0, #2, P1, #0
    4640:				60b0010a	VSTI 	V16, [S44], #0, #2, P1, #0
    4644:				4eb8010a	VSTI 	V7, [S46], #0, #2, P1, #0
    4648:				5ec0010a	VSTI 	V15, [S48], #0, #2, P1, #0
    464c:				4cc8010a	VSTI 	V6, [S50], #0, #2, P1, #0
    4650:				5cd0010a	VSTI 	V14, [S52], #0, #2, P1, #0
    4654:				4ad8010a	VSTI 	V5, [S54], #0, #2, P1, #0
    4658:				5ae0010a	VSTI 	V13, [S56], #0, #2, P1, #0
    465c:				48e8010a	VSTI 	V4, [S58], #0, #2, P1, #0
    4660:				5900010a	VSTI 	V12, [S64], #0, #2, P1, #0
    4664:				c056010d	SMOVI 		S64, #11008
    4668:				4500010a	VSTI 	V2, [S64], #0, #2, P1, #0
    466c:				c058010d	SMOVI 		S64, #11264
    4670:				5700010a	VSTI 	V11, [S64], #0, #2, P1, #0
    4674:				c05a010d	SMOVI 		S64, #11520
    4678:				4300010a	VSTI 	V1, [S64], #0, #2, P1, #0
    467c:				c05c010d	SMOVI 		S64, #11776
    4680:				5500010a	VSTI 	V10, [S64], #0, #2, P1, #0
    4684:				c05e010d	SMOVI 		S64, #12032
    4688:				4100010a	VSTI 	V0, [S64], #0, #2, P1, #0
    468c:				c0000017	SEND

0000000000004690 <_ZL6chainsILi16ELi4EEvPU3AS6fS1_t.vector.thread>:
    4690:				06100018	VLDI 	V3, [S4], #0, #0, #0
    4694:				12180018	VLDI 	V9, [S6], #0, #0, #0
    4698:				82040155	PSET.b32 	P1, #0
    469c:				22200018	VLDI 	V17, [S8], #0, #0, #0
    46a0:				10280018	VLDI 	V8, [S10], #0, #0, #0
    46a4:				20300018	VLDI 	V16, [S12], #0, #0, #0
    46a8:				0e380018	VLDI 	V7, [S14], #0, #0, #0
    46ac:				1e400018	VLDI 	V15, [S16], #0, #0, #0
    46b0:				0c480018	VLDI 	V6, [S18], #0, #0, #0
    46b4:				1c500018	VLDI 	V14, [S20], #0, #0, #0
    46b8:				0a580018	VLDI 	V5, [S22], #0, #0, #0
    46bc:				1a600018	VLDI 	V13, [S24], #0, #0, #0
    46c0:				08680018	VLDI 	V4, [S26], #0, #0, #0
    46c4:				18700018	VLDI 	V12, [S28], #0, #0, #0
    46c8:				04780018	VLDI 	V2, [S30], #0, #0, #0
    46cc:				16800018	VLDI 	V11, [S32], #0, #0, #0
    46d0:				02880018	VLDI 	V1, [S34], #0, #0, #0
    46d4:				14900018	VLDI 	V10, [S36], #0, #0, #0
    46d8:				00980018	VLDI 	V0, [S38], #0, #0, #0
    46dc:				c100859e	VLOOPV2_V310 	S2, #33, #2, #1
    46e0:				c180831e	VLOOPV2_V310 	S3, #32, #1, #1
    46e4:				903127c1	VMULA.f32 	V8, V3, V9, P1
    46e8:				8e3127c1	VMULA.f32 	V7, V3, V9, P1
    46ec:				8c3127c1	VMULA.f32 	V6, V3, V9, P1
    46f0:				8a3127c1	VMULA.f32 	V5, V3, V9, P1
    46f4:				883127c1	VMULA.f32 	V4, V3, V9, P1
    46f8:				843127c1	VMULA.f32 	V2, V3, V9, P1
    46fc:				823127c1	VMULA.f32 	V1, V3, V9, P1
    4700:				803127c1	VMULA.f32 	V0, V3, V9, P1
    4704:				a3186780	VADD.f32 	V17, V17, V3, P1
    4708:				a1086780	VADD.f32 	V16, V16, V3, P1
    470c:				9ef86780	VADD.f32 	V15, V15, V3, P1
    4710:				9ce86780	VADD.f32 	V14, V14, V3, P1
    4714:				9ad86780	VADD.f32 	V13, V13, V3, P1
    4718:				98c86780	VADD.f32 	V12, V12, V3, P1
    471c:				96b86780	VADD.f32 	V11, V11, V3, P1
    4720:				94a86780	VADD.f32 	V10, V10, V3, P1
    4724:				a3186780	VADD.f32 	V17, V17, V3, P1
    4728:				a1086780	VADD.f32 	V16, V16, V3, P1
    472c:				9ef86780	VADD.f32 	V15, V15, V3, P1
    4730:				9ce86780	VADD.f32 	V14, V14, V3, P1
    4734:				9ad86780	VADD.f32 	V13, V13, V3, P1
    4738:				98c86780	VADD.f32 	V12, V12, V3, P1
    473c:				96b86780	VADD.f32 	V11, V11, V3, P1
    4740:				94a86780	VADD.f32 	V10, V10, V3, P1
    4744:				903127c1	VMULA.f32 	V8, V3, V9, P1
    4748:				8e3127c1	VMULA.f32 	V7, V3, V9, P1
    474c:				8c3127c1	VMULA.f32 	V6, V3, V9, P1
    4750:				8a3127c1	VMULA.f32 	V5, V3, V9, P1
    4754:				883127c1	VMULA.f32 	V4, V3, V9, P1
    4758:				843127c1	VMULA.f32 	V2, V3, V9, P1
    475c:				823127c1	VMULA.f32 	V1, V3, V9, P1
    4760:				803127c1	VMULA.f32 	V0, V3, V9, P1
    4764:				c054010d	SMOVI 		S64, #10752
    4768:				62a0010a	VSTI 	V17, [S40], #0, #2, P1, #0
    476c:				50a8010a	VSTI 	V8, [S42], #0, #2, P1, #0
    4770:				60b0010a	VSTI 	V16, [S44], #0, #2, P1, #0
    4774:				4eb8010a	VSTI 	V7, [S46], #0, #2, P1, #0
    4778:				5ec0010a	VSTI 	V15, [S48], #0, #2, P1, #0
    477c:				4cc8010a	VSTI 	V6, [S50], #0, #2, P1, #0
    4780:				5cd0010a	VSTI 	V14, [S52], #0, #2, P1, #0
    4784:				4ad8010a	VSTI 	V5, [S54], #0, #2, P1, #0
    4788:				5ae0010a	VSTI 	V13, [S56], #0, #2, P1, #0
    478c:				48e8010a	VSTI 	V4, [S58], #0, #2, P1, #0
    4790:				5900010a	VSTI 	V12, [S64], #0, #2, P1, #0
    4794:				c056010d	SMOVI 		S64, #11008
    4798:				4500010a	VSTI 	V2, [S64], #0, #2, P1, #0
    479c:				c058010d	SMOVI 		S64, #11264
    47a0:				5700010a	VSTI 	V11, [S64], #0, #2, P1, #0
    47a4:				c05a010d	SMOVI 		S64, #11520
    47a8:				4300010a	VSTI 	V1, [S64], #0, #2, P1, #0
    47ac:				c05c010d	SMOVI 		S64, #11776
    47b0:				5500010a	VSTI 	V10, [S64], #0, #2, P1, #0
    47b4:				c05e010d	SMOVI 		S64, #12032
    47b8:				4100010a	VSTI 	V0, [S64], #0, #2, P1, #0
    47bc:				c0000017	SEND
    47c0:				41400000	VST 	V0, [S72], A0, #0, P0
    47c4:				41400000	VST 	V0, [S72], A0, #0, P0
