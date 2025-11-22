define i32 @main(){
    %1 = fadd float 5.5546875, 0.0;这是最接近5.555的二进制浮点数，防止无限的小数位无法表达
    %2 = fcmp ugt float %1, 1.0;
    br i1 %2, label %truebb, label %falsebb;
falsebb:
    ret i32 0;
truebb:
    ret i32 233;
}