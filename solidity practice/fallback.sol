// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

// ARCHITECTURE:
//
//   [ User / Wallet ]
//          |
//          |  tx (data + optional ETH)
//          v
//   +-------------------+
//   |  YOUR CONTRACT    |
//   +-------------------+
//          |
//   Match real function?
//          |
//    YES  |  NO
//    v    |    v
// deposit |  ETH + empty? → receive()
//         |  else         → fallback()

contract SimpleFallback {
    uint256 public totalEth;
    address public lastCaller;
    string public lastAction;
    bytes public lastData;

    function deposit() public payable {
        totalEth += msg.value;
        lastCaller = msg.sender;
        lastAction = "deposit";
    }

    receive() external payable {
        totalEth += msg.value;
        lastCaller = msg.sender;
        lastAction = "receive";
    }

    fallback() external payable {
        lastData = msg.data;
        lastCaller = msg.sender;
        lastAction = "fallback";
        if (msg.value > 0) {
            totalEth += msg.value;
        }
    }
}pragma solidity ^0.8.30;

// receive()  = ETH sent with EMPTY calldata
// fallback() = unknown function OR data that does not match any function
// call()       = low-level manual call to another contract

contract FallbackDemo {
    uint256 public totalEth;
    address public lastSender;
    bytes public lastCalldata;
    string public lastHit;

    // Plain ETH send (no function name)
    receive() external payable {
        totalEth += msg.value;
        lastSender = msg.sender;
    }

}


//when we use fallback method ,and someone send ether in contract via transfer method or send method in that cas the minimum we have to pay is 2300eth.

//fallback function must be declared as external

