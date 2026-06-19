// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

// ARCHITECTURE:
//
//   [ Caller Contract ]
//          |
//          | encode function + args → bytes
//          v
//     target.call(data)
//          |
//          v
//   [ Target Contract ]
//          |
//          | runs setValue(num)
//          v
//   returns (bool ok, bytes data)
//          |
//          v
//   require(ok) in Caller

contract Target {
    uint256 public value;

    function setValue(uint256 _value) external {
        value = _value;
    }
}

contract Caller {
    // Easy way (high-level — not low-level call)
    function highLevelSet(address target, uint256 num) external {
        Target(target).setValue(num);
    }

    // Basic low-level call()
    function lowLevelSet(address target, uint256 num) external {
        bytes memory data = abi.encodeWithSignature("setValue(uint256)", num);
        (bool ok, ) = target.call(data);
        require(ok, "call failed");
    }

    // call() + send ETH
    function sendEth(address payable target) external payable {
        require(msg.value > 0, "Send ETH");
        (bool ok, ) = target.call{value: msg.value}("");
        require(ok, "ETH send failed");
    }
}


// ┌─────────────┐
// │   Caller    │
// │ lowLevelSet │
// └──────┬──────┘
//        │ 1. encode "setValue(42)" → bytes
//        │ 2. target.call(bytes)
//        v
// ┌─────────────┐
// │   Target    │
// │ setValue(42)│  → value = 42
// └──────┬──────┘
//        │ 3. returns ok = true
//        v
// ┌─────────────┐
// │   Caller    │
// │ require(ok) │
// └─────────────┘