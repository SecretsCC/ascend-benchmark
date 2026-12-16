
bridge.o:	file format elf64-hiipu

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
      44:				02044880	MOV		X2, PARA_BASE
      48:				07c50000	MOVK 		X2, #0, #3
      4c:				0c8020a0	LDP.b32 	X0, X1, [X2], #16
      50:				1cc42000	LD_IO.b64 		X2, [X2], #0, #0
      54:				02063880	MOV		X3, CTRL
      58:				070a0006	MOVI 		X5, #6
      5c:				02c65400	SBITSET0.b64  	X3, X5
      60:				070a0007	MOVI 		X5, #7
      64:				02c65400	SBITSET0.b64  	X3, X5
      68:				070a0008	MOVI 		X5, #8
      6c:				02c65400	SBITSET0.b64  	X3, X5
      70:				02063900	MOV		CTRL, X3
      74:				02063880	MOV		X3, CTRL
      78:				070a0038	MOVI 		X5, #56
      7c:				02c65400	SBITSET0.b64  	X3, X5
      80:				02063900	MOV		CTRL, X3
      84:				070a0000	MOVI 		X5, #0
      88:				02063880	MOV		X3, CTRL
      8c:				07cb0001	MOVK 		X5, #1, #3
      90:				00c6328a	AND.b64  	X3, X3, X5
      94:				070a0008	MOVI 		X5, #8
      98:				07cb1000	MOVK 		X5, #4096, #3
      9c:				00c6328b	OR.b64  	X3, X3, X5
      a0:				02063900	MOV		CTRL, X3
      a4:				07060000	MOVI 		X3, #0
      a8:				070a0001	MOVI 		X5, #1
      ac:				021a3900	MOV		PADDING, X3
      b0:				074b0020	MOVK 		X5, #32, #1
      b4:				02da5900	MOV		LOOP_SIZE_OUTTOL1, X5
      b8:				070a0024	MOVI 		X5, #36
      bc:				02b45900	MOV		ST_ATOMIC_CFG, X5
      c0:				070a0002	MOVI 		X5, #2
      c4:				02880980	SIGNEXT.s32 	X4, X0
      c8:				000042ae	CMP.LT.s64	X4, X5
      cc:				40200002	JUMPCI 		#212 <mmprobe_mix_aic$local+0xd4>
      d0:				40000017	JUMPI 		#300 <mmprobe_mix_aic$local+0x12c>
      d4:				07080001	MOVI 		X4, #1
      d8:				07c9f000	MOVK 		X4, #61440, #3
      dc:				070a0000	MOVI 		X5, #0
      e0:				02084080	NEG.s64 	X4, X4
      e4:				07cbf000	MOVK 		X5, #61440, #3
      e8:				00c8220a	AND.b64  	X4, X2, X4
      ec:				00c4228a	AND.b64  	X2, X2, X5
      f0:				070a0010	MOVI 		X5, #16
      f4:				078b0200	MOVK 		X5, #512, #2
      f8:				07cb0400	MOVK 		X5, #1024, #3
      fc:				00c4228b	OR.b64  	X2, X2, X5
     100:				070a0000	MOVI 		X5, #0
     104:				074b0001	MOVK 		X5, #1, #1
     108:				07cb0100	MOVK 		X5, #256, #3
     10c:				74064116	MOV_OUT_TO_L1_ALIGN_V2.b32	[X3], [X4], X2, X5
     110:				40e01800	BAR.ALL <mmprobe_mix_aic$local+0x6>
     114:				02821980	SIGNEXT.s32 	X1, X1
     118:				07040001	MOVI 		X2, #1
     11c:				0000112e	CMP.LT.s64	X1, X2
     120:				40200019	JUMPCI 		#388 <mmprobe_mix_aic$local+0x184>
     124:				00021187	MAX.s64  	X1, X1, X3
     128:				40000006	JUMPI 		#320 <mmprobe_mix_aic$local+0x140>
     12c:				07020001	MOVI 		X1, #1
     130:				42622804	WAIT_INTRA_BLOCK.F 	X1 <mmprobe_mix_aic$local+0xa>
     134:				07040011	MOVI 		X2, #17
     138:				42622808	WAIT_INTRA_BLOCK.F 	X2 <mmprobe_mix_aic$local+0xa>
     13c:				40e01800	BAR.ALL <mmprobe_mix_aic$local+0x6>
     140:				07060010	MOVI 		X3, #16
     144:				07080011	MOVI 		X4, #17
     148:				07040000	MOVI 		X2, #0
     14c:				07470400	MOVK 		X3, #1024, #1
     150:				07490400	MOVK 		X4, #1024, #1
     154:				070a8000	MOVI 		X5, #32768
     158:				40000006	JUMPI 		#368 <mmprobe_mix_aic$local+0x170>
     15c:				08821001	SUBI 	X1, X1, #1
     160:				028c1a00	ZEROEXT.u32 	X6, X1
     164:				0000611e	CMP.NE.s64	X6, X2
     168:				40200002	JUMPCI 		#368 <mmprobe_mix_aic$local+0x170>
     16c:				40000006	JUMPI 		#388 <mmprobe_mix_aic$local+0x184>
     170:				72042188	MOV_L1_TO_UB 	[X2], [X2], X3
     174:				0000010e	CMP.EQ.s64	X0, X2
     178:				4020fff9	JUMPCI 		#348 <mmprobe_mix_aic$local+0x15c>
     17c:				72045208	MOV_L1_TO_UB 	[X2], [X5], X4
     180:				4000fff7	JUMPI 		#348 <mmprobe_mix_aic$local+0x15c>
     184:				07020000	MOVI 		X1, #0
     188:				0000009e	CMP.NE.s64	X0, X1
     18c:				40200005	JUMPCI 		#416 <mmprobe_mix_aic$local+0x1a0>
     190:				07000011	MOVI 		X0, #17
     194:				07410400	MOVK 		X0, #1024, #1
     198:				07048000	MOVI 		X2, #32768
     19c:				72022008	MOV_L1_TO_UB 	[X1], [X2], X0
     1a0:				40e01800	BAR.ALL <mmprobe_mix_aic$local+0x6>
     1a4:				07000002	MOVI 		X0, #2
     1a8:				42422800	SET_INTRA_BLOCK.F 	X0 <mmprobe_mix_aic$local+0xa>
     1ac:				07000012	MOVI 		X0, #18
     1b0:				42422800	SET_INTRA_BLOCK.F 	X0 <mmprobe_mix_aic$local+0xa>
     1b4:				41c00000	DSB 		#0 <mmprobe_mix_aic$local>
     1b8:				40300000	DCI
     1bc:				41600000	END
     1c0:				41400000	NOP
     1c4:				41400000	NOP

00000000000001c8 <mmprobe_mix_aiv$local>:
     1c8:				02004880	MOV		X0, PARA_BASE
     1cc:				07c10000	MOVK 		X0, #0, #3
     1d0:				08c00000	DC_PRELOADI	[X0], #0
     1d4:				073afea0	MOVI 		X29, #65184
     1d8:				077b000f	MOVK 		X29, #15, #1
     1dc:				029e3880	MOV		X15, SYS_VA_BASE
     1e0:				02224880	MOV		X17, PARA_BASE
     1e4:				003bd781	ADD.s64 	X29, X29, X15
     1e8:				021f0880	MOV		X15, COREID
     1ec:				07207fff	MOVI 		X16, #32767
     1f0:				026202b4	SHRI.u64 	X17, #52
     1f4:				00def80a	AND.b64  	X15, X15, X16
     1f8:				08231002	ADDI 	X17, X17, #2
     1fc:				02e2020e	SHLI.b64 	X17, #14
     200:				081ef001	ADDI 	X15, X15, #1
     204:				003af884	MADD.s64 	X29, X15, X17
     208:				083dd788	ADDI 	X30, X29, #1928
     20c:				02064880	MOV		X3, PARA_BASE
     210:				07c70000	MOVK 		X3, #0, #3
     214:				0c823120	LDP.b32 	X1, X2, [X3], #16
     218:				0cca3000	LDP.b64 	X5, X0, [X3], #0
     21c:				02063880	MOV		X3, CTRL
     220:				07080006	MOVI 		X4, #6
     224:				02c64400	SBITSET0.b64  	X3, X4
     228:				07080007	MOVI 		X4, #7
     22c:				02c64400	SBITSET0.b64  	X3, X4
     230:				07080008	MOVI 		X4, #8
     234:				02c64400	SBITSET0.b64  	X3, X4
     238:				02063900	MOV		CTRL, X3
     23c:				02063880	MOV		X3, CTRL
     240:				07080038	MOVI 		X4, #56
     244:				02c64400	SBITSET0.b64  	X3, X4
     248:				02063900	MOV		CTRL, X3
     24c:				07080000	MOVI 		X4, #0
     250:				02063880	MOV		X3, CTRL
     254:				07c90001	MOVK 		X4, #1, #3
     258:				00c6320a	AND.b64  	X3, X3, X4
     25c:				07080008	MOVI 		X4, #8
     260:				07c91000	MOVK 		X4, #4096, #3
     264:				00c6320b	OR.b64  	X3, X3, X4
     268:				02063900	MOV		CTRL, X3
     26c:				07060001	MOVI 		X3, #1
     270:				02063080	NEG.s64 	X3, X3
     274:				15c30033	MOVEMASK 	MASK[1], X3 <mmprobe_mix_aic$local+0x1>
     278:				15c30013	MOVEMASK 	MASK[0], X3 <mmprobe_mix_aic$local>
     27c:				07060001	MOVI 		X3, #1
     280:				07470020	MOVK 		X3, #32, #1
     284:				02e03900	MOV		LOOP_SIZE_UBTOOUT, X3
     288:				02d23900	MOV		LOOP_SIZE_OUTTOUB, X3
     28c:				07060024	MOVI 		X3, #36
     290:				02b43900	MOV		ST_ATOMIC_CFG, X3
     294:				02061880	MOV		X3, BLOCKID
     298:				028df880	MOV		X6, SUBBLOCKDIM
     29c:				07080002	MOVI 		X4, #2
     2a0:				02863980	SIGNEXT.s32 	X3, X3
     2a4:				02ce0880	MOV		X7, SUBBLOCKID
     2a8:				02901980	SIGNEXT.s32 	X8, X1
     2ac:				0000822e	CMP.LT.s64	X8, X4
     2b0:				40200031	JUMPCI 		#884 <mmprobe_mix_aiv$local+0x1ac>
     2b4:				000c3303	MUL.s64 	X6, X3, X6
     2b8:				07140001	MOVI 		X10, #1
     2bc:				000e6381	ADD.s64 	X7, X6, X7
     2c0:				020c7800	MOV 		X6, X7
     2c4:				024c02bf	SHRI.u64 	X6, #63
     2c8:				00107301	ADD.s64 	X8, X7, X6
     2cc:				070c0000	MOVI 		X6, #0
     2d0:				02d06400	SBITSET0.b64  	X8, X6
     2d4:				000e7402	SUB.s64 	X7, X7, X8
     2d8:				02927a00	ZEROEXT.u32 	X9, X7
     2dc:				02ce020d	SHLI.b64 	X7, #13
     2e0:				028e7980	SIGNEXT.s32 	X7, X7
     2e4:				02ce0202	SHLI.b64 	X7, #2
     2e8:				07100000	MOVI 		X8, #0
     2ec:				07d5f000	MOVK 		X10, #61440, #3
     2f0:				000a5381	ADD.s64 	X5, X5, X7
     2f4:				07d1f000	MOVK 		X8, #61440, #3
     2f8:				0214a080	NEG.s64 	X10, X10
     2fc:				00d0540a	AND.b64  	X8, X5, X8
     300:				00d4550a	AND.b64  	X10, X5, X10
     304:				070a0010	MOVI 		X5, #16
     308:				078b0100	MOVK 		X5, #256, #2
     30c:				07cb0400	MOVK 		X5, #1024, #3
     310:				00d0828b	OR.b64  	X8, X8, X5
     314:				07168000	MOVI 		X11, #32768
     318:				070a0000	MOVI 		X5, #0
     31c:				07d70080	MOVK 		X11, #128, #3
     320:				074b0001	MOVK 		X5, #1, #1
     324:				748aa42e	MOV_OUT_TO_UB_ALIGN_V2.b32	[X5], [X10], X8, X11
     328:				40e01800	BAR.ALL <mmprobe_mix_aic$local+0x6>
     32c:				07100001	MOVI 		X8, #1
     330:				02842980	SIGNEXT.s32 	X2, X2
     334:				0000940e	CMP.EQ.s64	X9, X8
     338:				00042307	MAX.s64  	X2, X2, X6
     33c:				00d28109	SEL.b64  	X9, X8, X2
     340:				0000120e	CMP.EQ.s64	X1, X4
     344:				00c29109	SEL.b64  	X1, X9, X2
     348:				0000130e	CMP.EQ.s64	X1, X6
     34c:				40200008	JUMPCI 		#876 <mmprobe_mix_aiv$local+0x1a4>
     350:				07040010	MOVI 		X2, #16
     354:				07450400	MOVK 		X2, #1024, #1
     358:				708e5120	MOV_UB_TO_L1 	[X7], [X5], X2
     35c:				08821001	SUBI 	X1, X1, #1
     360:				02921a00	ZEROEXT.u32 	X9, X1
     364:				0000931e	CMP.NE.s64	X9, X6
     368:				4020fffc	JUMPCI 		#856 <mmprobe_mix_aiv$local+0x190>
     36c:				40e01800	BAR.ALL <mmprobe_mix_aic$local+0x6>
     370:				42421420	SET_INTRA_BLOCK.MTE3 	X8 <mmprobe_mix_aic$local+0x5>
     374:				42621410	WAIT_INTRA_BLOCK.MTE3 	X4 <mmprobe_mix_aic$local+0x5>
     378:				0283f880	MOV		X1, SUBBLOCKDIM
     37c:				00021183	MUL.s64 	X1, X1, X3
     380:				02c40880	MOV		X2, SUBBLOCKID
     384:				00021101	ADD.s64 	X1, X1, X2
     388:				02c2020f	SHLI.b64 	X1, #15
     38c:				00000081	ADD.s64 	X0, X0, X1
     390:				07020001	MOVI 		X1, #1
     394:				07c3f000	MOVK 		X1, #61440, #3
     398:				07040000	MOVI 		X2, #0
     39c:				02021080	NEG.s64 	X1, X1
     3a0:				07c5f000	MOVK 		X2, #61440, #3
     3a4:				00c2008a	AND.b64  	X1, X0, X1
     3a8:				00c0010a	AND.b64  	X0, X0, X2
     3ac:				07040010	MOVI 		X2, #16
     3b0:				07850100	MOVK 		X2, #256, #2
     3b4:				00c0010b	OR.b64  	X0, X0, X2
     3b8:				07048000	MOVI 		X2, #32768
     3bc:				07c50080	MOVK 		X2, #128, #3
     3c0:				07060000	MOVI 		X3, #0
     3c4:				74c23008	MOV_UB_TO_OUT_ALIGN_V2	[X1], [X3], X0, X2
     3c8:				41c00000	DSB 		#0 <mmprobe_mix_aic$local>
     3cc:				40300000	DCI
     3d0:				41600000	END
     3d4:				41400000	NOP
