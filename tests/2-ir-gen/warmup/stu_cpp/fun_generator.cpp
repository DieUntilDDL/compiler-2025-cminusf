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
    std::vector<Type *> Ints(1, Int32Type);
    auto calleeFunTy = FunctionType::get(Int32Type, Ints);
    auto calleeFun = Function::create(calleeFunTy, "callee", module);
    auto bb = BasicBlock::create(module, "entry", calleeFun);
    builder->set_insert_point(bb);
    std::vector<Value *> args;
    for (auto &arg : calleeFun->get_args()) {
        args.push_back(&arg);
    }
    auto callee_a = builder->create_alloca(Int32Type);
    builder->create_store(args[0], callee_a);
    auto callee_a_val = builder->create_load(callee_a);
    auto res = builder->create_imul(callee_a_val, CONST_INT(2));
    builder->create_ret(res);
    auto mainFun = Function::create(FunctionType::get(Int32Type, {Int32Type}), "main", module);
    auto mainb = BasicBlock::create(module, "entry", mainFun);
    builder->set_insert_point(mainb);
    auto res_main = builder->create_call(calleeFun, {CONST_INT(110)});
    builder->create_ret(res_main);
    std::cout << module->print();
    delete module;
    return 0;
}