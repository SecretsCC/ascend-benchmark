
rect.o:	file format elf64-hiipu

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
      44:				02044880	MOV		X2, PARA_BASE
      48:				07c50000	MOVK 		X2, #0, #3
      4c:				0c922330	LDP.b32 	X9, X6, [X2], #24
      50:				0c822020	LDP.b32 	X1, X0, [X2], #16
      54:				0cd42100	LDP.b64 	X10, X2, [X2], #0
      58:				02083880	MOV		X4, CTRL
      5c:				07100006	MOVI 		X8, #6
      60:				02c88400	SBITSET0.b64  	X4, X8
      64:				07100007	MOVI 		X8, #7
      68:				02c88400	SBITSET0.b64  	X4, X8
      6c:				07100008	MOVI 		X8, #8
      70:				02c88400	SBITSET0.b64  	X4, X8
      74:				02064900	MOV		CTRL, X4
      78:				02083880	MOV		X4, CTRL
      7c:				07100038	MOVI 		X8, #56
      80:				02c88400	SBITSET0.b64  	X4, X8
      84:				02064900	MOV		CTRL, X4
      88:				07100000	MOVI 		X8, #0
      8c:				02083880	MOV		X4, CTRL
      90:				07d10001	MOVK 		X8, #1, #3
      94:				00c8440a	AND.b64  	X4, X4, X8
      98:				07100008	MOVI 		X8, #8
      9c:				07d11000	MOVK 		X8, #4096, #3
      a0:				00c8440b	OR.b64  	X4, X4, X8
      a4:				02064900	MOV		CTRL, X4
      a8:				07080000	MOVI 		X4, #0
      ac:				07100001	MOVI 		X8, #1
      b0:				021a4900	MOV		PADDING, X4
      b4:				07510020	MOVK 		X8, #32, #1
      b8:				02da8900	MOV		LOOP_SIZE_OUTTOL1, X8
      bc:				07100024	MOVI 		X8, #36
      c0:				02b48900	MOV		ST_ATOMIC_CFG, X8
      c4:				07100001	MOVI 		X8, #1
      c8:				07d1f000	MOVK 		X8, #61440, #3
      cc:				071c0000	MOVI 		X14, #0
      d0:				02108080	NEG.s64 	X8, X8
      d4:				07ddf000	MOVK 		X14, #61440, #3
      d8:				021a9800	MOV 		X13, X9
      dc:				02da0208	SHLI.b64 	X13, #8
      e0:				028a1980	SIGNEXT.s32 	X5, X1
      e4:				02969980	SIGNEXT.s32 	X11, X9
      e8:				00d8a40a	AND.b64  	X12, X10, X8
      ec:				00d4a70a	AND.b64  	X10, X10, X14
      f0:				071cff00	MOVI 		X14, #65280
      f4:				075d001f	MOVK 		X14, #31, #1
      f8:				00dad70a	AND.b64  	X13, X13, X14
      fc:				021cd800	MOV 		X14, X13
     100:				02dc0219	SHLI.b64 	X14, #25
     104:				00d4e50b	OR.b64  	X10, X14, X10
     108:				071c0001	MOVI 		X14, #1
     10c:				079d0100	MOVK 		X14, #256, #2
     110:				001ad703	MUL.s64 	X13, X13, X14
     114:				071c0010	MOVI 		X14, #16
     118:				07dd0400	MOVK 		X14, #1024, #3
     11c:				00d4a70b	OR.b64  	X10, X10, X14
     120:				7408c535	MOV_OUT_TO_L1_ALIGN_V2.b16	[X4], [X12], X10, X13
     124:				02145800	MOV 		X10, X5
     128:				025402bb	SHRI.u64 	X10, #59
     12c:				0718000f	MOVI 		X12, #15
     130:				00d4a60a	AND.b64  	X10, X10, X12
     134:				00141501	ADD.s64 	X10, X1, X10
     138:				025602bb	SHRI.u64 	X11, #59
     13c:				0294a980	SIGNEXT.s32 	X10, X10
     140:				00d6b60a	AND.b64  	X11, X11, X12
     144:				02140284	SHRI.s64 	X10, #4
     148:				00169581	ADD.s64 	X11, X9, X11
     14c:				02560284	SHRI.u64 	X11, #4
     150:				021aa800	MOV 		X13, X10
     154:				02da0210	SHLI.b64 	X13, #16
     158:				025caa00	ZEROEXT.u16 	X14, X10
     15c:				0214aa00	ZEROEXT.u8 	X10, X10
     160:				0216ba00	ZEROEXT.u8 	X11, X11
     164:				00dad70b	OR.b64  	X13, X13, X14
     168:				02d40220	SHLI.b64 	X10, #32
     16c:				02d60228	SHLI.b64 	X11, #40
     170:				40a21190	SET_FLAG.MTE2.MTE1  	X4 <mmprobe$local+0x4>
     174:				029ada00	ZEROEXT.u32 	X13, X13
     178:				00d4b50b	OR.b64  	X10, X11, X10
     17c:				02860980	SIGNEXT.s32 	X3, X0
     180:				40c21190	WAIT_FLAG.MTE2.MTE1  	X4 <mmprobe$local+0x4>
     184:				6c484534	LOAD_L1_TO_L0A_2DV2.b16 	[X4], [X4], X10, X13, #0
     188:				02143800	MOV 		X10, X3
     18c:				025402bb	SHRI.u64 	X10, #59
     190:				00d4a60a	AND.b64  	X10, X10, X12
     194:				00140501	ADD.s64 	X10, X0, X10
     198:				0294a980	SIGNEXT.s32 	X10, X10
     19c:				02140284	SHRI.s64 	X10, #4
     1a0:				0218aa00	ZEROEXT.u8 	X12, X10
     1a4:				02d80220	SHLI.b64 	X12, #32
     1a8:				00d6b60b	OR.b64  	X11, X11, X12
     1ac:				0258aa00	ZEROEXT.u16 	X12, X10
     1b0:				02d40210	SHLI.b64 	X10, #16
     1b4:				00d4a60b	OR.b64  	X10, X10, X12
     1b8:				0294aa00	ZEROEXT.u32 	X10, X10
     1bc:				0718f000	MOVI 		X12, #61440
     1c0:				6c4845a9	LOAD_L1_TO_L0B_2DV2.b16 	[X4], [X4], X11, X10, #0
     1c4:				07140fff	MOVI 		X10, #4095
     1c8:				02d2020c	SHLI.b64 	X9, #12
     1cc:				075900ff	MOVK 		X12, #255, #1
     1d0:				00d6150a	AND.b64  	X11, X1, X10
     1d4:				00d2960a	AND.b64  	X9, X9, X12
     1d8:				00d4050a	AND.b64  	X10, X0, X10
     1dc:				00d2958b	OR.b64  	X9, X9, X11
     1e0:				02d40218	SHLI.b64 	X10, #24
     1e4:				00d2a48b	OR.b64  	X9, X10, X9
     1e8:				0714003f	MOVI 		X10, #63
     1ec:				02169800	MOV 		X11, X9
     1f0:				028e6980	SIGNEXT.s32 	X7, X6
     1f4:				02d6a440	SBITSET1.b64  	X11, X10
     1f8:				07140002	MOVI 		X10, #2
     1fc:				40a20d10	SET_FLAG.MTE1.M  	X4 <mmprobe$local+0x3>
     200:				0000752e	CMP.LT.s64	X7, X10
     204:				40c20d10	WAIT_FLAG.MTE1.M  	X4 <mmprobe$local+0x3>
     208:				f0c8422c	MMAD.f162f32	[X4], [X4], [X4], X11
     20c:				40200007	JUMPCI 		#552 <mmprobe$local+0x228>
     210:				088c6001	SUBI 	X6, X6, #1
     214:				088c6001	SUBI 	X6, X6, #1
     218:				028e6a00	ZEROEXT.u32 	X7, X6
     21c:				0000721e	CMP.NE.s64	X7, X4
     220:				f0c84224	MMAD.f162f32	[X4], [X4], [X4], X9
     224:				4020fffc	JUMPCI 		#532 <mmprobe$local+0x214>
     228:				00063283	MUL.s64 	X3, X3, X5
     22c:				020a1880	MOV		X5, BLOCKID
     230:				028a5980	SIGNEXT.s32 	X5, X5
     234:				00063283	MUL.s64 	X3, X3, X5
     238:				02421a00	ZEROEXT.u16 	X1, X1
     23c:				02c60202	SHLI.b64 	X3, #2
     240:				00042181	ADD.s64 	X2, X2, X3
     244:				02060800	MOV 		X3, X0
     248:				02c60204	SHLI.b64 	X3, #4
     24c:				020a1800	MOV 		X5, X1
     250:				02463a00	ZEROEXT.u16 	X3, X3
     254:				02ca0210	SHLI.b64 	X5, #16
     258:				40a24910	SET_FLAG.M.F  	X4 <mmprobe$local+0x2>
     25c:				00c6518b	OR.b64  	X3, X5, X3
     260:				02c00220	SHLI.b64 	X0, #32
     264:				40c24910	WAIT_FLAG.M.F  	X4 <mmprobe$local+0x2>
     268:				070c0001	MOVI 		X6, #1
     26c:				00c0300b	OR.b64  	X0, X3, X0
     270:				0706002b	MOVI 		X3, #43
     274:				02c26900	MOV		LOOP3_PARA, X6
     278:				00c4240a	AND.b64  	X2, X2, X8
     27c:				02c23440	SBITSET1.b64  	X1, X3
     280:				40e02800	BAR.F <mmprobe$local+0xa>
     284:				c2044004	FIX_L0C_TO_OUT.f32 	[X2], [X4], X0, X1
     288:				41c00000	DSB 		#0 <mmprobe$local>
     28c:				40300000	DCI
     290:				41600000	END
     294:				41400000	NOP
