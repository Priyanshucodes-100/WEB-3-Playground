// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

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
        lastHit = "receive";
    }

    // Unknown function call
    fallback() external payable {
        lastCalldata = msg.data;
        lastSender = msg.sender;
        lastHit = "fallback";
        if (msg.value > 0) {
            totalEth += msg.value;
        }
    }

    // Normal function (for comparison)
    function deposit() public payable {
        totalEth += msg.value;
        lastHit = "deposit";
    }
}

contract CallDemo {
    // HIGH-LEVEL call (typed, safe)
    function highLevelDeposit(address payable target) external payable {
        require(msg.value > 0, "Send ETH");
        FallbackDemo(target).deposit{value: msg.value}();
    }

    // LOW-LEVEL call() — encode deposit() manually
    function lowLevelDeposit(address payable target) external payable {
        require(msg.value > 0, "Send ETH");
        bytes memory data = abi.encodeWithSignature("deposit()");
        (bool ok, ) = target.call{value: msg.value}(data);
        require(ok, "call failed");
    }

    // call() fake function -> triggers fallback() on target
    function triggerFallback(address payable target) external payable {
        bytes memory data = abi.encodeWithSignature("notARealFunction()");
        (bool ok, ) = target.call{value: msg.value}(data);
        require(ok, "call failed");
    }

    // call() empty data + ETH -> triggers receive() on target
    function sendEthToReceive(address payable target) external payable {
        require(msg.value > 0, "Send ETH");
        (bool ok, ) = target.call{value: msg.value}("");
        require(ok, "call failed");
    }
}


//when we use fallback method ,and someone send ether in contract via transfer method or send method in that cas the minimum we have to pay is 2300eth.

//fallback function must be declared as external

