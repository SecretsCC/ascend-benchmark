
duplex.o:	file format elf64-hiipu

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
      4c:				0c861030	LDP.b32 	X3, X0, [X1], #24
      50:				0cc81300	LDP.b64 	X4, X6, [X1], #0
      54:				0c821120	LDP.b32 	X1, X2, [X1], #16
      58:				070a0006	MOVI 		X5, #6
      5c:				070e0010	MOVI 		X7, #16
      60:				078f0100	MOVK 		X7, #256, #2
      64:				07cf0400	MOVK 		X7, #1024, #3
      68:				07120000	MOVI 		X9, #0
      6c:				07530002	MOVK 		X9, #2, #1
      70:				02983980	SIGNEXT.s32 	X12, X3
      74:				02063880	MOV		X3, CTRL
      78:				02c65400	SBITSET0.b64  	X3, X5
      7c:				070a0007	MOVI 		X5, #7
      80:				02c65400	SBITSET0.b64  	X3, X5
      84:				070a0008	MOVI 		X5, #8
      88:				02c65400	SBITSET0.b64  	X3, X5
      8c:				02063900	MOV		CTRL, X3
      90:				02063880	MOV		X3, CTRL
      94:				070a0038	MOVI 		X5, #56
      98:				02c65400	SBITSET0.b64  	X3, X5
      9c:				02063900	MOV		CTRL, X3
      a0:				070a0000	MOVI 		X5, #0
      a4:				02063880	MOV		X3, CTRL
      a8:				07cb0001	MOVK 		X5, #1, #3
      ac:				00c6328a	AND.b64  	X3, X3, X5
      b0:				070a0008	MOVI 		X5, #8
      b4:				07cb1000	MOVK 		X5, #4096, #3
      b8:				00c6328b	OR.b64  	X3, X3, X5
      bc:				02063900	MOV		CTRL, X3
      c0:				07060001	MOVI 		X3, #1
      c4:				02063080	NEG.s64 	X3, X3
      c8:				15c30033	MOVEMASK 	MASK[1], X3 <mmprobe$local+0x1>
      cc:				15c30013	MOVEMASK 	MASK[0], X3 <mmprobe$local>
      d0:				07060001	MOVI 		X3, #1
      d4:				07470020	MOVK 		X3, #32, #1
      d8:				02e03900	MOV		LOOP_SIZE_UBTOOUT, X3
      dc:				02d23900	MOV		LOOP_SIZE_OUTTOUB, X3
      e0:				07060024	MOVI 		X3, #36
      e4:				02b43900	MOV		ST_ATOMIC_CFG, X3
      e8:				02061880	MOV		X3, BLOCKID
      ec:				028bf880	MOV		X5, SUBBLOCKDIM
      f0:				00065183	MUL.s64 	X3, X5, X3
      f4:				02ca0880	MOV		X5, SUBBLOCKID
      f8:				00063281	ADD.s64 	X3, X3, X5
      fc:				070a8000	MOVI 		X5, #32768
     100:				074bffff	MOVK 		X5, #65535, #1
     104:				02c6020f	SHLI.b64 	X3, #15
     108:				078b0003	MOVK 		X5, #3, #2
     10c:				00c6328a	AND.b64  	X3, X3, X5
     110:				00084181	ADD.s64 	X4, X4, X3
     114:				00066181	ADD.s64 	X3, X6, X3
     118:				070c0000	MOVI 		X6, #0
     11c:				070a0001	MOVI 		X5, #1
     120:				07cdf000	MOVK 		X6, #61440, #3
     124:				07cbf000	MOVK 		X5, #61440, #3
     128:				00d0430a	AND.b64  	X8, X4, X6
     12c:				020a5080	NEG.s64 	X5, X5
     130:				00d6838b	OR.b64  	X11, X8, X7
     134:				07108000	MOVI 		X8, #32768
     138:				00d4428a	AND.b64  	X10, X4, X5
     13c:				07d10080	MOVK 		X8, #128, #3
     140:				7492a5a2	MOV_OUT_TO_UB_ALIGN_V2.b32	[X9], [X10], X11, X8
     144:				07160000	MOVI 		X11, #0
     148:				07140001	MOVI 		X10, #1
     14c:				0000c52e	CMP.LT.s64	X12, X10
     150:				40a212ac	SET_FLAG.MTE2.MTE3  	X11 <mmprobe$local+0x4>
     154:				40c212ac	WAIT_FLAG.MTE2.MTE3  	X11 <mmprobe$local+0x4>
     158:				4020002a	JUMPCI 		#512 <mmprobe$local+0x200>
     15c:				021a0800	MOV 		X13, X0
     160:				071c0010	MOVI 		X14, #16
     164:				0018c587	MAX.s64  	X12, X12, X11
     168:				02da020d	SHLI.b64 	X13, #13
     16c:				079d0100	MOVK 		X14, #256, #2
     170:				071e0003	MOVI 		X15, #3
     174:				07200000	MOVI 		X16, #0
     178:				4000000d	JUMPI 		#428 <mmprobe$local+0x1ac>
     17c:				02a31980	SIGNEXT.s32 	X17, X17
     180:				02e20202	SHLI.b64 	X17, #2
     184:				00223881	ADD.s64 	X17, X3, X17
     188:				00e5130a	AND.b64  	X18, X17, X6
     18c:				00e3128a	AND.b64  	X17, X17, X5
     190:				00e5270b	OR.b64  	X18, X18, X14
     194:				74e29920	MOV_UB_TO_OUT_ALIGN_V2	[X17], [X9], X18, X8
     198:				08210001	ADDI 	X16, X16, #1
     19c:				02a30a00	ZEROEXT.u32 	X17, X16
     1a0:				0000c89e	CMP.NE.s64	X12, X17
     1a4:				40200002	JUMPCI 		#428 <mmprobe$local+0x1ac>
     1a8:				40000016	JUMPI 		#512 <mmprobe$local+0x200>
     1ac:				00e3010a	AND.b64  	X17, X16, X2
     1b0:				00231683	MUL.s64 	X17, X17, X13
     1b4:				0000151e	CMP.NE.s64	X1, X10
     1b8:				40200002	JUMPCI 		#448 <mmprobe$local+0x1c0>
     1bc:				4000fff0	JUMPI 		#380 <mmprobe$local+0x17c>
     1c0:				02a31980	SIGNEXT.s32 	X17, X17
     1c4:				02271800	MOV 		X19, X17
     1c8:				02e60202	SHLI.b64 	X19, #2
     1cc:				00264981	ADD.s64 	X19, X4, X19
     1d0:				00e5078a	AND.b64  	X18, X16, X15
     1d4:				00e9330a	AND.b64  	X20, X19, X6
     1d8:				0001279e	CMP.NE.s64	X18, X15
     1dc:				02e4020f	SHLI.b64 	X18, #15
     1e0:				00e7328a	AND.b64  	X19, X19, X5
     1e4:				00e9438b	OR.b64  	X20, X20, X7
     1e8:				74a53a22	MOV_OUT_TO_UB_ALIGN_V2.b32	[X18], [X19], X20, X8
     1ec:				40200002	JUMPCI 		#500 <mmprobe$local+0x1f4>
     1f0:				40e01000	BAR.MTE2 <mmprobe$local+0x4>
     1f4:				0000158e	CMP.EQ.s64	X1, X11
     1f8:				4020ffe8	JUMPCI 		#408 <mmprobe$local+0x198>
     1fc:				4000ffe1	JUMPI 		#384 <mmprobe$local+0x180>
     200:				07040000	MOVI 		X2, #0
     204:				0000150e	CMP.EQ.s64	X1, X10
     208:				40a21288	SET_FLAG.MTE2.MTE3  	X2 <mmprobe$local+0x4>
     20c:				40c21288	WAIT_FLAG.MTE2.MTE3  	X2 <mmprobe$local+0x4>
     210:				40200014	JUMPCI 		#608 <mmprobe$local+0x260>
     214:				02c00215	SHLI.b64 	X0, #21
     218:				02800a00	ZEROEXT.u32 	X0, X0
     21c:				07040001	MOVI 		X2, #1
     220:				02c00202	SHLI.b64 	X0, #2
     224:				07020000	MOVI 		X1, #0
     228:				07c5f000	MOVK 		X2, #61440, #3
     22c:				00003001	ADD.s64 	X0, X3, X0
     230:				07c3f000	MOVK 		X1, #61440, #3
     234:				02042080	NEG.s64 	X2, X2
     238:				00c2008a	AND.b64  	X1, X0, X1
     23c:				00c0010a	AND.b64  	X0, X0, X2
     240:				07040010	MOVI 		X2, #16
     244:				07850100	MOVK 		X2, #256, #2
     248:				00c2110b	OR.b64  	X1, X1, X2
     24c:				07048000	MOVI 		X2, #32768
     250:				07068000	MOVI 		X3, #32768
     254:				07c50080	MOVK 		X2, #128, #3
     258:				07470001	MOVK 		X3, #1, #1
     25c:				74c03088	MOV_UB_TO_OUT_ALIGN_V2	[X0], [X3], X1, X2
     260:				41c00000	DSB 		#0 <mmprobe$local>
     264:				40300000	DCI
     268:				41600000	END
     26c:				41400000	NOP
