
low.o:	file format elf64-hiipu

Disassembly of section .text:

0000000000000000 <_Z7mmprobeILi4EEvPhS0_iii>:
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
      44:				02024880	MOV		X1, PARA_BASE
      48:				07c30000	MOVK 		X1, #0, #3
      4c:				0c8e1228	LDP.b32 	X7, X4, [X1], #20
      50:				1c801010	LD_IO.b32 		X0, [X1], #16, #0
      54:				0cd21080	LDP.b64 	X9, X1, [X1], #0
      58:				02043880	MOV		X2, CTRL
      5c:				070c0006	MOVI 		X6, #6
      60:				02c46400	SBITSET0.b64  	X2, X6
      64:				070c0007	MOVI 		X6, #7
      68:				02c46400	SBITSET0.b64  	X2, X6
      6c:				070c0008	MOVI 		X6, #8
      70:				02c46400	SBITSET0.b64  	X2, X6
      74:				02062900	MOV		CTRL, X2
      78:				02043880	MOV		X2, CTRL
      7c:				070c0038	MOVI 		X6, #56
      80:				02c46400	SBITSET0.b64  	X2, X6
      84:				02062900	MOV		CTRL, X2
      88:				070c0000	MOVI 		X6, #0
      8c:				02043880	MOV		X2, CTRL
      90:				07cd0001	MOVK 		X6, #1, #3
      94:				00c4230a	AND.b64  	X2, X2, X6
      98:				070c0008	MOVI 		X6, #8
      9c:				07cd1000	MOVK 		X6, #4096, #3
      a0:				00c4230b	OR.b64  	X2, X2, X6
      a4:				0720ffe0	MOVI 		X16, #65504
      a8:				02062900	MOV		CTRL, X2
      ac:				07040000	MOVI 		X2, #0
      b0:				070c0001	MOVI 		X6, #1
      b4:				0761001f	MOVK 		X16, #31, #1
      b8:				021a2900	MOV		PADDING, X2
      bc:				074d0020	MOVK 		X6, #32, #1
      c0:				071c0000	MOVI 		X14, #0
      c4:				02da6900	MOV		LOOP_SIZE_OUTTOL1, X6
      c8:				070c0024	MOVI 		X6, #36
      cc:				07ddf000	MOVK 		X14, #61440, #3
      d0:				02b46900	MOV		ST_ATOMIC_CFG, X6
      d4:				070c0001	MOVI 		X6, #1
      d8:				07240001	MOVI 		X18, #1
      dc:				07cdf000	MOVK 		X6, #61440, #3
      e0:				07a50100	MOVK 		X18, #256, #2
      e4:				020c6080	NEG.s64 	X6, X6
      e8:				02907980	SIGNEXT.s32 	X8, X7
      ec:				025002b9	SHRI.u64 	X8, #57
      f0:				00147003	MUL.s64 	X10, X7, X0
      f4:				00de970a	AND.b64  	X15, X9, X14
      f8:				029aaa00	ZEROEXT.u32 	X13, X10
      fc:				025a029f	SHRI.u64 	X13, #31
     100:				001aa681	ADD.s64 	X13, X10, X13
     104:				025a0281	SHRI.u64 	X13, #1
     108:				00dad80a	AND.b64  	X13, X13, X16
     10c:				0222d800	MOV 		X17, X13
     110:				02e20219	SHLI.b64 	X17, #25
     114:				00df178b	OR.b64  	X15, X17, X15
     118:				07220010	MOVI 		X17, #16
     11c:				07e30400	MOVK 		X17, #1024, #3
     120:				001ad903	MUL.s64 	X13, X13, X18
     124:				00d6930a	AND.b64  	X11, X9, X6
     128:				00def88b	OR.b64  	X15, X15, X17
     12c:				0298a980	SIGNEXT.s32 	X12, X10
     130:				7404b7b4	MOV_OUT_TO_L1_ALIGN_V2.b8	[X2], [X11], X15, X13
     134:				07168000	MOVI 		X11, #32768
     138:				00129581	ADD.s64 	X9, X9, X11
     13c:				025802ba	SHRI.u64 	X12, #58
     140:				0716001f	MOVI 		X11, #31
     144:				00d6c58a	AND.b64  	X11, X12, X11
     148:				0014a581	ADD.s64 	X10, X10, X11
     14c:				02540285	SHRI.u64 	X10, #5
     150:				00d4a80a	AND.b64  	X10, X10, X16
     154:				00d6970a	AND.b64  	X11, X9, X14
     158:				0018a903	MUL.s64 	X12, X10, X18
     15c:				02d40219	SHLI.b64 	X10, #25
     160:				00d4a58b	OR.b64  	X10, X10, X11
     164:				07160000	MOVI 		X11, #0
     168:				00d2930a	AND.b64  	X9, X9, X6
     16c:				00d4a88b	OR.b64  	X10, X10, X17
     170:				07570001	MOVK 		X11, #1, #1
     174:				02860980	SIGNEXT.s32 	X3, X0
     178:				74169530	MOV_OUT_TO_L1_ALIGN_V2.b8	[X11], [X9], X10, X12
     17c:				02123800	MOV 		X9, X3
     180:				025202bb	SHRI.u64 	X9, #59
     184:				0714000f	MOVI 		X10, #15
     188:				00d2950a	AND.b64  	X9, X9, X10
     18c:				0714003f	MOVI 		X10, #63
     190:				00d0850a	AND.b64  	X8, X8, X10
     194:				00120481	ADD.s64 	X9, X0, X9
     198:				00107401	ADD.s64 	X8, X7, X8
     19c:				02929980	SIGNEXT.s32 	X9, X9
     1a0:				02908980	SIGNEXT.s32 	X8, X8
     1a4:				02120284	SHRI.s64 	X9, #4
     1a8:				02100286	SHRI.s64 	X8, #6
     1ac:				02189a00	ZEROEXT.u8 	X12, X9
     1b0:				021a8a00	ZEROEXT.u8 	X13, X8
     1b4:				02d80220	SHLI.b64 	X12, #32
     1b8:				02da0228	SHLI.b64 	X13, #40
     1bc:				00d8d60b	OR.b64  	X12, X13, X12
     1c0:				025a9a00	ZEROEXT.u16 	X13, X9
     1c4:				02d20210	SHLI.b64 	X9, #16
     1c8:				00d2968b	OR.b64  	X9, X9, X13
     1cc:				071a0001	MOVI 		X13, #1
     1d0:				02508a00	ZEROEXT.u16 	X8, X8
     1d4:				075b0001	MOVK 		X13, #1, #1
     1d8:				40a21188	SET_FLAG.MTE2.MTE1  	X2 <_Z7mmprobeILi4EEvPhS0_iii+0x4>
     1dc:				02929a00	ZEROEXT.u32 	X9, X9
     1e0:				00108683	MUL.s64 	X8, X8, X13
     1e4:				40c21188	WAIT_FLAG.MTE2.MTE1  	X2 <_Z7mmprobeILi4EEvPhS0_iii+0x4>
     1e8:				6c842624	LOAD_L1_TO_L0A_2DV2.b4 	[X2], [X2], X12, X9, #0
     1ec:				7604b620	LOAD_L1_TO_L0A_MX_2DV2 	[X2], [X11], X12, X8
     1f0:				6c842625	LOAD_L1_TO_L0B_2DV2.b4 	[X2], [X2], X12, X9, #0
     1f4:				0712f000	MOVI 		X9, #61440
     1f8:				7604b621	LOAD_L1_TO_L0B_MX_2DV2 	[X2], [X11], X12, X8
     1fc:				07100fff	MOVI 		X8, #4095
     200:				02ce020c	SHLI.b64 	X7, #12
     204:				075300ff	MOVK 		X9, #255, #1
     208:				00d0040a	AND.b64  	X8, X0, X8
     20c:				00ce748a	AND.b64  	X7, X7, X9
     210:				00ce838b	OR.b64  	X7, X8, X7
     214:				02d00218	SHLI.b64 	X8, #24
     218:				00ce740b	OR.b64  	X7, X7, X8
     21c:				028a4980	SIGNEXT.s32 	X5, X4
     220:				02107800	MOV 		X8, X7
     224:				07120002	MOVI 		X9, #2
     228:				40a20d08	SET_FLAG.MTE1.M  	X2 <_Z7mmprobeILi4EEvPhS0_iii+0x3>
     22c:				02d0a440	SBITSET1.b64  	X8, X10
     230:				000054ae	CMP.LT.s64	X5, X9
     234:				40c20d08	WAIT_FLAG.MTE1.M  	X2 <_Z7mmprobeILi4EEvPhS0_iii+0x3>
     238:				f2c42120	MMAD_MX.e2m1e2m1	[X2], [X2], [X2], X8
     23c:				40200007	JUMPCI 		#600 <_Z7mmprobeILi4EEvPhS0_iii+0x258>
     240:				08884001	SUBI 	X4, X4, #1
     244:				08884001	SUBI 	X4, X4, #1
     248:				028a4a00	ZEROEXT.u32 	X5, X4
     24c:				0000511e	CMP.NE.s64	X5, X2
     250:				f2c4211c	MMAD_MX.e2m1e2m1	[X2], [X2], [X2], X7
     254:				4020fffc	JUMPCI 		#580 <_Z7mmprobeILi4EEvPhS0_iii+0x244>
     258:				00063183	MUL.s64 	X3, X3, X3
     25c:				02081880	MOV		X4, BLOCKID
     260:				02884980	SIGNEXT.s32 	X4, X4
     264:				00063203	MUL.s64 	X3, X3, X4
     268:				40a24908	SET_FLAG.M.F  	X2 <_Z7mmprobeILi4EEvPhS0_iii+0x2>
     26c:				40c24908	WAIT_FLAG.M.F  	X2 <_Z7mmprobeILi4EEvPhS0_iii+0x2>
     270:				07080001	MOVI 		X4, #1
     274:				02c60202	SHLI.b64 	X3, #2
     278:				02c24900	MOV		LOOP3_PARA, X4
     27c:				00021181	ADD.s64 	X1, X1, X3
     280:				02460a00	ZEROEXT.u16 	X3, X0
     284:				02080800	MOV 		X4, X0
     288:				02c80204	SHLI.b64 	X4, #4
     28c:				020a3800	MOV 		X5, X3
     290:				02484a00	ZEROEXT.u16 	X4, X4
     294:				02ca0210	SHLI.b64 	X5, #16
     298:				00c8520b	OR.b64  	X4, X5, X4
     29c:				02c00220	SHLI.b64 	X0, #32
     2a0:				00c0400b	OR.b64  	X0, X4, X0
     2a4:				0708002b	MOVI 		X4, #43
     2a8:				00c2130a	AND.b64  	X1, X1, X6
     2ac:				02c64440	SBITSET1.b64  	X3, X4
     2b0:				40e02800	BAR.F <_Z7mmprobeILi4EEvPhS0_iii+0xa>
     2b4:				c202200c	FIX_L0C_TO_OUT.f32 	[X1], [X2], X0, X3
     2b8:				41c00000	DSB 		#0 <_Z7mmprobeILi4EEvPhS0_iii>
     2bc:				40300000	DCI
     2c0:				41600000	END
     2c4:				41400000	NOP

00000000000002c8 <_Z7mmprobeILi8EEvPhS0_iii>:
     2c8:				02004880	MOV		X0, PARA_BASE
     2cc:				07c10000	MOVK 		X0, #0, #3
     2d0:				08c00000	DC_PRELOADI	[X0], #0
     2d4:				073afea0	MOVI 		X29, #65184
     2d8:				077b000f	MOVK 		X29, #15, #1
     2dc:				029e3880	MOV		X15, SYS_VA_BASE
     2e0:				02224880	MOV		X17, PARA_BASE
     2e4:				003bd781	ADD.s64 	X29, X29, X15
     2e8:				021f0880	MOV		X15, COREID
     2ec:				07207fff	MOVI 		X16, #32767
     2f0:				026202b4	SHRI.u64 	X17, #52
     2f4:				00def80a	AND.b64  	X15, X15, X16
     2f8:				08231002	ADDI 	X17, X17, #2
     2fc:				02e2020e	SHLI.b64 	X17, #14
     300:				081ef001	ADDI 	X15, X15, #1
     304:				003af884	MADD.s64 	X29, X15, X17
     308:				083dd788	ADDI 	X30, X29, #1928
     30c:				02024880	MOV		X1, PARA_BASE
     310:				07c30000	MOVK 		X1, #0, #3
     314:				0c8e1228	LDP.b32 	X7, X4, [X1], #20
     318:				1c801010	LD_IO.b32 		X0, [X1], #16, #0
     31c:				0cd01080	LDP.b64 	X8, X1, [X1], #0
     320:				02043880	MOV		X2, CTRL
     324:				070c0006	MOVI 		X6, #6
     328:				02c46400	SBITSET0.b64  	X2, X6
     32c:				070c0007	MOVI 		X6, #7
     330:				02c46400	SBITSET0.b64  	X2, X6
     334:				070c0008	MOVI 		X6, #8
     338:				02c46400	SBITSET0.b64  	X2, X6
     33c:				02062900	MOV		CTRL, X2
     340:				02043880	MOV		X2, CTRL
     344:				070c0038	MOVI 		X6, #56
     348:				02c46400	SBITSET0.b64  	X2, X6
     34c:				02062900	MOV		CTRL, X2
     350:				070c0000	MOVI 		X6, #0
     354:				02043880	MOV		X2, CTRL
     358:				07cd0001	MOVK 		X6, #1, #3
     35c:				00c4230a	AND.b64  	X2, X2, X6
     360:				070c0008	MOVI 		X6, #8
     364:				07cd1000	MOVK 		X6, #4096, #3
     368:				00c4230b	OR.b64  	X2, X2, X6
     36c:				02062900	MOV		CTRL, X2
     370:				07040000	MOVI 		X2, #0
     374:				070c0001	MOVI 		X6, #1
     378:				021a2900	MOV		PADDING, X2
     37c:				074d0020	MOVK 		X6, #32, #1
     380:				02da6900	MOV		LOOP_SIZE_OUTTOL1, X6
     384:				070c0024	MOVI 		X6, #36
     388:				02b46900	MOV		ST_ATOMIC_CFG, X6
     38c:				070c0001	MOVI 		X6, #1
     390:				07cdf000	MOVK 		X6, #61440, #3
     394:				07180000	MOVI 		X12, #0
     398:				020c6080	NEG.s64 	X6, X6
     39c:				07d9f000	MOVK 		X12, #61440, #3
     3a0:				02927980	SIGNEXT.s32 	X9, X7
     3a4:				025202ba	SHRI.u64 	X9, #58
     3a8:				00167003	MUL.s64 	X11, X7, X0
     3ac:				00d4830a	AND.b64  	X10, X8, X6
     3b0:				00d0860a	AND.b64  	X8, X8, X12
     3b4:				0718ffe0	MOVI 		X12, #65504
     3b8:				0759001f	MOVK 		X12, #31, #1
     3bc:				00d6b60a	AND.b64  	X11, X11, X12
     3c0:				0218b800	MOV 		X12, X11
     3c4:				02d80219	SHLI.b64 	X12, #25
     3c8:				00d0c40b	OR.b64  	X8, X12, X8
     3cc:				07180001	MOVI 		X12, #1
     3d0:				07990100	MOVK 		X12, #256, #2
     3d4:				0016b603	MUL.s64 	X11, X11, X12
     3d8:				07180010	MOVI 		X12, #16
     3dc:				07d90400	MOVK 		X12, #1024, #3
     3e0:				00d0860b	OR.b64  	X8, X8, X12
     3e4:				02860980	SIGNEXT.s32 	X3, X0
     3e8:				7404a42c	MOV_OUT_TO_L1_ALIGN_V2.b8	[X2], [X10], X8, X11
     3ec:				02103800	MOV 		X8, X3
     3f0:				025002bb	SHRI.u64 	X8, #59
     3f4:				0714000f	MOVI 		X10, #15
     3f8:				00d0850a	AND.b64  	X8, X8, X10
     3fc:				00100401	ADD.s64 	X8, X0, X8
     400:				0714001f	MOVI 		X10, #31
     404:				02908980	SIGNEXT.s32 	X8, X8
     408:				00d2950a	AND.b64  	X9, X9, X10
     40c:				02100284	SHRI.s64 	X8, #4
     410:				00127481	ADD.s64 	X9, X7, X9
     414:				02520285	SHRI.u64 	X9, #5
     418:				02148800	MOV 		X10, X8
     41c:				02d40210	SHLI.b64 	X10, #16
     420:				02568a00	ZEROEXT.u16 	X11, X8
     424:				02108a00	ZEROEXT.u8 	X8, X8
     428:				02129a00	ZEROEXT.u8 	X9, X9
     42c:				00d4a58b	OR.b64  	X10, X10, X11
     430:				02d00220	SHLI.b64 	X8, #32
     434:				02d20228	SHLI.b64 	X9, #40
     438:				40a21188	SET_FLAG.MTE2.MTE1  	X2 <_Z7mmprobeILi4EEvPhS0_iii+0x4>
     43c:				0294aa00	ZEROEXT.u32 	X10, X10
     440:				00d0940b	OR.b64  	X8, X9, X8
     444:				40c21188	WAIT_FLAG.MTE2.MTE1  	X2 <_Z7mmprobeILi4EEvPhS0_iii+0x4>
     448:				6c042428	LOAD_L1_TO_L0A_2DV2.b8 	[X2], [X2], X8, X10, #0
     44c:				0712f000	MOVI 		X9, #61440
     450:				6c042429	LOAD_L1_TO_L0B_2DV2.b8 	[X2], [X2], X8, X10, #0
     454:				07100fff	MOVI 		X8, #4095
     458:				02ce020c	SHLI.b64 	X7, #12
     45c:				075300ff	MOVK 		X9, #255, #1
     460:				00d0040a	AND.b64  	X8, X0, X8
     464:				00ce748a	AND.b64  	X7, X7, X9
     468:				00ce838b	OR.b64  	X7, X8, X7
     46c:				02d00218	SHLI.b64 	X8, #24
     470:				00ce740b	OR.b64  	X7, X7, X8
     474:				0710003f	MOVI 		X8, #63
     478:				02127800	MOV 		X9, X7
     47c:				028a4980	SIGNEXT.s32 	X5, X4
     480:				02d28440	SBITSET1.b64  	X9, X8
     484:				07100002	MOVI 		X8, #2
     488:				40a20d08	SET_FLAG.MTE1.M  	X2 <_Z7mmprobeILi4EEvPhS0_iii+0x3>
     48c:				0000542e	CMP.LT.s64	X5, X8
     490:				40c20d08	WAIT_FLAG.MTE1.M  	X2 <_Z7mmprobeILi4EEvPhS0_iii+0x3>
     494:				f1042125	MMAD.e4m3e4m3	[X2], [X2], [X2], X9
     498:				40200007	JUMPCI 		#1204 <_Z7mmprobeILi8EEvPhS0_iii+0x1ec>
     49c:				08884001	SUBI 	X4, X4, #1
     4a0:				08884001	SUBI 	X4, X4, #1
     4a4:				028a4a00	ZEROEXT.u32 	X5, X4
     4a8:				0000511e	CMP.NE.s64	X5, X2
     4ac:				f104211d	VAG_V310 	A2, S48, S32, S16, S16
     4b0:				4020fffc	JUMPCI 		#1184 <_Z7mmprobeILi8EEvPhS0_iii+0x1d8>
     4b4:				00063183	MUL.s64 	X3, X3, X3
     4b8:				02081880	MOV		X4, BLOCKID
     4bc:				02884980	SIGNEXT.s32 	X4, X4
     4c0:				00063203	MUL.s64 	X3, X3, X4
     4c4:				40a24908	SET_FLAG.M.F  	X2 <_Z7mmprobeILi4EEvPhS0_iii+0x2>
     4c8:				40c24908	WAIT_FLAG.M.F  	X2 <_Z7mmprobeILi4EEvPhS0_iii+0x2>
     4cc:				07080001	MOVI 		X4, #1
     4d0:				02c60202	SHLI.b64 	X3, #2
     4d4:				02c24900	MOV		LOOP3_PARA, X4
     4d8:				00021181	ADD.s64 	X1, X1, X3
     4dc:				02460a00	ZEROEXT.u16 	X3, X0
     4e0:				02080800	MOV 		X4, X0
     4e4:				02c80204	SHLI.b64 	X4, #4
     4e8:				020a3800	MOV 		X5, X3
     4ec:				02484a00	ZEROEXT.u16 	X4, X4
     4f0:				02ca0210	SHLI.b64 	X5, #16
     4f4:				00c8520b	OR.b64  	X4, X5, X4
     4f8:				02c00220	SHLI.b64 	X0, #32
     4fc:				00c0400b	OR.b64  	X0, X4, X0
     500:				0708002b	MOVI 		X4, #43
     504:				00c2130a	AND.b64  	X1, X1, X6
     508:				02c64440	SBITSET1.b64  	X3, X4
     50c:				40e02800	BAR.F <_Z7mmprobeILi4EEvPhS0_iii+0xa>
     510:				c202200c	FIX_L0C_TO_OUT.f32 	[X1], [X2], X0, X3
     514:				41c00000	DSB 		#0 <_Z7mmprobeILi4EEvPhS0_iii>
     518:				40300000	DCI
     51c:				41600000	END
     520:				41400000	NOP
     524:				41400000	NOP

0000000000000528 <_Z7mmprobeILi18EEvPhS0_iii>:
     528:				02004880	MOV		X0, PARA_BASE
     52c:				07c10000	MOVK 		X0, #0, #3
     530:				08c00000	DC_PRELOADI	[X0], #0
     534:				073afea0	MOVI 		X29, #65184
     538:				077b000f	MOVK 		X29, #15, #1
     53c:				029e3880	MOV		X15, SYS_VA_BASE
     540:				02224880	MOV		X17, PARA_BASE
     544:				003bd781	ADD.s64 	X29, X29, X15
     548:				021f0880	MOV		X15, COREID
     54c:				07207fff	MOVI 		X16, #32767
     550:				026202b4	SHRI.u64 	X17, #52
     554:				00def80a	AND.b64  	X15, X15, X16
     558:				08231002	ADDI 	X17, X17, #2
     55c:				02e2020e	SHLI.b64 	X17, #14
     560:				081ef001	ADDI 	X15, X15, #1
     564:				003af884	MADD.s64 	X29, X15, X17
     568:				083dd788	ADDI 	X30, X29, #1928
     56c:				02024880	MOV		X1, PARA_BASE
     570:				07c30000	MOVK 		X1, #0, #3
     574:				0c8e1228	LDP.b32 	X7, X4, [X1], #20
     578:				1c801010	LD_IO.b32 		X0, [X1], #16, #0
     57c:				0cd21080	LDP.b64 	X9, X1, [X1], #0
     580:				02043880	MOV		X2, CTRL
     584:				070c0006	MOVI 		X6, #6
     588:				02c46400	SBITSET0.b64  	X2, X6
     58c:				070c0007	MOVI 		X6, #7
     590:				02c46400	SBITSET0.b64  	X2, X6
     594:				070c0008	MOVI 		X6, #8
     598:				02c46400	SBITSET0.b64  	X2, X6
     59c:				02062900	MOV		CTRL, X2
     5a0:				02043880	MOV		X2, CTRL
     5a4:				070c0038	MOVI 		X6, #56
     5a8:				02c46400	SBITSET0.b64  	X2, X6
     5ac:				02062900	MOV		CTRL, X2
     5b0:				070c0000	MOVI 		X6, #0
     5b4:				02043880	MOV		X2, CTRL
     5b8:				07cd0001	MOVK 		X6, #1, #3
     5bc:				00c4230a	AND.b64  	X2, X2, X6
     5c0:				070c0008	MOVI 		X6, #8
     5c4:				07cd1000	MOVK 		X6, #4096, #3
     5c8:				00c4230b	OR.b64  	X2, X2, X6
     5cc:				071effe0	MOVI 		X15, #65504
     5d0:				02062900	MOV		CTRL, X2
     5d4:				07040000	MOVI 		X2, #0
     5d8:				070c0001	MOVI 		X6, #1
     5dc:				075f001f	MOVK 		X15, #31, #1
     5e0:				021a2900	MOV		PADDING, X2
     5e4:				074d0020	MOVK 		X6, #32, #1
     5e8:				071a0000	MOVI 		X13, #0
     5ec:				02da6900	MOV		LOOP_SIZE_OUTTOL1, X6
     5f0:				070c0024	MOVI 		X6, #36
     5f4:				07dbf000	MOVK 		X13, #61440, #3
     5f8:				02b46900	MOV		ST_ATOMIC_CFG, X6
     5fc:				070c0001	MOVI 		X6, #1
     600:				07240001	MOVI 		X18, #1
     604:				07cdf000	MOVK 		X6, #61440, #3
     608:				07a50100	MOVK 		X18, #256, #2
     60c:				020c6080	NEG.s64 	X6, X6
     610:				02907980	SIGNEXT.s32 	X8, X7
     614:				0250029f	SHRI.u64 	X8, #31
     618:				00147003	MUL.s64 	X10, X7, X0
     61c:				00dc968a	AND.b64  	X14, X9, X13
     620:				00e0a78a	AND.b64  	X16, X10, X15
     624:				02230800	MOV 		X17, X16
     628:				02e20219	SHLI.b64 	X17, #25
     62c:				00dd170b	OR.b64  	X14, X17, X14
     630:				07220010	MOVI 		X17, #16
     634:				07e30400	MOVK 		X17, #1024, #3
     638:				00210903	MUL.s64 	X16, X16, X18
     63c:				00d6930a	AND.b64  	X11, X9, X6
     640:				00dce88b	OR.b64  	X14, X14, X17
     644:				0298a980	SIGNEXT.s32 	X12, X10
     648:				7404b740	MOV_OUT_TO_L1_ALIGN_V2.b8	[X2], [X11], X14, X16
     64c:				07168000	MOVI 		X11, #32768
     650:				00129581	ADD.s64 	X9, X9, X11
     654:				025802ba	SHRI.u64 	X12, #58
     658:				0716001f	MOVI 		X11, #31
     65c:				00d6c58a	AND.b64  	X11, X12, X11
     660:				0014a581	ADD.s64 	X10, X10, X11
     664:				02540285	SHRI.u64 	X10, #5
     668:				00d4a78a	AND.b64  	X10, X10, X15
     66c:				00d6968a	AND.b64  	X11, X9, X13
     670:				0018a903	MUL.s64 	X12, X10, X18
     674:				02d40219	SHLI.b64 	X10, #25
     678:				00d4a58b	OR.b64  	X10, X10, X11
     67c:				07160000	MOVI 		X11, #0
     680:				00d2930a	AND.b64  	X9, X9, X6
     684:				00d4a88b	OR.b64  	X10, X10, X17
     688:				07570001	MOVK 		X11, #1, #1
     68c:				02860980	SIGNEXT.s32 	X3, X0
     690:				74169530	MOV_OUT_TO_L1_ALIGN_V2.b8	[X11], [X9], X10, X12
     694:				02123800	MOV 		X9, X3
     698:				025202bb	SHRI.u64 	X9, #59
     69c:				0714000f	MOVI 		X10, #15
     6a0:				02908a00	ZEROEXT.u32 	X8, X8
     6a4:				00d2950a	AND.b64  	X9, X9, X10
     6a8:				02148800	MOV 		X10, X8
     6ac:				00120481	ADD.s64 	X9, X0, X9
     6b0:				0254029b	SHRI.u64 	X10, #27
     6b4:				0250029a	SHRI.u64 	X8, #26
     6b8:				02929980	SIGNEXT.s32 	X9, X9
     6bc:				00147501	ADD.s64 	X10, X7, X10
     6c0:				00107401	ADD.s64 	X8, X7, X8
     6c4:				02120284	SHRI.s64 	X9, #4
     6c8:				02540285	SHRI.u64 	X10, #5
     6cc:				02908980	SIGNEXT.s32 	X8, X8
     6d0:				02100286	SHRI.s64 	X8, #6
     6d4:				02189a00	ZEROEXT.u8 	X12, X9
     6d8:				0214aa00	ZEROEXT.u8 	X10, X10
     6dc:				025a9a00	ZEROEXT.u16 	X13, X9
     6e0:				02d20210	SHLI.b64 	X9, #16
     6e4:				071c0001	MOVI 		X14, #1
     6e8:				02d80220	SHLI.b64 	X12, #32
     6ec:				02d40228	SHLI.b64 	X10, #40
     6f0:				00d2968b	OR.b64  	X9, X9, X13
     6f4:				021a8a00	ZEROEXT.u8 	X13, X8
     6f8:				02508a00	ZEROEXT.u16 	X8, X8
     6fc:				075d0001	MOVK 		X14, #1, #1
     700:				40a21188	SET_FLAG.MTE2.MTE1  	X2 <_Z7mmprobeILi4EEvPhS0_iii+0x4>
     704:				00d4a60b	OR.b64  	X10, X10, X12
     708:				02929a00	ZEROEXT.u32 	X9, X9
     70c:				02da0228	SHLI.b64 	X13, #40
     710:				00108703	MUL.s64 	X8, X8, X14
     714:				40c21188	WAIT_FLAG.MTE2.MTE1  	X2 <_Z7mmprobeILi4EEvPhS0_iii+0x4>
     718:				00d8d60b	OR.b64  	X12, X13, X12
     71c:				6c042524	LOAD_L1_TO_L0A_2DV2.b8 	[X2], [X2], X10, X9, #0
     720:				7604b620	LOAD_L1_TO_L0A_MX_2DV2 	[X2], [X11], X12, X8
     724:				6c042525	LOAD_L1_TO_L0B_2DV2.b8 	[X2], [X2], X10, X9, #0
     728:				0712f000	MOVI 		X9, #61440
     72c:				7604b621	LOAD_L1_TO_L0B_MX_2DV2 	[X2], [X11], X12, X8
     730:				07100fff	MOVI 		X8, #4095
     734:				02ce020c	SHLI.b64 	X7, #12
     738:				075300ff	MOVK 		X9, #255, #1
     73c:				00d0040a	AND.b64  	X8, X0, X8
     740:				00ce748a	AND.b64  	X7, X7, X9
     744:				00ce838b	OR.b64  	X7, X8, X7
     748:				02d00218	SHLI.b64 	X8, #24
     74c:				00ce740b	OR.b64  	X7, X7, X8
     750:				0710003f	MOVI 		X8, #63
     754:				02127800	MOV 		X9, X7
     758:				028a4980	SIGNEXT.s32 	X5, X4
     75c:				02d28440	SBITSET1.b64  	X9, X8
     760:				07100002	MOVI 		X8, #2
     764:				40a20d08	SET_FLAG.MTE1.M  	X2 <_Z7mmprobeILi4EEvPhS0_iii+0x3>
     768:				0000542e	CMP.LT.s64	X5, X8
     76c:				40c20d08	WAIT_FLAG.MTE1.M  	X2 <_Z7mmprobeILi4EEvPhS0_iii+0x3>
     770:				f3042124	MMAD_MX.e4m3e4m3	[X2], [X2], [X2], X9
     774:				40200007	JUMPCI 		#1936 <_Z7mmprobeILi18EEvPhS0_iii+0x268>
     778:				08884001	SUBI 	X4, X4, #1
     77c:				08884001	SUBI 	X4, X4, #1
     780:				028a4a00	ZEROEXT.u32 	X5, X4
     784:				0000511e	CMP.NE.s64	X5, X2
     788:				f304211c	MMAD_MX.e4m3e4m3	[X2], [X2], [X2], X7
     78c:				4020fffc	JUMPCI 		#1916 <_Z7mmprobeILi18EEvPhS0_iii+0x254>
     790:				00063183	MUL.s64 	X3, X3, X3
     794:				02081880	MOV		X4, BLOCKID
     798:				02884980	SIGNEXT.s32 	X4, X4
     79c:				00063203	MUL.s64 	X3, X3, X4
     7a0:				40a24908	SET_FLAG.M.F  	X2 <_Z7mmprobeILi4EEvPhS0_iii+0x2>
     7a4:				40c24908	WAIT_FLAG.M.F  	X2 <_Z7mmprobeILi4EEvPhS0_iii+0x2>
     7a8:				07080001	MOVI 		X4, #1
     7ac:				02c60202	SHLI.b64 	X3, #2
     7b0:				02c24900	MOV		LOOP3_PARA, X4
     7b4:				00021181	ADD.s64 	X1, X1, X3
     7b8:				02460a00	ZEROEXT.u16 	X3, X0
     7bc:				02080800	MOV 		X4, X0
     7c0:				02c80204	SHLI.b64 	X4, #4
     7c4:				020a3800	MOV 		X5, X3
     7c8:				02484a00	ZEROEXT.u16 	X4, X4
     7cc:				02ca0210	SHLI.b64 	X5, #16
     7d0:				00c8520b	OR.b64  	X4, X5, X4
     7d4:				02c00220	SHLI.b64 	X0, #32
     7d8:				00c0400b	OR.b64  	X0, X4, X0
     7dc:				0708002b	MOVI 		X4, #43
     7e0:				00c2130a	AND.b64  	X1, X1, X6
     7e4:				02c64440	SBITSET1.b64  	X3, X4
     7e8:				40e02800	BAR.F <_Z7mmprobeILi4EEvPhS0_iii+0xa>
     7ec:				c202200c	FIX_L0C_TO_OUT.f32 	[X1], [X2], X0, X3
     7f0:				41c00000	DSB 		#0 <_Z7mmprobeILi4EEvPhS0_iii>
     7f4:				40300000	DCI
     7f8:				41600000	END
     7fc:				41400000	NOP
