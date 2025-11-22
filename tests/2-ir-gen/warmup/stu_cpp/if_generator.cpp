#include "BasicBlock.hpp"
#include "Constant.hpp"
#include "Function.hpp"
#include "IRBuilder.hpp"
#include "Module.hpp"
#include "Type.hpp"

#include <iostream>
#include <memory>

#define CONST_INT(num) ConstantInt::get(num, module)
#define CONST_FP(num) ConstantFP::get(num, module)
int main() {
    auto module = new Module();
    auto builder = new IRBuilder(nullptr, module);
    Type *Int32Type = module->get_int32_type();
    Type *FloatType = module->get_float_type();
    auto mainFun = Function::create(FunctionType::get(Int32Type, {}), "main", module);
    auto bb = BasicBlock::create(module, "entry", mainFun);
    auto TrueBB = BasicBlock::create(module, "truebb", mainFun);
    auto FalseBB = BasicBlock::create(module, "falsebb", mainFun);
    builder->set_insert_point(bb);
    auto Float_ptr = builder->create_alloca(FloatType);
    builder->create_store(CONST_FP(5.5546875), Float_ptr);
    auto Float_val = builder->create_load(Float_ptr);
    auto fcmp = builder->create_fcmp_gt(Float_val, CONST_FP(1));
    builder->create_cond_br(fcmp, TrueBB, FalseBB);
    builder->set_insert_point(TrueBB);
    builder->create_ret(CONST_INT(233));
    builder->set_insert_point(FalseBB);
    builder->create_ret(CONST_INT(0));
    std::cout << module->print();
    delete module;
    return 0;
}