
unseen.o:	file format elf64-hiipu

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

00000000000000f0 <clocks$local>:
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
     13c:				1c825018	LD_IO.b32 		X1, [X5], #24, #0
     140:				0cce5000	LDP.b64 	X7, X0, [X5], #0
     144:				08045024	ADDI 	X2, X5, #36
     148:				0c882100	LDP.b32 	X4, X2, [X2], #0
     14c:				0c9251b8	LDP.b32 	X9, X3, [X5], #28
     150:				1cca5010	LD_IO.b64 		X5, [X5], #16, #0
     154:				020c3880	MOV		X6, CTRL
     158:				07100006	MOVI 		X8, #6
     15c:				02cc8400	SBITSET0.b64  	X6, X8
     160:				07100007	MOVI 		X8, #7
     164:				02cc8400	SBITSET0.b64  	X6, X8
     168:				07100008	MOVI 		X8, #8
     16c:				02cc8400	SBITSET0.b64  	X6, X8
     170:				02066900	MOV		CTRL, X6
     174:				020c3880	MOV		X6, CTRL
     178:				07100038	MOVI 		X8, #56
     17c:				02cc8400	SBITSET0.b64  	X6, X8
     180:				02066900	MOV		CTRL, X6
     184:				07100000	MOVI 		X8, #0
     188:				020c3880	MOV		X6, CTRL
     18c:				07d10001	MOVK 		X8, #1, #3
     190:				00cc640a	AND.b64  	X6, X6, X8
     194:				07100008	MOVI 		X8, #8
     198:				07d11000	MOVK 		X8, #4096, #3
     19c:				00cc640b	OR.b64  	X6, X6, X8
     1a0:				02066900	MOV		CTRL, X6
     1a4:				070c0001	MOVI 		X6, #1
     1a8:				020c6080	NEG.s64 	X6, X6
     1ac:				15c60033	MOVEMASK 	MASK[1], X6 <testPeer$local+0x1>
     1b0:				15c60013	MOVEMASK 	MASK[0], X6 <testPeer$local>
     1b4:				070c0001	MOVI 		X6, #1
     1b8:				074d0020	MOVK 		X6, #32, #1
     1bc:				02e06900	MOV		LOOP_SIZE_UBTOOUT, X6
     1c0:				02d26900	MOV		LOOP_SIZE_OUTTOUB, X6
     1c4:				070c0024	MOVI 		X6, #36
     1c8:				02b46900	MOV		ST_ATOMIC_CFG, X6
     1cc:				020c1880	MOV		X6, BLOCKID
     1d0:				028c6980	SIGNEXT.s32 	X6, X6
     1d4:				0291f880	MOV		X8, SUBBLOCKDIM
     1d8:				000c6403	MUL.s64 	X6, X6, X8
     1dc:				02d00880	MOV		X8, SUBBLOCKID
     1e0:				000c6401	ADD.s64 	X6, X6, X8
     1e4:				07160000	MOVI 		X11, #0
     1e8:				0757fe00	MOVK 		X11, #65024, #1
     1ec:				07973fff	MOVK 		X11, #16383, #2
     1f0:				00146083	MUL.s64 	X10, X6, X1
     1f4:				00107501	ADD.s64 	X8, X7, X10
     1f8:				000e0501	ADD.s64 	X7, X0, X10
     1fc:				02141800	MOV 		X10, X1
     200:				02d40219	SHLI.b64 	X10, #25
     204:				00d4a58a	AND.b64  	X10, X10, X11
     208:				07160004	MOVI 		X11, #4
     20c:				02d4b440	SBITSET1.b64  	X10, X11
     210:				07160000	MOVI 		X11, #0
     214:				7496752c	MOV_OUT_TO_UB_ALIGN_V2.b8	[X11], [X7], X10, X11
     218:				40a2102c	SET_FLAG.MTE2.S  	X11 <testPeer$local+0x4>
     21c:				40c2102c	WAIT_FLAG.MTE2.S  	X11 <testPeer$local+0x4>
     220:				40e01800	BAR.ALL <testPeer$local+0x6>
     224:				070e0e01	MOVI 		X7, #3585
     228:				41f0141c	SET_CROSS_CORE.MTE3  	X7 <testPeer$local+0x5>
     22c:				41ec000e	WAIT_FLAG_DEVI.S 	#14 <testPeer$local>
     230:				070e0000	MOVI 		X7, #0
     234:				0000459e	CMP.NE.s64	X4, X11
     238:				028e8880	MOV		X7, SYS_CNT
     23c:				40200002	JUMPCI 		#580 <clocks$local+0x154>
     240:				40000014	JUMPI 		#656 <clocks$local+0x1a0>
     244:				40a202ac	SET_FLAG.S.MTE3  	X11 <testPeer$local>
     248:				40c202ac	WAIT_FLAG.S.MTE3  	X11 <testPeer$local>
     24c:				0000358e	CMP.EQ.s64	X3, X11
     250:				4020000c	JUMPCI 		#640 <clocks$local+0x190>
     254:				00129083	MUL.s64 	X9, X9, X1
     258:				07160000	MOVI 		X11, #0
     25c:				07180000	MOVI 		X12, #0
     260:				021a3800	MOV 		X13, X3
     264:				029cca00	ZEROEXT.u32 	X14, X12
     268:				089ad001	SUBI 	X13, X13, #1
     26c:				001c8701	ADD.s64 	X14, X8, X14
     270:				0018c481	ADD.s64 	X12, X12, X9
     274:				0000d59e	CMP.NE.s64	X13, X11
     278:				74dcb52c	MOV_UB_TO_OUT_ALIGN_V2	[X14], [X11], X10, X11
     27c:				4020fffa	JUMPCI 		#612 <clocks$local+0x174>
     280:				07100000	MOVI 		X8, #0
     284:				40a21420	SET_FLAG.MTE3.S  	X8 <testPeer$local+0x5>
     288:				40c21420	WAIT_FLAG.MTE3.S  	X8 <testPeer$local+0x5>
     28c:				4000001e	JUMPI 		#772 <clocks$local+0x214>
     290:				40a2022c	SET_FLAG.S.MTE2  	X11 <testPeer$local>
     294:				40c2022c	WAIT_FLAG.S.MTE2  	X11 <testPeer$local>
     298:				0000358e	CMP.EQ.s64	X3, X11
     29c:				40200017	JUMPCI 		#760 <clocks$local+0x208>
     2a0:				00129083	MUL.s64 	X9, X9, X1
     2a4:				07160000	MOVI 		X11, #0
     2a8:				07180000	MOVI 		X12, #0
     2ac:				071a0000	MOVI 		X13, #0
     2b0:				021c3800	MOV 		X14, X3
     2b4:				40000007	JUMPI 		#720 <clocks$local+0x1e0>
     2b8:				089ce001	SUBI 	X14, X14, #1
     2bc:				001ad481	ADD.s64 	X13, X13, X9
     2c0:				0818c001	ADDI 	X12, X12, #1
     2c4:				0000e59e	CMP.NE.s64	X14, X11
     2c8:				40200002	JUMPCI 		#720 <clocks$local+0x1e0>
     2cc:				4000000b	JUMPI 		#760 <clocks$local+0x208>
     2d0:				00dec10a	AND.b64  	X15, X12, X2
     2d4:				0020f083	MUL.s64 	X16, X15, X1
     2d8:				02a2da00	ZEROEXT.u32 	X17, X13
     2dc:				02a10a00	ZEROEXT.u32 	X16, X16
     2e0:				00228881	ADD.s64 	X17, X8, X17
     2e4:				0000f11e	CMP.NE.s64	X15, X2
     2e8:				74a1152c	MOV_OUT_TO_UB_ALIGN_V2.b8	[X16], [X17], X10, X11
     2ec:				4020fff3	JUMPCI 		#696 <clocks$local+0x1c8>
     2f0:				40e01000	BAR.MTE2 <testPeer$local+0x4>
     2f4:				4000fff1	JUMPI 		#696 <clocks$local+0x1c8>
     2f8:				07100000	MOVI 		X8, #0
     2fc:				40a21020	SET_FLAG.MTE2.S  	X8 <testPeer$local+0x4>
     300:				40c21020	WAIT_FLAG.MTE2.S  	X8 <testPeer$local+0x4>
     304:				07180000	MOVI 		X12, #0
     308:				02963880	MOV		X11, SYS_VA_BASE
     30c:				07590008	MOVK 		X12, #8, #1
     310:				0016b601	ADD.s64 	X11, X11, X12
     314:				07180008	MOVI 		X12, #8
     318:				0218c080	NEG.s64 	X12, X12
     31c:				07120000	MOVI 		X9, #0
     320:				00d6b60a	AND.b64  	X11, X11, X12
     324:				07180000	MOVI 		X12, #0
     328:				07590002	MOVK 		X12, #2, #1
     32c:				02928880	MOV		X9, SYS_CNT
     330:				00149382	SUB.s64 	X10, X9, X7
     334:				001ab601	ADD.s64 	X13, X11, X12
     338:				03d4d000	ST_IO.b64 		X10, [X13], #0, #0
     33c:				07140008	MOVI 		X10, #8
     340:				07550002	MOVK 		X10, #2, #1
     344:				0014b501	ADD.s64 	X10, X11, X10
     348:				03cea000	ST_IO.b64 		X7, [X10], #0, #0
     34c:				070e0010	MOVI 		X7, #16
     350:				074f0002	MOVK 		X7, #2, #1
     354:				000eb381	ADD.s64 	X7, X11, X7
     358:				07100000	MOVI 		X8, #0
     35c:				03d27000	ST_IO.b64 		X9, [X7], #0, #0
     360:				40a202a0	SET_FLAG.S.MTE3  	X8 <testPeer$local>
     364:				02cc0205	SHLI.b64 	X6, #5
     368:				070e0010	MOVI 		X7, #16
     36c:				40c202a0	WAIT_FLAG.S.MTE3  	X8 <testPeer$local>
     370:				000a5301	ADD.s64 	X5, X5, X6
     374:				074f4000	MOVK 		X7, #16384, #1
     378:				0000340e	CMP.EQ.s64	X3, X8
     37c:				74cac3a0	MOV_UB_TO_OUT_ALIGN_V2	[X5], [X12], X7, X8
     380:				4020000f	JUMPCI 		#956 <clocks$local+0x2cc>
     384:				0000441e	CMP.NE.s64	X4, X8
     388:				4020000d	JUMPCI 		#956 <clocks$local+0x2cc>
     38c:				08863001	SUBI 	X3, X3, #1
     390:				00c4310a	AND.b64  	X2, X3, X2
     394:				00022083	MUL.s64 	X1, X2, X1
     398:				07040000	MOVI 		X2, #0
     39c:				00000301	ADD.s64 	X0, X0, X6
     3a0:				07450080	MOVK 		X2, #128, #1
     3a4:				07060010	MOVI 		X3, #16
     3a8:				02821a00	ZEROEXT.u32 	X1, X1
     3ac:				00000101	ADD.s64 	X0, X0, X2
     3b0:				07040000	MOVI 		X2, #0
     3b4:				07474000	MOVK 		X3, #16384, #1
     3b8:				74c01188	MOV_UB_TO_OUT_ALIGN_V2	[X0], [X1], X3, X2
     3bc:				071e0000	MOVI 		X15, #0
     3c0:				402ef000	DCCI 		X15, #1
     3c4:				41600000	END
     3c8:				41400000	NOP
     3cc:				41400000	NOP
