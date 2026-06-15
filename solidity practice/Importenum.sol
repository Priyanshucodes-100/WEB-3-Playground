// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

enum Status {
    Pending,
    Shipped,
    Accepted,
    Rejected,
    Canceled
}

contract EnumExample {
    Status public status;
}