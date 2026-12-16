
mxload.o:	file format elf64-hiipu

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
      4c:				0c861228	LDP.b32 	X3, X4, [X1], #20
      50:				1c801010	LD_IO.b32 		X0, [X1], #16, #0
      54:				0cce1080	LDP.b64 	X7, X1, [X1], #0
      58:				02043880	MOV		X2, CTRL
      5c:				070a0006	MOVI 		X5, #6
      60:				02c45400	SBITSET0.b64  	X2, X5
      64:				070a0007	MOVI 		X5, #7
      68:				02c45400	SBITSET0.b64  	X2, X5
      6c:				070a0008	MOVI 		X5, #8
      70:				02c45400	SBITSET0.b64  	X2, X5
      74:				02062900	MOV		CTRL, X2
      78:				02043880	MOV		X2, CTRL
      7c:				070a0038	MOVI 		X5, #56
      80:				02c45400	SBITSET0.b64  	X2, X5
      84:				02062900	MOV		CTRL, X2
      88:				070a0000	MOVI 		X5, #0
      8c:				02043880	MOV		X2, CTRL
      90:				07cb0001	MOVK 		X5, #1, #3
      94:				00c4228a	AND.b64  	X2, X2, X5
      98:				070a0008	MOVI 		X5, #8
      9c:				07cb1000	MOVK 		X5, #4096, #3
      a0:				00c4228b	OR.b64  	X2, X2, X5
      a4:				071cffe0	MOVI 		X14, #65504
      a8:				02062900	MOV		CTRL, X2
      ac:				07040000	MOVI 		X2, #0
      b0:				070a0001	MOVI 		X5, #1
      b4:				075d001f	MOVK 		X14, #31, #1
      b8:				021a2900	MOV		PADDING, X2
      bc:				074b0020	MOVK 		X5, #32, #1
      c0:				07180000	MOVI 		X12, #0
      c4:				02da5900	MOV		LOOP_SIZE_OUTTOL1, X5
      c8:				070a0024	MOVI 		X5, #36
      cc:				07d9f000	MOVK 		X12, #61440, #3
      d0:				02b45900	MOV		ST_ATOMIC_CFG, X5
      d4:				070a0001	MOVI 		X5, #1
      d8:				07200001	MOVI 		X16, #1
      dc:				07cbf000	MOVK 		X5, #61440, #3
      e0:				07a10100	MOVK 		X16, #256, #2
      e4:				020a5080	NEG.s64 	X5, X5
      e8:				028c4980	SIGNEXT.s32 	X6, X4
      ec:				00103003	MUL.s64 	X8, X3, X0
      f0:				00da760a	AND.b64  	X13, X7, X12
      f4:				02968a00	ZEROEXT.u32 	X11, X8
      f8:				0256029f	SHRI.u64 	X11, #31
      fc:				00168581	ADD.s64 	X11, X8, X11
     100:				02560281	SHRI.u64 	X11, #1
     104:				00d6b70a	AND.b64  	X11, X11, X14
     108:				021eb800	MOV 		X15, X11
     10c:				02de0219	SHLI.b64 	X15, #25
     110:				00daf68b	OR.b64  	X13, X15, X13
     114:				071e0010	MOVI 		X15, #16
     118:				07df0400	MOVK 		X15, #1024, #3
     11c:				0016b803	MUL.s64 	X11, X11, X16
     120:				00d2728a	AND.b64  	X9, X7, X5
     124:				00dad78b	OR.b64  	X13, X13, X15
     128:				02948980	SIGNEXT.s32 	X10, X8
     12c:				740496ac	MOV_OUT_TO_L1_ALIGN_V2.b8	[X2], [X9], X13, X11
     130:				07128000	MOVI 		X9, #32768
     134:				000e7481	ADD.s64 	X7, X7, X9
     138:				025402ba	SHRI.u64 	X10, #58
     13c:				0712001f	MOVI 		X9, #31
     140:				00d2a48a	AND.b64  	X9, X10, X9
     144:				00108481	ADD.s64 	X8, X8, X9
     148:				02500285	SHRI.u64 	X8, #5
     14c:				00d0870a	AND.b64  	X8, X8, X14
     150:				00d2760a	AND.b64  	X9, X7, X12
     154:				00148803	MUL.s64 	X10, X8, X16
     158:				02d00219	SHLI.b64 	X8, #25
     15c:				00d0848b	OR.b64  	X8, X8, X9
     160:				00d2878b	OR.b64  	X9, X8, X15
     164:				07100000	MOVI 		X8, #0
     168:				00ce728a	AND.b64  	X7, X7, X5
     16c:				07510001	MOVK 		X8, #1, #1
     170:				741074a8	MOV_OUT_TO_L1_ALIGN_V2.b8	[X8], [X7], X9, X10
     174:				070e0001	MOVI 		X7, #1
     178:				000063ae	CMP.LT.s64	X6, X7
     17c:				40a21188	SET_FLAG.MTE2.MTE1  	X2 <_Z7mmprobeILi4EEvPhS0_iii+0x4>
     180:				40c21188	WAIT_FLAG.MTE2.MTE1  	X2 <_Z7mmprobeILi4EEvPhS0_iii+0x4>
     184:				40200024	JUMPCI 		#532 <_Z7mmprobeILi4EEvPhS0_iii+0x214>
     188:				028c3980	SIGNEXT.s32 	X6, X3
     18c:				024c02b9	SHRI.u64 	X6, #57
     190:				0712003f	MOVI 		X9, #63
     194:				00cc648a	AND.b64  	X6, X6, X9
     198:				000c3301	ADD.s64 	X6, X3, X6
     19c:				02926980	SIGNEXT.s32 	X9, X6
     1a0:				028c0980	SIGNEXT.s32 	X6, X0
     1a4:				024c02bb	SHRI.u64 	X6, #59
     1a8:				0714000f	MOVI 		X10, #15
     1ac:				00cc650a	AND.b64  	X6, X6, X10
     1b0:				000c0301	ADD.s64 	X6, X0, X6
     1b4:				02946980	SIGNEXT.s32 	X10, X6
     1b8:				02120286	SHRI.s64 	X9, #6
     1bc:				02140284	SHRI.s64 	X10, #4
     1c0:				020caa00	ZEROEXT.u8 	X6, X10
     1c4:				02169a00	ZEROEXT.u8 	X11, X9
     1c8:				02cc0220	SHLI.b64 	X6, #32
     1cc:				02d60228	SHLI.b64 	X11, #40
     1d0:				00ccb30b	OR.b64  	X6, X11, X6
     1d4:				0256aa00	ZEROEXT.u16 	X11, X10
     1d8:				02d40210	SHLI.b64 	X10, #16
     1dc:				00d4a58b	OR.b64  	X10, X10, X11
     1e0:				07160001	MOVI 		X11, #1
     1e4:				02529a00	ZEROEXT.u16 	X9, X9
     1e8:				07570001	MOVK 		X11, #1, #1
     1ec:				00129583	MUL.s64 	X9, X9, X11
     1f0:				0294aa00	ZEROEXT.u32 	X10, X10
     1f4:				08884001	SUBI 	X4, X4, #1
     1f8:				6c842328	LOAD_L1_TO_L0A_2DV2.b4 	[X2], [X2], X6, X10, #0
     1fc:				02964a00	ZEROEXT.u32 	X11, X4
     200:				76048324	LOAD_L1_TO_L0A_MX_2DV2 	[X2], [X8], X6, X9
     204:				0000b11e	CMP.NE.s64	X11, X2
     208:				6c842329	LOAD_L1_TO_L0B_2DV2.b4 	[X2], [X2], X6, X10, #0
     20c:				76048325	LOAD_L1_TO_L0B_MX_2DV2 	[X2], [X8], X6, X9
     210:				4020fff9	JUMPCI 		#500 <_Z7mmprobeILi4EEvPhS0_iii+0x1f4>
     214:				070cf000	MOVI 		X6, #61440
     218:				07080fff	MOVI 		X4, #4095
     21c:				02c6020c	SHLI.b64 	X3, #12
     220:				074d00ff	MOVK 		X6, #255, #1
     224:				00c8020a	AND.b64  	X4, X0, X4
     228:				00c6330a	AND.b64  	X3, X3, X6
     22c:				00c6418b	OR.b64  	X3, X4, X3
     230:				02c80218	SHLI.b64 	X4, #24
     234:				00c6320b	OR.b64  	X3, X3, X4
     238:				0708003f	MOVI 		X4, #63
     23c:				40a20d08	SET_FLAG.MTE1.M  	X2 <_Z7mmprobeILi4EEvPhS0_iii+0x3>
     240:				02c64440	SBITSET1.b64  	X3, X4
     244:				02880980	SIGNEXT.s32 	X4, X0
     248:				40c20d08	WAIT_FLAG.MTE1.M  	X2 <_Z7mmprobeILi4EEvPhS0_iii+0x3>
     24c:				00084203	MUL.s64 	X4, X4, X4
     250:				f2c4210c	MMAD_MX.e2m1e2m1	[X2], [X2], [X2], X3
     254:				02061880	MOV		X3, BLOCKID
     258:				02863980	SIGNEXT.s32 	X3, X3
     25c:				00064183	MUL.s64 	X3, X4, X3
     260:				02080800	MOV 		X4, X0
     264:				02c60202	SHLI.b64 	X3, #2
     268:				00021181	ADD.s64 	X1, X1, X3
     26c:				02460a00	ZEROEXT.u16 	X3, X0
     270:				00c2128a	AND.b64  	X1, X1, X5
     274:				02c80204	SHLI.b64 	X4, #4
     278:				020a3800	MOV 		X5, X3
     27c:				02484a00	ZEROEXT.u16 	X4, X4
     280:				02ca0210	SHLI.b64 	X5, #16
     284:				40a24908	SET_FLAG.M.F  	X2 <_Z7mmprobeILi4EEvPhS0_iii+0x2>
     288:				00c8520b	OR.b64  	X4, X5, X4
     28c:				02c00220	SHLI.b64 	X0, #32
     290:				40c24908	WAIT_FLAG.M.F  	X2 <_Z7mmprobeILi4EEvPhS0_iii+0x2>
     294:				00c0400b	OR.b64  	X0, X4, X0
     298:				0708002b	MOVI 		X4, #43
     29c:				02c27900	MOV		LOOP3_PARA, X7
     2a0:				02c64440	SBITSET1.b64  	X3, X4
     2a4:				40e02800	BAR.F <_Z7mmprobeILi4EEvPhS0_iii+0xa>
     2a8:				c202200c	FIX_L0C_TO_OUT.f32 	[X1], [X2], X0, X3
     2ac:				41c00000	DSB 		#0 <_Z7mmprobeILi4EEvPhS0_iii>
     2b0:				40300000	DCI
     2b4:				41600000	END
     2b8:				41400000	NOP
     2bc:				41400000	NOP

00000000000002c0 <_Z7mmprobeILi8EEvPhS0_iii>:
     2c0:				02004880	MOV		X0, PARA_BASE
     2c4:				07c10000	MOVK 		X0, #0, #3
     2c8:				08c00000	DC_PRELOADI	[X0], #0
     2cc:				073afea0	MOVI 		X29, #65184
     2d0:				077b000f	MOVK 		X29, #15, #1
     2d4:				029e3880	MOV		X15, SYS_VA_BASE
     2d8:				02224880	MOV		X17, PARA_BASE
     2dc:				003bd781	ADD.s64 	X29, X29, X15
     2e0:				021f0880	MOV		X15, COREID
     2e4:				07207fff	MOVI 		X16, #32767
     2e8:				026202b4	SHRI.u64 	X17, #52
     2ec:				00def80a	AND.b64  	X15, X15, X16
     2f0:				08231002	ADDI 	X17, X17, #2
     2f4:				02e2020e	SHLI.b64 	X17, #14
     2f8:				081ef001	ADDI 	X15, X15, #1
     2fc:				003af884	MADD.s64 	X29, X15, X17
     300:				083dd788	ADDI 	X30, X29, #1928
     304:				02024880	MOV		X1, PARA_BASE
     308:				07c30000	MOVK 		X1, #0, #3
     30c:				0c861228	LDP.b32 	X3, X4, [X1], #20
     310:				1c801010	LD_IO.b32 		X0, [X1], #16, #0
     314:				0ccc1080	LDP.b64 	X6, X1, [X1], #0
     318:				02043880	MOV		X2, CTRL
     31c:				070a0006	MOVI 		X5, #6
     320:				02c45400	SBITSET0.b64  	X2, X5
     324:				070a0007	MOVI 		X5, #7
     328:				02c45400	SBITSET0.b64  	X2, X5
     32c:				070a0008	MOVI 		X5, #8
     330:				02c45400	SBITSET0.b64  	X2, X5
     334:				02062900	MOV		CTRL, X2
     338:				02043880	MOV		X2, CTRL
     33c:				070a0038	MOVI 		X5, #56
     340:				02c45400	SBITSET0.b64  	X2, X5
     344:				02062900	MOV		CTRL, X2
     348:				070a0000	MOVI 		X5, #0
     34c:				02043880	MOV		X2, CTRL
     350:				07cb0001	MOVK 		X5, #1, #3
     354:				00c4228a	AND.b64  	X2, X2, X5
     358:				070a0008	MOVI 		X5, #8
     35c:				07cb1000	MOVK 		X5, #4096, #3
     360:				00c4228b	OR.b64  	X2, X2, X5
     364:				02062900	MOV		CTRL, X2
     368:				07040000	MOVI 		X2, #0
     36c:				070a0001	MOVI 		X5, #1
     370:				021a2900	MOV		PADDING, X2
     374:				074b0020	MOVK 		X5, #32, #1
     378:				02da5900	MOV		LOOP_SIZE_OUTTOL1, X5
     37c:				070a0024	MOVI 		X5, #36
     380:				02b45900	MOV		ST_ATOMIC_CFG, X5
     384:				070a0001	MOVI 		X5, #1
     388:				07cbf000	MOVK 		X5, #61440, #3
     38c:				07140000	MOVI 		X10, #0
     390:				020a5080	NEG.s64 	X5, X5
     394:				07d5f000	MOVK 		X10, #61440, #3
     398:				028e4980	SIGNEXT.s32 	X7, X4
     39c:				00123003	MUL.s64 	X9, X3, X0
     3a0:				00d0628a	AND.b64  	X8, X6, X5
     3a4:				00cc650a	AND.b64  	X6, X6, X10
     3a8:				0714ffe0	MOVI 		X10, #65504
     3ac:				0755001f	MOVK 		X10, #31, #1
     3b0:				00d2950a	AND.b64  	X9, X9, X10
     3b4:				02149800	MOV 		X10, X9
     3b8:				02d40219	SHLI.b64 	X10, #25
     3bc:				00cca30b	OR.b64  	X6, X10, X6
     3c0:				07140001	MOVI 		X10, #1
     3c4:				07950100	MOVK 		X10, #256, #2
     3c8:				00129503	MUL.s64 	X9, X9, X10
     3cc:				07140010	MOVI 		X10, #16
     3d0:				07d50400	MOVK 		X10, #1024, #3
     3d4:				00cc650b	OR.b64  	X6, X6, X10
     3d8:				74048324	MOV_OUT_TO_L1_ALIGN_V2.b8	[X2], [X8], X6, X9
     3dc:				070c0001	MOVI 		X6, #1
     3e0:				0000732e	CMP.LT.s64	X7, X6
     3e4:				40a21188	SET_FLAG.MTE2.MTE1  	X2 <_Z7mmprobeILi4EEvPhS0_iii+0x4>
     3e8:				40c21188	WAIT_FLAG.MTE2.MTE1  	X2 <_Z7mmprobeILi4EEvPhS0_iii+0x4>
     3ec:				4020001d	JUMPCI 		#1120 <_Z7mmprobeILi8EEvPhS0_iii+0x1a0>
     3f0:				028e3980	SIGNEXT.s32 	X7, X3
     3f4:				024e02ba	SHRI.u64 	X7, #58
     3f8:				0710001f	MOVI 		X8, #31
     3fc:				00ce740a	AND.b64  	X7, X7, X8
     400:				02900980	SIGNEXT.s32 	X8, X0
     404:				025002bb	SHRI.u64 	X8, #59
     408:				0712000f	MOVI 		X9, #15
     40c:				00d0848a	AND.b64  	X8, X8, X9
     410:				00100401	ADD.s64 	X8, X0, X8
     414:				000e3381	ADD.s64 	X7, X3, X7
     418:				02908980	SIGNEXT.s32 	X8, X8
     41c:				024e0285	SHRI.u64 	X7, #5
     420:				02100284	SHRI.s64 	X8, #4
     424:				02128a00	ZEROEXT.u8 	X9, X8
     428:				020e7a00	ZEROEXT.u8 	X7, X7
     42c:				02d20220	SHLI.b64 	X9, #32
     430:				02ce0228	SHLI.b64 	X7, #40
     434:				00ce748b	OR.b64  	X7, X7, X9
     438:				02528a00	ZEROEXT.u16 	X9, X8
     43c:				02d00210	SHLI.b64 	X8, #16
     440:				00d0848b	OR.b64  	X8, X8, X9
     444:				02908a00	ZEROEXT.u32 	X8, X8
     448:				08884001	SUBI 	X4, X4, #1
     44c:				02924a00	ZEROEXT.u32 	X9, X4
     450:				0000911e	CMP.NE.s64	X9, X2
     454:				6c0423a0	LOAD_L1_TO_L0A_2DV2.b8 	[X2], [X2], X7, X8, #0
     458:				6c0423a1	LOAD_L1_TO_L0B_2DV2.b8 	[X2], [X2], X7, X8, #0
     45c:				4020fffb	JUMPCI 		#1096 <_Z7mmprobeILi8EEvPhS0_iii+0x188>
     460:				070ef000	MOVI 		X7, #61440
     464:				07080fff	MOVI 		X4, #4095
     468:				02c6020c	SHLI.b64 	X3, #12
     46c:				074f00ff	MOVK 		X7, #255, #1
     470:				00c8020a	AND.b64  	X4, X0, X4
     474:				00c6338a	AND.b64  	X3, X3, X7
     478:				00c6418b	OR.b64  	X3, X4, X3
     47c:				02c80218	SHLI.b64 	X4, #24
     480:				00c6320b	OR.b64  	X3, X3, X4
     484:				0708003f	MOVI 		X4, #63
     488:				40a20d08	SET_FLAG.MTE1.M  	X2 <_Z7mmprobeILi4EEvPhS0_iii+0x3>
     48c:				02c64440	SBITSET1.b64  	X3, X4
     490:				02880980	SIGNEXT.s32 	X4, X0
     494:				40c20d08	WAIT_FLAG.MTE1.M  	X2 <_Z7mmprobeILi4EEvPhS0_iii+0x3>
     498:				00084203	MUL.s64 	X4, X4, X4
     49c:				f104210d	MMAD.e4m3e4m3	[X2], [X2], [X2], X3
     4a0:				02061880	MOV		X3, BLOCKID
     4a4:				02863980	SIGNEXT.s32 	X3, X3
     4a8:				00064183	MUL.s64 	X3, X4, X3
     4ac:				02080800	MOV 		X4, X0
     4b0:				02c60202	SHLI.b64 	X3, #2
     4b4:				00021181	ADD.s64 	X1, X1, X3
     4b8:				02460a00	ZEROEXT.u16 	X3, X0
     4bc:				00c2128a	AND.b64  	X1, X1, X5
     4c0:				02c80204	SHLI.b64 	X4, #4
     4c4:				020a3800	MOV 		X5, X3
     4c8:				02484a00	ZEROEXT.u16 	X4, X4
     4cc:				02ca0210	SHLI.b64 	X5, #16
     4d0:				40a24908	SET_FLAG.M.F  	X2 <_Z7mmprobeILi4EEvPhS0_iii+0x2>
     4d4:				00c8520b	OR.b64  	X4, X5, X4
     4d8:				02c00220	SHLI.b64 	X0, #32
     4dc:				40c24908	WAIT_FLAG.M.F  	X2 <_Z7mmprobeILi4EEvPhS0_iii+0x2>
     4e0:				00c0400b	OR.b64  	X0, X4, X0
     4e4:				0708002b	MOVI 		X4, #43
     4e8:				02c26900	MOV		LOOP3_PARA, X6
     4ec:				02c64440	SBITSET1.b64  	X3, X4
     4f0:				40e02800	BAR.F <_Z7mmprobeILi4EEvPhS0_iii+0xa>
     4f4:				c202200c	FIX_L0C_TO_OUT.f32 	[X1], [X2], X0, X3
     4f8:				41c00000	DSB 		#0 <_Z7mmprobeILi4EEvPhS0_iii>
     4fc:				40300000	DCI
     500:				41600000	END
     504:				41400000	NOP

0000000000000508 <_Z7mmprobeILi18EEvPhS0_iii>:
     508:				02004880	MOV		X0, PARA_BASE
     50c:				07c10000	MOVK 		X0, #0, #3
     510:				08c00000	DC_PRELOADI	[X0], #0
     514:				073afea0	MOVI 		X29, #65184
     518:				077b000f	MOVK 		X29, #15, #1
     51c:				029e3880	MOV		X15, SYS_VA_BASE
     520:				02224880	MOV		X17, PARA_BASE
     524:				003bd781	ADD.s64 	X29, X29, X15
     528:				021f0880	MOV		X15, COREID
     52c:				07207fff	MOVI 		X16, #32767
     530:				026202b4	SHRI.u64 	X17, #52
     534:				00def80a	AND.b64  	X15, X15, X16
     538:				08231002	ADDI 	X17, X17, #2
     53c:				02e2020e	SHLI.b64 	X17, #14
     540:				081ef001	ADDI 	X15, X15, #1
     544:				003af884	MADD.s64 	X29, X15, X17
     548:				083dd788	ADDI 	X30, X29, #1928
     54c:				02024880	MOV		X1, PARA_BASE
     550:				07c30000	MOVK 		X1, #0, #3
     554:				0c861228	LDP.b32 	X3, X4, [X1], #20
     558:				1c801010	LD_IO.b32 		X0, [X1], #16, #0
     55c:				0ccc1080	LDP.b64 	X6, X1, [X1], #0
     560:				02043880	MOV		X2, CTRL
     564:				070a0006	MOVI 		X5, #6
     568:				02c45400	SBITSET0.b64  	X2, X5
     56c:				070a0007	MOVI 		X5, #7
     570:				02c45400	SBITSET0.b64  	X2, X5
     574:				070a0008	MOVI 		X5, #8
     578:				02c45400	SBITSET0.b64  	X2, X5
     57c:				02062900	MOV		CTRL, X2
     580:				02043880	MOV		X2, CTRL
     584:				070a0038	MOVI 		X5, #56
     588:				02c45400	SBITSET0.b64  	X2, X5
     58c:				02062900	MOV		CTRL, X2
     590:				070a0000	MOVI 		X5, #0
     594:				02043880	MOV		X2, CTRL
     598:				07cb0001	MOVK 		X5, #1, #3
     59c:				00c4228a	AND.b64  	X2, X2, X5
     5a0:				070a0008	MOVI 		X5, #8
     5a4:				07cb1000	MOVK 		X5, #4096, #3
     5a8:				00c4228b	OR.b64  	X2, X2, X5
     5ac:				071affe0	MOVI 		X13, #65504
     5b0:				02062900	MOV		CTRL, X2
     5b4:				07040000	MOVI 		X2, #0
     5b8:				070a0001	MOVI 		X5, #1
     5bc:				075b001f	MOVK 		X13, #31, #1
     5c0:				021a2900	MOV		PADDING, X2
     5c4:				074b0020	MOVK 		X5, #32, #1
     5c8:				07160000	MOVI 		X11, #0
     5cc:				02da5900	MOV		LOOP_SIZE_OUTTOL1, X5
     5d0:				070a0024	MOVI 		X5, #36
     5d4:				07d7f000	MOVK 		X11, #61440, #3
     5d8:				02b45900	MOV		ST_ATOMIC_CFG, X5
     5dc:				070a0001	MOVI 		X5, #1
     5e0:				07200001	MOVI 		X16, #1
     5e4:				07cbf000	MOVK 		X5, #61440, #3
     5e8:				07a10100	MOVK 		X16, #256, #2
     5ec:				020a5080	NEG.s64 	X5, X5
     5f0:				02904980	SIGNEXT.s32 	X8, X4
     5f4:				000e3003	MUL.s64 	X7, X3, X0
     5f8:				00d8658a	AND.b64  	X12, X6, X11
     5fc:				00dc768a	AND.b64  	X14, X7, X13
     600:				021ee800	MOV 		X15, X14
     604:				02de0219	SHLI.b64 	X15, #25
     608:				00d8f60b	OR.b64  	X12, X15, X12
     60c:				071e0010	MOVI 		X15, #16
     610:				07df0400	MOVK 		X15, #1024, #3
     614:				001ce803	MUL.s64 	X14, X14, X16
     618:				00d2628a	AND.b64  	X9, X6, X5
     61c:				00d8c78b	OR.b64  	X12, X12, X15
     620:				02947980	SIGNEXT.s32 	X10, X7
     624:				74049638	MOV_OUT_TO_L1_ALIGN_V2.b8	[X2], [X9], X12, X14
     628:				07128000	MOVI 		X9, #32768
     62c:				000c6481	ADD.s64 	X6, X6, X9
     630:				025402ba	SHRI.u64 	X10, #58
     634:				0712001f	MOVI 		X9, #31
     638:				00d2a48a	AND.b64  	X9, X10, X9
     63c:				000e7481	ADD.s64 	X7, X7, X9
     640:				024e0285	SHRI.u64 	X7, #5
     644:				00ce768a	AND.b64  	X7, X7, X13
     648:				00d2658a	AND.b64  	X9, X6, X11
     64c:				00147803	MUL.s64 	X10, X7, X16
     650:				02ce0219	SHLI.b64 	X7, #25
     654:				00ce748b	OR.b64  	X7, X7, X9
     658:				00d2778b	OR.b64  	X9, X7, X15
     65c:				070e0000	MOVI 		X7, #0
     660:				00cc628a	AND.b64  	X6, X6, X5
     664:				074f0001	MOVK 		X7, #1, #1
     668:				740e64a8	MOV_OUT_TO_L1_ALIGN_V2.b8	[X7], [X6], X9, X10
     66c:				070c0001	MOVI 		X6, #1
     670:				0000832e	CMP.LT.s64	X8, X6
     674:				40a21188	SET_FLAG.MTE2.MTE1  	X2 <_Z7mmprobeILi4EEvPhS0_iii+0x4>
     678:				40c21188	WAIT_FLAG.MTE2.MTE1  	X2 <_Z7mmprobeILi4EEvPhS0_iii+0x4>
     67c:				4020002b	JUMPCI 		#1832 <_Z7mmprobeILi18EEvPhS0_iii+0x220>
     680:				02903980	SIGNEXT.s32 	X8, X3
     684:				02940980	SIGNEXT.s32 	X10, X0
     688:				0250029f	SHRI.u64 	X8, #31
     68c:				025402bb	SHRI.u64 	X10, #59
     690:				0716000f	MOVI 		X11, #15
     694:				02908a00	ZEROEXT.u32 	X8, X8
     698:				00d4a58a	AND.b64  	X10, X10, X11
     69c:				02128800	MOV 		X9, X8
     6a0:				00140501	ADD.s64 	X10, X0, X10
     6a4:				0250029a	SHRI.u64 	X8, #26
     6a8:				0294a980	SIGNEXT.s32 	X10, X10
     6ac:				00103401	ADD.s64 	X8, X3, X8
     6b0:				0252029b	SHRI.u64 	X9, #27
     6b4:				02140284	SHRI.s64 	X10, #4
     6b8:				02968980	SIGNEXT.s32 	X11, X8
     6bc:				00123481	ADD.s64 	X9, X3, X9
     6c0:				02160286	SHRI.s64 	X11, #6
     6c4:				0218aa00	ZEROEXT.u8 	X12, X10
     6c8:				0250aa00	ZEROEXT.u16 	X8, X10
     6cc:				02d40210	SHLI.b64 	X10, #16
     6d0:				071a0001	MOVI 		X13, #1
     6d4:				02520285	SHRI.u64 	X9, #5
     6d8:				00d4a40b	OR.b64  	X10, X10, X8
     6dc:				0250ba00	ZEROEXT.u16 	X8, X11
     6e0:				075b0001	MOVK 		X13, #1, #1
     6e4:				02129a00	ZEROEXT.u8 	X9, X9
     6e8:				0216ba00	ZEROEXT.u8 	X11, X11
     6ec:				00108683	MUL.s64 	X8, X8, X13
     6f0:				02d80220	SHLI.b64 	X12, #32
     6f4:				02d20228	SHLI.b64 	X9, #40
     6f8:				02d60228	SHLI.b64 	X11, #40
     6fc:				00d2960b	OR.b64  	X9, X9, X12
     700:				0294aa00	ZEROEXT.u32 	X10, X10
     704:				00d6b60b	OR.b64  	X11, X11, X12
     708:				08884001	SUBI 	X4, X4, #1
     70c:				6c0424a8	LOAD_L1_TO_L0A_2DV2.b8 	[X2], [X2], X9, X10, #0
     710:				02984a00	ZEROEXT.u32 	X12, X4
     714:				760475a0	LOAD_L1_TO_L0A_MX_2DV2 	[X2], [X7], X11, X8
     718:				0000c11e	CMP.NE.s64	X12, X2
     71c:				6c0424a9	LOAD_L1_TO_L0B_2DV2.b8 	[X2], [X2], X9, X10, #0
     720:				760475a1	LOAD_L1_TO_L0B_MX_2DV2 	[X2], [X7], X11, X8
     724:				4020fff9	JUMPCI 		#1800 <_Z7mmprobeILi18EEvPhS0_iii+0x200>
     728:				070ef000	MOVI 		X7, #61440
     72c:				07080fff	MOVI 		X4, #4095
     730:				02c6020c	SHLI.b64 	X3, #12
     734:				074f00ff	MOVK 		X7, #255, #1
     738:				00c8020a	AND.b64  	X4, X0, X4
     73c:				00c6338a	AND.b64  	X3, X3, X7
     740:				00c6418b	OR.b64  	X3, X4, X3
     744:				02c80218	SHLI.b64 	X4, #24
     748:				00c6320b	OR.b64  	X3, X3, X4
     74c:				0708003f	MOVI 		X4, #63
     750:				40a20d08	SET_FLAG.MTE1.M  	X2 <_Z7mmprobeILi4EEvPhS0_iii+0x3>
     754:				02c64440	SBITSET1.b64  	X3, X4
     758:				02880980	SIGNEXT.s32 	X4, X0
     75c:				40c20d08	WAIT_FLAG.MTE1.M  	X2 <_Z7mmprobeILi4EEvPhS0_iii+0x3>
     760:				00084203	MUL.s64 	X4, X4, X4
     764:				f304210c	MMAD_MX.e4m3e4m3	[X2], [X2], [X2], X3
     768:				02061880	MOV		X3, BLOCKID
     76c:				02863980	SIGNEXT.s32 	X3, X3
     770:				00064183	MUL.s64 	X3, X4, X3
     774:				02080800	MOV 		X4, X0
     778:				02c60202	SHLI.b64 	X3, #2
     77c:				00021181	ADD.s64 	X1, X1, X3
     780:				02460a00	ZEROEXT.u16 	X3, X0
     784:				00c2128a	AND.b64  	X1, X1, X5
     788:				02c80204	SHLI.b64 	X4, #4
     78c:				020a3800	MOV 		X5, X3
     790:				02484a00	ZEROEXT.u16 	X4, X4
     794:				02ca0210	SHLI.b64 	X5, #16
     798:				40a24908	SET_FLAG.M.F  	X2 <_Z7mmprobeILi4EEvPhS0_iii+0x2>
     79c:				00c8520b	OR.b64  	X4, X5, X4
     7a0:				02c00220	SHLI.b64 	X0, #32
     7a4:				40c24908	WAIT_FLAG.M.F  	X2 <_Z7mmprobeILi4EEvPhS0_iii+0x2>
     7a8:				00c0400b	OR.b64  	X0, X4, X0
     7ac:				0708002b	MOVI 		X4, #43
     7b0:				02c26900	MOV		LOOP3_PARA, X6
     7b4:				02c64440	SBITSET1.b64  	X3, X4
     7b8:				40e02800	BAR.F <_Z7mmprobeILi4EEvPhS0_iii+0xa>
     7bc:				c202200c	FIX_L0C_TO_OUT.f32 	[X1], [X2], X0, X3
     7c0:				41c00000	DSB 		#0 <_Z7mmprobeILi4EEvPhS0_iii>
     7c4:				40300000	DCI
     7c8:				41600000	END
     7cc:				41400000	NOP
