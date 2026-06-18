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
        count += 1;
    }
}

interface ICounter {
    function count() external view returns (uint);

    function increment() external;
}

contract MyContract {
    function incrementCounter(address _counter) external {
        ICounter(_counter).increment();
    }

    function getCount(address _counter) external view returns (uint) {
        return ICounter(_counter).count();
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
       0x1f9840a85d5aF5bf1D1762F925BDADdC4201F984;
       
    function getTokenReserves() external view returns (uint, uint) {
        // Get the pair contract address
        address pair = IUniswapV2Factory(factory).getPair(dai, weth);

        // Get reserves from the pair contract
        (
            uint112 reserve0,
            uint112 reserve1,

        ) = IUniswapV2Pair(pair).getReserves();

        return (reserve0, reserve1);
    }
}
//An interface in Solidity is a blueprint that declares the external functions of another contract, allowing different smart contracts to communicate without knowing each other's internal implementation.