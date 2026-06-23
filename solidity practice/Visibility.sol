// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

////VISISBILTY
//Functions and state variables have to declare where they are accessible by other contracts.
//Functions can be declared as

//Public - any contract and account can call
//Private - only inside the contract that defines the function
//internal -Only inside contract that inherits an internal function
//external - only other contracts and accounts can call

contract Base {

    //Private function can only be called
    //inside this contract
    //contracts that inherit thiscontract cannot call this function.

    function privateFunction() private pure returns (string memory) {
        return "private function called";
    }

    function callPrivateFunction() public pure returns (string memory) {
        return privateFunction();
    }

    function internalFunction() internal pure returns (string memory) {
        return "internal function called";
    }

    function callInternalFunction() public pure virtual returns (string memory) {
        return internalFunction();
    }

    function publicFunction() public pure returns (string memory) {
        return "public function called";
    }

    function externalFunction() external pure returns (string memory) {
        return "external function called";
    }

    // Calling a public function from inside the contract
    function usePublicFunction() public pure returns (string memory) {
        return publicFunction();
    }

    string private privateMessage = "my private var";
    string internal internalMessage = "my internal variable";
    string public publicMessage = "my public var";

    //state variable cannot be external so this code wont compile.
    //string external externalVar ="my external variabl
}

contract Child is Base {

    function callInheritedInternal() public pure returns (string memory) {
        return internalFunction();
    }
}