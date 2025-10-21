#include "BasicBlock.hpp"
#include "Constant.hpp"
#include "Function.hpp"
#include "IRBuilder.hpp"
#include "Module.hpp"
#include "Type.hpp"

#include <iostream>
#include <memory>
#define CONST_INT(num) ConstantInt::get(num, module)
int main() {
    auto module = new Module();
    Type *Int32Type = module->get_int32_type();
    auto *arrayType = ArrayType::get(Int32Type, 10);
    auto mainFun = Function::create(FunctionType::get(Int32Type, {Int32Type}), "main", module);
    auto bb = BasicBlock::create(module, "entry", mainFun);
    auto builder = new IRBuilder(nullptr, module);
    builder->set_insert_point(bb);
    auto allocaA = builder->create_alloca(arrayType);
    auto a0 = builder->create_gep(allocaA, {CONST_INT(0), CONST_INT(0)});
    auto a1 = builder->create_gep(allocaA, {CONST_INT(0), CONST_INT(1)});
    builder->create_store(CONST_INT(10), a0);
    auto val_a0 = builder->create_load(a0);
    auto res = builder->create_imul(val_a0, CONST_INT(2));
    builder->create_store(res, a1);
    builder->create_ret(res);
    std::cout << module->print();
    delete module;
    return 0;
}