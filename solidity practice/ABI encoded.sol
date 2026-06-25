// SPDX-License-Identifier: MIT
pragma solidity ^0.8.3;

interface IERC20{
    function transfer(address, uint)external;
}

contract Token{
    function transfer(address,uint )external{}
}

contract Abiencoded{
    function test(address _contract, bytes calldata data)external{
        (bool ok, ) = _contract.call(data);
        require(ok, "call failed");
    }

    function encodewithsignature(address to, uint amount)
    external 
    pure 
    returns(bytes memory)

    
    {
        return abi.encodeWithSignature("transfer(address, uint256", to, amount);
    }

    function encodewithselector(address to, uint amount)

    external 
    pure 
    returns(bytes memory)
    {
        return abi.encodeWithSelector(IERC20.transfer.selector, to, amount);
    } 

    function encodecall(address to, uint amount)external pure returns(bytes memory)
    {
        return abi.encodeCall(IERC20.transfer, (to, amount));
    }
}