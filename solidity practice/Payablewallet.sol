// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

/**
 * Payable contract demo:
 * - send ETH with deposit() or tip()
 * - receive() accepts plain ETH transfers
 * - withdraw your balance
 */
contract PayableWallet {
    address public owner;
    mapping(address => uint256) public balances;

    event Deposited(address indexed user, uint256 amount);
    event Withdrawn(address indexed user, uint256 amount);
    event Received(address indexed from, uint256 amount);

    constructor() {
        owner = msg.sender;
    }

    // Accept ETH when someone calls deposit()
    function deposit() public payable {
        require(msg.value > 0, "Send some ETH");
        balances[msg.sender] += msg.value;
        emit Deposited(msg.sender, msg.value);
    }

    // Another payable function — optional tip with message
    function tip() public payable {
        require(msg.value > 0, "Tip must be > 0");
        balances[msg.sender] += msg.value;
        emit Deposited(msg.sender, msg.value);
    }

    // Accept plain ETH (no function name, just send ETH to contract)
    receive() external payable {
        balances[msg.sender] += msg.value;
        emit Received(msg.sender, msg.value);
    }

    // User withdraws their own balance
    function withdraw(uint256 amount) public {
        require(amount > 0, "Amount must be > 0");
        require(balances[msg.sender] >= amount, "Insufficient balance");

        balances[msg.sender] -= amount;

        (bool sent, ) = payable(msg.sender).call{value: amount}("");
        require(sent, "ETH transfer failed");

        emit Withdrawn(msg.sender, amount);
    }

    // Read contract ETH balance
    function contractBalance() public view returns (uint256) {
        return address(this).balance;
    }

    // Read user balance
    function myBalance() public view returns (uint256) {
        return balances[msg.sender];
    }
}
