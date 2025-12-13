	.text
	.globl main
	.type main, @function
main:
	st.d $ra, $sp, -8
	st.d $fp, $sp, -16
	addi.d $fp, $sp, 0
	addi.d $sp, $sp, -304
	addi.w $a0, $zero, 0
	addi.w $a1, $zero, 48
	bl add_lab4_flag
main_entry:
# %a = alloca i32
	addi.d $t0, $fp, -28
	st.d $t0, $fp, -24
# %flags = alloca [10 x i32]
	addi.d $t0, $fp, -80
	st.d $t0, $fp, -40
# %b1 = alloca i32
	addi.d $t0, $fp, -92
	st.d $t0, $fp, -88
# %op1 = call i32 @input()
	bl input
	st.w $a0, $fp, -96
# br label %main_1
	addi.w $a0, $zero, 0
	st.w $a0, $fp, -100
	b main_1
main_1:
# %op50 = phi i32 [ 0, %main_entry ], [ %op11, %main_2 ]
# %op3 = icmp slt i32 %op50, 10
	ld.w $t0, $fp, -100
	addi.w $t1, $zero, 10
	slt $t0, $t0, $t1
	st.b $t0, $fp, -101
# %op4 = zext i1 %op3 to i32
	ld.b $t0, $fp, -101
	bstrpick.w $t0, $t0, 7, 0
	st.w $t0, $fp, -108
# %op5 = icmp ne i32 %op4, 0
	ld.w $t0, $fp, -108
	addi.w $t1, $zero, 0
	xor $t0, $t0, $t1
	sltu $t0, $zero, $t0
	st.b $t0, $fp, -109
# br i1 %op5, label %main_2, label %main_3
	ld.b $t0, $fp, -109
	bnez $t0, main_2
	b main_3
main_2:
# %op7 = mul i32 %op1, 2
	ld.w $t0, $fp, -96
	addi.w $t1, $zero, 2
	mul.w $t2, $t0, $t1
	st.w $t2, $fp, -116
	addi.w $a0, $zero, 1
	addi.w $a1, $zero, 1
	bl add_lab4_flag
# %op9 = getelementptr [10 x i32], [10 x i32]* %flags, i32 0, i32 %op50
	ld.d $t0, $fp, -40
	ld.w $t1, $fp, -100
	addi.d $t2, $zero, 4
	mul.d $t1, $t1, $t2
	add.d $t2, $t1, $t0
	st.d $t2, $fp, -128
	addi.w $a0, $zero, 1
	addi.w $a1, $zero, 1
	bl add_lab4_flag
# store i32 %op7, i32* %op9
	ld.d $t0, $fp, -128
	ld.w $t1, $fp, -116
	st.w $t1, $t0, 0
# %op11 = add i32 %op50, 1
	ld.w $t0, $fp, -100
	addi.w $t1, $zero, 1
	add.w $t2, $t0, $t1
	st.w $t2, $fp, -132
# br label %main_1
	ld.w $a0, $fp, -132
	st.w $a0, $fp, -100
	b main_1
main_3:
# %op13 = icmp sgt i32 %op50, 1
	ld.w $t0, $fp, -100
	addi.w $t1, $zero, 1
	slt $t0, $t1, $t0
	st.b $t0, $fp, -133
# %op14 = zext i1 %op13 to i32
	ld.b $t0, $fp, -133
	bstrpick.w $t0, $t0, 7, 0
	st.w $t0, $fp, -140
# %op15 = icmp ne i32 %op14, 0
	ld.w $t0, $fp, -140
	addi.w $t1, $zero, 0
	xor $t0, $t0, $t1
	sltu $t0, $zero, $t0
	st.b $t0, $fp, -141
# br i1 %op15, label %main_4, label %main_6
	ld.b $t0, $fp, -141
	bnez $t0, main_4
	b main_6
main_4:
# %op17 = icmp slt i32 %op50, 10
	ld.w $t0, $fp, -100
	addi.w $t1, $zero, 10
	slt $t0, $t0, $t1
	st.b $t0, $fp, -142
# %op18 = zext i1 %op17 to i32
	ld.b $t0, $fp, -142
	bstrpick.w $t0, $t0, 7, 0
	st.w $t0, $fp, -148
# %op19 = icmp ne i32 %op18, 0
	ld.w $t0, $fp, -148
	addi.w $t1, $zero, 0
	xor $t0, $t0, $t1
	sltu $t0, $zero, $t0
	st.b $t0, $fp, -149
# br i1 %op19, label %main_7, label %main_9
	ld.b $t0, $fp, -149
	bnez $t0, main_7
	b main_9
main_5:
# br label %main_10
	b main_10
main_6:
# ret i32 3
	addi.w $a0, $zero, 3
	b main_exit
main_7:
# ret i32 7
	addi.w $a0, $zero, 7
	b main_exit
main_8:
# br label %main_5
	b main_5
main_9:
# ret i32 2
	addi.w $a0, $zero, 2
	b main_exit
main_10:
# %op20 = load i32, i32* %a
	ld.d $t0, $fp, -24
	ld.w $t0, $t0, 0
	st.w $t0, $fp, -156
# %op21 = icmp slt i32 %op20, 10
	ld.w $t0, $fp, -156
	addi.w $t1, $zero, 10
	slt $t0, $t0, $t1
	st.b $t0, $fp, -157
# %op22 = zext i1 %op21 to i32
	ld.b $t0, $fp, -157
	bstrpick.w $t0, $t0, 7, 0
	st.w $t0, $fp, -164
# %op23 = icmp ne i32 %op22, 0
	ld.w $t0, $fp, -164
	addi.w $t1, $zero, 0
	xor $t0, $t0, $t1
	sltu $t0, $zero, $t0
	st.b $t0, $fp, -165
# br i1 %op23, label %main_11, label %main_12
	ld.b $t0, $fp, -165
	bnez $t0, main_11
	b main_12
main_11:
# store i32 0, i32* %b1
	ld.d $t0, $fp, -88
	addi.w $t1, $zero, 0
	st.w $t1, $t0, 0
# br label %main_13
	b main_13
main_12:
# ret i32 5
	addi.w $a0, $zero, 5
	b main_exit
main_13:
# %op24 = load i32, i32* %b1
	ld.d $t0, $fp, -88
	ld.w $t0, $t0, 0
	st.w $t0, $fp, -172
# %op25 = icmp slt i32 %op24, 10
	ld.w $t0, $fp, -172
	addi.w $t1, $zero, 10
	slt $t0, $t0, $t1
	st.b $t0, $fp, -173
# %op26 = zext i1 %op25 to i32
	ld.b $t0, $fp, -173
	bstrpick.w $t0, $t0, 7, 0
	st.w $t0, $fp, -180
# %op27 = icmp ne i32 %op26, 0
	ld.w $t0, $fp, -180
	addi.w $t1, $zero, 0
	xor $t0, $t0, $t1
	sltu $t0, $zero, $t0
	st.b $t0, $fp, -181
# br i1 %op27, label %main_14, label %main_15
	ld.b $t0, $fp, -181
	bnez $t0, main_14
	b main_15
main_14:
# %op28 = load i32, i32* %b1
	ld.d $t0, $fp, -88
	ld.w $t0, $t0, 0
	st.w $t0, $fp, -188
# %op29 = add i32 %op28, 1
	ld.w $t0, $fp, -188
	addi.w $t1, $zero, 1
	add.w $t2, $t0, $t1
	st.w $t2, $fp, -192
# store i32 %op29, i32* %b1
	ld.d $t0, $fp, -88
	ld.w $t1, $fp, -192
	st.w $t1, $t0, 0
# %op30 = load i32, i32* %a
	ld.d $t0, $fp, -24
	ld.w $t0, $t0, 0
	st.w $t0, $fp, -196
# %op31 = getelementptr [10 x i32], [10 x i32]* %flags, i32 0, i32 %op30
	ld.d $t0, $fp, -40
	ld.w $t1, $fp, -196
	addi.d $t2, $zero, 4
	mul.d $t1, $t1, $t2
	add.d $t2, $t1, $t0
	st.d $t2, $fp, -208
	addi.w $a0, $zero, 1
	addi.w $a1, $zero, 1
	bl add_lab4_flag
# %op32 = load i32, i32* %op31
	ld.d $t0, $fp, -208
	ld.w $t0, $t0, 0
	st.w $t0, $fp, -212
	addi.w $a0, $zero, 1
	addi.w $a1, $zero, 3
	bl add_lab4_flag
# %op33 = load i32, i32* %b1
	ld.d $t0, $fp, -88
	ld.w $t0, $t0, 0
	st.w $t0, $fp, -216
# %op34 = getelementptr [10 x i32], [10 x i32]* %flags, i32 0, i32 %op33
	ld.d $t0, $fp, -40
	ld.w $t1, $fp, -216
	addi.d $t2, $zero, 4
	mul.d $t1, $t1, $t2
	add.d $t2, $t1, $t0
	st.d $t2, $fp, -224
	addi.w $a0, $zero, 1
	addi.w $a1, $zero, 1
	bl add_lab4_flag
# store i32 %op32, i32* %op34
	ld.d $t0, $fp, -224
	ld.w $t1, $fp, -212
	st.w $t1, $t0, 0
# %op35 = load i32, i32* %a
	ld.d $t0, $fp, -24
	ld.w $t0, $t0, 0
	st.w $t0, $fp, -228
# %op36 = load i32, i32* %b1
	ld.d $t0, $fp, -88
	ld.w $t0, $t0, 0
	st.w $t0, $fp, -232
# %op37 = add i32 %op35, %op36
	ld.w $t0, $fp, -228
	ld.w $t1, $fp, -232
	add.w $t2, $t0, $t1
	st.w $t2, $fp, -236
# %op38 = getelementptr [10 x i32], [10 x i32]* %flags, i32 0, i32 %op37
	ld.d $t0, $fp, -40
	ld.w $t1, $fp, -236
	addi.d $t2, $zero, 4
	mul.d $t1, $t1, $t2
	add.d $t2, $t1, $t0
	st.d $t2, $fp, -248
	addi.w $a0, $zero, 1
	addi.w $a1, $zero, 1
	bl add_lab4_flag
# %op39 = load i32, i32* %op38
	ld.d $t0, $fp, -248
	ld.w $t0, $t0, 0
	st.w $t0, $fp, -252
	addi.w $a0, $zero, 1
	addi.w $a1, $zero, 3
	bl add_lab4_flag
# %op40 = load i32, i32* %a
	ld.d $t0, $fp, -24
	ld.w $t0, $t0, 0
	st.w $t0, $fp, -256
# %op41 = load i32, i32* %b1
	ld.d $t0, $fp, -88
	ld.w $t0, $t0, 0
	st.w $t0, $fp, -260
# %op42 = mul i32 %op40, %op41
	ld.w $t0, $fp, -256
	ld.w $t1, $fp, -260
	mul.w $t2, $t0, $t1
	st.w $t2, $fp, -264
	addi.w $a0, $zero, 1
	addi.w $a1, $zero, 1
	bl add_lab4_flag
# %op43 = getelementptr [10 x i32], [10 x i32]* %flags, i32 0, i32 %op42
	ld.d $t0, $fp, -40
	ld.w $t1, $fp, -264
	addi.d $t2, $zero, 4
	mul.d $t1, $t1, $t2
	add.d $t2, $t1, $t0
	st.d $t2, $fp, -272
	addi.w $a0, $zero, 1
	addi.w $a1, $zero, 1
	bl add_lab4_flag
# %op44 = load i32, i32* %op43
	ld.d $t0, $fp, -272
	ld.w $t0, $t0, 0
	st.w $t0, $fp, -276
	addi.w $a0, $zero, 1
	addi.w $a1, $zero, 3
	bl add_lab4_flag
# %op45 = icmp slt i32 %op39, %op44
	ld.w $t0, $fp, -252
	ld.w $t1, $fp, -276
	slt $t0, $t0, $t1
	st.b $t0, $fp, -277
# %op46 = zext i1 %op45 to i32
	ld.b $t0, $fp, -277
	bstrpick.w $t0, $t0, 7, 0
	st.w $t0, $fp, -284
# %op47 = icmp ne i32 %op46, 0
	ld.w $t0, $fp, -284
	addi.w $t1, $zero, 0
	xor $t0, $t0, $t1
	sltu $t0, $zero, $t0
	st.b $t0, $fp, -285
# br i1 %op47, label %main_16, label %main_17
	ld.b $t0, $fp, -285
	bnez $t0, main_16
	b main_17
main_15:
# %op48 = load i32, i32* %a
	ld.d $t0, $fp, -24
	ld.w $t0, $t0, 0
	st.w $t0, $fp, -292
# %op49 = add i32 %op48, 1
	ld.w $t0, $fp, -292
	addi.w $t1, $zero, 1
	add.w $t2, $t0, $t1
	st.w $t2, $fp, -296
# store i32 %op49, i32* %a
	ld.d $t0, $fp, -24
	ld.w $t1, $fp, -296
	st.w $t1, $t0, 0
# br label %main_10
	b main_10
main_16:
# ret i32 4
	addi.w $a0, $zero, 4
	b main_exit
main_17:
# br label %main_13
	b main_13
main_exit:
	addi.d $sp, $sp, 304
	ld.d $ra, $sp, -8
	ld.d $fp, $sp, -16
	jr $ra
