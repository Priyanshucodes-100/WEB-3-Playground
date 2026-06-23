// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract SendEther {

    event EtherSent(address indexed sender, address indexed receiver, uint256 amount);

    // Send ETH to another address
    function sendEther(address payable _receiver) public payable {
        require(msg.value > 0, "Ether amount must be greater than zero");
        require(_receiver != address(0), "Invalid receiver");

        (bool success, ) = _receiver.call{value: msg.value}("");
        require(success, "ETH transfer failed");

        emit EtherSent(msg.sender, _receiver, msg.value);
    }

    // Check contract balance
    function contractBalance() public view returns (uint256) {
        return address(this).balance;
    }

    // Check balance of any address
    function balanceOf(address account) public view returns (uint256) {
        return account.balance;
    }

    // Receive ETH directly
    receive() external payable {}

    // Fallback function
    fallback() external payable {}
}