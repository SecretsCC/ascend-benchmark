
pipebench.o:	file format elf64-hiipu

Disassembly of section .text:

0000000000000000 <mmprobe$local>:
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
      4c:				0cce1000	LDP.b64 	X7, X0, [X1], #0
      50:				0c841228	LDP.b32 	X2, X4, [X1], #20
      54:				1c821010	LD_IO.b32 		X1, [X1], #16, #0
      58:				02063880	MOV		X3, CTRL
      5c:				070a0006	MOVI 		X5, #6
      60:				02c65400	SBITSET0.b64  	X3, X5
      64:				070a0007	MOVI 		X5, #7
      68:				02c65400	SBITSET0.b64  	X3, X5
      6c:				070a0008	MOVI 		X5, #8
      70:				02c65400	SBITSET0.b64  	X3, X5
      74:				02063900	MOV		CTRL, X3
      78:				02063880	MOV		X3, CTRL
      7c:				070a0038	MOVI 		X5, #56
      80:				02c65400	SBITSET0.b64  	X3, X5
      84:				02063900	MOV		CTRL, X3
      88:				070a0000	MOVI 		X5, #0
      8c:				02063880	MOV		X3, CTRL
      90:				07cb0001	MOVK 		X5, #1, #3
      94:				00c6328a	AND.b64  	X3, X3, X5
      98:				070a0008	MOVI 		X5, #8
      9c:				07cb1000	MOVK 		X5, #4096, #3
      a0:				00c6328b	OR.b64  	X3, X3, X5
      a4:				02063900	MOV		CTRL, X3
      a8:				07100000	MOVI 		X8, #0
      ac:				07060001	MOVI 		X3, #1
      b0:				021a8900	MOV		PADDING, X8
      b4:				07470020	MOVK 		X3, #32, #1
      b8:				020a1880	MOV		X5, BLOCKID
      bc:				070cc000	MOVI 		X6, #49152
      c0:				02da3900	MOV		LOOP_SIZE_OUTTOL1, X3
      c4:				07060024	MOVI 		X3, #36
      c8:				02ca020e	SHLI.b64 	X5, #14
      cc:				074dffff	MOVK 		X6, #65535, #1
      d0:				02b43900	MOV		ST_ATOMIC_CFG, X3
      d4:				00c6530a	AND.b64  	X3, X5, X6
      d8:				02123800	MOV 		X9, X3
      dc:				02d20201	SHLI.b64 	X9, #1
      e0:				07140000	MOVI 		X10, #0
      e4:				07160010	MOVI 		X11, #16
      e8:				07d5f000	MOVK 		X10, #61440, #3
      ec:				07970200	MOVK 		X11, #512, #2
      f0:				07d70400	MOVK 		X11, #1024, #3
      f4:				000e7481	ADD.s64 	X7, X7, X9
      f8:				07120001	MOVI 		X9, #1
      fc:				00d4750a	AND.b64  	X10, X7, X10
     100:				07d3f000	MOVK 		X9, #61440, #3
     104:				00d4a58b	OR.b64  	X10, X10, X11
     108:				07160000	MOVI 		X11, #0
     10c:				02129080	NEG.s64 	X9, X9
     110:				07570001	MOVK 		X11, #1, #1
     114:				00d2748a	AND.b64  	X9, X7, X9
     118:				07d70100	MOVK 		X11, #256, #3
     11c:				7410952d	MOV_OUT_TO_L1_ALIGN_V2.b16	[X8], [X9], X10, X11
     120:				07120008	MOVI 		X9, #8
     124:				07140000	MOVI 		X10, #0
     128:				40a211a0	SET_FLAG.MTE2.MTE1  	X8 <mmprobe$local+0x4>
     12c:				07530008	MOVK 		X9, #8, #1
     130:				07950808	MOVK 		X10, #2056, #2
     134:				40c211a0	WAIT_FLAG.MTE2.MTE1  	X8 <mmprobe$local+0x4>
     138:				07168000	MOVI 		X11, #32768
     13c:				6c508524	LOAD_L1_TO_L0A_2DV2.b16 	[X8], [X8], X10, X9, #0
     140:				6c50b525	LOAD_L1_TO_L0B_2DV2.b16 	[X8], [X11], X10, X9, #0
     144:				07120080	MOVI 		X9, #128
     148:				07538008	MOVK 		X9, #32776, #1
     14c:				07140000	MOVI 		X10, #0
     150:				40a20d20	SET_FLAG.MTE1.M  	X8 <mmprobe$local+0x3>
     154:				07d38000	MOVK 		X9, #32768, #3
     158:				07550001	MOVK 		X10, #1, #1
     15c:				40c20d20	WAIT_FLAG.MTE1.M  	X8 <mmprobe$local+0x3>
     160:				f0d48424	MMAD.f162f32	[X10], [X8], [X8], X9
     164:				40a24920	SET_FLAG.M.F  	X8 <mmprobe$local+0x2>
     168:				07120002	MOVI 		X9, #2
     16c:				40c24920	WAIT_FLAG.M.F  	X8 <mmprobe$local+0x2>
     170:				0000148e	CMP.EQ.s64	X1, X9
     174:				40a209a4	SET_FLAG.M.MTE1  	X9 <mmprobe$local+0x2>
     178:				40c209a4	WAIT_FLAG.M.MTE1  	X9 <mmprobe$local+0x2>
     17c:				40200017	JUMPCI 		#472 <mmprobe$local+0x1d8>
     180:				07100001	MOVI 		X8, #1
     184:				0000140e	CMP.EQ.s64	X1, X8
     188:				40200026	JUMPCI 		#544 <mmprobe$local+0x220>
     18c:				07100000	MOVI 		X8, #0
     190:				0000141e	CMP.NE.s64	X1, X8
     194:				40200033	JUMPCI 		#608 <mmprobe$local+0x260>
     198:				02924980	SIGNEXT.s32 	X9, X4
     19c:				07140001	MOVI 		X10, #1
     1a0:				0000952e	CMP.LT.s64	X9, X10
     1a4:				40200033	JUMPCI 		#624 <mmprobe$local+0x270>
     1a8:				00109407	MAX.s64  	X8, X9, X8
     1ac:				07120008	MOVI 		X9, #8
     1b0:				07140000	MOVI 		X10, #0
     1b4:				07530008	MOVK 		X9, #8, #1
     1b8:				07950808	MOVK 		X10, #2056, #2
     1bc:				07160000	MOVI 		X11, #0
     1c0:				08908001	SUBI 	X8, X8, #1
     1c4:				02988a00	ZEROEXT.u32 	X12, X8
     1c8:				0000c58e	CMP.EQ.s64	X12, X11
     1cc:				6c56b524	LOAD_L1_TO_L0A_2DV2.b16 	[X11], [X11], X10, X9, #0
     1d0:				40200024	JUMPCI 		#608 <mmprobe$local+0x260>
     1d4:				4000fffb	JUMPI 		#448 <mmprobe$local+0x1c0>
     1d8:				02924980	SIGNEXT.s32 	X9, X4
     1dc:				07140001	MOVI 		X10, #1
     1e0:				0000952e	CMP.LT.s64	X9, X10
     1e4:				40200023	JUMPCI 		#624 <mmprobe$local+0x270>
     1e8:				00109407	MAX.s64  	X8, X9, X8
     1ec:				07120008	MOVI 		X9, #8
     1f0:				07140000	MOVI 		X10, #0
     1f4:				07530008	MOVK 		X9, #8, #1
     1f8:				07950808	MOVK 		X10, #2056, #2
     1fc:				07160000	MOVI 		X11, #0
     200:				07188000	MOVI 		X12, #32768
     204:				08908001	SUBI 	X8, X8, #1
     208:				029a8a00	ZEROEXT.u32 	X13, X8
     20c:				0000d59e	CMP.NE.s64	X13, X11
     210:				6c56b524	LOAD_L1_TO_L0A_2DV2.b16 	[X11], [X11], X10, X9, #0
     214:				6c56c525	LOAD_L1_TO_L0B_2DV2.b16 	[X11], [X12], X10, X9, #0
     218:				4020fffb	JUMPCI 		#516 <mmprobe$local+0x204>
     21c:				40000011	JUMPI 		#608 <mmprobe$local+0x260>
     220:				02924980	SIGNEXT.s32 	X9, X4
     224:				0000942e	CMP.LT.s64	X9, X8
     228:				40200012	JUMPCI 		#624 <mmprobe$local+0x270>
     22c:				07100000	MOVI 		X8, #0
     230:				07140008	MOVI 		X10, #8
     234:				07160000	MOVI 		X11, #0
     238:				00129407	MAX.s64  	X9, X9, X8
     23c:				07550008	MOVK 		X10, #8, #1
     240:				07970808	MOVK 		X11, #2056, #2
     244:				07188000	MOVI 		X12, #32768
     248:				08929001	SUBI 	X9, X9, #1
     24c:				029a9a00	ZEROEXT.u32 	X13, X9
     250:				0000d40e	CMP.EQ.s64	X13, X8
     254:				6c50c5a9	LOAD_L1_TO_L0B_2DV2.b16 	[X8], [X12], X11, X10, #0
     258:				40200002	JUMPCI 		#608 <mmprobe$local+0x260>
     25c:				4000fffb	JUMPI 		#584 <mmprobe$local+0x248>
     260:				02901980	SIGNEXT.s32 	X8, X1
     264:				07120002	MOVI 		X9, #2
     268:				000084be	CMP.GT.s64	X8, X9
     26c:				40200008	JUMPCI 		#652 <mmprobe$local+0x28c>
     270:				07100000	MOVI 		X8, #0
     274:				07120080	MOVI 		X9, #128
     278:				07538008	MOVK 		X9, #32776, #1
     27c:				40a20d20	SET_FLAG.MTE1.M  	X8 <mmprobe$local+0x3>
     280:				07d38000	MOVK 		X9, #32768, #3
     284:				40c20d20	WAIT_FLAG.MTE1.M  	X8 <mmprobe$local+0x3>
     288:				f0d08424	MMAD.f162f32	[X8], [X8], [X8], X9
     28c:				08901004	SUBI 	X8, X1, #4
     290:				02908a00	ZEROEXT.u32 	X8, X8
     294:				07120002	MOVI 		X9, #2
     298:				004084ae	CMP.LT.u64	X8, X9
     29c:				40200002	JUMPCI 		#676 <mmprobe$local+0x2a4>
     2a0:				4000003d	JUMPI 		#916 <mmprobe$local+0x394>
     2a4:				07100005	MOVI 		X8, #5
     2a8:				07120000	MOVI 		X9, #0
     2ac:				0000141e	CMP.NE.s64	X1, X8
     2b0:				40a209a4	SET_FLAG.M.MTE1  	X9 <mmprobe$local+0x2>
     2b4:				40200003	JUMPCI 		#704 <mmprobe$local+0x2c0>
     2b8:				07100001	MOVI 		X8, #1
     2bc:				40a209a0	SET_FLAG.M.MTE1  	X8 <mmprobe$local+0x2>
     2c0:				02944980	SIGNEXT.s32 	X10, X4
     2c4:				07100001	MOVI 		X8, #1
     2c8:				0000a42e	CMP.LT.s64	X10, X8
     2cc:				4020002a	JUMPCI 		#884 <mmprobe$local+0x374>
     2d0:				0012a487	MAX.s64  	X9, X10, X9
     2d4:				07100000	MOVI 		X8, #0
     2d8:				07140008	MOVI 		X10, #8
     2dc:				07160000	MOVI 		X11, #0
     2e0:				07550008	MOVK 		X10, #8, #1
     2e4:				07970808	MOVK 		X11, #2056, #2
     2e8:				40c209a0	WAIT_FLAG.M.MTE1  	X8 <mmprobe$local+0x2>
     2ec:				07188000	MOVI 		X12, #32768
     2f0:				6c5085a8	LOAD_L1_TO_L0A_2DV2.b16 	[X8], [X8], X11, X10, #0
     2f4:				071a0080	MOVI 		X13, #128
     2f8:				6c50c5a9	LOAD_L1_TO_L0B_2DV2.b16 	[X8], [X12], X11, X10, #0
     2fc:				075b8008	MOVK 		X13, #32776, #1
     300:				40a20d20	SET_FLAG.MTE1.M  	X8 <mmprobe$local+0x3>
     304:				07db8000	MOVK 		X13, #32768, #3
     308:				40c20d20	WAIT_FLAG.MTE1.M  	X8 <mmprobe$local+0x3>
     30c:				f0d08434	MMAD.f162f32	[X8], [X8], [X8], X13
     310:				071a0001	MOVI 		X13, #1
     314:				0000968e	CMP.EQ.s64	X9, X13
     318:				40a209a0	SET_FLAG.M.MTE1  	X8 <mmprobe$local+0x2>
     31c:				40200016	JUMPCI 		#884 <mmprobe$local+0x374>
     320:				071e0080	MOVI 		X15, #128
     324:				071c0005	MOVI 		X14, #5
     328:				075f8008	MOVK 		X15, #32776, #1
     32c:				07200001	MOVI 		X16, #1
     330:				07100000	MOVI 		X8, #0
     334:				0000170e	CMP.EQ.s64	X1, X14
     338:				00e3068a	AND.b64  	X17, X16, X13
     33c:				00e31409	SEL.b64  	X17, X17, X8
     340:				02251800	MOV 		X18, X17
     344:				02e4020f	SHLI.b64 	X18, #15
     348:				40c209c4	WAIT_FLAG.M.MTE1  	X17 <mmprobe$local+0x2>
     34c:				6c6485a8	LOAD_L1_TO_L0A_2DV2.b16 	[X18], [X8], X11, X10, #0
     350:				6c64c5a9	LOAD_L1_TO_L0B_2DV2.b16 	[X18], [X12], X11, X10, #0
     354:				40a20d44	SET_FLAG.MTE1.M  	X17 <mmprobe$local+0x3>
     358:				40c20d44	WAIT_FLAG.MTE1.M  	X17 <mmprobe$local+0x3>
     35c:				08210001	ADDI 	X16, X16, #1
     360:				f0d1293c	MMAD.f162f32	[X8], [X18], [X18], X15
     364:				02a50a00	ZEROEXT.u32 	X18, X16
     368:				0000991e	CMP.NE.s64	X9, X18
     36c:				40a209c4	SET_FLAG.M.MTE1  	X17 <mmprobe$local+0x2>
     370:				4020fff1	JUMPCI 		#820 <mmprobe$local+0x334>
     374:				07120005	MOVI 		X9, #5
     378:				0000149e	CMP.NE.s64	X1, X9
     37c:				07120000	MOVI 		X9, #0
     380:				40c209a4	WAIT_FLAG.M.MTE1  	X9 <mmprobe$local+0x2>
     384:				4020001e	JUMPCI 		#1020 <mmprobe$local+0x3fc>
     388:				07020001	MOVI 		X1, #1
     38c:				40c20984	WAIT_FLAG.M.MTE1  	X1 <mmprobe$local+0x2>
     390:				400000c3	JUMPI 		#1692 <mmprobe$local+0x69c>
     394:				07120003	MOVI 		X9, #3
     398:				07100001	MOVI 		X8, #1
     39c:				0000149e	CMP.NE.s64	X1, X9
     3a0:				40200017	JUMPCI 		#1020 <mmprobe$local+0x3fc>
     3a4:				02924980	SIGNEXT.s32 	X9, X4
     3a8:				07100001	MOVI 		X8, #1
     3ac:				0000942e	CMP.LT.s64	X9, X8
     3b0:				402000bb	JUMPCI 		#1692 <mmprobe$local+0x69c>
     3b4:				07140000	MOVI 		X10, #0
     3b8:				07160080	MOVI 		X11, #128
     3bc:				00129507	MAX.s64  	X9, X9, X10
     3c0:				07578008	MOVK 		X11, #32776, #1
     3c4:				07d78000	MOVK 		X11, #32768, #3
     3c8:				0000940e	CMP.EQ.s64	X9, X8
     3cc:				f0d4a52c	MMAD.f162f32	[X10], [X10], [X10], X11
     3d0:				402000b3	JUMPCI 		#1692 <mmprobe$local+0x69c>
     3d4:				07140080	MOVI 		X10, #128
     3d8:				08929001	SUBI 	X9, X9, #1
     3dc:				07558008	MOVK 		X10, #32776, #1
     3e0:				07100000	MOVI 		X8, #0
     3e4:				08929001	SUBI 	X9, X9, #1
     3e8:				02969a00	ZEROEXT.u32 	X11, X9
     3ec:				0000b40e	CMP.EQ.s64	X11, X8
     3f0:				f0d08428	MMAD.f162f32	[X8], [X8], [X8], X10
     3f4:				40200002	JUMPCI 		#1020 <mmprobe$local+0x3fc>
     3f8:				4000fffb	JUMPI 		#996 <mmprobe$local+0x3e4>
     3fc:				08941006	SUBI 	X10, X1, #6
     400:				0294aa00	ZEROEXT.u32 	X10, X10
     404:				07160002	MOVI 		X11, #2
     408:				02129880	MOV		X9, BLOCKDIM
     40c:				0040a5be	CMP.GT.u64	X10, X11
     410:				4020005e	JUMPCI 		#1416 <mmprobe$local+0x588>
     414:				02964980	SIGNEXT.s32 	X11, X4
     418:				07140001	MOVI 		X10, #1
     41c:				0000b52e	CMP.LT.s64	X11, X10
     420:				40200040	JUMPCI 		#1312 <mmprobe$local+0x520>
     424:				071c0001	MOVI 		X14, #1
     428:				071e0001	MOVI 		X15, #1
     42c:				072c0010	MOVI 		X22, #16
     430:				07300080	MOVI 		X24, #128
     434:				07140000	MOVI 		X10, #0
     438:				02189800	MOV 		X12, X9
     43c:				07ddf000	MOVK 		X14, #61440, #3
     440:				075f0001	MOVK 		X15, #1, #1
     444:				07200000	MOVI 		X16, #0
     448:				07221000	MOVI 		X17, #4096
     44c:				07260000	MOVI 		X19, #0
     450:				072a0000	MOVI 		X21, #0
     454:				07ad0100	MOVK 		X22, #256, #2
     458:				072e8000	MOVI 		X23, #32768
     45c:				07718008	MOVK 		X24, #32776, #1
     460:				07320080	MOVI 		X25, #128
     464:				0016b507	MAX.s64  	X11, X11, X10
     468:				02d8020e	SHLI.b64 	X12, #14
     46c:				071a0007	MOVI 		X13, #7
     470:				021ce080	NEG.s64 	X14, X14
     474:				079f0080	MOVK 		X15, #128, #2
     478:				07a1f000	MOVK 		X16, #61440, #2
     47c:				07e30080	MOVK 		X17, #128, #3
     480:				07240080	MOVI 		X18, #128
     484:				07670002	MOVK 		X19, #2, #1
     488:				07280008	MOVI 		X20, #8
     48c:				07ebf000	MOVK 		X21, #61440, #3
     490:				07ed0400	MOVK 		X22, #1024, #3
     494:				07ef0080	MOVK 		X23, #128, #3
     498:				07f18000	MOVK 		X24, #32768, #3
     49c:				07738008	MOVK 		X25, #32776, #1
     4a0:				4000000c	JUMPI 		#1232 <mmprobe$local+0x4d0>
     4a4:				00f7a70a	AND.b64  	X27, X26, X14
     4a8:				02740290	SHRI.u64 	X26, #16
     4ac:				00f5a80a	AND.b64  	X26, X26, X16
     4b0:				02fef900	MOV		MTE2_NZ_PARA, X15
     4b4:				00f5a88b	OR.b64  	X26, X26, X17
     4b8:				6b27bd49	MOV_OUT_TO_L1_MULTI_ND2NZ.b16 	[X19], [X27], X26, X18
     4bc:				0814a001	ADDI 	X10, X10, #1
     4c0:				02b4aa00	ZEROEXT.u32 	X26, X10
     4c4:				0000bd1e	CMP.NE.s64	X11, X26
     4c8:				40200002	JUMPCI 		#1232 <mmprobe$local+0x4d0>
     4cc:				40000015	JUMPI 		#1312 <mmprobe$local+0x520>
     4d0:				00f4a10a	AND.b64  	X26, X10, X2
     4d4:				0034cd03	MUL.s64 	X26, X12, X26
     4d8:				0000169e	CMP.NE.s64	X1, X13
     4dc:				02b5a980	SIGNEXT.s32 	X26, X26
     4e0:				02f40201	SHLI.b64 	X26, #1
     4e4:				00347d01	ADD.s64 	X26, X7, X26
     4e8:				40200002	JUMPCI 		#1264 <mmprobe$local+0x4f0>
     4ec:				4000ffee	JUMPI 		#1188 <mmprobe$local+0x4a4>
     4f0:				00f7aa8a	AND.b64  	X27, X26, X21
     4f4:				00001a1e	CMP.NE.s64	X1, X20
     4f8:				00f5a70a	AND.b64  	X26, X26, X14
     4fc:				00f7bb0b	OR.b64  	X27, X27, X22
     500:				7427addd	MOV_OUT_TO_L1_ALIGN_V2.b16	[X19], [X26], X27, X23
     504:				4020ffee	JUMPCI 		#1212 <mmprobe$local+0x4bc>
     508:				02348a00	ZEROEXT.u8 	X26, X8
     50c:				07100000	MOVI 		X8, #0
     510:				0001a40e	CMP.EQ.s64	X26, X8
     514:				00f59c09	SEL.b64  	X26, X25, X24
     518:				f0d08468	MMAD.f162f32	[X8], [X8], [X8], X26
     51c:				4000ffe8	JUMPI 		#1212 <mmprobe$local+0x4bc>
     520:				070e0000	MOVI 		X7, #0
     524:				07140008	MOVI 		X10, #8
     528:				0000151e	CMP.NE.s64	X1, X10
     52c:				40a2119c	SET_FLAG.MTE2.MTE1  	X7 <mmprobe$local+0x4>
     530:				40c2119c	WAIT_FLAG.MTE2.MTE1  	X7 <mmprobe$local+0x4>
     534:				40200003	JUMPCI 		#1344 <mmprobe$local+0x540>
     538:				40a2099c	SET_FLAG.M.MTE1  	X7 <mmprobe$local+0x2>
     53c:				40c2099c	WAIT_FLAG.M.MTE1  	X7 <mmprobe$local+0x2>
     540:				07140008	MOVI 		X10, #8
     544:				07160000	MOVI 		X11, #0
     548:				07180000	MOVI 		X12, #0
     54c:				07550008	MOVK 		X10, #8, #1
     550:				07970808	MOVK 		X11, #2056, #2
     554:				07590002	MOVK 		X12, #2, #1
     558:				6c4ec5a8	LOAD_L1_TO_L0A_2DV2.b16 	[X7], [X12], X11, X10, #0
     55c:				02148a00	ZEROEXT.u8 	X10, X8
     560:				0000a38e	CMP.EQ.s64	X10, X7
     564:				07140080	MOVI 		X10, #128
     568:				07558008	MOVK 		X10, #32776, #1
     56c:				07160080	MOVI 		X11, #128
     570:				07d58000	MOVK 		X10, #32768, #3
     574:				07578008	MOVK 		X11, #32776, #1
     578:				40a20d1c	SET_FLAG.MTE1.M  	X7 <mmprobe$local+0x3>
     57c:				00d4b509	SEL.b64  	X10, X11, X10
     580:				40c20d1c	WAIT_FLAG.MTE1.M  	X7 <mmprobe$local+0x3>
     584:				f0ce73a8	MMAD.f162f32	[X7], [X7], [X7], X10
     588:				028e1980	SIGNEXT.s32 	X7, X1
     58c:				07140009	MOVI 		X10, #9
     590:				0000752e	CMP.LT.s64	X7, X10
     594:				40200042	JUMPCI 		#1692 <mmprobe$local+0x69c>
     598:				028e4980	SIGNEXT.s32 	X7, X4
     59c:				07080001	MOVI 		X4, #1
     5a0:				0000722e	CMP.LT.s64	X7, X4
     5a4:				40200031	JUMPCI 		#1640 <mmprobe$local+0x668>
     5a8:				07140000	MOVI 		X10, #0
     5ac:				07550008	MOVK 		X10, #8, #1
     5b0:				000a5501	ADD.s64 	X5, X5, X10
     5b4:				00ca530a	AND.b64  	X5, X5, X6
     5b8:				07160001	MOVI 		X11, #1
     5bc:				071a0800	MOVI 		X13, #2048
     5c0:				071e0080	MOVI 		X15, #128
     5c4:				02ca0202	SHLI.b64 	X5, #2
     5c8:				070c0000	MOVI 		X6, #0
     5cc:				07d7f000	MOVK 		X11, #61440, #3
     5d0:				07180080	MOVI 		X12, #128
     5d4:				075b0080	MOVK 		X13, #128, #1
     5d8:				071c0000	MOVI 		X14, #0
     5dc:				075f8008	MOVK 		X15, #32776, #1
     5e0:				07200080	MOVI 		X16, #128
     5e4:				000a0281	ADD.s64 	X5, X0, X5
     5e8:				000e7307	MAX.s64  	X7, X7, X6
     5ec:				02d2020e	SHLI.b64 	X9, #14
     5f0:				0714000a	MOVI 		X10, #10
     5f4:				0216b080	NEG.s64 	X11, X11
     5f8:				07990800	MOVK 		X12, #2048, #2
     5fc:				079b0080	MOVK 		X13, #128, #2
     600:				075d0001	MOVK 		X14, #1, #1
     604:				07df8000	MOVK 		X15, #32768, #3
     608:				07618008	MOVK 		X16, #32776, #1
     60c:				40000006	JUMPI 		#1572 <mmprobe$local+0x624>
     610:				080c6001	ADDI 	X6, X6, #1
     614:				02a26a00	ZEROEXT.u32 	X17, X6
     618:				0000789e	CMP.NE.s64	X7, X17
     61c:				40200002	JUMPCI 		#1572 <mmprobe$local+0x624>
     620:				40000012	JUMPI 		#1640 <mmprobe$local+0x668>
     624:				00e2610a	AND.b64  	X17, X6, X2
     628:				00229883	MUL.s64 	X17, X9, X17
     62c:				02c24900	MOV		LOOP3_PARA, X4
     630:				02a31a00	ZEROEXT.u32 	X17, X17
     634:				02e20202	SHLI.b64 	X17, #2
     638:				00225881	ADD.s64 	X17, X5, X17
     63c:				00e3158a	AND.b64  	X17, X17, X11
     640:				40e02800	BAR.F <mmprobe$local+0xa>
     644:				c222e6b0	FIX_L0C_TO_OUT.f32 	[X17], [X14], X13, X12
     648:				0000151e	CMP.NE.s64	X1, X10
     64c:				4020fff1	JUMPCI 		#1552 <mmprobe$local+0x610>
     650:				02228a00	ZEROEXT.u8 	X17, X8
     654:				07100000	MOVI 		X8, #0
     658:				0001140e	CMP.EQ.s64	X17, X8
     65c:				00e30789	SEL.b64  	X17, X16, X15
     660:				f0d08444	MMAD.f162f32	[X8], [X8], [X8], X17
     664:				4000ffeb	JUMPI 		#1552 <mmprobe$local+0x610>
     668:				07040009	MOVI 		X2, #9
     66c:				0000111e	CMP.NE.s64	X1, X2
     670:				4020000b	JUMPCI 		#1692 <mmprobe$local+0x69c>
     674:				02028a00	ZEROEXT.u8 	X1, X8
     678:				07040000	MOVI 		X2, #0
     67c:				0000110e	CMP.EQ.s64	X1, X2
     680:				07020080	MOVI 		X1, #128
     684:				07438008	MOVK 		X1, #32776, #1
     688:				07080080	MOVI 		X4, #128
     68c:				07c38000	MOVK 		X1, #32768, #3
     690:				07498008	MOVK 		X4, #32776, #1
     694:				00c24089	SEL.b64  	X1, X4, X1
     698:				f0c42104	MMAD.f162f32	[X2], [X2], [X2], X1
     69c:				07020000	MOVI 		X1, #0
     6a0:				40a24904	SET_FLAG.M.F  	X1 <mmprobe$local+0x2>
     6a4:				40c24904	WAIT_FLAG.M.F  	X1 <mmprobe$local+0x2>
     6a8:				07040001	MOVI 		X2, #1
     6ac:				02c22900	MOV		LOOP3_PARA, X2
     6b0:				07040001	MOVI 		X2, #1
     6b4:				02c60202	SHLI.b64 	X3, #2
     6b8:				07c5f000	MOVK 		X2, #61440, #3
     6bc:				00000181	ADD.s64 	X0, X0, X3
     6c0:				02042080	NEG.s64 	X2, X2
     6c4:				07060800	MOVI 		X3, #2048
     6c8:				00c0010a	AND.b64  	X0, X0, X2
     6cc:				07040080	MOVI 		X2, #128
     6d0:				07470080	MOVK 		X3, #128, #1
     6d4:				07850800	MOVK 		X2, #2048, #2
     6d8:				07870080	MOVK 		X3, #128, #2
     6dc:				40e02800	BAR.F <mmprobe$local+0xa>
     6e0:				c2001188	FIX_L0C_TO_OUT.f32 	[X0], [X1], X3, X2
     6e4:				41c00000	DSB 		#0 <mmprobe$local>
     6e8:				40300000	DCI
     6ec:				41600000	END
     6f0:				41400000	NOP
     6f4:				41400000	NOP
