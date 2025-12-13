; ModuleID = 'cminus'
source_filename = "/home/mjy/2025ustc-jianmu-compiler/tests/4-opt/testcases/8_return_early.cminus"

declare i32 @input()

declare void @output(i32)

declare void @outputFloat(float)

define i32 @main() {
main_entry:
  %flags = alloca [10 x i32]
  %op1 = call i32 @input()
  br label %main_1
main_1:                                                ; preds = %main_entry, %main_2
  %op50 = phi i32 [ 0, %main_entry ], [ %op11, %main_2 ]
  %op3 = icmp slt i32 %op50, 10
  %op4 = zext i1 %op3 to i32
  %op5 = icmp ne i32 %op4, 0
  br i1 %op5, label %main_2, label %main_3
main_2:                                                ; preds = %main_1
  %op7 = mul i32 %op1, 2
  %op9 = getelementptr [10 x i32], [10 x i32]* %flags, i32 0, i32 %op50
  store i32 %op7, i32* %op9
  %op11 = add i32 %op50, 1
  br label %main_1
main_3:                                                ; preds = %main_1
  %op13 = icmp sgt i32 %op50, 1
  %op14 = zext i1 %op13 to i32
  %op15 = icmp ne i32 %op14, 0
  br i1 %op15, label %main_4, label %main_6
main_4:                                                ; preds = %main_3
  %op17 = icmp slt i32 %op50, 10
  %op18 = zext i1 %op17 to i32
  %op19 = icmp ne i32 %op18, 0
  br i1 %op19, label %main_7, label %main_9
main_6:                                                ; preds = %main_3
  ret i32 3
main_7:                                                ; preds = %main_4
  ret i32 7
main_9:                                                ; preds = %main_4
  ret i32 2
}
