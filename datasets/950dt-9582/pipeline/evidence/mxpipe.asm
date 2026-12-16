
mxpipe.o:	file format elf64-hiipu

Disassembly of section .text:

0000000000000000 <_Z7mmprobeILi4EEvPhS0_iiii>:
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
      4c:				0c8012a0	LDP.b32 	X0, X5, [X1], #16
      50:				0c8c1130	LDP.b32 	X6, X2, [X1], #24
      54:				0cd01080	LDP.b64 	X8, X1, [X1], #0
      58:				02063880	MOV		X3, CTRL
      5c:				070e0006	MOVI 		X7, #6
      60:				02c67400	SBITSET0.b64  	X3, X7
      64:				070e0007	MOVI 		X7, #7
      68:				02c67400	SBITSET0.b64  	X3, X7
      6c:				070e0008	MOVI 		X7, #8
      70:				02c67400	SBITSET0.b64  	X3, X7
      74:				02063900	MOV		CTRL, X3
      78:				02063880	MOV		X3, CTRL
      7c:				070e0038	MOVI 		X7, #56
      80:				02c67400	SBITSET0.b64  	X3, X7
      84:				02063900	MOV		CTRL, X3
      88:				070e0000	MOVI 		X7, #0
      8c:				02063880	MOV		X3, CTRL
      90:				07cf0001	MOVK 		X7, #1, #3
      94:				00c6338a	AND.b64  	X3, X3, X7
      98:				070e0008	MOVI 		X7, #8
      9c:				07cf1000	MOVK 		X7, #4096, #3
      a0:				00c6338b	OR.b64  	X3, X3, X7
      a4:				02063900	MOV		CTRL, X3
      a8:				070e0000	MOVI 		X7, #0
      ac:				07060001	MOVI 		X3, #1
      b0:				021a7900	MOV		PADDING, X7
      b4:				07470020	MOVK 		X3, #32, #1
      b8:				02da3900	MOV		LOOP_SIZE_OUTTOL1, X3
      bc:				07060024	MOVI 		X3, #36
      c0:				02b43900	MOV		ST_ATOMIC_CFG, X3
      c4:				071effe0	MOVI 		X15, #65504
      c8:				075f001f	MOVK 		X15, #31, #1
      cc:				071a0000	MOVI 		X13, #0
      d0:				07dbf000	MOVK 		X13, #61440, #3
      d4:				07120001	MOVI 		X9, #1
      d8:				07220001	MOVI 		X17, #1
      dc:				07d3f000	MOVK 		X9, #61440, #3
      e0:				07a30100	MOVK 		X17, #256, #2
      e4:				02129080	NEG.s64 	X9, X9
      e8:				00065003	MUL.s64 	X3, X5, X0
      ec:				02983a00	ZEROEXT.u32 	X12, X3
      f0:				0258029f	SHRI.u64 	X12, #31
      f4:				00183601	ADD.s64 	X12, X3, X12
      f8:				02580281	SHRI.u64 	X12, #1
      fc:				00d8c78a	AND.b64  	X12, X12, X15
     100:				0220c800	MOV 		X16, X12
     104:				00dc868a	AND.b64  	X14, X8, X13
     108:				02e00219	SHLI.b64 	X16, #25
     10c:				00dd070b	OR.b64  	X14, X16, X14
     110:				07200010	MOVI 		X16, #16
     114:				07e10400	MOVK 		X16, #1024, #3
     118:				0018c883	MUL.s64 	X12, X12, X17
     11c:				00d4848a	AND.b64  	X10, X8, X9
     120:				00dce80b	OR.b64  	X14, X14, X16
     124:				02963980	SIGNEXT.s32 	X11, X3
     128:				740ea730	MOV_OUT_TO_L1_ALIGN_V2.b8	[X7], [X10], X14, X12
     12c:				07148000	MOVI 		X10, #32768
     130:				00108501	ADD.s64 	X8, X8, X10
     134:				025602ba	SHRI.u64 	X11, #58
     138:				0714001f	MOVI 		X10, #31
     13c:				00d4b50a	AND.b64  	X10, X11, X10
     140:				00143501	ADD.s64 	X10, X3, X10
     144:				02540285	SHRI.u64 	X10, #5
     148:				00d6868a	AND.b64  	X11, X8, X13
     14c:				00d0848a	AND.b64  	X8, X8, X9
     150:				00d2a78a	AND.b64  	X9, X10, X15
     154:				00149883	MUL.s64 	X10, X9, X17
     158:				02d20219	SHLI.b64 	X9, #25
     15c:				00d2958b	OR.b64  	X9, X9, X11
     160:				07160000	MOVI 		X11, #0
     164:				00d2980b	OR.b64  	X9, X9, X16
     168:				07570001	MOVK 		X11, #1, #1
     16c:				02882980	SIGNEXT.s32 	X4, X2
     170:				741684a8	MOV_OUT_TO_L1_ALIGN_V2.b8	[X11], [X8], X9, X10
     174:				07100001	MOVI 		X8, #1
     178:				0000442e	CMP.LT.s64	X4, X8
     17c:				07080000	MOVI 		X4, #0
     180:				40a2119c	SET_FLAG.MTE2.MTE1  	X7 <_Z7mmprobeILi4EEvPhS0_iiii+0x4>
     184:				40c2119c	WAIT_FLAG.MTE2.MTE1  	X7 <_Z7mmprobeILi4EEvPhS0_iiii+0x4>
     188:				40200008	JUMPCI 		#424 <_Z7mmprobeILi4EEvPhS0_iiii+0x1a8>
     18c:				07120002	MOVI 		X9, #2
     190:				07080000	MOVI 		X4, #0
     194:				0000249e	CMP.NE.s64	X2, X9
     198:				40a20990	SET_FLAG.M.MTE1  	X4 <_Z7mmprobeILi4EEvPhS0_iiii+0x2>
     19c:				40200003	JUMPCI 		#424 <_Z7mmprobeILi4EEvPhS0_iiii+0x1a8>
     1a0:				07080001	MOVI 		X4, #1
     1a4:				40a20990	SET_FLAG.M.MTE1  	X4 <_Z7mmprobeILi4EEvPhS0_iiii+0x2>
     1a8:				028c6980	SIGNEXT.s32 	X6, X6
     1ac:				0000642e	CMP.LT.s64	X6, X8
     1b0:				40200074	JUMPCI 		#896 <_Z7mmprobeILi4EEvPhS0_iiii+0x380>
     1b4:				02905980	SIGNEXT.s32 	X8, X5
     1b8:				02920980	SIGNEXT.s32 	X9, X0
     1bc:				025202bb	SHRI.u64 	X9, #59
     1c0:				0714000f	MOVI 		X10, #15
     1c4:				025002b9	SHRI.u64 	X8, #57
     1c8:				0716003f	MOVI 		X11, #63
     1cc:				00d2950a	AND.b64  	X9, X9, X10
     1d0:				00d0858a	AND.b64  	X8, X8, X11
     1d4:				00120481	ADD.s64 	X9, X0, X9
     1d8:				00105401	ADD.s64 	X8, X5, X8
     1dc:				02929980	SIGNEXT.s32 	X9, X9
     1e0:				02908980	SIGNEXT.s32 	X8, X8
     1e4:				02120284	SHRI.s64 	X9, #4
     1e8:				02100286	SHRI.s64 	X8, #6
     1ec:				000c6387	MAX.s64  	X6, X6, X7
     1f0:				020e9a00	ZEROEXT.u8 	X7, X9
     1f4:				02168a00	ZEROEXT.u8 	X11, X8
     1f8:				02ce0220	SHLI.b64 	X7, #32
     1fc:				02d60228	SHLI.b64 	X11, #40
     200:				00ceb38b	OR.b64  	X7, X11, X7
     204:				02569a00	ZEROEXT.u16 	X11, X9
     208:				02d20210	SHLI.b64 	X9, #16
     20c:				00d2958b	OR.b64  	X9, X9, X11
     210:				07160001	MOVI 		X11, #1
     214:				02508a00	ZEROEXT.u16 	X8, X8
     218:				07570001	MOVK 		X11, #1, #1
     21c:				00108583	MUL.s64 	X8, X8, X11
     220:				0716f000	MOVI 		X11, #61440
     224:				02ca020c	SHLI.b64 	X5, #12
     228:				075700ff	MOVK 		X11, #255, #1
     22c:				00ca558a	AND.b64  	X5, X5, X11
     230:				07160fff	MOVI 		X11, #4095
     234:				00d6058a	AND.b64  	X11, X0, X11
     238:				00cab28b	OR.b64  	X5, X11, X5
     23c:				02d60218	SHLI.b64 	X11, #24
     240:				02942980	SIGNEXT.s32 	X10, X2
     244:				00ca558b	OR.b64  	X5, X5, X11
     248:				07160001	MOVI 		X11, #1
     24c:				02929a00	ZEROEXT.u32 	X9, X9
     250:				0000a5ae	CMP.LT.s64	X10, X11
     254:				40200014	JUMPCI 		#676 <_Z7mmprobeILi4EEvPhS0_iiii+0x2a4>
     258:				07140000	MOVI 		X10, #0
     25c:				07160000	MOVI 		X11, #0
     260:				40c209a8	WAIT_FLAG.M.MTE1  	X10 <_Z7mmprobeILi4EEvPhS0_iiii+0x2>
     264:				07570001	MOVK 		X11, #1, #1
     268:				6c94a3a4	LOAD_L1_TO_L0A_2DV2.b4 	[X10], [X10], X7, X9, #0
     26c:				7614b3a0	LOAD_L1_TO_L0A_MX_2DV2 	[X10], [X11], X7, X8
     270:				6c94a3a5	LOAD_L1_TO_L0B_2DV2.b4 	[X10], [X10], X7, X9, #0
     274:				7614b3a1	LOAD_L1_TO_L0B_MX_2DV2 	[X10], [X11], X7, X8
     278:				0716003f	MOVI 		X11, #63
     27c:				02185800	MOV 		X12, X5
     280:				40a20d28	SET_FLAG.MTE1.M  	X10 <_Z7mmprobeILi4EEvPhS0_iiii+0x3>
     284:				02d8b440	SBITSET1.b64  	X12, X11
     288:				40c20d28	WAIT_FLAG.MTE1.M  	X10 <_Z7mmprobeILi4EEvPhS0_iiii+0x3>
     28c:				f2d4a530	MMAD_MX.e2m1e2m1	[X10], [X10], [X10], X12
     290:				40a209a8	SET_FLAG.M.MTE1  	X10 <_Z7mmprobeILi4EEvPhS0_iiii+0x2>
     294:				07140001	MOVI 		X10, #1
     298:				0000650e	CMP.EQ.s64	X6, X10
     29c:				40200039	JUMPCI 		#896 <_Z7mmprobeILi4EEvPhS0_iiii+0x380>
     2a0:				40000011	JUMPI 		#740 <_Z7mmprobeILi4EEvPhS0_iiii+0x2e4>
     2a4:				07140000	MOVI 		X10, #0
     2a8:				07160000	MOVI 		X11, #0
     2ac:				07570001	MOVK 		X11, #1, #1
     2b0:				6c94a3a4	LOAD_L1_TO_L0A_2DV2.b4 	[X10], [X10], X7, X9, #0
     2b4:				7614b3a0	LOAD_L1_TO_L0A_MX_2DV2 	[X10], [X11], X7, X8
     2b8:				6c94a3a5	LOAD_L1_TO_L0B_2DV2.b4 	[X10], [X10], X7, X9, #0
     2bc:				7614b3a1	LOAD_L1_TO_L0B_MX_2DV2 	[X10], [X11], X7, X8
     2c0:				0716003f	MOVI 		X11, #63
     2c4:				02185800	MOV 		X12, X5
     2c8:				40a20d28	SET_FLAG.MTE1.M  	X10 <_Z7mmprobeILi4EEvPhS0_iiii+0x3>
     2cc:				02d8b440	SBITSET1.b64  	X12, X11
     2d0:				40c20d28	WAIT_FLAG.MTE1.M  	X10 <_Z7mmprobeILi4EEvPhS0_iiii+0x3>
     2d4:				f2d4a530	MMAD_MX.e2m1e2m1	[X10], [X10], [X10], X12
     2d8:				07140001	MOVI 		X10, #1
     2dc:				0000650e	CMP.EQ.s64	X6, X10
     2e0:				40200028	JUMPCI 		#896 <_Z7mmprobeILi4EEvPhS0_iiii+0x380>
     2e4:				0718ffff	MOVI 		X12, #65535
     2e8:				071a0000	MOVI 		X13, #0
     2ec:				07160000	MOVI 		X11, #0
     2f0:				07597fff	MOVK 		X12, #32767, #1
     2f4:				075b0001	MOVK 		X13, #1, #1
     2f8:				071c0001	MOVI 		X14, #1
     2fc:				40000013	JUMPI 		#840 <_Z7mmprobeILi4EEvPhS0_iiii+0x348>
     300:				02600281	SHRI.u64 	X16, #1
     304:				00e1060a	AND.b64  	X16, X16, X12
     308:				02230800	MOV 		X17, X16
     30c:				40c209bc	WAIT_FLAG.M.MTE1  	X15 <_Z7mmprobeILi4EEvPhS0_iiii+0x2>
     310:				02620284	SHRI.u64 	X17, #4
     314:				6ca0b3a4	LOAD_L1_TO_L0A_2DV2.b4 	[X16], [X11], X7, X9, #0
     318:				7622d3a0	LOAD_L1_TO_L0A_MX_2DV2 	[X17], [X13], X7, X8
     31c:				6ca0b3a5	LOAD_L1_TO_L0B_2DV2.b4 	[X16], [X11], X7, X9, #0
     320:				7622d3a1	LOAD_L1_TO_L0B_MX_2DV2 	[X17], [X13], X7, X8
     324:				40a20d3c	SET_FLAG.MTE1.M  	X15 <_Z7mmprobeILi4EEvPhS0_iiii+0x3>
     328:				40c20d3c	WAIT_FLAG.MTE1.M  	X15 <_Z7mmprobeILi4EEvPhS0_iiii+0x3>
     32c:				f2d70814	MMAD_MX.e2m1e2m1	[X11], [X16], [X16], X5
     330:				40a209bc	SET_FLAG.M.MTE1  	X15 <_Z7mmprobeILi4EEvPhS0_iiii+0x2>
     334:				081ce001	ADDI 	X14, X14, #1
     338:				029eea00	ZEROEXT.u32 	X15, X14
     33c:				0000679e	CMP.NE.s64	X6, X15
     340:				40200002	JUMPCI 		#840 <_Z7mmprobeILi4EEvPhS0_iiii+0x348>
     344:				4000000f	JUMPI 		#896 <_Z7mmprobeILi4EEvPhS0_iiii+0x380>
     348:				00dee50a	AND.b64  	X15, X14, X10
     34c:				02164900	MOV		CONDITION_FLAG, X4
     350:				00def589	SEL.b64  	X15, X15, X11
     354:				02a22980	SIGNEXT.s32 	X17, X2
     358:				0020f183	MUL.s64 	X16, X15, X3
     35c:				000115be	CMP.GT.s64	X17, X11
     360:				4020ffe8	JUMPCI 		#768 <_Z7mmprobeILi4EEvPhS0_iiii+0x300>
     364:				02600281	SHRI.u64 	X16, #1
     368:				00df060a	AND.b64  	X15, X16, X12
     36c:				f2d6f794	MMAD_MX.e2m1e2m1	[X11], [X15], [X15], X5
     370:				081ce001	ADDI 	X14, X14, #1
     374:				029eea00	ZEROEXT.u32 	X15, X14
     378:				0000679e	CMP.NE.s64	X6, X15
     37c:				4020fff3	JUMPCI 		#840 <_Z7mmprobeILi4EEvPhS0_iiii+0x348>
     380:				02842980	SIGNEXT.s32 	X2, X2
     384:				07060001	MOVI 		X3, #1
     388:				000021ae	CMP.LT.s64	X2, X3
     38c:				40200003	JUMPCI 		#920 <_Z7mmprobeILi4EEvPhS0_iiii+0x398>
     390:				07040000	MOVI 		X2, #0
     394:				40c20988	WAIT_FLAG.M.MTE1  	X2 <_Z7mmprobeILi4EEvPhS0_iiii+0x2>
     398:				07040000	MOVI 		X2, #0
     39c:				0000410e	CMP.EQ.s64	X4, X2
     3a0:				40200003	JUMPCI 		#940 <_Z7mmprobeILi4EEvPhS0_iiii+0x3ac>
     3a4:				07060001	MOVI 		X3, #1
     3a8:				40c2098c	WAIT_FLAG.M.MTE1  	X3 <_Z7mmprobeILi4EEvPhS0_iiii+0x2>
     3ac:				028a0980	SIGNEXT.s32 	X5, X0
     3b0:				000a5283	MUL.s64 	X5, X5, X5
     3b4:				02081880	MOV		X4, BLOCKID
     3b8:				02884980	SIGNEXT.s32 	X4, X4
     3bc:				40a24908	SET_FLAG.M.F  	X2 <_Z7mmprobeILi4EEvPhS0_iiii+0x2>
     3c0:				00085203	MUL.s64 	X4, X5, X4
     3c4:				40c24908	WAIT_FLAG.M.F  	X2 <_Z7mmprobeILi4EEvPhS0_iiii+0x2>
     3c8:				07060001	MOVI 		X3, #1
     3cc:				02c23900	MOV		LOOP3_PARA, X3
     3d0:				07060001	MOVI 		X3, #1
     3d4:				02c80202	SHLI.b64 	X4, #2
     3d8:				07c7f000	MOVK 		X3, #61440, #3
     3dc:				00021201	ADD.s64 	X1, X1, X4
     3e0:				02063080	NEG.s64 	X3, X3
     3e4:				00c2118a	AND.b64  	X1, X1, X3
     3e8:				02460a00	ZEROEXT.u16 	X3, X0
     3ec:				02080800	MOV 		X4, X0
     3f0:				02c80204	SHLI.b64 	X4, #4
     3f4:				020a3800	MOV 		X5, X3
     3f8:				02484a00	ZEROEXT.u16 	X4, X4
     3fc:				02ca0210	SHLI.b64 	X5, #16
     400:				00c8520b	OR.b64  	X4, X5, X4
     404:				02c00220	SHLI.b64 	X0, #32
     408:				00c0400b	OR.b64  	X0, X4, X0
     40c:				0708002b	MOVI 		X4, #43
     410:				02c64440	SBITSET1.b64  	X3, X4
     414:				40e02800	BAR.F <_Z7mmprobeILi4EEvPhS0_iiii+0xa>
     418:				c202200c	FIX_L0C_TO_OUT.f32 	[X1], [X2], X0, X3
     41c:				41c00000	DSB 		#0 <_Z7mmprobeILi4EEvPhS0_iiii>
     420:				40300000	DCI
     424:				41600000	END
     428:				41400000	NOP
     42c:				41400000	NOP

0000000000000430 <_Z7mmprobeILi8EEvPhS0_iiii>:
     430:				02004880	MOV		X0, PARA_BASE
     434:				07c10000	MOVK 		X0, #0, #3
     438:				08c00000	DC_PRELOADI	[X0], #0
     43c:				073afea0	MOVI 		X29, #65184
     440:				077b000f	MOVK 		X29, #15, #1
     444:				029e3880	MOV		X15, SYS_VA_BASE
     448:				02224880	MOV		X17, PARA_BASE
     44c:				003bd781	ADD.s64 	X29, X29, X15
     450:				021f0880	MOV		X15, COREID
     454:				07207fff	MOVI 		X16, #32767
     458:				026202b4	SHRI.u64 	X17, #52
     45c:				00def80a	AND.b64  	X15, X15, X16
     460:				08231002	ADDI 	X17, X17, #2
     464:				02e2020e	SHLI.b64 	X17, #14
     468:				081ef001	ADDI 	X15, X15, #1
     46c:				003af884	MADD.s64 	X29, X15, X17
     470:				083dd788	ADDI 	X30, X29, #1928
     474:				02024880	MOV		X1, PARA_BASE
     478:				07c30000	MOVK 		X1, #0, #3
     47c:				1cc81000	LD_IO.b64 		X4, [X1], #0, #0
     480:				0c8012a0	LDP.b32 	X0, X5, [X1], #16
     484:				0c8c1130	LDP.b32 	X6, X2, [X1], #24
     488:				1cc21008	LD_IO.b64 		X1, [X1], #8, #0
     48c:				02063880	MOV		X3, CTRL
     490:				070e0006	MOVI 		X7, #6
     494:				02c67400	SBITSET0.b64  	X3, X7
     498:				070e0007	MOVI 		X7, #7
     49c:				02c67400	SBITSET0.b64  	X3, X7
     4a0:				070e0008	MOVI 		X7, #8
     4a4:				02c67400	SBITSET0.b64  	X3, X7
     4a8:				02063900	MOV		CTRL, X3
     4ac:				02063880	MOV		X3, CTRL
     4b0:				070e0038	MOVI 		X7, #56
     4b4:				02c67400	SBITSET0.b64  	X3, X7
     4b8:				02063900	MOV		CTRL, X3
     4bc:				070e0000	MOVI 		X7, #0
     4c0:				02063880	MOV		X3, CTRL
     4c4:				07cf0001	MOVK 		X7, #1, #3
     4c8:				00c6338a	AND.b64  	X3, X3, X7
     4cc:				070e0008	MOVI 		X7, #8
     4d0:				07cf1000	MOVK 		X7, #4096, #3
     4d4:				00c6338b	OR.b64  	X3, X3, X7
     4d8:				02063900	MOV		CTRL, X3
     4dc:				070e0000	MOVI 		X7, #0
     4e0:				07060001	MOVI 		X3, #1
     4e4:				021a7900	MOV		PADDING, X7
     4e8:				07470020	MOVK 		X3, #32, #1
     4ec:				02da3900	MOV		LOOP_SIZE_OUTTOL1, X3
     4f0:				07060024	MOVI 		X3, #36
     4f4:				02b43900	MOV		ST_ATOMIC_CFG, X3
     4f8:				07060001	MOVI 		X3, #1
     4fc:				07c7f000	MOVK 		X3, #61440, #3
     500:				02063080	NEG.s64 	X3, X3
     504:				07140000	MOVI 		X10, #0
     508:				07d5f000	MOVK 		X10, #61440, #3
     50c:				00d0418a	AND.b64  	X8, X4, X3
     510:				00065003	MUL.s64 	X3, X5, X0
     514:				00c8450a	AND.b64  	X4, X4, X10
     518:				0714ffe0	MOVI 		X10, #65504
     51c:				0755001f	MOVK 		X10, #31, #1
     520:				00d4350a	AND.b64  	X10, X3, X10
     524:				0216a800	MOV 		X11, X10
     528:				02d60219	SHLI.b64 	X11, #25
     52c:				00c8b20b	OR.b64  	X4, X11, X4
     530:				07160001	MOVI 		X11, #1
     534:				07970100	MOVK 		X11, #256, #2
     538:				0014a583	MUL.s64 	X10, X10, X11
     53c:				07160010	MOVI 		X11, #16
     540:				07d70400	MOVK 		X11, #1024, #3
     544:				00c8458b	OR.b64  	X4, X4, X11
     548:				02922980	SIGNEXT.s32 	X9, X2
     54c:				740e8228	MOV_OUT_TO_L1_ALIGN_V2.b8	[X7], [X8], X4, X10
     550:				07100001	MOVI 		X8, #1
     554:				0000942e	CMP.LT.s64	X9, X8
     558:				07080000	MOVI 		X4, #0
     55c:				40a2119c	SET_FLAG.MTE2.MTE1  	X7 <_Z7mmprobeILi4EEvPhS0_iiii+0x4>
     560:				40c2119c	WAIT_FLAG.MTE2.MTE1  	X7 <_Z7mmprobeILi4EEvPhS0_iiii+0x4>
     564:				40200008	JUMPCI 		#1412 <_Z7mmprobeILi8EEvPhS0_iiii+0x154>
     568:				07120002	MOVI 		X9, #2
     56c:				07080000	MOVI 		X4, #0
     570:				0000249e	CMP.NE.s64	X2, X9
     574:				40a20990	SET_FLAG.M.MTE1  	X4 <_Z7mmprobeILi4EEvPhS0_iiii+0x2>
     578:				40200003	JUMPCI 		#1412 <_Z7mmprobeILi8EEvPhS0_iiii+0x154>
     57c:				07080001	MOVI 		X4, #1
     580:				40a20990	SET_FLAG.M.MTE1  	X4 <_Z7mmprobeILi4EEvPhS0_iiii+0x2>
     584:				028c6980	SIGNEXT.s32 	X6, X6
     588:				0000642e	CMP.LT.s64	X6, X8
     58c:				4020005d	JUMPCI 		#1792 <_Z7mmprobeILi8EEvPhS0_iiii+0x2d0>
     590:				02905980	SIGNEXT.s32 	X8, X5
     594:				02920980	SIGNEXT.s32 	X9, X0
     598:				025202bb	SHRI.u64 	X9, #59
     59c:				0714000f	MOVI 		X10, #15
     5a0:				025002ba	SHRI.u64 	X8, #58
     5a4:				0716001f	MOVI 		X11, #31
     5a8:				00d2950a	AND.b64  	X9, X9, X10
     5ac:				00d0858a	AND.b64  	X8, X8, X11
     5b0:				00120481	ADD.s64 	X9, X0, X9
     5b4:				00105401	ADD.s64 	X8, X5, X8
     5b8:				02929980	SIGNEXT.s32 	X9, X9
     5bc:				02908980	SIGNEXT.s32 	X8, X8
     5c0:				02120284	SHRI.s64 	X9, #4
     5c4:				02100285	SHRI.s64 	X8, #5
     5c8:				000c6387	MAX.s64  	X6, X6, X7
     5cc:				020e9a00	ZEROEXT.u8 	X7, X9
     5d0:				02108a00	ZEROEXT.u8 	X8, X8
     5d4:				02ce0220	SHLI.b64 	X7, #32
     5d8:				02d00228	SHLI.b64 	X8, #40
     5dc:				00ce838b	OR.b64  	X7, X8, X7
     5e0:				02509a00	ZEROEXT.u16 	X8, X9
     5e4:				02d20210	SHLI.b64 	X9, #16
     5e8:				00d0940b	OR.b64  	X8, X9, X8
     5ec:				0712f000	MOVI 		X9, #61440
     5f0:				02ca020c	SHLI.b64 	X5, #12
     5f4:				075300ff	MOVK 		X9, #255, #1
     5f8:				00ca548a	AND.b64  	X5, X5, X9
     5fc:				07120fff	MOVI 		X9, #4095
     600:				00d2048a	AND.b64  	X9, X0, X9
     604:				02942980	SIGNEXT.s32 	X10, X2
     608:				07160001	MOVI 		X11, #1
     60c:				00ca928b	OR.b64  	X5, X9, X5
     610:				02d20218	SHLI.b64 	X9, #24
     614:				02908a00	ZEROEXT.u32 	X8, X8
     618:				00ca548b	OR.b64  	X5, X5, X9
     61c:				07120000	MOVI 		X9, #0
     620:				0000a5ae	CMP.LT.s64	X10, X11
     624:				4020000f	JUMPCI 		#1632 <_Z7mmprobeILi8EEvPhS0_iiii+0x230>
     628:				40c209a4	WAIT_FLAG.M.MTE1  	X9 <_Z7mmprobeILi4EEvPhS0_iiii+0x2>
     62c:				6c1293a0	LOAD_L1_TO_L0A_2DV2.b8 	[X9], [X9], X7, X8, #0
     630:				6c1293a1	LOAD_L1_TO_L0B_2DV2.b8 	[X9], [X9], X7, X8, #0
     634:				0714003f	MOVI 		X10, #63
     638:				02165800	MOV 		X11, X5
     63c:				40a20d24	SET_FLAG.MTE1.M  	X9 <_Z7mmprobeILi4EEvPhS0_iiii+0x3>
     640:				02d6a440	SBITSET1.b64  	X11, X10
     644:				40c20d24	WAIT_FLAG.MTE1.M  	X9 <_Z7mmprobeILi4EEvPhS0_iiii+0x3>
     648:				f11294ad	MMAD.e4m3e4m3	[X9], [X9], [X9], X11
     64c:				40a209a4	SET_FLAG.M.MTE1  	X9 <_Z7mmprobeILi4EEvPhS0_iiii+0x2>
     650:				07120001	MOVI 		X9, #1
     654:				0000648e	CMP.EQ.s64	X6, X9
     658:				4020002a	JUMPCI 		#1792 <_Z7mmprobeILi8EEvPhS0_iiii+0x2d0>
     65c:				4000000c	JUMPI 		#1676 <_Z7mmprobeILi8EEvPhS0_iiii+0x25c>
     660:				6c1293a0	LOAD_L1_TO_L0A_2DV2.b8 	[X9], [X9], X7, X8, #0
     664:				6c1293a1	LOAD_L1_TO_L0B_2DV2.b8 	[X9], [X9], X7, X8, #0
     668:				0714003f	MOVI 		X10, #63
     66c:				02165800	MOV 		X11, X5
     670:				40a20d24	SET_FLAG.MTE1.M  	X9 <_Z7mmprobeILi4EEvPhS0_iiii+0x3>
     674:				02d6a440	SBITSET1.b64  	X11, X10
     678:				40c20d24	WAIT_FLAG.MTE1.M  	X9 <_Z7mmprobeILi4EEvPhS0_iiii+0x3>
     67c:				f11294ad	MMAD.e4m3e4m3	[X9], [X9], [X9], X11
     680:				07120001	MOVI 		X9, #1
     684:				0000648e	CMP.EQ.s64	X6, X9
     688:				4020001e	JUMPCI 		#1792 <_Z7mmprobeILi8EEvPhS0_iiii+0x2d0>
     68c:				07140000	MOVI 		X10, #0
     690:				07160001	MOVI 		X11, #1
     694:				029c2980	SIGNEXT.s32 	X14, X2
     698:				4000000e	JUMPI 		#1744 <_Z7mmprobeILi8EEvPhS0_iiii+0x2a0>
     69c:				029ada00	ZEROEXT.u32 	X13, X13
     6a0:				40c209b0	WAIT_FLAG.M.MTE1  	X12 <_Z7mmprobeILi4EEvPhS0_iiii+0x2>
     6a4:				6c1aa3a0	LOAD_L1_TO_L0A_2DV2.b8 	[X13], [X10], X7, X8, #0
     6a8:				6c1aa3a1	LOAD_L1_TO_L0B_2DV2.b8 	[X13], [X10], X7, X8, #0
     6ac:				40a20d30	SET_FLAG.MTE1.M  	X12 <_Z7mmprobeILi4EEvPhS0_iiii+0x3>
     6b0:				40c20d30	WAIT_FLAG.MTE1.M  	X12 <_Z7mmprobeILi4EEvPhS0_iiii+0x3>
     6b4:				f114d695	MMAD.e4m3e4m3	[X10], [X13], [X13], X5
     6b8:				40a209b0	SET_FLAG.M.MTE1  	X12 <_Z7mmprobeILi4EEvPhS0_iiii+0x2>
     6bc:				0816b001	ADDI 	X11, X11, #1
     6c0:				0298ba00	ZEROEXT.u32 	X12, X11
     6c4:				0000661e	CMP.NE.s64	X6, X12
     6c8:				40200002	JUMPCI 		#1744 <_Z7mmprobeILi8EEvPhS0_iiii+0x2a0>
     6cc:				4000000d	JUMPI 		#1792 <_Z7mmprobeILi8EEvPhS0_iiii+0x2d0>
     6d0:				00d8b48a	AND.b64  	X12, X11, X9
     6d4:				02164900	MOV		CONDITION_FLAG, X4
     6d8:				00d8c509	SEL.b64  	X12, X12, X10
     6dc:				001ac183	MUL.s64 	X13, X12, X3
     6e0:				0000e53e	CMP.GT.s64	X14, X10
     6e4:				4020ffee	JUMPCI 		#1692 <_Z7mmprobeILi8EEvPhS0_iiii+0x26c>
     6e8:				0298da00	ZEROEXT.u32 	X12, X13
     6ec:				f114c615	MMAD.e4m3e4m3	[X10], [X12], [X12], X5
     6f0:				0816b001	ADDI 	X11, X11, #1
     6f4:				0298ba00	ZEROEXT.u32 	X12, X11
     6f8:				0000661e	CMP.NE.s64	X6, X12
     6fc:				4020fff5	JUMPCI 		#1744 <_Z7mmprobeILi8EEvPhS0_iiii+0x2a0>
     700:				02842980	SIGNEXT.s32 	X2, X2
     704:				07060001	MOVI 		X3, #1
     708:				000021ae	CMP.LT.s64	X2, X3
     70c:				40200003	JUMPCI 		#1816 <_Z7mmprobeILi8EEvPhS0_iiii+0x2e8>
     710:				07040000	MOVI 		X2, #0
     714:				40c20988	WAIT_FLAG.M.MTE1  	X2 <_Z7mmprobeILi4EEvPhS0_iiii+0x2>
     718:				07040000	MOVI 		X2, #0
     71c:				0000410e	CMP.EQ.s64	X4, X2
     720:				40200003	JUMPCI 		#1836 <_Z7mmprobeILi8EEvPhS0_iiii+0x2fc>
     724:				07060001	MOVI 		X3, #1
     728:				40c2098c	WAIT_FLAG.M.MTE1  	X3 <_Z7mmprobeILi4EEvPhS0_iiii+0x2>
     72c:				028a0980	SIGNEXT.s32 	X5, X0
     730:				000a5283	MUL.s64 	X5, X5, X5
     734:				02081880	MOV		X4, BLOCKID
     738:				02884980	SIGNEXT.s32 	X4, X4
     73c:				40a24908	SET_FLAG.M.F  	X2 <_Z7mmprobeILi4EEvPhS0_iiii+0x2>
     740:				00085203	MUL.s64 	X4, X5, X4
     744:				40c24908	WAIT_FLAG.M.F  	X2 <_Z7mmprobeILi4EEvPhS0_iiii+0x2>
     748:				07060001	MOVI 		X3, #1
     74c:				02c23900	MOV		LOOP3_PARA, X3
     750:				07060001	MOVI 		X3, #1
     754:				02c80202	SHLI.b64 	X4, #2
     758:				07c7f000	MOVK 		X3, #61440, #3
     75c:				00021201	ADD.s64 	X1, X1, X4
     760:				02063080	NEG.s64 	X3, X3
     764:				00c2118a	AND.b64  	X1, X1, X3
     768:				02460a00	ZEROEXT.u16 	X3, X0
     76c:				02080800	MOV 		X4, X0
     770:				02c80204	SHLI.b64 	X4, #4
     774:				020a3800	MOV 		X5, X3
     778:				02484a00	ZEROEXT.u16 	X4, X4
     77c:				02ca0210	SHLI.b64 	X5, #16
     780:				00c8520b	OR.b64  	X4, X5, X4
     784:				02c00220	SHLI.b64 	X0, #32
     788:				00c0400b	OR.b64  	X0, X4, X0
     78c:				0708002b	MOVI 		X4, #43
     790:				02c64440	SBITSET1.b64  	X3, X4
     794:				40e02800	BAR.F <_Z7mmprobeILi4EEvPhS0_iiii+0xa>
     798:				c202200c	FIX_L0C_TO_OUT.f32 	[X1], [X2], X0, X3
     79c:				41c00000	DSB 		#0 <_Z7mmprobeILi4EEvPhS0_iiii>
     7a0:				40300000	DCI
     7a4:				41600000	END
     7a8:				41400000	NOP
     7ac:				41400000	NOP

00000000000007b0 <_Z7mmprobeILi18EEvPhS0_iiii>:
     7b0:				02004880	MOV		X0, PARA_BASE
     7b4:				07c10000	MOVK 		X0, #0, #3
     7b8:				08c00000	DC_PRELOADI	[X0], #0
     7bc:				073afea0	MOVI 		X29, #65184
     7c0:				077b000f	MOVK 		X29, #15, #1
     7c4:				029e3880	MOV		X15, SYS_VA_BASE
     7c8:				02224880	MOV		X17, PARA_BASE
     7cc:				003bd781	ADD.s64 	X29, X29, X15
     7d0:				021f0880	MOV		X15, COREID
     7d4:				07207fff	MOVI 		X16, #32767
     7d8:				026202b4	SHRI.u64 	X17, #52
     7dc:				00def80a	AND.b64  	X15, X15, X16
     7e0:				08231002	ADDI 	X17, X17, #2
     7e4:				02e2020e	SHLI.b64 	X17, #14
     7e8:				081ef001	ADDI 	X15, X15, #1
     7ec:				003af884	MADD.s64 	X29, X15, X17
     7f0:				083dd788	ADDI 	X30, X29, #1928
     7f4:				02024880	MOV		X1, PARA_BASE
     7f8:				07c30000	MOVK 		X1, #0, #3
     7fc:				0c8012a0	LDP.b32 	X0, X5, [X1], #16
     800:				0c8e1130	LDP.b32 	X7, X2, [X1], #24
     804:				0cc81080	LDP.b64 	X4, X1, [X1], #0
     808:				02063880	MOV		X3, CTRL
     80c:				070c0006	MOVI 		X6, #6
     810:				02c66400	SBITSET0.b64  	X3, X6
     814:				070c0007	MOVI 		X6, #7
     818:				02c66400	SBITSET0.b64  	X3, X6
     81c:				070c0008	MOVI 		X6, #8
     820:				02c66400	SBITSET0.b64  	X3, X6
     824:				02063900	MOV		CTRL, X3
     828:				02063880	MOV		X3, CTRL
     82c:				070c0038	MOVI 		X6, #56
     830:				02c66400	SBITSET0.b64  	X3, X6
     834:				02063900	MOV		CTRL, X3
     838:				070c0000	MOVI 		X6, #0
     83c:				02063880	MOV		X3, CTRL
     840:				07cd0001	MOVK 		X6, #1, #3
     844:				00c6330a	AND.b64  	X3, X3, X6
     848:				070c0008	MOVI 		X6, #8
     84c:				07cd1000	MOVK 		X6, #4096, #3
     850:				00c6330b	OR.b64  	X3, X3, X6
     854:				02063900	MOV		CTRL, X3
     858:				070c0000	MOVI 		X6, #0
     85c:				07060001	MOVI 		X3, #1
     860:				021a6900	MOV		PADDING, X6
     864:				07470020	MOVK 		X3, #32, #1
     868:				02da3900	MOV		LOOP_SIZE_OUTTOL1, X3
     86c:				07060024	MOVI 		X3, #36
     870:				02b43900	MOV		ST_ATOMIC_CFG, X3
     874:				071cffe0	MOVI 		X14, #65504
     878:				075d001f	MOVK 		X14, #31, #1
     87c:				07180000	MOVI 		X12, #0
     880:				07d9f000	MOVK 		X12, #61440, #3
     884:				07100001	MOVI 		X8, #1
     888:				07220001	MOVI 		X17, #1
     88c:				07d1f000	MOVK 		X8, #61440, #3
     890:				07a30100	MOVK 		X17, #256, #2
     894:				02108080	NEG.s64 	X8, X8
     898:				00065003	MUL.s64 	X3, X5, X0
     89c:				00de370a	AND.b64  	X15, X3, X14
     8a0:				0220f800	MOV 		X16, X15
     8a4:				02e00219	SHLI.b64 	X16, #25
     8a8:				00da460a	AND.b64  	X13, X4, X12
     8ac:				00db068b	OR.b64  	X13, X16, X13
     8b0:				07200010	MOVI 		X16, #16
     8b4:				07e10400	MOVK 		X16, #1024, #3
     8b8:				001ef883	MUL.s64 	X15, X15, X17
     8bc:				00d4440a	AND.b64  	X10, X4, X8
     8c0:				00dad80b	OR.b64  	X13, X13, X16
     8c4:				02963980	SIGNEXT.s32 	X11, X3
     8c8:				740ca6bc	MOV_OUT_TO_L1_ALIGN_V2.b8	[X6], [X10], X13, X15
     8cc:				07148000	MOVI 		X10, #32768
     8d0:				00084501	ADD.s64 	X4, X4, X10
     8d4:				025602ba	SHRI.u64 	X11, #58
     8d8:				0714001f	MOVI 		X10, #31
     8dc:				00d4b50a	AND.b64  	X10, X11, X10
     8e0:				00143501	ADD.s64 	X10, X3, X10
     8e4:				02540285	SHRI.u64 	X10, #5
     8e8:				00d6460a	AND.b64  	X11, X4, X12
     8ec:				00c8440a	AND.b64  	X4, X4, X8
     8f0:				00d0a70a	AND.b64  	X8, X10, X14
     8f4:				00148883	MUL.s64 	X10, X8, X17
     8f8:				02d00219	SHLI.b64 	X8, #25
     8fc:				00d0858b	OR.b64  	X8, X8, X11
     900:				07160000	MOVI 		X11, #0
     904:				00d0880b	OR.b64  	X8, X8, X16
     908:				07570001	MOVK 		X11, #1, #1
     90c:				02922980	SIGNEXT.s32 	X9, X2
     910:				74164428	MOV_OUT_TO_L1_ALIGN_V2.b8	[X11], [X4], X8, X10
     914:				07100001	MOVI 		X8, #1
     918:				0000942e	CMP.LT.s64	X9, X8
     91c:				07080000	MOVI 		X4, #0
     920:				40a21198	SET_FLAG.MTE2.MTE1  	X6 <_Z7mmprobeILi4EEvPhS0_iiii+0x4>
     924:				40c21198	WAIT_FLAG.MTE2.MTE1  	X6 <_Z7mmprobeILi4EEvPhS0_iiii+0x4>
     928:				40200008	JUMPCI 		#2376 <_Z7mmprobeILi18EEvPhS0_iiii+0x198>
     92c:				07120002	MOVI 		X9, #2
     930:				07080000	MOVI 		X4, #0
     934:				0000249e	CMP.NE.s64	X2, X9
     938:				40a20990	SET_FLAG.M.MTE1  	X4 <_Z7mmprobeILi4EEvPhS0_iiii+0x2>
     93c:				40200003	JUMPCI 		#2376 <_Z7mmprobeILi18EEvPhS0_iiii+0x198>
     940:				07080001	MOVI 		X4, #1
     944:				40a20990	SET_FLAG.M.MTE1  	X4 <_Z7mmprobeILi4EEvPhS0_iiii+0x2>
     948:				028e7980	SIGNEXT.s32 	X7, X7
     94c:				0000742e	CMP.LT.s64	X7, X8
     950:				40200078	JUMPCI 		#2864 <_Z7mmprobeILi18EEvPhS0_iiii+0x380>
     954:				02905980	SIGNEXT.s32 	X8, X5
     958:				02920980	SIGNEXT.s32 	X9, X0
     95c:				0250029f	SHRI.u64 	X8, #31
     960:				025202bb	SHRI.u64 	X9, #59
     964:				0714000f	MOVI 		X10, #15
     968:				02908a00	ZEROEXT.u32 	X8, X8
     96c:				00d2950a	AND.b64  	X9, X9, X10
     970:				02148800	MOV 		X10, X8
     974:				0254029b	SHRI.u64 	X10, #27
     978:				0250029a	SHRI.u64 	X8, #26
     97c:				00120481	ADD.s64 	X9, X0, X9
     980:				00145501	ADD.s64 	X10, X5, X10
     984:				00105401	ADD.s64 	X8, X5, X8
     988:				02929980	SIGNEXT.s32 	X9, X9
     98c:				0294a980	SIGNEXT.s32 	X10, X10
     990:				02908980	SIGNEXT.s32 	X8, X8
     994:				02120284	SHRI.s64 	X9, #4
     998:				02140285	SHRI.s64 	X10, #5
     99c:				02100286	SHRI.s64 	X8, #6
     9a0:				000c7307	MAX.s64  	X6, X7, X6
     9a4:				02189a00	ZEROEXT.u8 	X12, X9
     9a8:				020eaa00	ZEROEXT.u8 	X7, X10
     9ac:				02549a00	ZEROEXT.u16 	X10, X9
     9b0:				02d20210	SHLI.b64 	X9, #16
     9b4:				00d4950b	OR.b64  	X10, X9, X10
     9b8:				02128a00	ZEROEXT.u8 	X9, X8
     9bc:				02d80220	SHLI.b64 	X12, #32
     9c0:				02ce0228	SHLI.b64 	X7, #40
     9c4:				02d20228	SHLI.b64 	X9, #40
     9c8:				00ce760b	OR.b64  	X7, X7, X12
     9cc:				025a8a00	ZEROEXT.u16 	X13, X8
     9d0:				00d0960b	OR.b64  	X8, X9, X12
     9d4:				0718f000	MOVI 		X12, #61440
     9d8:				02ca020c	SHLI.b64 	X5, #12
     9dc:				075900ff	MOVK 		X12, #255, #1
     9e0:				00ca560a	AND.b64  	X5, X5, X12
     9e4:				07180fff	MOVI 		X12, #4095
     9e8:				07120001	MOVI 		X9, #1
     9ec:				00d8060a	AND.b64  	X12, X0, X12
     9f0:				07530001	MOVK 		X9, #1, #1
     9f4:				00cac28b	OR.b64  	X5, X12, X5
     9f8:				02d80218	SHLI.b64 	X12, #24
     9fc:				02962980	SIGNEXT.s32 	X11, X2
     a00:				0012d483	MUL.s64 	X9, X13, X9
     a04:				00ca560b	OR.b64  	X5, X5, X12
     a08:				07180001	MOVI 		X12, #1
     a0c:				0294aa00	ZEROEXT.u32 	X10, X10
     a10:				0000b62e	CMP.LT.s64	X11, X12
     a14:				40200014	JUMPCI 		#2660 <_Z7mmprobeILi18EEvPhS0_iiii+0x2b4>
     a18:				07160000	MOVI 		X11, #0
     a1c:				07180000	MOVI 		X12, #0
     a20:				40c209ac	WAIT_FLAG.M.MTE1  	X11 <_Z7mmprobeILi4EEvPhS0_iiii+0x2>
     a24:				07590001	MOVK 		X12, #1, #1
     a28:				6c16b3a8	LOAD_L1_TO_L0A_2DV2.b8 	[X11], [X11], X7, X10, #0
     a2c:				7616c424	LOAD_L1_TO_L0A_MX_2DV2 	[X11], [X12], X8, X9
     a30:				6c16b3a9	LOAD_L1_TO_L0B_2DV2.b8 	[X11], [X11], X7, X10, #0
     a34:				7616c425	LOAD_L1_TO_L0B_MX_2DV2 	[X11], [X12], X8, X9
     a38:				0718003f	MOVI 		X12, #63
     a3c:				021a5800	MOV 		X13, X5
     a40:				40a20d2c	SET_FLAG.MTE1.M  	X11 <_Z7mmprobeILi4EEvPhS0_iiii+0x3>
     a44:				02dac440	SBITSET1.b64  	X13, X12
     a48:				40c20d2c	WAIT_FLAG.MTE1.M  	X11 <_Z7mmprobeILi4EEvPhS0_iiii+0x3>
     a4c:				f316b5b4	MMAD_MX.e4m3e4m3	[X11], [X11], [X11], X13
     a50:				40a209ac	SET_FLAG.M.MTE1  	X11 <_Z7mmprobeILi4EEvPhS0_iiii+0x2>
     a54:				07160001	MOVI 		X11, #1
     a58:				0000658e	CMP.EQ.s64	X6, X11
     a5c:				40200035	JUMPCI 		#2864 <_Z7mmprobeILi18EEvPhS0_iiii+0x380>
     a60:				40000011	JUMPI 		#2724 <_Z7mmprobeILi18EEvPhS0_iiii+0x2f4>
     a64:				07160000	MOVI 		X11, #0
     a68:				07180000	MOVI 		X12, #0
     a6c:				07590001	MOVK 		X12, #1, #1
     a70:				6c16b3a8	LOAD_L1_TO_L0A_2DV2.b8 	[X11], [X11], X7, X10, #0
     a74:				7616c424	LOAD_L1_TO_L0A_MX_2DV2 	[X11], [X12], X8, X9
     a78:				6c16b3a9	LOAD_L1_TO_L0B_2DV2.b8 	[X11], [X11], X7, X10, #0
     a7c:				7616c425	LOAD_L1_TO_L0B_MX_2DV2 	[X11], [X12], X8, X9
     a80:				0718003f	MOVI 		X12, #63
     a84:				021a5800	MOV 		X13, X5
     a88:				40a20d2c	SET_FLAG.MTE1.M  	X11 <_Z7mmprobeILi4EEvPhS0_iiii+0x3>
     a8c:				02dac440	SBITSET1.b64  	X13, X12
     a90:				40c20d2c	WAIT_FLAG.MTE1.M  	X11 <_Z7mmprobeILi4EEvPhS0_iiii+0x3>
     a94:				f316b5b4	MMAD_MX.e4m3e4m3	[X11], [X11], [X11], X13
     a98:				07160001	MOVI 		X11, #1
     a9c:				0000658e	CMP.EQ.s64	X6, X11
     aa0:				40200024	JUMPCI 		#2864 <_Z7mmprobeILi18EEvPhS0_iiii+0x380>
     aa4:				071a0000	MOVI 		X13, #0
     aa8:				07180000	MOVI 		X12, #0
     aac:				075b0001	MOVK 		X13, #1, #1
     ab0:				071c0001	MOVI 		X14, #1
     ab4:				40000012	JUMPI 		#2812 <_Z7mmprobeILi18EEvPhS0_iiii+0x34c>
     ab8:				02a10a00	ZEROEXT.u32 	X16, X16
     abc:				02230800	MOV 		X17, X16
     ac0:				40c209bc	WAIT_FLAG.M.MTE1  	X15 <_Z7mmprobeILi4EEvPhS0_iiii+0x2>
     ac4:				02620284	SHRI.u64 	X17, #4
     ac8:				6c20c3a8	LOAD_L1_TO_L0A_2DV2.b8 	[X16], [X12], X7, X10, #0
     acc:				7622d424	LOAD_L1_TO_L0A_MX_2DV2 	[X17], [X13], X8, X9
     ad0:				6c20c3a9	LOAD_L1_TO_L0B_2DV2.b8 	[X16], [X12], X7, X10, #0
     ad4:				7622d425	LOAD_L1_TO_L0B_MX_2DV2 	[X17], [X13], X8, X9
     ad8:				40a20d3c	SET_FLAG.MTE1.M  	X15 <_Z7mmprobeILi4EEvPhS0_iiii+0x3>
     adc:				40c20d3c	WAIT_FLAG.MTE1.M  	X15 <_Z7mmprobeILi4EEvPhS0_iiii+0x3>
     ae0:				f3190814	MMAD_MX.e4m3e4m3	[X12], [X16], [X16], X5
     ae4:				40a209bc	SET_FLAG.M.MTE1  	X15 <_Z7mmprobeILi4EEvPhS0_iiii+0x2>
     ae8:				081ce001	ADDI 	X14, X14, #1
     aec:				029eea00	ZEROEXT.u32 	X15, X14
     af0:				0000679e	CMP.NE.s64	X6, X15
     af4:				40200002	JUMPCI 		#2812 <_Z7mmprobeILi18EEvPhS0_iiii+0x34c>
     af8:				4000000e	JUMPI 		#2864 <_Z7mmprobeILi18EEvPhS0_iiii+0x380>
     afc:				00dee58a	AND.b64  	X15, X14, X11
     b00:				02164900	MOV		CONDITION_FLAG, X4
     b04:				00def609	SEL.b64  	X15, X15, X12
     b08:				02a22980	SIGNEXT.s32 	X17, X2
     b0c:				0020f183	MUL.s64 	X16, X15, X3
     b10:				0001163e	CMP.GT.s64	X17, X12
     b14:				4020ffe9	JUMPCI 		#2744 <_Z7mmprobeILi18EEvPhS0_iiii+0x308>
     b18:				029f0a00	ZEROEXT.u32 	X15, X16
     b1c:				f318f794	MMAD_MX.e4m3e4m3	[X12], [X15], [X15], X5
     b20:				081ce001	ADDI 	X14, X14, #1
     b24:				029eea00	ZEROEXT.u32 	X15, X14
     b28:				0000679e	CMP.NE.s64	X6, X15
     b2c:				4020fff4	JUMPCI 		#2812 <_Z7mmprobeILi18EEvPhS0_iiii+0x34c>
     b30:				02842980	SIGNEXT.s32 	X2, X2
     b34:				07060001	MOVI 		X3, #1
     b38:				000021ae	CMP.LT.s64	X2, X3
     b3c:				40200003	JUMPCI 		#2888 <_Z7mmprobeILi18EEvPhS0_iiii+0x398>
     b40:				07040000	MOVI 		X2, #0
     b44:				40c20988	WAIT_FLAG.M.MTE1  	X2 <_Z7mmprobeILi4EEvPhS0_iiii+0x2>
     b48:				07040000	MOVI 		X2, #0
     b4c:				0000410e	CMP.EQ.s64	X4, X2
     b50:				40200003	JUMPCI 		#2908 <_Z7mmprobeILi18EEvPhS0_iiii+0x3ac>
     b54:				07060001	MOVI 		X3, #1
     b58:				40c2098c	WAIT_FLAG.M.MTE1  	X3 <_Z7mmprobeILi4EEvPhS0_iiii+0x2>
     b5c:				028a0980	SIGNEXT.s32 	X5, X0
     b60:				000a5283	MUL.s64 	X5, X5, X5
     b64:				02081880	MOV		X4, BLOCKID
     b68:				02884980	SIGNEXT.s32 	X4, X4
     b6c:				40a24908	SET_FLAG.M.F  	X2 <_Z7mmprobeILi4EEvPhS0_iiii+0x2>
     b70:				00085203	MUL.s64 	X4, X5, X4
     b74:				40c24908	WAIT_FLAG.M.F  	X2 <_Z7mmprobeILi4EEvPhS0_iiii+0x2>
     b78:				07060001	MOVI 		X3, #1
     b7c:				02c23900	MOV		LOOP3_PARA, X3
     b80:				07060001	MOVI 		X3, #1
     b84:				02c80202	SHLI.b64 	X4, #2
     b88:				07c7f000	MOVK 		X3, #61440, #3
     b8c:				00021201	ADD.s64 	X1, X1, X4
     b90:				02063080	NEG.s64 	X3, X3
     b94:				00c2118a	AND.b64  	X1, X1, X3
     b98:				02460a00	ZEROEXT.u16 	X3, X0
     b9c:				02080800	MOV 		X4, X0
     ba0:				02c80204	SHLI.b64 	X4, #4
     ba4:				020a3800	MOV 		X5, X3
     ba8:				02484a00	ZEROEXT.u16 	X4, X4
     bac:				02ca0210	SHLI.b64 	X5, #16
     bb0:				00c8520b	OR.b64  	X4, X5, X4
     bb4:				02c00220	SHLI.b64 	X0, #32
     bb8:				00c0400b	OR.b64  	X0, X4, X0
     bbc:				0708002b	MOVI 		X4, #43
     bc0:				02c64440	SBITSET1.b64  	X3, X4
     bc4:				40e02800	BAR.F <_Z7mmprobeILi4EEvPhS0_iiii+0xa>
     bc8:				c202200c	FIX_L0C_TO_OUT.f32 	[X1], [X2], X0, X3
     bcc:				41c00000	DSB 		#0 <_Z7mmprobeILi4EEvPhS0_iiii>
     bd0:				40300000	DCI
     bd4:				41600000	END
     bd8:				41400000	NOP
     bdc:				41400000	NOP
