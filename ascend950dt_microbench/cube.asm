
cube.o:	file format elf64-hiipu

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
      4c:				0c8e1228	LDP.b32 	X7, X4, [X1], #20
      50:				1c801010	LD_IO.b32 		X0, [X1], #16, #0
      54:				0cd01080	LDP.b64 	X8, X1, [X1], #0
      58:				02043880	MOV		X2, CTRL
      5c:				070c0006	MOVI 		X6, #6
      60:				02c46400	SBITSET0.b64  	X2, X6
      64:				070c0007	MOVI 		X6, #7
      68:				02c46400	SBITSET0.b64  	X2, X6
      6c:				070c0008	MOVI 		X6, #8
      70:				02c46400	SBITSET0.b64  	X2, X6
      74:				02062900	MOV		CTRL, X2
      78:				02043880	MOV		X2, CTRL
      7c:				070c0038	MOVI 		X6, #56
      80:				02c46400	SBITSET0.b64  	X2, X6
      84:				02062900	MOV		CTRL, X2
      88:				070c0000	MOVI 		X6, #0
      8c:				02043880	MOV		X2, CTRL
      90:				07cd0001	MOVK 		X6, #1, #3
      94:				00c4230a	AND.b64  	X2, X2, X6
      98:				070c0008	MOVI 		X6, #8
      9c:				07cd1000	MOVK 		X6, #4096, #3
      a0:				00c4230b	OR.b64  	X2, X2, X6
      a4:				02062900	MOV		CTRL, X2
      a8:				07040000	MOVI 		X2, #0
      ac:				070c0001	MOVI 		X6, #1
      b0:				021a2900	MOV		PADDING, X2
      b4:				074d0020	MOVK 		X6, #32, #1
      b8:				02da6900	MOV		LOOP_SIZE_OUTTOL1, X6
      bc:				070c0024	MOVI 		X6, #36
      c0:				02b46900	MOV		ST_ATOMIC_CFG, X6
      c4:				070c0001	MOVI 		X6, #1
      c8:				07cdf000	MOVK 		X6, #61440, #3
      cc:				07180000	MOVI 		X12, #0
      d0:				020c6080	NEG.s64 	X6, X6
      d4:				07d9f000	MOVK 		X12, #61440, #3
      d8:				02927980	SIGNEXT.s32 	X9, X7
      dc:				025202bb	SHRI.u64 	X9, #59
      e0:				00140383	MUL.s64 	X10, X0, X7
      e4:				00d6830a	AND.b64  	X11, X8, X6
      e8:				00d0860a	AND.b64  	X8, X8, X12
      ec:				0718ffe0	MOVI 		X12, #65504
      f0:				02d40201	SHLI.b64 	X10, #1
      f4:				0759001f	MOVK 		X12, #31, #1
      f8:				00d4a60a	AND.b64  	X10, X10, X12
      fc:				0218a800	MOV 		X12, X10
     100:				02d80219	SHLI.b64 	X12, #25
     104:				00d0c40b	OR.b64  	X8, X12, X8
     108:				07180001	MOVI 		X12, #1
     10c:				07990100	MOVK 		X12, #256, #2
     110:				0014a603	MUL.s64 	X10, X10, X12
     114:				07180010	MOVI 		X12, #16
     118:				07d90400	MOVK 		X12, #1024, #3
     11c:				00d0860b	OR.b64  	X8, X8, X12
     120:				02860980	SIGNEXT.s32 	X3, X0
     124:				7404b429	MOV_OUT_TO_L1_ALIGN_V2.b16	[X2], [X11], X8, X10
     128:				02103800	MOV 		X8, X3
     12c:				025002bb	SHRI.u64 	X8, #59
     130:				0714000f	MOVI 		X10, #15
     134:				00d0850a	AND.b64  	X8, X8, X10
     138:				00100401	ADD.s64 	X8, X0, X8
     13c:				02908980	SIGNEXT.s32 	X8, X8
     140:				00d2950a	AND.b64  	X9, X9, X10
     144:				02100284	SHRI.s64 	X8, #4
     148:				00127481	ADD.s64 	X9, X7, X9
     14c:				02520284	SHRI.u64 	X9, #4
     150:				02148800	MOV 		X10, X8
     154:				02d40210	SHLI.b64 	X10, #16
     158:				02568a00	ZEROEXT.u16 	X11, X8
     15c:				02108a00	ZEROEXT.u8 	X8, X8
     160:				02129a00	ZEROEXT.u8 	X9, X9
     164:				00d4a58b	OR.b64  	X10, X10, X11
     168:				02d00220	SHLI.b64 	X8, #32
     16c:				02d20228	SHLI.b64 	X9, #40
     170:				40a21188	SET_FLAG.MTE2.MTE1  	X2 <mmprobe$local+0x4>
     174:				0294aa00	ZEROEXT.u32 	X10, X10
     178:				00d0940b	OR.b64  	X8, X9, X8
     17c:				40c21188	WAIT_FLAG.MTE2.MTE1  	X2 <mmprobe$local+0x4>
     180:				6c442428	LOAD_L1_TO_L0A_2DV2.b16 	[X2], [X2], X8, X10, #0
     184:				0712f000	MOVI 		X9, #61440
     188:				6c442429	LOAD_L1_TO_L0B_2DV2.b16 	[X2], [X2], X8, X10, #0
     18c:				07100fff	MOVI 		X8, #4095
     190:				02ce020c	SHLI.b64 	X7, #12
     194:				075300ff	MOVK 		X9, #255, #1
     198:				00d0040a	AND.b64  	X8, X0, X8
     19c:				00ce748a	AND.b64  	X7, X7, X9
     1a0:				00ce838b	OR.b64  	X7, X8, X7
     1a4:				02d00218	SHLI.b64 	X8, #24
     1a8:				00ce740b	OR.b64  	X7, X7, X8
     1ac:				0710003f	MOVI 		X8, #63
     1b0:				02127800	MOV 		X9, X7
     1b4:				028a4980	SIGNEXT.s32 	X5, X4
     1b8:				02d28440	SBITSET1.b64  	X9, X8
     1bc:				07100002	MOVI 		X8, #2
     1c0:				40a20d08	SET_FLAG.MTE1.M  	X2 <mmprobe$local+0x3>
     1c4:				0000542e	CMP.LT.s64	X5, X8
     1c8:				40c20d08	WAIT_FLAG.MTE1.M  	X2 <mmprobe$local+0x3>
     1cc:				f0c42124	MMAD.f162f32	[X2], [X2], [X2], X9
     1d0:				40200007	JUMPCI 		#492 <mmprobe$local+0x1ec>
     1d4:				08884001	SUBI 	X4, X4, #1
     1d8:				08884001	SUBI 	X4, X4, #1
     1dc:				028a4a00	ZEROEXT.u32 	X5, X4
     1e0:				0000511e	CMP.NE.s64	X5, X2
     1e4:				f0c4211c	MMAD.f162f32	[X2], [X2], [X2], X7
     1e8:				4020fffc	JUMPCI 		#472 <mmprobe$local+0x1d8>
     1ec:				00063183	MUL.s64 	X3, X3, X3
     1f0:				02081880	MOV		X4, BLOCKID
     1f4:				02884980	SIGNEXT.s32 	X4, X4
     1f8:				00063203	MUL.s64 	X3, X3, X4
     1fc:				40a24908	SET_FLAG.M.F  	X2 <mmprobe$local+0x2>
     200:				40c24908	WAIT_FLAG.M.F  	X2 <mmprobe$local+0x2>
     204:				07080001	MOVI 		X4, #1
     208:				02c60202	SHLI.b64 	X3, #2
     20c:				02c24900	MOV		LOOP3_PARA, X4
     210:				00021181	ADD.s64 	X1, X1, X3
     214:				02460a00	ZEROEXT.u16 	X3, X0
     218:				02080800	MOV 		X4, X0
     21c:				02c80204	SHLI.b64 	X4, #4
     220:				020a3800	MOV 		X5, X3
     224:				02484a00	ZEROEXT.u16 	X4, X4
     228:				02ca0210	SHLI.b64 	X5, #16
     22c:				00c8520b	OR.b64  	X4, X5, X4
     230:				02c00220	SHLI.b64 	X0, #32
     234:				00c0400b	OR.b64  	X0, X4, X0
     238:				0708002b	MOVI 		X4, #43
     23c:				00c2130a	AND.b64  	X1, X1, X6
     240:				02c64440	SBITSET1.b64  	X3, X4
     244:				40e02800	BAR.F <mmprobe$local+0xa>
     248:				c202200c	FIX_L0C_TO_OUT.f32 	[X1], [X2], X0, X3
     24c:				41c00000	DSB 		#0 <mmprobe$local>
     250:				40300000	DCI
     254:				41600000	END
     258:				41400000	NOP
     25c:				41400000	NOP
