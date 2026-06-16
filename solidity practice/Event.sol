// SPDX-License-Identifier: MIT
pragma solidity ^0.8.3;

contract Event {
    //Event declaration
    //Up to 3 parameters can be indexed
    //Indexed parameters helps you filter the logs by the indexed parameter

    event log (address indexed sender, string message);
    event anotherlog();

    function test()public{

        emit log(msg.sender, "HEY!");
        emit log(msg.sender, "YOU ARE WELCOME");
        emit anotherlog();
    }
}
