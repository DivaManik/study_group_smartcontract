// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test,console} from "forge-std/Test.sol";
import {Orakl} from "../../src/week2/Orakl.sol";

// Run 
// forge test --match-contract OraklTest
contract OraklTest is Test {
    Orakl public orakl;
    
    address public constant BTC_USDT = 0x43aDD670A0E1948C90386d2b972FCAEC6CE1BE90;
    address public constant ETH_USDT = 0x22BE5ff1eF09ebf06995Da9050d44d23070C2142;

    function setUp() public {
        vm.createSelectFork("kairos_testnet");
        orakl = new Orakl(BTC_USDT);
    }

    // RUN
    // forge test --match-contract OraklTest --match-test testLatestRoundData -vvv
    function testLatestRoundData() public view {
         (, int256 price,) = orakl.latestRoundData();
        uint8 decimals = orakl.decimals();
        // DECIMALS
        console.log(uint256(price) / (10 ** uint256(decimals)));
        // NON DECIMALS
        console.log(uint256(price));
    }
}