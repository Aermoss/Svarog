	.text

	.global	__z5WritePu8
__z5WritePu8:
__LBB0_0:
__LBB0_1:
    lbu t0, 0(a0)
    bne t0, zero, __LBB0_5
__LBB0_2:
    br ra
__LBB0_3:
__LBB0_4:
__LBB0_5:
    li t1, 63488
    lw t1, 2044(t1)
    andi t1, t1, 2
    bne t1, zero, __LBB0_5
__LBB0_6:
    li t1, 63488
    sb t0, 2047(t1)
__LBB0_7:
    addi a0, a0, 1
    lbu t0, 0(a0)
    bne t0, zero, __LBB0_5
    b __LBB0_2
__LBB0_8:
    li t1, 63488
    lw t1, 2044(t1)
    andi t1, t1, 2
    bne t1, zero, __LBB0_5
    b __LBB0_6

	.global	__z9WriteLinePu8
__z9WriteLinePu8:
    addi sp, sp, -8
    sw ra, 4(sp)
    sw fp, 0(sp)
    addi fp, sp, 8
__LBB1_0:
    bl ra, __z5WritePu8
__LBB1_1:
__LBB1_2:
    li t0, 63488
    lw t0, 2044(t0)
    andi t0, t0, 2
    bne t0, zero, __LBB1_2
__LBB1_3:
    li t0, 10
    li t1, 63488
    sb t0, 2047(t1)
__LBB1_4:
    lw fp, 0(sp)
    lw ra, 4(sp)
    addi sp, sp, 8
    br ra
__LBB1_5:
    li t0, 63488
    lw t0, 2044(t0)
    andi t0, t0, 2
    bne t0, zero, __LBB1_2
    b __LBB1_3

	.global	__z12WriteIntegeri32
__z12WriteIntegeri32:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw fp, 8(sp)
    sw s1, 0(sp)
    sw s2, 4(sp)
    addi fp, sp, 16
__LBB2_0:
    addi s1, a0, 0
    bge s1, zero, __LBB2_15
__LBB2_1:
__LBB2_2:
__LBB2_3:
    li t0, 63488
    lw t0, 2044(t0)
    andi t0, t0, 2
    bne t0, zero, __LBB2_3
__LBB2_4:
    li t0, 45
    li t1, 63488
    sb t0, 2047(t1)
__LBB2_5:
    sub s2, zero, s1
__LBB2_6:
    li t0, 10
    blt s2, t0, __LBB2_8
__LBB2_7:
    li t0, 10
    div a0, s2, t0
    bl ra, __z12WriteIntegeri32
__LBB2_8:
    li t0, 10
    rem t0, s2, t0
    addi t0, t0, 48
__LBB2_9:
__LBB2_10:
    li t1, 63488
    lw t1, 2044(t1)
    andi t1, t1, 2
    bne t1, zero, __LBB2_10
__LBB2_11:
    li t1, 63488
    sb t0, 2047(t1)
__LBB2_12:
    lw s1, 0(sp)
    lw s2, 4(sp)
    lw fp, 8(sp)
    lw ra, 12(sp)
    addi sp, sp, 16
    br ra
__LBB2_13:
    li t1, 63488
    lw t1, 2044(t1)
    andi t1, t1, 2
    bne t1, zero, __LBB2_10
    b __LBB2_11
__LBB2_14:
    li t0, 63488
    lw t0, 2044(t0)
    andi t0, t0, 2
    bne t0, zero, __LBB2_3
    b __LBB2_4
__LBB2_15:
    addi s2, s1, 0
    li t0, 10
    bge s2, t0, __LBB2_7
    b __LBB2_8

	.global	__z12WriteIntegeru32
__z12WriteIntegeru32:
    addi sp, sp, -12
    sw ra, 8(sp)
    sw fp, 4(sp)
    sw s1, 0(sp)
    addi fp, sp, 12
__LBB3_0:
    addi s1, a0, 0
    li t0, 10
    bltu s1, t0, __LBB3_2
__LBB3_1:
    li t0, 10
    divu a0, s1, t0
    bl ra, __z12WriteIntegeru32
__LBB3_2:
    li t0, 10
    remu t0, s1, t0
    addi t0, t0, 48
__LBB3_3:
__LBB3_4:
    li t1, 63488
    lw t1, 2044(t1)
    andi t1, t1, 2
    bne t1, zero, __LBB3_4
__LBB3_5:
    li t1, 63488
    sb t0, 2047(t1)
__LBB3_6:
    lw s1, 0(sp)
    lw fp, 4(sp)
    lw ra, 8(sp)
    addi sp, sp, 12
    br ra
__LBB3_7:
    li t1, 63488
    lw t1, 2044(t1)
    andi t1, t1, 2
    bne t1, zero, __LBB3_4
    b __LBB3_5

	.global	__z16WriteHexadecimalu32
__z16WriteHexadecimalu32:
    addi sp, sp, -12
    sw ra, 8(sp)
    sw fp, 4(sp)
    sw s1, 0(sp)
    addi fp, sp, 12
__LBB4_0:
    addi s1, a0, 0
    la a0, string.0
    bl ra, __z5WritePu8
    li t0, 7
__LBB4_1:
    slli t1, t0, 2
    andi t1, t1, 31
    srl t1, s1, t1
    andi t1, t1, 15
    li t2, 10
    bltu t1, t2, __LBB4_8
__LBB4_2:
    subi t2, t1, 10
    addi t2, t2, 65
__LBB4_3:
__LBB4_4:
    li t3, 63488
    lw t3, 2044(t3)
    andi t3, t3, 2
    bne t3, zero, __LBB4_4
__LBB4_5:
    li t3, 63488
    sb t2, 2047(t3)
__LBB4_6:
    b __LBB4_13
__LBB4_7:
    li t3, 63488
    lw t3, 2044(t3)
    andi t3, t3, 2
    bne t3, zero, __LBB4_4
    b __LBB4_5
__LBB4_8:
    addi t1, t1, 48
__LBB4_9:
__LBB4_10:
    li t2, 63488
    lw t2, 2044(t2)
    andi t2, t2, 2
    bne t2, zero, __LBB4_10
__LBB4_11:
    li t2, 63488
    sb t1, 2047(t2)
__LBB4_12:
__LBB4_13:
    beq t0, zero, __LBB4_16
__LBB4_14:
    subi t0, t0, 1
    b __LBB4_1
__LBB4_15:
__LBB4_16:
    lw s1, 0(sp)
    lw fp, 4(sp)
    lw ra, 8(sp)
    addi sp, sp, 12
    br ra
__LBB4_17:
    li t2, 63488
    lw t2, 2044(t2)
    andi t2, t2, 2
    bne t2, zero, __LBB4_10
    b __LBB4_11

	.global	__z9SetWS2812u8u8u8u8
__z9SetWS2812u8u8u8u8:
    addi sp, sp, -20
    sw fp, 12(sp)
    addi fp, sp, 20
__LBB5_0:
    andi t0, a0, 255
    sw t0, -20(fp)
    andi t0, a1, 255
    sw t0, -16(fp)
    andi t0, a2, 255
    sw t0, -12(fp)
    lw t1, -20(fp)
    lw t2, -16(fp)
    andi t3, a3, 255
    li t4, 255
    bgeu t3, t4, __LBB5_3
__LBB5_1:
    andi t3, a3, 255
    mul t4, t1, t3
    li a7, 255
    divu t4, t4, a7
    mul a7, t2, t3
    li a6, 255
    divu a7, a7, a6
    mul t3, t0, t3
    li a6, 255
    divu t3, t3, a6
__LBB5_2:
    slli a6, a7, 16
    slli a5, t4, 8
    or a6, a6, a5
    or a6, a6, t3
    li a5, 63488
    sw a6, 2016(a5)
    lw fp, 12(sp)
    addi sp, sp, 20
    br ra
__LBB5_3:
    addi t3, t0, 0
    addi a7, t2, 0
    addi t4, t1, 0
    b __LBB5_2

	.global	Main
Main:
    addi sp, sp, -160
    sw ra, 156(sp)
    sw fp, 152(sp)
    sw s1, 0(sp)
    sw s2, 4(sp)
    sw s3, 8(sp)
    sw s4, 12(sp)
    sw s5, 16(sp)
    sw s6, 20(sp)
    sw s7, 24(sp)
    sw s8, 28(sp)
    sw s9, 32(sp)
    sw s10, 36(sp)
    sw s11, 40(sp)
    addi fp, sp, 160
__LBB6_0:
__LBB6_1:
__LBB6_2:
    li t0, 703
    li t1, 63488
    sw t0, 2040(t1)
__LBB6_3:
    la a0, string.1
    bl ra, __z9WriteLinePu8
    la a0, string.2
    bl ra, __z9WriteLinePu8
    la a0, string.3
    bl ra, __z9WriteLinePu8
    la a0, string.4
    bl ra, __z9WriteLinePu8
    li t0, -559038737
    li t1, 1073741824
    sw t0, 0(t1)
    la a0, string.5
    bl ra, __z5WritePu8
    li a0, -559038737
    bl ra, __z16WriteHexadecimalu32
    la a0, string.6
    bl ra, __z5WritePu8
    li a0, 1073741824
    bl ra, __z16WriteHexadecimalu32
    la a0, string.7
    bl ra, __z9WriteLinePu8
    li t0, 1073741824
    lw s1, 0(t0)
    la a0, string.8
    bl ra, __z5WritePu8
    addi a0, s1, 0
    bl ra, __z16WriteHexadecimalu32
    la a0, string.9
    bl ra, __z5WritePu8
    li a0, 1073741824
    bl ra, __z16WriteHexadecimalu32
    la a0, string.7
    bl ra, __z9WriteLinePu8
    li t0, -559038737
    beq s1, t0, __LBB6_5
__LBB6_4:
    la a0, string.10
    bl ra, __z9WriteLinePu8
    b __LBB6_6
__LBB6_5:
    la a0, string.11
    bl ra, __z9WriteLinePu8
__LBB6_6:
    li t5, -2146435072
    sw t5, -60(fp)
    addi t5, zero, 0
    sw t5, -16(fp)
__LBB6_7:
    li t0, 16
    lw t5, -16(fp)
    blt t5, t0, __LBB6_84
__LBB6_8:
    li t0, 255
    sb t0, -11(fp)
    sb zero, -10(fp)
    sb zero, -9(fp)
    lbu t0, -11(fp)
    lbu t1, -10(fp)
__LBB6_9:
    li t2, 63
    li t3, 63488
    sb t2, 2032(t3)
__LBB6_10:
__LBB6_11:
    li t2, 63488
    lw t2, 2036(t2)
    andi t2, t2, 1
    sltu t2, zero, t2
__LBB6_12:
    xori t2, t2, 1
__LBB6_13:
    li t3, 63488
    lw t3, 2028(t3)
__LBB6_14:
    addi t5, t3, 10
    sw t5, -40(fp)
    li t5, 64
    sw t5, -84(fp)
    li t5, 63
    sw t5, -80(fp)
    addi t5, t2, 0
    sw t5, -24(fp)
    addi t5, zero, 0
    sw t5, -36(fp)
    addi t5, zero, 0
    sw t5, -88(fp)
    addi s9, t1, 0
    addi s10, t0, 0
    addi s11, zero, 0
__LBB6_15:
__LBB6_16:
    li t0, 63488
    lw t5, 2028(t0)
    sw t5, -32(fp)
__LBB6_17:
__LBB6_18:
    li t0, 63488
    lw t0, 2036(t0)
    andi t0, t0, 1
    sltu t0, zero, t0
__LBB6_19:
    bne t0, zero, __LBB6_21
__LBB6_20:
    li t5, 1
    sw t5, -20(fp)
    lw t5, -36(fp)
    sw t5, -76(fp)
    b __LBB6_26
__LBB6_21:
    lw t5, -24(fp)
    andi t0, t5, 1
    beq t0, zero, __LBB6_86
__LBB6_22:
    lw t5, -36(fp)
    addi t5, t5, 1
    sw t5, -28(fp)
    li t0, 4
    bge t0, t5, __LBB6_87
__LBB6_23:
    addi t5, zero, 0
    sw t5, -52(fp)
__LBB6_24:
    la a0, string.12
    bl ra, __z5WritePu8
    lw t5, -52(fp)
    addi a0, t5, 0
    bl ra, __z12WriteIntegeri32
    la a0, string.13
    bl ra, __z5WritePu8
    addi t5, zero, 0
    sw t5, -48(fp)
    lw t5, -52(fp)
    sw t5, -56(fp)
__LBB6_25:
    lw t5, -48(fp)
    sw t5, -20(fp)
    lw t5, -56(fp)
    sw t5, -76(fp)
__LBB6_26:
    lw t5, -32(fp)
    lw t6, -40(fp)
    bltu t5, t6, __LBB6_88
__LBB6_27:
    lw t5, -32(fp)
    addi t5, t5, 10
    sw t5, -44(fp)
    li t0, 4
    lw t5, -76(fp)
    bgeu t5, t0, __LBB6_54
    slli t6, t5, 2
    la t5, __LJT6_0
    add t5, t5, t6
    lw t5, 0(t5)
    br t5
__LJT6_0:
	.word	__LBB6_31
	.word	__LBB6_30
	.word	__LBB6_29
	.word	__LBB6_28
__LBB6_28:
    li a2, 255
    lw t5, -84(fp)
    andi a3, t5, 255
    addi a0, zero, 0
    addi a1, zero, 0
    bl ra, __z9SetWS2812u8u8u8u8
    lw t5, -88(fp)
    addi s7, t5, 0
    addi s2, s9, 0
    addi s3, s10, 0
    addi s1, s11, 0
    b __LBB6_55
__LBB6_29:
    li a1, 255
    lw t5, -84(fp)
    andi a3, t5, 255
    addi a0, zero, 0
    addi a2, zero, 0
    bl ra, __z9SetWS2812u8u8u8u8
    lw t5, -88(fp)
    addi s7, t5, 0
    addi s2, s9, 0
    addi s3, s10, 0
    addi s1, s11, 0
    b __LBB6_55
__LBB6_30:
    li a0, 255
    lw t5, -84(fp)
    andi a3, t5, 255
    addi a1, zero, 0
    addi a2, zero, 0
    bl ra, __z9SetWS2812u8u8u8u8
    lw t5, -88(fp)
    addi s7, t5, 0
    addi s2, s9, 0
    addi s3, s10, 0
    addi s1, s11, 0
    b __LBB6_55
__LBB6_31:
    li t0, 5
    bgeu s11, t0, __LBB6_49
    slli t6, s11, 2
    la t5, __LJT6_1
    add t5, t5, t6
    lw t5, 0(t5)
    br t5
__LJT6_1:
	.word	__LBB6_46
	.word	__LBB6_42
	.word	__LBB6_39
	.word	__LBB6_35
	.word	__LBB6_32
__LBB6_32:
    addi t5, s10, 5
    sw t5, -64(fp)
    andi t0, t5, 255
    li t1, 255
    bltu t0, t1, __LBB6_89
__LBB6_33:
    li t5, 255
    sw t5, -68(fp)
    li t5, 5
    sw t5, -72(fp)
__LBB6_34:
    lw t5, -88(fp)
    addi s6, t5, 0
    addi s5, s9, 0
    lw t5, -68(fp)
    addi s4, t5, 0
    lw t5, -72(fp)
    addi s8, t5, 0
    b __LBB6_53
__LBB6_35:
    andi t0, s9, 255
    li t1, 5
    bgeu t1, t0, __LBB6_37
__LBB6_36:
    subi t0, s9, 5
    addi t1, s11, 0
    b __LBB6_38
__LBB6_37:
    li t1, 4
    addi t0, zero, 0
__LBB6_38:
    lw t5, -88(fp)
    addi s6, t5, 0
    addi s5, t0, 0
    addi s4, s10, 0
    addi s8, t1, 0
    b __LBB6_53
__LBB6_39:
    lw t5, -88(fp)
    addi t5, t5, 5
    sw t5, -92(fp)
    andi t0, t5, 255
    li t1, 255
    bltu t0, t1, __LBB6_90
__LBB6_40:
    li t5, 255
    sw t5, -96(fp)
    li t5, 3
    sw t5, -100(fp)
__LBB6_41:
    lw t5, -96(fp)
    addi s6, t5, 0
    addi s5, s9, 0
    addi s4, s10, 0
    lw t5, -100(fp)
    addi s8, t5, 0
    b __LBB6_53
__LBB6_42:
    andi t0, s10, 255
    li t1, 5
    bgeu t1, t0, __LBB6_44
__LBB6_43:
    subi t0, s10, 5
    addi t1, s11, 0
    b __LBB6_45
__LBB6_44:
    li t1, 2
    addi t0, zero, 0
__LBB6_45:
    lw t5, -88(fp)
    addi s6, t5, 0
    addi s5, s9, 0
    addi s4, t0, 0
    addi s8, t1, 0
    b __LBB6_53
__LBB6_46:
    addi t5, s9, 5
    sw t5, -104(fp)
    andi t0, t5, 255
    li t1, 255
    bltu t0, t1, __LBB6_91
__LBB6_47:
    li t5, 255
    sw t5, -108(fp)
    li t5, 1
    sw t5, -112(fp)
__LBB6_48:
    lw t5, -88(fp)
    addi s6, t5, 0
    lw t5, -108(fp)
    addi s5, t5, 0
    addi s4, s10, 0
    lw t5, -112(fp)
    addi s8, t5, 0
    b __LBB6_53
__LBB6_49:
    lw t5, -88(fp)
    andi t0, t5, 255
    li t1, 5
    bgeu t1, t0, __LBB6_51
__LBB6_50:
    lw t5, -88(fp)
    subi t0, t5, 5
    addi t1, s11, 0
    b __LBB6_52
__LBB6_51:
    addi t0, zero, 0
    addi t1, zero, 0
__LBB6_52:
    addi s6, t0, 0
    addi s5, s9, 0
    addi s4, s10, 0
    addi s8, t1, 0
__LBB6_53:
    andi a0, s4, 255
    andi a1, s5, 255
    andi a2, s6, 255
    lw t5, -84(fp)
    andi a3, t5, 255
    bl ra, __z9SetWS2812u8u8u8u8
    addi s7, s6, 0
    addi s2, s5, 0
    addi s3, s4, 0
    addi s1, s8, 0
    b __LBB6_55
__LBB6_54:
    lw t5, -84(fp)
    andi a3, t5, 255
    addi a0, zero, 0
    addi a1, zero, 0
    addi a2, zero, 0
    bl ra, __z9SetWS2812u8u8u8u8
    lw t5, -88(fp)
    addi s7, t5, 0
    addi s2, s9, 0
    addi s3, s10, 0
    addi s1, s11, 0
__LBB6_55:
    lw t5, -44(fp)
    sw t5, -116(fp)
    addi s5, s7, 0
__LBB6_56:
__LBB6_57:
    li t0, 63488
    lw t0, 2044(t0)
    andi t0, t0, 1
    sltu t0, zero, t0
__LBB6_58:
    beq t0, zero, __LBB6_92
__LBB6_59:
__LBB6_60:
    li t0, 63488
    lw s6, 2047(t0)
__LBB6_61:
    andi t0, s6, 255
    sltiu t0, t0, 49
    xori t0, t0, 1
    andi t1, s6, 255
    li t2, 54
    sltu t1, t2, t1
    xori t1, t1, 1
    and t0, t0, t1
    bne t0, zero, __LBB6_79
__LBB6_62:
    andi t0, s6, 255
    xori t0, t0, 43
    beq t0, zero, __LBB6_75
__LBB6_63:
    andi t0, s6, 255
    xori t0, t0, 45
    beq t0, zero, __LBB6_71
__LBB6_64:
__LBB6_65:
__LBB6_66:
__LBB6_67:
    li t0, 63488
    lw t0, 2044(t0)
    andi t0, t0, 2
    bne t0, zero, __LBB6_67
__LBB6_68:
    li t0, 63488
    sb s6, 2047(t0)
__LBB6_69:
    lw t5, -84(fp)
    addi s7, t5, 0
    lw t5, -80(fp)
    addi s8, t5, 0
    b __LBB6_82
__LBB6_70:
    li t0, 63488
    lw t0, 2044(t0)
    andi t0, t0, 2
    bne t0, zero, __LBB6_67
    b __LBB6_68
__LBB6_71:
    lw t5, -84(fp)
    andi t0, t5, 255
    li t1, 8
    bgeu t1, t0, __LBB6_73
__LBB6_72:
    lw t5, -84(fp)
    subi s4, t5, 8
    b __LBB6_74
__LBB6_73:
    addi s4, zero, 0
__LBB6_74:
    la a0, string.14
    bl ra, __z5WritePu8
    andi a0, s4, 255
    bl ra, __z12WriteIntegeru32
    la a0, string.15
    bl ra, __z5WritePu8
    addi s7, s4, 0
    lw t5, -80(fp)
    addi s8, t5, 0
    b __LBB6_82
__LBB6_75:
    lw t5, -84(fp)
    andi t0, t5, 255
    li t1, 247
    bgeu t0, t1, __LBB6_77
__LBB6_76:
    lw t5, -84(fp)
    addi s4, t5, 8
    b __LBB6_78
__LBB6_77:
    li s4, 255
__LBB6_78:
    la a0, string.14
    bl ra, __z5WritePu8
    andi a0, s4, 255
    bl ra, __z12WriteIntegeru32
    la a0, string.15
    bl ra, __z5WritePu8
    addi s7, s4, 0
    lw t5, -80(fp)
    addi s8, t5, 0
    b __LBB6_82
__LBB6_79:
    subi t0, s6, 49
    andi t0, t0, 7
    li t1, 1
    sll t0, t1, t0
    lw t5, -80(fp)
    xor t0, t5, t0
__LBB6_80:
    li t1, 63488
    sb t0, 2032(t1)
__LBB6_81:
    lw t5, -84(fp)
    addi s7, t5, 0
    addi s8, t0, 0
__LBB6_82:
    addi s4, s7, 0
    addi s6, s8, 0
__LBB6_83:
    addi t5, s4, 0
    sw t5, -84(fp)
    lw t5, -116(fp)
    sw t5, -40(fp)
    lw t5, -20(fp)
    sw t5, -24(fp)
    lw t5, -76(fp)
    sw t5, -36(fp)
    addi t5, s6, 0
    sw t5, -80(fp)
    addi t5, s5, 0
    sw t5, -88(fp)
    addi s9, s2, 0
    addi s10, s3, 0
    addi s11, s1, 0
    li t0, 63488
    lw t5, 2028(t0)
    sw t5, -32(fp)
    b __LBB6_17
__LBB6_84:
    lw t5, -60(fp)
    lw s7, 0(t5)
    la a0, string.8
    bl ra, __z5WritePu8
    addi a0, s7, 0
    bl ra, __z16WriteHexadecimalu32
    la a0, string.9
    bl ra, __z5WritePu8
    lw t5, -60(fp)
    addi a0, t5, 0
    bl ra, __z16WriteHexadecimalu32
    la a0, string.7
    bl ra, __z9WriteLinePu8
    lw t5, -60(fp)
    addi t0, t5, 4
__LBB6_85:
    lw t5, -16(fp)
    addi t5, t5, 1
    sw t5, -16(fp)
    addi t5, t0, 0
    sw t5, -60(fp)
    li t0, 16
    lw t5, -16(fp)
    blt t5, t0, __LBB6_84
    b __LBB6_8
__LBB6_86:
    lw t5, -24(fp)
    sw t5, -48(fp)
    lw t5, -36(fp)
    sw t5, -56(fp)
    b __LBB6_25
__LBB6_87:
    lw t5, -28(fp)
    sw t5, -52(fp)
    b __LBB6_24
__LBB6_88:
    lw t5, -40(fp)
    sw t5, -116(fp)
    lw t5, -88(fp)
    addi s5, t5, 0
    addi s2, s9, 0
    addi s3, s10, 0
    addi s1, s11, 0
    li t0, 63488
    lw t0, 2044(t0)
    andi t0, t0, 1
    sltu t0, zero, t0
    b __LBB6_58
__LBB6_89:
    lw t5, -64(fp)
    sw t5, -68(fp)
    addi t5, s11, 0
    sw t5, -72(fp)
    b __LBB6_34
__LBB6_90:
    lw t5, -92(fp)
    sw t5, -96(fp)
    addi t5, s11, 0
    sw t5, -100(fp)
    b __LBB6_41
__LBB6_91:
    lw t5, -104(fp)
    sw t5, -108(fp)
    addi t5, s11, 0
    sw t5, -112(fp)
    b __LBB6_48
__LBB6_92:
    lw t5, -84(fp)
    addi s4, t5, 0
    lw t5, -80(fp)
    addi s6, t5, 0
    b __LBB6_83

	.data
string.0:
	.byte	48, 120, 0
string.1:
	.byte	83, 118, 97, 114, 111, 103, 32, 105, 110, 116, 101, 114, 97, 99, 116, 105
	.byte	118, 101, 32, 116, 101, 114, 109, 105, 110, 97, 108, 32, 105, 110, 105, 116
	.byte	105, 97, 108, 105, 122, 101, 100, 33, 0
string.2:
	.byte	84, 121, 112, 101, 32, 97, 110, 121, 116, 104, 105, 110, 103, 32, 116, 111
	.byte	32, 101, 99, 104, 111, 44, 32, 112, 114, 101, 115, 115, 32, 49, 45, 54
	.byte	32, 116, 111, 32, 116, 111, 103, 103, 108, 101, 32, 76, 69, 68, 115, 44
	.byte	32, 111, 114, 32, 43, 47, 45, 32, 116, 111, 32, 99, 104, 97, 110, 103
	.byte	101, 32, 82, 71, 66, 32, 98, 114, 105, 103, 104, 116, 110, 101, 115, 115
	.byte	46, 0
string.3:
	.byte	80, 114, 101, 115, 115, 32, 116, 104, 101, 32, 98, 117, 116, 116, 111, 110
	.byte	32, 111, 110, 32, 116, 104, 101, 32, 98, 111, 97, 114, 100, 32, 116, 111
	.byte	32, 99, 121, 99, 108, 101, 32, 87, 83, 50, 56, 49, 50, 32, 97, 110
	.byte	105, 109, 97, 116, 105, 111, 110, 32, 109, 111, 100, 101, 115, 46, 0
string.4:
	.byte	82, 117, 110, 110, 105, 110, 103, 32, 83, 68, 82, 65, 77, 32, 116, 101
	.byte	115, 116, 46, 46, 46, 0
string.5:
	.byte	87, 114, 105, 116, 116, 101, 110, 32, 0
string.6:
	.byte	32, 116, 111, 32, 0
string.7:
	.byte	46, 0
string.8:
	.byte	82, 101, 97, 100, 32, 0
string.9:
	.byte	32, 102, 114, 111, 109, 32, 0
string.10:
	.byte	83, 68, 82, 65, 77, 32, 116, 101, 115, 116, 32, 102, 97, 105, 108, 101
	.byte	100, 33, 0
string.11:
	.byte	83, 68, 82, 65, 77, 32, 116, 101, 115, 116, 32, 115, 117, 99, 99, 101
	.byte	115, 115, 102, 117, 108, 33, 0
string.12:
	.byte	87, 83, 50, 56, 49, 50, 32, 77, 111, 100, 101, 58, 32, 0
string.13:
	.byte	10, 0
string.14:
	.byte	66, 114, 105, 103, 104, 116, 110, 101, 115, 115, 58, 32, 0
string.15:
	.byte	47, 50, 53, 53, 10, 0
