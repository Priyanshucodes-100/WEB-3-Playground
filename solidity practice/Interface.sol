// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

// Interface

// You can interact with other contracts by declaring an interface.

// Rules:
// 1. Cannot have implemented functions.
// 2. Can inherit from other interfaces.
// 3. All functions must be external.
// 4. Cannot have a constructor.
// 5. Cannot have state variables.

contract Counter {
    uint public count;

    function increment() external {
        count++;
    }
}

interface ICounter {
    function count() external view returns (uint);

    function increment() external;
}

contract MyContract {

    // Increase the counter
    function increaseCount(address counterAddress) external {
        ICounter(counterAddress).increment();
    }

    // Read the current counter value
    function fetchCount(address counterAddress) external view returns (uint) {
        return ICounter(counterAddress).count();
    }
}

// -------------------- Uniswap Example --------------------

interface IUniswapV2Factory {
    function getPair(address tokenA, address tokenB)
        external
        view
        returns (address pair);
}

interface IUniswapV2Pair {
    function getReserves()
        external
        view
        returns (
            uint112 reserve0,
            uint112 reserve1,
            uint32 blockTimestampLast
        );
}

contract UniswapExample {

    // Uniswap V2 Factory (Ethereum Mainnet)
    address private constant factory =
        0x5C69bEe701ef814a2B6a3EDD4B1652CB9cc5aA6f;

    // DAI Token
    address private constant dai =
        0x6B175474E89094C44Da98b954EedeAC495271d0F;

    // WETH Token
    address private constant weth =
        0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2;

    function getTokenReserves() external view returns (uint reserveA, uint reserveB) {

        // Get the pair contract address
        address pairAddress = IUniswapV2Factory(factory).getPair(dai, weth);

        // Get reserves from the pair contract
        (
            uint112 reserve0,
            uint112 reserve1,

        ) = IUniswapV2Pair(pairAddress).getReserves();

        return (reserve0, reserve1);
    }

    // Returns the pair contract address
    function getPairAddress() external view returns (address) {
        return IUniswapV2Factory(factory).getPair(dai, weth);
    }
}

//An interface in Solidity is a blueprint that declares the external functions of another contract, allowing different smart contracts to communicate without knowing each other's internal implementation.