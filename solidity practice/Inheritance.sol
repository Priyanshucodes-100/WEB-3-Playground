// SPDX-License-Identifier: MIT
pragma solidity ^0.8.3;

contract A{
    function foo() public pure virtual returns (string memory){
        return "A";
    }
    //contracts inherit other contract by using the keyword 'is'.

}
contract B is A{
    //override A.foo( )
    function foo() public pure virtual override returns (string memory){
        return "B";
    }
}
    
contract C is A{
    //override A.foo()
    function foo() public pure virtual override returns(string memory){
        return "C";
    }
}

//contracts can inherit from multiple parent contracts.
//when a function is called that is defined multiple times in
// different contracts, parent contracts are searched from 
//right to left, and in depth-first manneer.
contract D is B,C{
    //D.foo() returns "C"
    //Since C is the right most parent contract with function foo()
    function foo() public pure override(B,C)returns (string memory){
        return super.foo();
    }
}

contract E is C,B{
    //E.foo() returns "B"
    //Since B is the right most parent contract with function foo()
    function foo()public pure override(C,B) returns(string memory){
        return super.foo();
    }
}

//Inheritance must be ordered from "most base-like" to "most-derived".
//swapping the order of A and B will throw compilation error.

contract F is A,B{
    function foo() public pure override(A,B) returns (string memory){
        return super.foo();
    }
}