// SPDX-License-Identifier: MIT
pragma solidity ^0.8.3;
//Data location 3 TYPES
//1.Storage
//2.Memory
//3.Call data

//In storage when we defined data in storage that data is stored on a blockchain
//the data defined in the memory that data will exist in the function
//the data defined in calldata will be an argument.

contract Datatlocation{
    uint[] public arr;
    mapping(uint => address) map;
    struct MyStruct{
        uint foo;
    }
    mapping(uint => MyStruct) myStructs;

    function f() public {

        _f(arr, map, myStructs[1]);
        MyStruct storage myStruct = myStructs[1];
        MyStruct memory myMemStruct = MyStruct(0);
    }

    function _f(
        uint[] storage _arr,
        mapping(uint => address) storage _map,
        MyStruct storage _myStruct
    ) internal {

    }

    function g(uint[] memory _arr)public returns (uint[]memory){

    }

    function h(uint[] calldata _arr) external{
        
    }
}