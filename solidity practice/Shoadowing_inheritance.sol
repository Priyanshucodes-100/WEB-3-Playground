// SPDX-License-Identifier: MIT
pragma solidity ^0.8.3;
contract A{
    string public name = "contract A";

    function getname() public view returns (string memory){
        return name;
    }
}
//shadowing is disallowed in solidity 0.6
//this will not compile
//contract B is A{
    //string public name = "contract B";
    //}

    contract C is A{
        //This is the correct way to override inherited state variables.
        constructor(){
            name = "contract C";
            }
    }