; ModuleID = 'cminus'
source_filename = "/home/mjy/2025ustc-jianmu-compiler/tests/4-opt/testcases/5_complex2.cminus"

@x = global [10 x float] zeroinitializer
declare i32 @input()

declare void @output(i32)

declare void @outputFloat(float)

define i32 @minloc(float* %arg0, float %arg1, i32 %arg2) {
minloc_entry:
  %op2 = fptosi float %arg1 to i32
  %op4 = fptosi float %arg1 to i32
  %op6 = getelementptr float, float* %arg0, i32 %op4
  %op7 = load float, float* %op6
  %op8 = fptosi float %op7 to i32
  %op10 = sitofp i32 1 to float
  %op11 = fadd float %arg1, %op10
  %op12 = fptosi float %op11 to i32
  br label %minloc_1
minloc_1:                                                ; preds = %minloc_entry, %minloc_5
  %op36 = phi i32 [ %op12, %minloc_entry ], [ %op34, %minloc_5 ]
  %op38 = phi i32 [ %op8, %minloc_entry ], [ %op37, %minloc_5 ]
  %op40 = phi i32 [ %op2, %minloc_entry ], [ %op39, %minloc_5 ]
  %op15 = icmp slt i32 %op36, %arg2
  %op16 = zext i1 %op15 to i32
  %op17 = icmp ne i32 %op16, 0
  br i1 %op17, label %minloc_2, label %minloc_3
minloc_2:                                                ; preds = %minloc_1
  %op20 = getelementptr float, float* %arg0, i32 %op36
  %op21 = load float, float* %op20
  %op23 = sitofp i32 %op38 to float
  %op24 = fcmp ult float %op21, %op23
  %op25 = zext i1 %op24 to i32
  %op26 = icmp ne i32 %op25, 0
  br i1 %op26, label %minloc_4, label %minloc_5
minloc_3:                                                ; preds = %minloc_1
  ret i32 %op40
minloc_4:                                                ; preds = %minloc_2
  %op29 = getelementptr float, float* %arg0, i32 %op36
  %op30 = load float, float* %op29
  %op31 = fptosi float %op30 to i32
  br label %minloc_5
minloc_5:                                                ; preds = %minloc_2, %minloc_4
  %op37 = phi i32 [ %op38, %minloc_2 ], [ %op31, %minloc_4 ]
  %op39 = phi i32 [ %op40, %minloc_2 ], [ %op36, %minloc_4 ]
  %op34 = add i32 %op36, 1
  br label %minloc_1
}
define void @sort(float* %arg0, i32 %arg1, float %arg2) {
sort_entry:
  br label %sort_4
sort_1:                                                ; preds = %sort_2, %sort_4
  %op35 = phi i32 [ %op34, %sort_2 ], [ %op38, %sort_4 ]
  %op6 = sitofp i32 %op35 to float
  %op7 = fcmp ult float %op6, %op5
  %op8 = zext i1 %op7 to i32
  %op9 = icmp ne i32 %op8, 0
  br i1 %op9, label %sort_2, label %sort_3
sort_2:                                                ; preds = %sort_1
  %op12 = sitofp i32 %op35 to float
  %op15 = call i32 @minloc(float* %arg0, float %op12, i32 %op14)
  %op18 = getelementptr float, float* %arg0, i32 %op15
  %op19 = load float, float* %op18
  %op20 = fptosi float %op19 to i32
  %op23 = getelementptr float, float* %arg0, i32 %op35
  %op24 = load float, float* %op23
  %op27 = getelementptr float, float* %arg0, i32 %op15
  store float %op24, float* %op27
  %op31 = getelementptr float, float* %arg0, i32 %op35
  %op32 = sitofp i32 %op20 to float
  store float %op32, float* %op31
  %op34 = add i32 %op35, 1
  br label %sort_1
sort_3:                                                ; preds = %sort_1
  ret void
sort_4:                                                ; preds = %sort_entry
  %op38 = phi i32 [ %arg1, %sort_entry ]
  %op38 = phi i32 [ %arg1, %sort_entry ]
  %op4 = sitofp i32 1 to float
  %op5 = fsub float %arg2, %op4
  %op14 = fptosi float %arg2 to i32
  br label %sort_1
}
define void @main() {
main_entry:
  br label %main_1
main_1:                                                ; preds = %main_entry, %main_2
  %op23 = phi i32 [ 0, %main_entry ], [ %op10, %main_2 ]
  %op2 = icmp slt i32 %op23, 10
  %op3 = zext i1 %op2 to i32
  %op4 = icmp ne i32 %op3, 0
  br i1 %op4, label %main_2, label %main_3
main_2:                                                ; preds = %main_1
  %op5 = call i32 @input()
  %op7 = getelementptr [10 x float], [10 x float]* @x, i32 0, i32 %op23
  %op8 = sitofp i32 %op5 to float
  store float %op8, float* %op7
  %op10 = add i32 %op23, 1
  br label %main_1
main_3:                                                ; preds = %main_1
  %op11 = getelementptr [10 x float], [10 x float]* @x, i32 0, i32 0
  %op12 = sitofp i32 10 to float
  call void @sort(float* %op11, i32 0, float %op12)
  br label %main_4
main_4:                                                ; preds = %main_3, %main_5
  %op24 = phi i32 [ 0, %main_3 ], [ %op22, %main_5 ]
  %op14 = icmp slt i32 %op24, 10
  %op15 = zext i1 %op14 to i32
  %op16 = icmp ne i32 %op15, 0
  br i1 %op16, label %main_5, label %main_6
main_5:                                                ; preds = %main_4
  %op18 = getelementptr [10 x float], [10 x float]* @x, i32 0, i32 %op24
  %op19 = load float, float* %op18
  %op20 = fptosi float %op19 to i32
  call void @output(i32 %op20)
  %op22 = add i32 %op24, 1
  br label %main_4
main_6:                                                ; preds = %main_4
  ret void
}
