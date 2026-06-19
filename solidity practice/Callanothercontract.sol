// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;


// ┌─────────────┐
// │   Caller    │
// └──────┬──────┘
//        │  otherAddr + function + args
//        v
// ┌─────────────┐
// │    Other    │  setNumber(25)
// │ number = 25 │
// └─────────────┘


// ============================================================
// HOW TO CALL ANOTHER CONTRACT IN SOLIDITY
// ============================================================

//
//   [ Contract A: Caller ]
//            |
//            |  needs: other contract ADDRESS
//            v
//   +-----------------------------------+
//   |  Method 1: High-level (easiest) |
//   |  OtherContract(addr).func(args)  |
//   +-----------------------------------+
//            |
//   +-----------------------------------+
//   |  Method 2: Interface (clean)     |
//   |  IOther(addr).func(args)          |
//   +-----------------------------------+
//            |
//   +-----------------------------------+
//   |  Method 3: Low-level call()       |
//   |  addr.call(encodedBytes)          |
//   +-----------------------------------+
//            v
//   [ Contract B: Other / Target ]
//
// ============================================================

// --- Contract B (the one being called) ---
contract Other {
    uint256 public number;
    address public lastCaller;

    function setNumber(uint256 _num) external {
        number = _num;
        lastCaller = msg.sender; // who called this function
    }

    function getNumber() external view returns (uint256) {
        return number;
    }
}

// --- Interface: only function signatures, no implementation ---
interface IOther {
    function setNumber(uint256 _num) external;
    function getNumber() external view returns (uint256);
}

// --- Contract A (calls Other in 3 ways) ---
contract Caller {
    // METHOD 1: High-level call using contract type
    function callByContractType(address otherAddr, uint256 num) external {
        Other(otherAddr).setNumber(num);
    }

    // METHOD 2: High-level call using interface (best practice)
    function callByInterface(address otherAddr, uint256 num) external returns (uint256) {
        IOther(otherAddr).setNumber(num);
        return IOther(otherAddr).getNumber();
    }

    // METHOD 3: Low-level call() — manual encoding
    function callByLowLevel(address otherAddr, uint256 num) external {
        bytes memory data = abi.encodeWithSignature(
            "setNumber(uint256)",
            num
        );
        (bool ok, ) = otherAddr.call(data);
        require(ok, "call failed");
    }
}


// ============================================================
// REMIX TEST
// ============================================================
// 1. Deploy Other
// 2. Deploy Caller
// 3. Caller.callByInterface → otherAddr = Other address, num = 25
// 4. Other.number → 25
// 5. Other.lastCaller → Caller contract address
//
// POINT: msg.sender inside Other = Caller contract (not your wallet)


// One contract runs a function on a different contract address.

// You always need:

// Address of the other contract
// Function to call
// Arguments (if any)
// Your Contract (Caller)  ──────>  Other 


