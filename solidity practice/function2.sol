// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract Function {
    // functions can return multiple values.
    function returnmany()
        public
        pure
        returns (
            uint,
            bool,
            uint
        )
    {
        return (1, true, 2);
    }

    // returns value can be named
    function named()
        public
        pure
        returns (
            uint x,
            bool b,
            uint y
        )
    {
        return (1, true, 2);
    }

    // return value can be assigned to their name.
    // in this case the return statement can be omitted.

    function assigned()
        public
        pure
        returns (
            uint x,
            bool b,
            uint y
        )
    {
        x = 1;
        b = true;
        y = 2;
    }

    // use destructuring assignment when calling another function

    function destructingassignments()
        public
        pure
        returns (
            uint,
            bool,
            uint,
            uint,
            uint
        )
    {
        (uint i, bool b, uint j) = returnmany();

        // values can be left out
        (uint x, , uint y) = (4, 5, 6);

        return (i, b, j, x, y);
    }

    // cannot use mapping for input/output
    // can use array for input

    uint[] public arr;

    function arrayinput(uint[] memory _arr) public {
        arr = _arr;
    }

    // can use array for output

    function arrayoutput() public view returns (uint[] memory) {
        return arr;
    }
}

// call function with key-value inputs

contract XYZ {
    function somefunctionwithmanyinputs(
        uint x,
        uint y,
        uint z,
        address a,
        bool b,
        string memory c
    ) public pure returns (uint) {
        a;
        b;
        c;
        return x + y + z;
    }

    function callfunc() external pure returns (uint) {
        return somefunctionwithmanyinputs({
            a: address(0),
            b: true,
            c: "c",
            x: 1,
            y: 2,
            z: 3
        });
    }
}