// delegatecall = use someone else’s code, but keep your own storage — the foundation of upgradeable smart contracts.
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract Logic {
    uint256 public value;

    function setValue(uint256 _value) external {
        value = _value; // delegatecall → writes to Proxy's storage
    }

    function addValue(uint256 _add) external {
        value += _add;
    }
}

contract Proxy {
    uint256 public value;
    address public logicContract;

    constructor(address _logic) {
        logicContract = _logic;
    }

    function delegateSet(uint256 num) external {
        (bool ok, ) = logicContract.delegatecall(
            abi.encodeWithSignature("setValue(uint256)", num)
        );
        require(ok, "delegatecall failed");
    }

    function delegateAdd(uint256 num) external {
        (bool ok, ) = logicContract.delegatecall(
            abi.encodeWithSignature("addValue(uint256)", num)
        );
        require(ok, "delegatecall failed");
    }

    // Compare: normal call changes Logic, not Proxy
    function normalCallSet(uint256 num) external {
        Logic(logicContract).setValue(num);
    }
}