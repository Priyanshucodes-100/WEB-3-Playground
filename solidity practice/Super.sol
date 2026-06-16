// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;
//super is used to call a function from the parent contract.
//When a child contract overrides a parent's function, the parent's function is hidden.
//If you still want to execute the parent's logic, use super.

contract A{
    event Log(string messagae);

    function foo() public virtual {
        emit Log("A.foo called");
    }

    function bar() public virtual {
        emit Log("A.bar called");
    }
}

contract B is A {
    function foo() public virtual override{
        emit Log("B.foo called");
        A.foo();

    }

    function bar() public virtual override{
        emit Log("B.bar called");
        super.bar();
    }

}

contract C is A{
    function foo() public virtual override {
        emit Log("C.foo called");
        A.foo();
    }

    function bar() public virtual override {
        emit Log("C.bar called");
        super.bar();

    }

}

contract D is B,C{
    function foo() public override(B, C){
        super.foo();
    }

    function bar()public override(B,C) {
        super.bar();
    }
}