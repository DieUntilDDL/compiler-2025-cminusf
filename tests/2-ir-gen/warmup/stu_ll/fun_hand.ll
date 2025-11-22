define i32 @callee(i32 %0){
    %2 = mul i32 %0, 2;
    ret i32 %2;
}
define i32 @main(){
    %1 = call i32 @callee(i32 110);
    ret i32 %1;
}