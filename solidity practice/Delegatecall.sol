// delegatecall = use someone else’s code, but keep your own storage — the foundation of upgradeable smart contracts.
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract Logic {

    uint256 public value;

    function updateValue(uint256 _value) external {
        value = _value; // delegatecall → writes to Proxy's storage
    }

    function increaseValue(uint256 _amount) external {
        value += _amount;
    }
}

contract Proxy {

    uint256 public value;
    address public implementation;

    constructor(address _implementation) {
        implementation = _implementation;
    }

    function delegateUpdate(uint256 newValue) external {
        (bool success, ) = implementation.delegatecall(
            abi.encodeWithSelector(Logic.updateValue.selector, newValue)
        );
        require(success, "Delegatecall failed");
    }

    function delegateIncrease(uint256 amount) external {
        (bool success, ) = implementation.delegatecall(
            abi.encodeWithSelector(Logic.increaseValue.selector, amount)
        );
        require(success, "Delegatecall failed");
    }

    // Compare: normal call changes Logic, not Proxy
    function normalUpdate(uint256 newValue) external {
        Logic(implementation).updateValue(newValue);
    }

    // Returns the address of the implementation contract
    function getImplementation() external view returns (address) {
        return implementation;
    }
}