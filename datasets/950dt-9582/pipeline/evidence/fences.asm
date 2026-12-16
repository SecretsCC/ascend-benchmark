
fences.o:	file format elf64-hiipu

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
      44:				02024880	MOV		X1, PARA_BASE
      48:				07c30000	MOVK 		X1, #0, #3
      4c:				0cca1000	LDP.b64 	X5, X0, [X1], #0
      50:				0c8811a0	LDP.b32 	X4, X3, [X1], #16
      54:				02023880	MOV		X1, CTRL
      58:				07040006	MOVI 		X2, #6
      5c:				02c22400	SBITSET0.b64  	X1, X2
      60:				07040007	MOVI 		X2, #7
      64:				02c22400	SBITSET0.b64  	X1, X2
      68:				07040008	MOVI 		X2, #8
      6c:				02c22400	SBITSET0.b64  	X1, X2
      70:				02061900	MOV		CTRL, X1
      74:				02023880	MOV		X1, CTRL
      78:				07040038	MOVI 		X2, #56
      7c:				02c22400	SBITSET0.b64  	X1, X2
      80:				02061900	MOV		CTRL, X1
      84:				07040000	MOVI 		X2, #0
      88:				02023880	MOV		X1, CTRL
      8c:				07c50001	MOVK 		X2, #1, #3
      90:				00c2110a	AND.b64  	X1, X1, X2
      94:				07040008	MOVI 		X2, #8
      98:				07c51000	MOVK 		X2, #4096, #3
      9c:				00c2110b	OR.b64  	X1, X1, X2
      a0:				02061900	MOV		CTRL, X1
      a4:				07020001	MOVI 		X1, #1
      a8:				02021080	NEG.s64 	X1, X1
      ac:				15c10033	MOVEMASK 	MASK[1], X1 <micro$local+0x1>
      b0:				15c10013	MOVEMASK 	MASK[0], X1 <micro$local>
      b4:				07020001	MOVI 		X1, #1
      b8:				07430020	MOVK 		X1, #32, #1
      bc:				02e01900	MOV		LOOP_SIZE_UBTOOUT, X1
      c0:				02d21900	MOV		LOOP_SIZE_OUTTOUB, X1
      c4:				07020024	MOVI 		X1, #36
      c8:				02b41900	MOV		ST_ATOMIC_CFG, X1
      cc:				07020001	MOVI 		X1, #1
      d0:				07c3f000	MOVK 		X1, #61440, #3
      d4:				070e0000	MOVI 		X7, #0
      d8:				02021080	NEG.s64 	X1, X1
      dc:				07cff000	MOVK 		X7, #61440, #3
      e0:				07100000	MOVI 		X8, #0
      e4:				00cc508a	AND.b64  	X6, X5, X1
      e8:				00ca538a	AND.b64  	X5, X5, X7
      ec:				070e0010	MOVI 		X7, #16
      f0:				078f0002	MOVK 		X7, #2, #2
      f4:				07cf0400	MOVK 		X7, #1024, #3
      f8:				0283f880	MOV		X1, SUBBLOCKDIM
      fc:				00ca538b	OR.b64  	X5, X5, X7
     100:				070e0100	MOVI 		X7, #256
     104:				02c40880	MOV		X2, SUBBLOCKID
     108:				07cf0001	MOVK 		X7, #1, #3
     10c:				7490629e	MOV_OUT_TO_UB_ALIGN_V2.b32	[X8], [X6], X5, X7
     110:				40e01800	BAR.ALL <micro$local+0x6>
     114:				028c4980	SIGNEXT.s32 	X6, X4
     118:				070a0002	MOVI 		X5, #2
     11c:				000062ae	CMP.LT.s64	X6, X5
     120:				40200002	JUMPCI 		#296 <micro$local+0x128>
     124:				40000014	JUMPI 		#372 <micro$local+0x174>
     128:				070a0000	MOVI 		X5, #0
     12c:				000062be	CMP.GT.s64	X6, X5
     130:				40200002	JUMPCI 		#312 <micro$local+0x138>
     134:				40000034	JUMPI 		#516 <micro$local+0x204>
     138:				02863980	SIGNEXT.s32 	X3, X3
     13c:				07080001	MOVI 		X4, #1
     140:				0000322e	CMP.LT.s64	X3, X4
     144:				40200053	JUMPCI 		#656 <micro$local+0x290>
     148:				00063287	MAX.s64  	X3, X3, X5
     14c:				07080000	MOVI 		X4, #0
     150:				08863001	SUBI 	X3, X3, #1
     154:				15c4a800	SET_FLAG_V.MTE3 	X4 <micro$local+0x5>
     158:				028a3a00	ZEROEXT.u32 	X5, X3
     15c:				40c20690	WAIT_FLAG.V.MTE3  	X4 <micro$local+0x1>
     160:				0000520e	CMP.EQ.s64	X5, X4
     164:				40a21490	SET_FLAG.MTE3.V  	X4 <micro$local+0x5>
     168:				15c42800	WAIT_FLAG_V.MTE3 	X4 <micro$local+0x5>
     16c:				40200049	JUMPCI 		#656 <micro$local+0x290>
     170:				4000fff8	JUMPI 		#336 <micro$local+0x150>
     174:				070a0003	MOVI 		X5, #3
     178:				000062ae	CMP.LT.s64	X6, X5
     17c:				40200002	JUMPCI 		#388 <micro$local+0x184>
     180:				40000010	JUMPI 		#448 <micro$local+0x1c0>
     184:				02883980	SIGNEXT.s32 	X4, X3
     188:				07060001	MOVI 		X3, #1
     18c:				000041ae	CMP.LT.s64	X4, X3
     190:				40200040	JUMPCI 		#656 <micro$local+0x290>
     194:				07060000	MOVI 		X3, #0
     198:				00084187	MAX.s64  	X4, X4, X3
     19c:				08884001	SUBI 	X4, X4, #1
     1a0:				40a2128c	SET_FLAG.MTE2.MTE3  	X3 <micro$local+0x4>
     1a4:				028a4a00	ZEROEXT.u32 	X5, X4
     1a8:				40c2128c	WAIT_FLAG.MTE2.MTE3  	X3 <micro$local+0x4>
     1ac:				0000518e	CMP.EQ.s64	X5, X3
     1b0:				40a2160c	SET_FLAG.MTE3.MTE2  	X3 <micro$local+0x5>
     1b4:				40c2160c	WAIT_FLAG.MTE3.MTE2  	X3 <micro$local+0x5>
     1b8:				40200036	JUMPCI 		#656 <micro$local+0x290>
     1bc:				4000fff8	JUMPI 		#412 <micro$local+0x19c>
     1c0:				028c4980	SIGNEXT.s32 	X6, X4
     1c4:				070a0004	MOVI 		X5, #4
     1c8:				000062ae	CMP.LT.s64	X6, X5
     1cc:				40200002	JUMPCI 		#468 <micro$local+0x1d4>
     1d0:				4000001f	JUMPI 		#588 <micro$local+0x24c>
     1d4:				02883980	SIGNEXT.s32 	X4, X3
     1d8:				07060001	MOVI 		X3, #1
     1dc:				000041ae	CMP.LT.s64	X4, X3
     1e0:				4020002c	JUMPCI 		#656 <micro$local+0x290>
     1e4:				07060000	MOVI 		X3, #0
     1e8:				00084187	MAX.s64  	X4, X4, X3
     1ec:				40e01800	BAR.ALL <micro$local+0x6>
     1f0:				08884001	SUBI 	X4, X4, #1
     1f4:				028a4a00	ZEROEXT.u32 	X5, X4
     1f8:				0000518e	CMP.EQ.s64	X5, X3
     1fc:				40200025	JUMPCI 		#656 <micro$local+0x290>
     200:				4000fffb	JUMPI 		#492 <micro$local+0x1ec>
     204:				0000428e	CMP.EQ.s64	X4, X5
     208:				40200002	JUMPCI 		#528 <micro$local+0x210>
     20c:				40000021	JUMPI 		#656 <micro$local+0x290>
     210:				02883980	SIGNEXT.s32 	X4, X3
     214:				07060001	MOVI 		X3, #1
     218:				000041ae	CMP.LT.s64	X4, X3
     21c:				4020001d	JUMPCI 		#656 <micro$local+0x290>
     220:				07060000	MOVI 		X3, #0
     224:				00084187	MAX.s64  	X4, X4, X3
     228:				08884001	SUBI 	X4, X4, #1
     22c:				40a2108c	SET_FLAG.MTE2.V  	X3 <micro$local+0x4>
     230:				028a4a00	ZEROEXT.u32 	X5, X4
     234:				15c32000	WAIT_FLAG_V.MTE2 	X3 <micro$local+0x4>
     238:				0000518e	CMP.EQ.s64	X5, X3
     23c:				15c3a000	SET_FLAG_V.MTE2 	X3 <micro$local+0x4>
     240:				40c2060c	WAIT_FLAG.V.MTE2  	X3 <micro$local+0x1>
     244:				40200013	JUMPCI 		#656 <micro$local+0x290>
     248:				4000fff8	JUMPI 		#552 <micro$local+0x228>
     24c:				0000428e	CMP.EQ.s64	X4, X5
     250:				40200002	JUMPCI 		#600 <micro$local+0x258>
     254:				4000000f	JUMPI 		#656 <micro$local+0x290>
     258:				02883980	SIGNEXT.s32 	X4, X3
     25c:				07060001	MOVI 		X3, #1
     260:				000041ae	CMP.LT.s64	X4, X3
     264:				4020000b	JUMPCI 		#656 <micro$local+0x290>
     268:				07060000	MOVI 		X3, #0
     26c:				00084187	MAX.s64  	X4, X4, X3
     270:				070a0e01	MOVI 		X5, #3585
     274:				40e01800	BAR.ALL <micro$local+0x6>
     278:				08884001	SUBI 	X4, X4, #1
     27c:				41f01414	SET_CROSS_CORE.MTE3  	X5 <micro$local+0x5>
     280:				028c4a00	ZEROEXT.u32 	X6, X4
     284:				41ec000e	WAIT_FLAG_DEVI.S 	#14 <micro$local>
     288:				0000619e	CMP.NE.s64	X6, X3
     28c:				4020fffa	JUMPCI 		#628 <micro$local+0x274>
     290:				02061880	MOV		X3, BLOCKID
     294:				02863980	SIGNEXT.s32 	X3, X3
     298:				00023083	MUL.s64 	X1, X3, X1
     29c:				00021101	ADD.s64 	X1, X1, X2
     2a0:				02c20208	SHLI.b64 	X1, #8
     2a4:				00000081	ADD.s64 	X0, X0, X1
     2a8:				07020001	MOVI 		X1, #1
     2ac:				07c3f000	MOVK 		X1, #61440, #3
     2b0:				02021080	NEG.s64 	X1, X1
     2b4:				00c2008a	AND.b64  	X1, X0, X1
     2b8:				40e01800	BAR.ALL <micro$local+0x6>
     2bc:				07040000	MOVI 		X2, #0
     2c0:				07c5f000	MOVK 		X2, #61440, #3
     2c4:				00c0010a	AND.b64  	X0, X0, X2
     2c8:				07040010	MOVI 		X2, #16
     2cc:				07850002	MOVK 		X2, #2, #2
     2d0:				00c0010b	OR.b64  	X0, X0, X2
     2d4:				07040100	MOVI 		X2, #256
     2d8:				07c50001	MOVK 		X2, #1, #3
     2dc:				07060000	MOVI 		X3, #0
     2e0:				74c23008	MOV_UB_TO_OUT_ALIGN_V2	[X1], [X3], X0, X2
     2e4:				41c00000	DSB 		#0 <micro$local>
     2e8:				40300000	DCI
     2ec:				41600000	END
     2f0:				41400000	NOP
     2f4:				41400000	NOP
