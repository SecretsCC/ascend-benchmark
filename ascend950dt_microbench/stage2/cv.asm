
cv.o:	file format elf64-hiipu

Disassembly of section .text:

0000000000000000 <mmprobe_mix_aic$local>:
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
      4c:				0c820120	LDP.b32 	X1, X2, [X0], #16
      50:				0cc80000	LDP.b64 	X4, X0, [X0], #0
      54:				02063880	MOV		X3, CTRL
      58:				070c0006	MOVI 		X6, #6
      5c:				02c66400	SBITSET0.b64  	X3, X6
      60:				070c0007	MOVI 		X6, #7
      64:				02c66400	SBITSET0.b64  	X3, X6
      68:				070c0008	MOVI 		X6, #8
      6c:				02c66400	SBITSET0.b64  	X3, X6
      70:				02063900	MOV		CTRL, X3
      74:				02063880	MOV		X3, CTRL
      78:				070c0038	MOVI 		X6, #56
      7c:				02c66400	SBITSET0.b64  	X3, X6
      80:				02063900	MOV		CTRL, X3
      84:				070c0000	MOVI 		X6, #0
      88:				02063880	MOV		X3, CTRL
      8c:				07cd0001	MOVK 		X6, #1, #3
      90:				00c6330a	AND.b64  	X3, X3, X6
      94:				070c0008	MOVI 		X6, #8
      98:				07cd1000	MOVK 		X6, #4096, #3
      9c:				00c6330b	OR.b64  	X3, X3, X6
      a0:				02063900	MOV		CTRL, X3
      a4:				07060000	MOVI 		X3, #0
      a8:				070c0001	MOVI 		X6, #1
      ac:				021a3900	MOV		PADDING, X3
      b0:				074d0020	MOVK 		X6, #32, #1
      b4:				02da6900	MOV		LOOP_SIZE_OUTTOL1, X6
      b8:				070c0024	MOVI 		X6, #36
      bc:				02b46900	MOV		ST_ATOMIC_CFG, X6
      c0:				070c0001	MOVI 		X6, #1
      c4:				07cdf000	MOVK 		X6, #61440, #3
      c8:				070e0000	MOVI 		X7, #0
      cc:				020c6080	NEG.s64 	X6, X6
      d0:				07cff000	MOVK 		X7, #61440, #3
      d4:				028a2980	SIGNEXT.s32 	X5, X2
      d8:				00cc430a	AND.b64  	X6, X4, X6
      dc:				00c8438a	AND.b64  	X4, X4, X7
      e0:				070e0010	MOVI 		X7, #16
      e4:				078f0100	MOVK 		X7, #256, #2
      e8:				07cf0400	MOVK 		X7, #1024, #3
      ec:				00c8438b	OR.b64  	X4, X4, X7
      f0:				070e8000	MOVI 		X7, #32768
      f4:				07cf0080	MOVK 		X7, #128, #3
      f8:				7406621d	MOV_OUT_TO_L1_ALIGN_V2.b16	[X3], [X6], X4, X7
      fc:				07080008	MOVI 		X4, #8
     100:				070c0000	MOVI 		X6, #0
     104:				40a2118c	SET_FLAG.MTE2.MTE1  	X3 <mmprobe_mix_aic$local+0x4>
     108:				07490008	MOVK 		X4, #8, #1
     10c:				078d0808	MOVK 		X6, #2056, #2
     110:				40c2118c	WAIT_FLAG.MTE2.MTE1  	X3 <mmprobe_mix_aic$local+0x4>
     114:				6c463310	LOAD_L1_TO_L0A_2DV2.b16 	[X3], [X3], X6, X4, #0
     118:				6c463311	LOAD_L1_TO_L0B_2DV2.b16 	[X3], [X3], X6, X4, #0
     11c:				07080080	MOVI 		X4, #128
     120:				07498008	MOVK 		X4, #32776, #1
     124:				40a20d0c	SET_FLAG.MTE1.M  	X3 <mmprobe_mix_aic$local+0x3>
     128:				07c98000	MOVK 		X4, #32768, #3
     12c:				40c20d0c	WAIT_FLAG.MTE1.M  	X3 <mmprobe_mix_aic$local+0x3>
     130:				f0c63190	MMAD.f162f32	[X3], [X3], [X3], X4
     134:				07080001	MOVI 		X4, #1
     138:				0000522e	CMP.LT.s64	X5, X4
     13c:				40a2490c	SET_FLAG.M.F  	X3 <mmprobe_mix_aic$local+0x2>
     140:				40c2490c	WAIT_FLAG.M.F  	X3 <mmprobe_mix_aic$local+0x2>
     144:				40200023	JUMPCI 		#464 <mmprobe_mix_aic$local+0x1d0>
     148:				070e0080	MOVI 		X7, #128
     14c:				07100800	MOVI 		X8, #2048
     150:				074f0001	MOVK 		X7, #1, #1
     154:				07510080	MOVK 		X8, #128, #1
     158:				070a0002	MOVI 		X5, #2
     15c:				070c0003	MOVI 		X6, #3
     160:				078f0800	MOVK 		X7, #2048, #2
     164:				07910080	MOVK 		X8, #128, #2
     168:				07120010	MOVI 		X9, #16
     16c:				07140011	MOVI 		X10, #17
     170:				4000000a	JUMPI 		#408 <mmprobe_mix_aic$local+0x198>
     174:				4242280c	SET_INTRA_BLOCK.F 	X3 <mmprobe_mix_aic$local+0xa>
     178:				42422824	SET_INTRA_BLOCK.F 	X9 <mmprobe_mix_aic$local+0xa>
     17c:				42622810	WAIT_INTRA_BLOCK.F 	X4 <mmprobe_mix_aic$local+0xa>
     180:				42622828	WAIT_INTRA_BLOCK.F 	X10 <mmprobe_mix_aic$local+0xa>
     184:				08842001	SUBI 	X2, X2, #1
     188:				02962a00	ZEROEXT.u32 	X11, X2
     18c:				0000b19e	CMP.NE.s64	X11, X3
     190:				40200002	JUMPCI 		#408 <mmprobe_mix_aic$local+0x198>
     194:				4000000f	JUMPI 		#464 <mmprobe_mix_aic$local+0x1d0>
     198:				08961002	SUBI 	X11, X1, #2
     19c:				0296ba00	ZEROEXT.u32 	X11, X11
     1a0:				0040b2ae	CMP.LT.u64	X11, X5
     1a4:				40200002	JUMPCI 		#428 <mmprobe_mix_aic$local+0x1ac>
     1a8:				40000007	JUMPI 		#452 <mmprobe_mix_aic$local+0x1c4>
     1ac:				02c24900	MOV		LOOP3_PARA, X4
     1b0:				40e02800	BAR.F <mmprobe_mix_aic$local+0xa>
     1b4:				c106341c	FIX_L0C_TO_UB.f32 	[X3], [X3], X8, X7
     1b8:				0000131e	CMP.NE.s64	X1, X6
     1bc:				4020fff2	JUMPCI 		#388 <mmprobe_mix_aic$local+0x184>
     1c0:				4000ffed	JUMPI 		#372 <mmprobe_mix_aic$local+0x174>
     1c4:				0000120e	CMP.EQ.s64	X1, X4
     1c8:				4020ffeb	JUMPCI 		#372 <mmprobe_mix_aic$local+0x174>
     1cc:				4000ffee	JUMPI 		#388 <mmprobe_mix_aic$local+0x184>
     1d0:				0704fffe	MOVI 		X2, #65534
     1d4:				0745ffff	MOVK 		X2, #65535, #1
     1d8:				00c4110a	AND.b64  	X2, X1, X2
     1dc:				07020002	MOVI 		X1, #2
     1e0:				0000209e	CMP.NE.s64	X2, X1
     1e4:				40200004	JUMPCI 		#500 <mmprobe_mix_aic$local+0x1f4>
     1e8:				42422804	SET_INTRA_BLOCK.F 	X1 <mmprobe_mix_aic$local+0xa>
     1ec:				07020012	MOVI 		X1, #18
     1f0:				42422804	SET_INTRA_BLOCK.F 	X1 <mmprobe_mix_aic$local+0xa>
     1f4:				07020001	MOVI 		X1, #1
     1f8:				02c21900	MOV		LOOP3_PARA, X1
     1fc:				02021880	MOV		X1, BLOCKID
     200:				02c20220	SHLI.b64 	X1, #32
     204:				02020290	SHRI.s64 	X1, #16
     208:				00000081	ADD.s64 	X0, X0, X1
     20c:				07020001	MOVI 		X1, #1
     210:				07c3f000	MOVK 		X1, #61440, #3
     214:				02021080	NEG.s64 	X1, X1
     218:				07040800	MOVI 		X2, #2048
     21c:				00c0008a	AND.b64  	X0, X0, X1
     220:				07020080	MOVI 		X1, #128
     224:				07450080	MOVK 		X2, #128, #1
     228:				07830800	MOVK 		X1, #2048, #2
     22c:				07850080	MOVK 		X2, #128, #2
     230:				07060000	MOVI 		X3, #0
     234:				40e02800	BAR.F <mmprobe_mix_aic$local+0xa>
     238:				c2003104	FIX_L0C_TO_OUT.f32 	[X0], [X3], X2, X1
     23c:				41c00000	DSB 		#0 <mmprobe_mix_aic$local>
     240:				40300000	DCI
     244:				41600000	END
     248:				41400000	NOP
     24c:				41400000	NOP

0000000000000250 <mmprobe_mix_aiv$local>:
     250:				02004880	MOV		X0, PARA_BASE
     254:				07c10000	MOVK 		X0, #0, #3
     258:				08c00000	DC_PRELOADI	[X0], #0
     25c:				073afea0	MOVI 		X29, #65184
     260:				077b000f	MOVK 		X29, #15, #1
     264:				029e3880	MOV		X15, SYS_VA_BASE
     268:				02224880	MOV		X17, PARA_BASE
     26c:				003bd781	ADD.s64 	X29, X29, X15
     270:				021f0880	MOV		X15, COREID
     274:				07207fff	MOVI 		X16, #32767
     278:				026202b4	SHRI.u64 	X17, #52
     27c:				00def80a	AND.b64  	X15, X15, X16
     280:				08231002	ADDI 	X17, X17, #2
     284:				02e2020e	SHLI.b64 	X17, #14
     288:				081ef001	ADDI 	X15, X15, #1
     28c:				003af884	MADD.s64 	X29, X15, X17
     290:				083dd788	ADDI 	X30, X29, #1928
     294:				02024880	MOV		X1, PARA_BASE
     298:				07c30000	MOVK 		X1, #0, #3
     29c:				0c8412a0	LDP.b32 	X2, X5, [X1], #16
     2a0:				0cc21000	LDP.b64 	X1, X0, [X1], #0
     2a4:				02063880	MOV		X3, CTRL
     2a8:				07080006	MOVI 		X4, #6
     2ac:				02c64400	SBITSET0.b64  	X3, X4
     2b0:				07080007	MOVI 		X4, #7
     2b4:				02c64400	SBITSET0.b64  	X3, X4
     2b8:				07080008	MOVI 		X4, #8
     2bc:				02c64400	SBITSET0.b64  	X3, X4
     2c0:				02063900	MOV		CTRL, X3
     2c4:				02063880	MOV		X3, CTRL
     2c8:				07080038	MOVI 		X4, #56
     2cc:				02c64400	SBITSET0.b64  	X3, X4
     2d0:				02063900	MOV		CTRL, X3
     2d4:				07080000	MOVI 		X4, #0
     2d8:				02063880	MOV		X3, CTRL
     2dc:				07c90001	MOVK 		X4, #1, #3
     2e0:				00c6320a	AND.b64  	X3, X3, X4
     2e4:				07080008	MOVI 		X4, #8
     2e8:				07c91000	MOVK 		X4, #4096, #3
     2ec:				00c6320b	OR.b64  	X3, X3, X4
     2f0:				02063900	MOV		CTRL, X3
     2f4:				07060001	MOVI 		X3, #1
     2f8:				02063080	NEG.s64 	X3, X3
     2fc:				15c30033	MOVEMASK 	MASK[1], X3 <mmprobe_mix_aic$local+0x1>
     300:				15c30013	MOVEMASK 	MASK[0], X3 <mmprobe_mix_aic$local>
     304:				07060001	MOVI 		X3, #1
     308:				07470020	MOVK 		X3, #32, #1
     30c:				02e03900	MOV		LOOP_SIZE_UBTOOUT, X3
     310:				02d23900	MOV		LOOP_SIZE_OUTTOUB, X3
     314:				07060024	MOVI 		X3, #36
     318:				02b43900	MOV		ST_ATOMIC_CFG, X3
     31c:				0287f880	MOV		X3, SUBBLOCKDIM
     320:				070e0002	MOVI 		X7, #2
     324:				02c80880	MOV		X4, SUBBLOCKID
     328:				028c2980	SIGNEXT.s32 	X6, X2
     32c:				000063ae	CMP.LT.s64	X6, X7
     330:				40200002	JUMPCI 		#824 <mmprobe_mix_aiv$local+0xe8>
     334:				40000005	JUMPI 		#840 <mmprobe_mix_aiv$local+0xf8>
     338:				070c0001	MOVI 		X6, #1
     33c:				0000231e	CMP.NE.s64	X2, X6
     340:				4020001d	JUMPCI 		#948 <mmprobe_mix_aiv$local+0x164>
     344:				40000007	JUMPI 		#864 <mmprobe_mix_aiv$local+0x110>
     348:				070e0003	MOVI 		X7, #3
     34c:				000063ae	CMP.LT.s64	X6, X7
     350:				40200016	JUMPCI 		#936 <mmprobe_mix_aiv$local+0x158>
     354:				0000238e	CMP.EQ.s64	X2, X7
     358:				40200002	JUMPCI 		#864 <mmprobe_mix_aiv$local+0x110>
     35c:				40000016	JUMPI 		#948 <mmprobe_mix_aiv$local+0x164>
     360:				028e5980	SIGNEXT.s32 	X7, X5
     364:				070a0001	MOVI 		X5, #1
     368:				000072ae	CMP.LT.s64	X7, X5
     36c:				40200009	JUMPCI 		#912 <mmprobe_mix_aiv$local+0x140>
     370:				070c0000	MOVI 		X6, #0
     374:				000e7307	MAX.s64  	X7, X7, X6
     378:				088e7001	SUBI 	X7, X7, #1
     37c:				42621418	WAIT_INTRA_BLOCK.MTE3 	X6 <mmprobe_mix_aic$local+0x5>
     380:				02907a00	ZEROEXT.u32 	X8, X7
     384:				42421414	SET_INTRA_BLOCK.MTE3 	X5 <mmprobe_mix_aic$local+0x5>
     388:				0000831e	CMP.NE.s64	X8, X6
     38c:				4020fffb	JUMPCI 		#888 <mmprobe_mix_aiv$local+0x128>
     390:				070afffe	MOVI 		X5, #65534
     394:				074bffff	MOVK 		X5, #65535, #1
     398:				00c4228a	AND.b64  	X2, X2, X5
     39c:				070a0002	MOVI 		X5, #2
     3a0:				0000229e	CMP.NE.s64	X2, X5
     3a4:				40200004	JUMPCI 		#948 <mmprobe_mix_aiv$local+0x164>
     3a8:				07020002	MOVI 		X1, #2
     3ac:				42621404	WAIT_INTRA_BLOCK.MTE3 	X1 <mmprobe_mix_aic$local+0x5>
     3b0:				40000012	JUMPI 		#1016 <mmprobe_mix_aiv$local+0x1a8>
     3b4:				07040001	MOVI 		X2, #1
     3b8:				07c5f000	MOVK 		X2, #61440, #3
     3bc:				070a0000	MOVI 		X5, #0
     3c0:				02042080	NEG.s64 	X2, X2
     3c4:				07cbf000	MOVK 		X5, #61440, #3
     3c8:				00c4110a	AND.b64  	X2, X1, X2
     3cc:				00c2128a	AND.b64  	X1, X1, X5
     3d0:				070a0010	MOVI 		X5, #16
     3d4:				078b0100	MOVK 		X5, #256, #2
     3d8:				07cb0400	MOVK 		X5, #1024, #3
     3dc:				00c2128b	OR.b64  	X1, X1, X5
     3e0:				070a8000	MOVI 		X5, #32768
     3e4:				07cb0080	MOVK 		X5, #128, #3
     3e8:				070c0000	MOVI 		X6, #0
     3ec:				748c2096	MOV_OUT_TO_UB_ALIGN_V2.b32	[X6], [X2], X1, X5
     3f0:				40a21298	SET_FLAG.MTE2.MTE3  	X6 <mmprobe_mix_aic$local+0x4>
     3f4:				40c21298	WAIT_FLAG.MTE2.MTE3  	X6 <mmprobe_mix_aic$local+0x4>
     3f8:				02021880	MOV		X1, BLOCKID
     3fc:				02821980	SIGNEXT.s32 	X1, X1
     400:				00021183	MUL.s64 	X1, X1, X3
     404:				07040000	MOVI 		X2, #0
     408:				00021201	ADD.s64 	X1, X1, X4
     40c:				02c2020f	SHLI.b64 	X1, #15
     410:				00000081	ADD.s64 	X0, X0, X1
     414:				07020000	MOVI 		X1, #0
     418:				07430020	MOVK 		X1, #32, #1
     41c:				00000081	ADD.s64 	X0, X0, X1
     420:				07020001	MOVI 		X1, #1
     424:				07c3f000	MOVK 		X1, #61440, #3
     428:				02021080	NEG.s64 	X1, X1
     42c:				07c5f000	MOVK 		X2, #61440, #3
     430:				00c2008a	AND.b64  	X1, X0, X1
     434:				00c0010a	AND.b64  	X0, X0, X2
     438:				07040010	MOVI 		X2, #16
     43c:				07850100	MOVK 		X2, #256, #2
     440:				00c0010b	OR.b64  	X0, X0, X2
     444:				07048000	MOVI 		X2, #32768
     448:				07c50080	MOVK 		X2, #128, #3
     44c:				07060000	MOVI 		X3, #0
     450:				74c23008	MOV_UB_TO_OUT_ALIGN_V2	[X1], [X3], X0, X2
     454:				41c00000	DSB 		#0 <mmprobe_mix_aic$local>
     458:				40300000	DCI
     45c:				41600000	END
     460:				41400000	NOP
     464:				41400000	NOP
