//SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {IPyth} from "@pythnetwork/pyth-sdk-solidity/IPyth.sol";
import {PythStructs} from "@pythnetwork/pyth-sdk-solidity/PythStructs.sol";

contract ProjectFund {
    uint256 constant MINIMUM_USD = 50 ether;
    address public immutable i_owner;

    mapping(address funders => uint amount) public s_addressToAmountFunded;
    address[] public s_funders;

    constructor() {
        i_owner = msg.sender;
    }

    function fund() public payable {
        require(getConversionRate(msg.value) >= MINIMUM_USD , "YOU NEED TO DEPOSIT MORE");
        s_addressToAmountFunded[msg.sender] += msg.value;
        s_funders.push(msg.sender);
    }

    function getConversionRate(uint256 amount) public view returns (uint256) {
        uint256 ethPrice = uint256(uint64(getEthPrice())); //1e18
        ethPrice = ethPrice*1e10;
        uint256 ethAmountInUsd = (amount * ethPrice) / 1e18;
        return ethAmountInUsd;
    }

    function getEthPrice() public view returns (int64) {
        address contractAddress = 0xDd24F84d36BF92C65F92307595335bdFab5Bbd21;
        IPyth pyth = IPyth(contractAddress);

        bytes32 priceId = 0xff61491a931112ddf1bd8147cd1b641375f79f5825126d665480874634fd0ace;
        uint256 age = 100;
        PythStructs.Price memory currentBasePrice = pyth.getPriceNoOlderThan(
            priceId,
            age
        );
        return currentBasePrice.price;
    }

    function withdraw() public {}
}
