// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import "./Interface/IChainLink.sol";

contract ChainLink {
    IChainLink public priceFeed;

    constructor (address _priceFeed) {
        priceFeed = IChainLink(_priceFeed);
    }

    function latestRoundData() public view returns (uint80, int256, uint256,uint256, uint80){
        return priceFeed.latestRoundData();
    }

    function decimals() public view returns (uint8) {
        return priceFeed.decimals();
    }
}
