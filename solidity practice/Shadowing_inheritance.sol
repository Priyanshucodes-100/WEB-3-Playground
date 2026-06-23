// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract Parent {

    string public contractName = "Contract A";

    function getContractName() public view returns (string memory) {
        return contractName;
    }

    function displayName() public view returns (string memory) {
        return getContractName();
    }
}

//shadowing is disallowed in solidity 0.6
//this will not compile
//contract B is Parent{
    //string public contractName = "Contract B";
    //}

contract Child is Parent {

    //This is the correct way to override inherited state variables.
    constructor() {
        contractName = "Contract C";
    }
}