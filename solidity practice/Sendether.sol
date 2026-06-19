// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract SendEther {
    function sendTo(address payable to) public payable {
        require(msg.value > 0, "Send some ETH");
        require(to != address(0), "Invalid address");

        (bool ok, ) = to.call{value: msg.value}("");
        require(ok, "Transfer failed");
    }

    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }

    receive() external payable {}
}