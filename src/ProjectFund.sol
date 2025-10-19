//SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "@pythnetwork/pyth-sdk-solidity/IPyth.sol";
import "@pythnetwork/pyth-sdk-solidity/PythStructs.sol";

contract ProjectFund{

    uint256 constant MINIMUM_USD = 50e18;

   

    function fund() public {
        
    }

    function getEthPrice() public view returns(int64) {
        address contractAddress = 0xA2aa501b19aff244D90cc15a4Cf739D2725B5729;
        IPyth pyth = IPyth(contractAddress);

        bytes32 priceId = 0xff61491a931112ddf1bd8147cd1b641375f79f5825126d665480874634fd0ace;
        uint256 age = 100;
        PythStructs.Price memory currentBasePrice = pyth.getPriceNoOlderThan(priceId, age);
        return currentBasePrice.price;
    }
}