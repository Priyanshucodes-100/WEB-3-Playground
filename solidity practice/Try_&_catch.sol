// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/*//////////////////////////////////////////////////////////////
                    CONCEPT: try / catch IN SOLIDITY
//////////////////////////////////////////////////////////////
  try/catch lets a contract call EXTERNAL code and gracefully handle
  failures instead of the whole transaction reverting.

  KEY RULES
  - It ONLY works on:
      1. external function calls (calls to another contract), and
      2. contract creation (`new SomeContract()`).
    You CANNOT wrap ordinary internal logic (like `require` in the
    same contract or a plain math op) in try/catch.
  - The `try` runs the external call. If it succeeds, the `try`
    block body runs. If it reverts, execution jumps to a `catch`.
  - Without try/catch, a failed external call would bubble up and
    revert your entire transaction.

  THE catch VARIANTS (you can have one or several)
  - catch Error(string memory reason)  -> catches revert("msg") and
                                           failed require(cond,"msg").
  - catch Panic(uint errorCode)        -> catches Panic errors like
                                           divide-by-zero, array
                                           out-of-bounds, overflow,
                                           assert(false), etc.
  - catch (bytes memory lowLevelData)  -> catches everything else
                                           (custom errors, no reason
                                           string, low-level reverts).
  - catch { ... }                      -> generic catch-all.
*///////////////////////////////////////////////////////////////


// An external contract we will call. try/catch needs an EXTERNAL target.
contract MathTarget {
    // Reverts with a reason string when b == 0.
    function divide(uint a, uint b) external pure returns (uint) {
        require(b != 0, "Cannot divide by zero"); // -> caught by catch Error(...)
        return a / b;
    }

    // Will trigger a Panic (division by zero) at the EVM level.
    function forcePanic(uint a, uint b) external pure returns (uint) {
        return a / b; // if b == 0 -> caught by catch Panic(...)
    }
}


contract Caller {
    // Events let us observe which branch executed (handy for testing).
    event Success(uint result);
    event ErrorCaught(string reason);
    event PanicCaught(uint code);
    event UnknownError(bytes data);

    MathTarget public target;

    constructor() {
        // `new` (contract creation) can ALSO be wrapped in try/catch,
        // but here we just deploy the helper normally.
        target = new MathTarget();
    }

    // Demonstrates catching a require/revert reason string.
    function safeDivide(uint a, uint b) external {
        // try <external call> returns (<vars>) { success block } catch ...
        try target.divide(a, b) returns (uint result) {
            // Runs ONLY if the external call succeeded.
            emit Success(result);
        } catch Error(string memory reason) {
            // Runs if the call did require(false,"...") or revert("...").
            emit ErrorCaught(reason); // e.g. "Cannot divide by zero"
        } catch (bytes memory lowLevelData) {
            // Fallback: any other failure with no matching reason string.
            emit UnknownError(lowLevelData);
        }
    }

    // Demonstrates catching a Panic (e.g. EVM divide-by-zero).
    function safePanic(uint a, uint b) external {
        try target.forcePanic(a, b) returns (uint result) {
            emit Success(result);
        } catch Panic(uint errorCode) {
            // errorCode 0x12 = division or modulo by zero, for example.
            emit PanicCaught(errorCode);
        } catch (bytes memory lowLevelData) {
            emit UnknownError(lowLevelData);
        }
    }
}