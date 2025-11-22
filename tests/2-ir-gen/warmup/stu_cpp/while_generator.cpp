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
    auto builder = new IRBuilder(nullptr, module);
    Type *Int32Type = module->get_int32_type();
    auto mainFun = Function::create(FunctionType::get(Int32Type, {Int32Type}), "main", module);
    auto entryBB = BasicBlock::create(module, "entry", mainFun);
    auto LOOPBB = BasicBlock::create(module, "loop", mainFun);
    auto ContBB = BasicBlock::create(module, "continue", mainFun);
    auto endBB = BasicBlock::create(module, "end", mainFun);
    builder->set_insert_point(entryBB);
    auto a_ptr = builder->create_alloca(Int32Type);
    auto i_ptr = builder->create_alloca(Int32Type);
    builder->create_store(CONST_INT(10), a_ptr);
    builder->create_store(CONST_INT(0), i_ptr);
    builder->create_br(LOOPBB);
    builder->set_insert_point(LOOPBB);
    auto i_val = builder->create_load(i_ptr);
    auto icmp = builder->create_icmp_ge(i_val, CONST_INT(10));
    builder->create_cond_br(icmp, endBB, ContBB);
    builder->set_insert_point(ContBB);
    auto sum = builder->create_iadd(i_val, CONST_INT(1));
    builder->create_store(sum, i_ptr);
    auto a_val = builder->create_load(a_ptr);
    auto a_sum = builder->create_iadd(a_val, sum);
    builder->create_store(a_sum, a_ptr);
    builder->create_br(LOOPBB);
    builder->set_insert_point(endBB);
    auto res = builder->create_load(a_ptr);
    builder->create_ret(res);
    std::cout << module->print();
    delete module;
    return 0;
}
