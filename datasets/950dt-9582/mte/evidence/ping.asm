
ping.o:	file format elf64-hiipu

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

00000000000000f0 <roundtrip$local>:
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
     134:				020a4880	MOV		X5, PARA_BASE
     138:				07cb0000	MOVK 		X5, #0, #3
     13c:				0cc05180	LDP.b64 	X0, X3, [X5], #0
     140:				0c825130	LDP.b32 	X1, X2, [X5], #24
     144:				1c925020	LD_IO.b32 		X9, [X5], #32, #0
     148:				0c8a5220	LDP.b32 	X5, X4, [X5], #16
     14c:				020c3880	MOV		X6, CTRL
     150:				070e0006	MOVI 		X7, #6
     154:				02cc7400	SBITSET0.b64  	X6, X7
     158:				070e0007	MOVI 		X7, #7
     15c:				02cc7400	SBITSET0.b64  	X6, X7
     160:				070e0008	MOVI 		X7, #8
     164:				02cc7400	SBITSET0.b64  	X6, X7
     168:				02066900	MOV		CTRL, X6
     16c:				020c3880	MOV		X6, CTRL
     170:				070e0038	MOVI 		X7, #56
     174:				02cc7400	SBITSET0.b64  	X6, X7
     178:				02066900	MOV		CTRL, X6
     17c:				070e0000	MOVI 		X7, #0
     180:				020c3880	MOV		X6, CTRL
     184:				07cf0001	MOVK 		X7, #1, #3
     188:				00cc638a	AND.b64  	X6, X6, X7
     18c:				070e0008	MOVI 		X7, #8
     190:				07cf1000	MOVK 		X7, #4096, #3
     194:				00cc638b	OR.b64  	X6, X6, X7
     198:				02066900	MOV		CTRL, X6
     19c:				070c0001	MOVI 		X6, #1
     1a0:				020c6080	NEG.s64 	X6, X6
     1a4:				15c60033	MOVEMASK 	MASK[1], X6 <testPeer$local+0x1>
     1a8:				15c60013	MOVEMASK 	MASK[0], X6 <testPeer$local>
     1ac:				070c0001	MOVI 		X6, #1
     1b0:				074d0020	MOVK 		X6, #32, #1
     1b4:				02e06900	MOV		LOOP_SIZE_UBTOOUT, X6
     1b8:				02d26900	MOV		LOOP_SIZE_OUTTOUB, X6
     1bc:				070c0024	MOVI 		X6, #36
     1c0:				02b46900	MOV		ST_ATOMIC_CFG, X6
     1c4:				070c0000	MOVI 		X6, #0
     1c8:				074d0002	MOVK 		X6, #2, #1
     1cc:				070e0010	MOVI 		X7, #16
     1d0:				078f0200	MOVK 		X7, #512, #2
     1d4:				07100000	MOVI 		X8, #0
     1d8:				07510001	MOVK 		X8, #1, #1
     1dc:				00140301	ADD.s64 	X10, X0, X6
     1e0:				070c0000	MOVI 		X6, #0
     1e4:				748ca398	MOV_OUT_TO_UB_ALIGN_V2.b8	[X6], [X10], X7, X6
     1e8:				070e0010	MOVI 		X7, #16
     1ec:				074f4000	MOVK 		X7, #16384, #1
     1f0:				7490a398	MOV_OUT_TO_UB_ALIGN_V2.b8	[X8], [X10], X7, X6
     1f4:				0000130e	CMP.EQ.s64	X1, X6
     1f8:				40a21018	SET_FLAG.MTE2.S  	X6 <testPeer$local+0x4>
     1fc:				40c21018	WAIT_FLAG.MTE2.S  	X6 <testPeer$local+0x4>
     200:				4020006a	JUMPCI 		#936 <roundtrip$local+0x2b8>
     204:				0714ffff	MOVI 		X10, #65535
     208:				0755001f	MOVK 		X10, #31, #1
     20c:				00d4450a	AND.b64  	X10, X4, X10
     210:				02d40219	SHLI.b64 	X10, #25
     214:				071c0004	MOVI 		X14, #4
     218:				0018531f	CMPN.NE.s64	X12, X5, X6
     21c:				001a930f	CMPN.EQ.s64	X13, X9, X6
     220:				02d4e440	SBITSET1.b64  	X10, X14
     224:				071c0000	MOVI 		X14, #0
     228:				00d8c68a	AND.b64  	X12, X12, X13
     22c:				029a3880	MOV		X13, SYS_VA_BASE
     230:				075d0008	MOVK 		X14, #8, #1
     234:				07200004	MOVI 		X16, #4
     238:				001ed701	ADD.s64 	X15, X13, X14
     23c:				02210080	NEG.s64 	X16, X16
     240:				0016430f	CMPN.EQ.s64	X11, X4, X6
     244:				07121000	MOVI 		X9, #4096
     248:				00e2f80a	AND.b64  	X17, X15, X16
     24c:				07240200	MOVI 		X18, #512
     250:				00123481	ADD.s64 	X9, X3, X9
     254:				00d6b60b	OR.b64  	X11, X11, X12
     258:				07180001	MOVI 		X12, #1
     25c:				025e0282	SHRI.u64 	X15, #2
     260:				00231401	ADD.s64 	X17, X17, X8
     264:				07650001	MOVK 		X18, #1, #1
     268:				07260001	MOVI 		X19, #1
     26c:				40000009	JUMPI 		#656 <roundtrip$local+0x1a0>
     270:				08273001	ADDI 	X19, X19, #1
     274:				02a93a00	ZEROEXT.u32 	X20, X19
     278:				74c68398	MOV_UB_TO_OUT_ALIGN_V2	[X3], [X8], X7, X6
     27c:				004140de	CMP.LE.u64	X20, X1
     280:				40a21418	SET_FLAG.MTE3.S  	X6 <testPeer$local+0x5>
     284:				40c21418	WAIT_FLAG.MTE3.S  	X6 <testPeer$local+0x5>
     288:				40200002	JUMPCI 		#656 <roundtrip$local+0x1a0>
     28c:				40000047	JUMPI 		#936 <roundtrip$local+0x2b8>
     290:				00293101	ADD.s64 	X20, X19, X2
     294:				0000530e	CMP.EQ.s64	X5, X6
     298:				40200022	JUMPCI 		#800 <roundtrip$local+0x230>
     29c:				002ad701	ADD.s64 	X21, X13, X14
     2a0:				00ed580a	AND.b64  	X22, X21, X16
     2a4:				072ef2c1	MOVI 		X23, #62145
     2a8:				026a0282	SHRI.u64 	X21, #2
     2ac:				002d6901	ADD.s64 	X22, X22, X18
     2b0:				076ffffc	MOVK 		X23, #65532, #1
     2b4:				40a20218	SET_FLAG.S.MTE2  	X6 <testPeer$local>
     2b8:				40c20218	WAIT_FLAG.S.MTE2  	X6 <testPeer$local>
     2bc:				74a40398	MOV_OUT_TO_UB_ALIGN_V2.b8	[X18], [X0], X7, X6
     2c0:				40a21018	SET_FLAG.MTE2.S  	X6 <testPeer$local+0x4>
     2c4:				40c21018	WAIT_FLAG.MTE2.S  	X6 <testPeer$local+0x4>
     2c8:				1cb16000	LD_IO.b32 		X24, [X22], #0, #0
     2cc:				02b34a00	ZEROEXT.u32 	X25, X20
     2d0:				00018c8e	CMP.EQ.s64	X24, X25
     2d4:				40200006	JUMPCI 		#748 <roundtrip$local+0x1fc>
     2d8:				08357001	ADDI 	X26, X23, #1
     2dc:				02b77a00	ZEROEXT.u32 	X27, X23
     2e0:				022fa800	MOV 		X23, X26
     2e4:				0001b31e	CMP.NE.s64	X27, X6
     2e8:				4020fff3	JUMPCI 		#692 <roundtrip$local+0x1c4>
     2ec:				00018c9e	CMP.NE.s64	X24, X25
     2f0:				4020002e	JUMPCI 		#936 <roundtrip$local+0x2b8>
     2f4:				0000560e	CMP.EQ.s64	X5, X12
     2f8:				40200002	JUMPCI 		#768 <roundtrip$local+0x210>
     2fc:				40000014	JUMPI 		#844 <roundtrip$local+0x25c>
     300:				01a88aa0	ST.b32 		X20, [X8], X21, #0
     304:				40a20298	SET_FLAG.S.MTE3  	X6 <testPeer$local>
     308:				40c20298	WAIT_FLAG.S.MTE3  	X6 <testPeer$local>
     30c:				0216b900	MOV		CONDITION_FLAG, X11
     310:				4020ffd8	JUMPCI 		#624 <roundtrip$local+0x180>
     314:				74d26518	MOV_UB_TO_OUT_ALIGN_V2	[X9], [X6], X10, X6
     318:				40e01400	BAR.MTE3 <testPeer$local+0x5>
     31c:				4000ffd5	JUMPI 		#624 <roundtrip$local+0x180>
     320:				03a91000	ST_IO.b32 		X20, [X17], #0, #0
     324:				40a20298	SET_FLAG.S.MTE3  	X6 <testPeer$local>
     328:				40c20298	WAIT_FLAG.S.MTE3  	X6 <testPeer$local>
     32c:				0000430e	CMP.EQ.s64	X4, X6
     330:				40200003	JUMPCI 		#828 <roundtrip$local+0x24c>
     334:				74d26518	MOV_UB_TO_OUT_ALIGN_V2	[X9], [X6], X10, X6
     338:				40e01400	BAR.MTE3 <testPeer$local+0x5>
     33c:				74c68398	MOV_UB_TO_OUT_ALIGN_V2	[X3], [X8], X7, X6
     340:				022af800	MOV 		X21, X15
     344:				40a21418	SET_FLAG.MTE3.S  	X6 <testPeer$local+0x5>
     348:				40c21418	WAIT_FLAG.MTE3.S  	X6 <testPeer$local+0x5>
     34c:				072cf2c1	MOVI 		X22, #62145
     350:				076dfffc	MOVK 		X22, #65532, #1
     354:				40a20218	SET_FLAG.S.MTE2  	X6 <testPeer$local>
     358:				40c20218	WAIT_FLAG.S.MTE2  	X6 <testPeer$local>
     35c:				74a40398	MOV_OUT_TO_UB_ALIGN_V2.b8	[X18], [X0], X7, X6
     360:				40a21018	SET_FLAG.MTE2.S  	X6 <testPeer$local+0x4>
     364:				40c21018	WAIT_FLAG.MTE2.S  	X6 <testPeer$local+0x4>
     368:				01af2a80	LD.b32 		X23, [X18], X21, #0
     36c:				02b14a00	ZEROEXT.u32 	X24, X20
     370:				00017c0e	CMP.EQ.s64	X23, X24
     374:				40200006	JUMPCI 		#908 <roundtrip$local+0x29c>
     378:				08336001	ADDI 	X25, X22, #1
     37c:				02b56a00	ZEROEXT.u32 	X26, X22
     380:				022d9800	MOV 		X22, X25
     384:				0001a31e	CMP.NE.s64	X26, X6
     388:				4020fff3	JUMPCI 		#852 <roundtrip$local+0x264>
     38c:				00017c1e	CMP.NE.s64	X23, X24
     390:				40200006	JUMPCI 		#936 <roundtrip$local+0x2b8>
     394:				08273001	ADDI 	X19, X19, #1
     398:				02a93a00	ZEROEXT.u32 	X20, X19
     39c:				004140be	CMP.GT.u64	X20, X1
     3a0:				40200002	JUMPCI 		#936 <roundtrip$local+0x2b8>
     3a4:				4000ffbb	JUMPI 		#656 <roundtrip$local+0x1a0>
     3a8:				41c00000	DSB 		#0 <testPeer$local>
     3ac:				40300000	DCI
     3b0:				41600000	END
     3b4:				41400000	NOP
