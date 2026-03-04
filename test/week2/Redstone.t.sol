// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test,console} from "forge-std/Test.sol";
import {Redstone} from "@src/week2/Redstone.sol";

contract RedstoneTest is Test {
    Redstone public redstone;
    
    address public constant BTC_USDT = 0x3587a73AA02519335A8a6053a97657BECe0bC2Cc;
    address public constant ETH_USDT = 0x4BAD96DD1C7D541270a0C92e1D4e5f12EEEA7a57;

    function setUp() public {
        vm.createSelectFork("hyperliquid_testnet");
        redstone = new Redstone(BTC_USDT);
    }

    // RUN
    // forge test --match-contract RedstoneTest --match-test testLatestRoundData -vvv
    function testLatestRoundData() public view {
         (, int256 price,,,) = redstone.latestRoundData();
        uint8 decimals = redstone.decimals();
        // DECIMALS
        console.log(uint256(price) / (10 ** uint256(decimals)));
        // NON DECIMALS
        console.log(uint256(price));
    }
}