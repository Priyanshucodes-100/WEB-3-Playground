// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// A small practice contract showing how Solidity handles ether units.
// 1 ether = 1e9 gwei = 1e18 wei
contract Etherunits {
    uint public oneWei = 1 wei;     // smallest unit -> equals 1
    uint public oneGwei = 1 gwei;   // 1e9 wei
    uint public oneEther = 1 ether; // 1e18 wei

    // true, because 1 wei == 1
    function isOneWei() public view returns (bool) {
        return oneWei == 1;
    }

    // true, because 1 gwei == 1e9 wei
    function isOneGwei() public view returns (bool) {
        return oneGwei == 1e9;
    }

    // true, because 1 ether == 1e18 wei
    function isOneEther() public view returns (bool) {
        return oneEther == 1e18;
    }
}
