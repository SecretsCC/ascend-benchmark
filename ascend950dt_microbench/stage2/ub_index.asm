
ub_index.o:	file format elf64-hiipu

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
      40:				083dd788	ADDI 	X30, X29, #1928
      44:				02004880	MOV		X0, PARA_BASE
      48:				07c10000	MOVK 		X0, #0, #3
      4c:				0cc60080	LDP.b64 	X3, X1, [X0], #0
      50:				0c8c0220	LDP.b32 	X6, X4, [X0], #16
      54:				02003880	MOV		X0, CTRL
      58:				07040006	MOVI 		X2, #6
      5c:				02c02400	SBITSET0.b64  	X0, X2
      60:				07040007	MOVI 		X2, #7
      64:				02c02400	SBITSET0.b64  	X0, X2
      68:				07040008	MOVI 		X2, #8
      6c:				02c02400	SBITSET0.b64  	X0, X2
      70:				02060900	MOV		CTRL, X0
      74:				02003880	MOV		X0, CTRL
      78:				07040038	MOVI 		X2, #56
      7c:				02c02400	SBITSET0.b64  	X0, X2
      80:				02060900	MOV		CTRL, X0
      84:				070a0000	MOVI 		X5, #0
      88:				02003880	MOV		X0, CTRL
      8c:				07cb0001	MOVK 		X5, #1, #3
      90:				07040008	MOVI 		X2, #8
      94:				00c0028a	AND.b64  	X0, X0, X5
      98:				07c51000	MOVK 		X2, #4096, #3
      9c:				00c0010b	OR.b64  	X0, X0, X2
      a0:				02060900	MOV		CTRL, X0
      a4:				07000001	MOVI 		X0, #1
      a8:				02000080	NEG.s64 	X0, X0
      ac:				15c00033	MOVEMASK 	MASK[1], X0 <micro$local+0x1>
      b0:				15c00013	MOVEMASK 	MASK[0], X0 <micro$local>
      b4:				07000001	MOVI 		X0, #1
      b8:				07410020	MOVK 		X0, #32, #1
      bc:				02e00900	MOV		LOOP_SIZE_UBTOOUT, X0
      c0:				02d20900	MOV		LOOP_SIZE_OUTTOUB, X0
      c4:				07000024	MOVI 		X0, #36
      c8:				02b40900	MOV		ST_ATOMIC_CFG, X0
      cc:				02041880	MOV		X2, BLOCKID
      d0:				02842980	SIGNEXT.s32 	X2, X2
      d4:				0291f880	MOV		X8, SUBBLOCKDIM
      d8:				00042403	MUL.s64 	X2, X2, X8
      dc:				02d00880	MOV		X8, SUBBLOCKID
      e0:				00042401	ADD.s64 	X2, X2, X8
      e4:				07000001	MOVI 		X0, #1
      e8:				02c4020e	SHLI.b64 	X2, #14
      ec:				07c1f000	MOVK 		X0, #61440, #3
      f0:				07100010	MOVI 		X8, #16
      f4:				02000080	NEG.s64 	X0, X0
      f8:				07910092	MOVK 		X8, #146, #2
      fc:				07d10400	MOVK 		X8, #1024, #3
     100:				07124900	MOVI 		X9, #18688
     104:				07d30049	MOVK 		X9, #73, #3
     108:				00021101	ADD.s64 	X1, X1, X2
     10c:				07040000	MOVI 		X2, #0
     110:				07c5f000	MOVK 		X2, #61440, #3
     114:				00ce300a	AND.b64  	X7, X3, X0
     118:				00c6310a	AND.b64  	X3, X3, X2
     11c:				00d0340b	OR.b64  	X8, X3, X8
     120:				07060000	MOVI 		X3, #0
     124:				00c0100a	AND.b64  	X0, X1, X0
     128:				74867426	MOV_OUT_TO_UB_ALIGN_V2.b32	[X3], [X7], X8, X9
     12c:				0000618e	CMP.EQ.s64	X6, X3
     130:				40a2108c	SET_FLAG.MTE2.V  	X3 <micro$local+0x4>
     134:				15c32000	WAIT_FLAG_V.MTE2 	X3 <micro$local+0x4>
     138:				40200040	JUMPCI 		#568 <micro$local+0x238>
     13c:				070e0000	MOVI 		X7, #0
     140:				070c0300	MOVI 		X6, #768
     144:				078f0400	MOVK 		X7, #1024, #2
     148:				07100000	MOVI 		X8, #0
     14c:				020e6c1f	INSERT 		X7, X6, #0, #31
     150:				070c0100	MOVI 		X6, #256
     154:				07910200	MOVK 		X8, #512, #2
     158:				02106c1f	INSERT 		X8, X6, #0, #31
     15c:				070c4800	MOVI 		X6, #18432
     160:				07120000	MOVI 		X9, #0
     164:				02c80210	SHLI.b64 	X4, #16
     168:				02126c1f	INSERT 		X9, X6, #0, #31
     16c:				02083c0f	INSERT 		X4, X3, #0, #15
     170:				070cfffe	MOVI 		X6, #65534
     174:				02c80220	SHLI.b64 	X4, #32
     178:				074d0007	MOVK 		X6, #7, #1
     17c:				02086c1f	INSERT 		X4, X6, #0, #31
     180:				070c0000	MOVI 		X6, #0
     184:				4308941c	PUSH_PB 	X4, X9, X8, X7
     188:				07084000	MOVI 		X4, #16384
     18c:				078d8000	MOVK 		X6, #32768, #2
     190:				07490001	MOVK 		X4, #1, #1
     194:				07cd0001	MOVK 		X6, #1, #3
     198:				020c4c1f	INSERT 		X6, X4, #0, #31
     19c:				0708c000	MOVI 		X4, #49152
     1a0:				070e0000	MOVI 		X7, #0
     1a4:				020a4c1f	INSERT 		X5, X4, #0, #31
     1a8:				07080700	MOVI 		X4, #1792
     1ac:				078f8000	MOVK 		X7, #32768, #2
     1b0:				07100000	MOVI 		X8, #0
     1b4:				020e4c1f	INSERT 		X7, X4, #0, #31
     1b8:				07080500	MOVI 		X4, #1280
     1bc:				07910600	MOVK 		X8, #1536, #2
     1c0:				02104c1f	INSERT 		X8, X4, #0, #31
     1c4:				43107298	PUSH_PB 	X8, X7, X5, X6
     1c8:				0708c000	MOVI 		X4, #49152
     1cc:				070a0000	MOVI 		X5, #0
     1d0:				07490001	MOVK 		X4, #1, #1
     1d4:				07cb0002	MOVK 		X5, #2, #3
     1d8:				020a4c1f	INSERT 		X5, X4, #0, #31
     1dc:				07084000	MOVI 		X4, #16384
     1e0:				07490002	MOVK 		X4, #2, #1
     1e4:				430a4210	PUSH_PB 	X5, X4, X4, X4
     1e8:				020a0880	MOV		X5, PC
     1ec:				070c0052	MOVI 		X6, #82
     1f0:				41400000	NOP
     1f4:				41400000	NOP
     1f8:				02cc0202	SHLI.b64 	X6, #2
     1fc:				000c6281	ADD.s64 	X6, X6, X5
     200:			15e0028515460000	VF 		X6, #20
     208:				00c2110a	AND.b64  	X1, X1, X2
     20c:				07040010	MOVI 		X2, #16
     210:				07850080	MOVK 		X2, #128, #2
     214:				00c2110b	OR.b64  	X1, X1, X2
     218:				07044000	MOVI 		X2, #16384
     21c:				15c3a800	SET_FLAG_V.MTE3 	X3 <micro$local+0x5>
     220:				07c50040	MOVK 		X2, #64, #3
     224:				40c2068c	WAIT_FLAG.V.MTE3  	X3 <micro$local+0x1>
     228:				74c04088	MOV_UB_TO_OUT_ALIGN_V2	[X0], [X4], X1, X2
     22c:				41c00000	DSB 		#0 <micro$local>
     230:				40300000	DCI
     234:				41600000	END
     238:				070c0000	MOVI 		X6, #0
     23c:				070a0300	MOVI 		X5, #768
     240:				078d0400	MOVK 		X6, #1024, #2
     244:				070e0000	MOVI 		X7, #0
     248:				020c5c1f	INSERT 		X6, X5, #0, #31
     24c:				070a0100	MOVI 		X5, #256
     250:				078f0200	MOVK 		X7, #512, #2
     254:				020e5c1f	INSERT 		X7, X5, #0, #31
     258:				070a4800	MOVI 		X5, #18432
     25c:				07100000	MOVI 		X8, #0
     260:				02c80210	SHLI.b64 	X4, #16
     264:				02105c1f	INSERT 		X8, X5, #0, #31
     268:				02083c0f	INSERT 		X4, X3, #0, #15
     26c:				070afffe	MOVI 		X5, #65534
     270:				02c80220	SHLI.b64 	X4, #32
     274:				074b0007	MOVK 		X5, #7, #1
     278:				02085c1f	INSERT 		X4, X5, #0, #31
     27c:				070a0000	MOVI 		X5, #0
     280:				43088398	PUSH_PB 	X4, X8, X7, X6
     284:				07088300	MOVI 		X4, #33536
     288:				078b8400	MOVK 		X5, #33792, #2
     28c:				070c0000	MOVI 		X6, #0
     290:				020a4c1f	INSERT 		X5, X4, #0, #31
     294:				07088100	MOVI 		X4, #33024
     298:				078d8200	MOVK 		X6, #33280, #2
     29c:				070e0000	MOVI 		X7, #0
     2a0:				020c4c1f	INSERT 		X6, X4, #0, #31
     2a4:				07080700	MOVI 		X4, #1792
     2a8:				078f8000	MOVK 		X7, #32768, #2
     2ac:				07100000	MOVI 		X8, #0
     2b0:				020e4c1f	INSERT 		X7, X4, #0, #31
     2b4:				07080500	MOVI 		X4, #1280
     2b8:				07910600	MOVK 		X8, #1536, #2
     2bc:				02104c1f	INSERT 		X8, X4, #0, #31
     2c0:				43107314	PUSH_PB 	X8, X7, X6, X5
     2c4:				070a0000	MOVI 		X5, #0
     2c8:				07088500	MOVI 		X4, #34048
     2cc:				078b8600	MOVK 		X5, #34304, #2
     2d0:				020a4c1f	INSERT 		X5, X4, #0, #31
     2d4:				07088700	MOVI 		X4, #34560
     2d8:				430a4210	PUSH_PB 	X5, X4, X4, X4
     2dc:				02080880	MOV		X4, PC
     2e0:				070a0029	MOVI 		X5, #41
     2e4:				41400000	NOP
     2e8:				41400000	NOP
     2ec:				02ca0202	SHLI.b64 	X5, #2
     2f0:				000a5201	ADD.s64 	X5, X5, X4
     2f4:			15e0070515450000	VF 		X5, #56
     2fc:				00c2110a	AND.b64  	X1, X1, X2
     300:				07040010	MOVI 		X2, #16
     304:				07850010	MOVK 		X2, #16, #2
     308:				15c3a800	SET_FLAG_V.MTE3 	X3 <micro$local+0x5>
     30c:				00c2110b	OR.b64  	X1, X1, X2
     310:				07040800	MOVI 		X2, #2048
     314:				40c2068c	WAIT_FLAG.V.MTE3  	X3 <micro$local+0x1>
     318:				07c50008	MOVK 		X2, #8, #3
     31c:				07068000	MOVI 		X3, #32768
     320:				74c03088	MOV_UB_TO_OUT_ALIGN_V2	[X0], [X3], X1, X2
     324:				41c00000	DSB 		#0 <micro$local>
     328:				40300000	DCI
     32c:				41600000	END

0000000000000330 <_ZL5benchILb1EEvPU3AS6fS1_t.vector.thread>:
     330:				82040155	PSET.b32 	P1, #0
     334:				00100018	VLDI 	V0, [S4], #0, #0, #0
     338:				02180018	VLDI 	V1, [S6], #0, #0, #0
     33c:				04200018	VLDI 	V2, [S8], #0, #0, #0
     340:				06280018	VLDI 	V3, [S10], #0, #0, #0
     344:				08300018	VLDI 	V4, [S12], #0, #0, #0
     348:				0a380018	VLDI 	V5, [S14], #0, #0, #0
     34c:				0c400018	VLDI 	V6, [S16], #0, #0, #0
     350:				0e480018	VLDI 	V7, [S18], #0, #0, #0
     354:				10500018	VLDI 	V8, [S20], #0, #0, #0
     358:				c180231e	VLOOPV2_V310 	S3, #8, #1, #1
     35c:				4258010b	VSCATTER.b32 	V1, [S22], V0, P1
     360:				4460010b	VSCATTER.b32 	V2, [S24], V0, P1
     364:				4668010b	VSCATTER.b32 	V3, [S26], V0, P1
     368:				4870010b	VSCATTER.b32 	V4, [S28], V0, P1
     36c:				4a78010b	VSCATTER.b32 	V5, [S30], V0, P1
     370:				4c80010b	VSCATTER.b32 	V6, [S32], V0, P1
     374:				4e88010b	VSCATTER.b32 	V7, [S34], V0, P1
     378:				5090010b	VSCATTER.b32 	V8, [S36], V0, P1
     37c:				c0000017	SEND

0000000000000380 <_ZL5benchILb0EEvPU3AS6fS1_t.vector.thread>:
     380:				82040155	PSET.b32 	P1, #0
     384:				c000000d	SMOV.b16 		S64, S0
     388:				c400110d	SMOVI 		S66, #8
     38c:				c602010d	SMOVI 		S67, #256
     390:				10100018	VLDI 	V8, [S4], #0, #0, #0
     394:				0e180018	VLDI 	V7, [S6], #0, #0, #0
     398:				0c200018	VLDI 	V6, [S8], #0, #0, #0
     39c:				0a280018	VLDI 	V5, [S10], #0, #0, #0
     3a0:				08300018	VLDI 	V4, [S12], #0, #0, #0
     3a4:				c804010d	SMOVI 		S68, #512
     3a8:				06380018	VLDI 	V3, [S14], #0, #0, #0
     3ac:				04400018	VLDI 	V2, [S16], #0, #0, #0
     3b0:				ca06010d	SMOVI 		S69, #768
     3b4:				02480018	VLDI 	V1, [S18], #0, #0, #0
     3b8:				00500018	VLDI 	V0, [S20], #0, #0, #0
     3bc:				cc08010d	SMOVI 		S70, #1024
     3c0:				ce0a010d	SMOVI 		S71, #1280
     3c4:				d00c010d	SMOVI 		S72, #1536
     3c8:				d20e010d	SMOVI 		S73, #1792
     3cc:				c1806f1e	VLOOPV2_V310 	S3, #27, #1, #1
     3d0:				d5022027	SAND.b16 	S74, S64, S66
     3d4:				d5500011	SZEROEXT 		S74, S74
     3d8:				c1002000	SADDI.b16 	S64, S64, #8
     3dc:				d550204b	SSHLI.b32 	S74, S74, #2
     3e0:				13504180	VGATHER2.b32 	V9, [S74], V8, P1
     3e4:				d7523068	SOR.b32 	S75, S74, S67
     3e8:				8e792780	VADD.f32 	V7, V7, V9, P1
     3ec:				13584180	VGATHER2.b32 	V9, [S75], V8, P1
     3f0:				d7524068	SOR.b32 	S75, S74, S68
     3f4:				8c692780	VADD.f32 	V6, V6, V9, P1
     3f8:				13584180	VGATHER2.b32 	V9, [S75], V8, P1
     3fc:				d7525068	SOR.b32 	S75, S74, S69
     400:				8a592780	VADD.f32 	V5, V5, V9, P1
     404:				13584180	VGATHER2.b32 	V9, [S75], V8, P1
     408:				d7526068	SOR.b32 	S75, S74, S70
     40c:				88492780	VADD.f32 	V4, V4, V9, P1
     410:				13584180	VGATHER2.b32 	V9, [S75], V8, P1
     414:				d7527068	SOR.b32 	S75, S74, S71
     418:				86392780	VADD.f32 	V3, V3, V9, P1
     41c:				13584180	VGATHER2.b32 	V9, [S75], V8, P1
     420:				d7528068	SOR.b32 	S75, S74, S72
     424:				d5529068	SOR.b32 	S74, S74, S73
     428:				84292780	VADD.f32 	V2, V2, V9, P1
     42c:				13584180	VGATHER2.b32 	V9, [S75], V8, P1
     430:				82192780	VADD.f32 	V1, V1, V9, P1
     434:				13504180	VGATHER2.b32 	V9, [S74], V8, P1
     438:				80092780	VADD.f32 	V0, V0, V9, P1
     43c:				4e58010a	VSTI 	V7, [S22], #0, #2, P1, #0
     440:				4c60010a	VSTI 	V6, [S24], #0, #2, P1, #0
     444:				4a68010a	VSTI 	V5, [S26], #0, #2, P1, #0
     448:				4870010a	VSTI 	V4, [S28], #0, #2, P1, #0
     44c:				4678010a	VSTI 	V3, [S30], #0, #2, P1, #0
     450:				4480010a	VSTI 	V2, [S32], #0, #2, P1, #0
     454:				4288010a	VSTI 	V1, [S34], #0, #2, P1, #0
     458:				4090010a	VSTI 	V0, [S36], #0, #2, P1, #0
     45c:				c0000017	SEND
     460:				41400000	VST 	V0, [S72], A0, #0, P0
     464:				41400000	VST 	V0, [S72], A0, #0, P0
