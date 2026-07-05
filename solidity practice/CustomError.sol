// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// Practice: custom errors (since Solidity 0.8.4).
// They are cheaper on gas than require() with a string message,
// and they can carry useful data back to the caller.
contract CustomError {
    address public owner;

    // custom errors — can take parameters
    error NotOwner(address caller);
    error InsufficientBalance(uint256 requested, uint256 available);

    constructor() {
        owner = msg.sender;
    }

    // reverts with NotOwner(...) if the caller isn't the owner
    function onlyOwnerAction() public view {
        if (msg.sender != owner) {
            revert NotOwner(msg.sender);
        }
    }

    // reverts with InsufficientBalance(...) if asking for more than the contract holds
    function checkWithdraw(uint256 amount) public view {
        uint256 balance = address(this).balance;
        if (amount > balance) {
            revert InsufficientBalance(amount, balance);
        }
    }
}
