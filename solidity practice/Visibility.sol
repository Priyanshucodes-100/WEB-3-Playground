// SPDX-License-Identifier: MIT
pragma solidity ^0.8.3;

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

        function privatefunc() private pure returns (string memory){
            return "private function called";
        }

        function testprivatefunc()public pure returns (string memory){
            return privatefunc();
        }

        function internalfunc() internal pure returns (string memory){
            return "internal function called";
        }

        function testinternalfunc() public pure virtual returns (string memory){
            return internalfunc();
        }

        function publicfunc() public pure returns (string memory){
            return "public function called";
        }

        function externalfunc()external pure returns (string memory){
            return "external function called";
        }

        string private privatevar = "my private var";
        string internal internalvar = "my internal variable";
        string public publicvar = "my public var";

        //state variable cannot be external so this code wont compile.
        //string external externalVar ="my external variabl
    }

    contract child is Base{
        function testinternalfunc()public pure override returns(string memory){
            return internalfunc();
        }
    }