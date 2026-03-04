// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test,console} from "forge-std/Test.sol";
import {ChainLink} from "@src/week2/ChainLink.sol";

// RUN
// forge test --match-contract ChainlinkTest
contract ChainLinkTest is Test{
    ChainLink public chainLink;
    ChainLink public chainLink_BTC;
    ChainLink public chainLink_ETH;

    address public constant Price_BTC_USD = 0x0FB99723Aee6f420beAD13e6bBB79b7E6F034298;
    address public constant Price_ETH_USD = 0x4aDC67696bA383F43DD60A9e78F2C97Fbbfc7cb1;

    uint8 public constant BTC_DECIMALS = 8;
    uint8 public constant ETH_DECIMALS = 18;

    function setUp() public {
        vm.createSelectFork("base_testnet");
        chainLink = new ChainLink(Price_BTC_USD);
        chainLink_BTC = new ChainLink(Price_BTC_USD);
        chainLink_ETH = new ChainLink(Price_ETH_USD);
    }

    // RUN
    // forge test --match-contract ChainLinkTest --match-test testLatestRoundData -vvv
    function testLatestRoundData() public view {
        (,int256 price,,,) = chainLink.latestRoundData();
        uint8 decimals = chainLink.decimals();
        // Non Decimals
        console.log(uint256(price)/(10**uint256(decimals)));
        // Decimals
        console.log(price);
    }

    // RUN
    // forge test --match-contract ChainLinkTest --match-test testDecimal -vvv
    function testDecimal() public view {
        uint8 decimals = chainLink_BTC.decimals();
        console.log("BTC Decimals:", decimals);
    }

    // RUN
    // forge test --match-contract ChainLinkTest --match-test testETHtoBTCcalculator -vvv
    function testETHtoBTCcalculator() public view{
        (, int256 priceETH,,,) = chainLink_ETH.latestRoundData();
        (, int256 priceBTC,,,) = chainLink_BTC.latestRoundData();

        uint256 ethPrice = uint256(priceETH);
        uint256 btcPrice = uint256(priceBTC);

        console.log("ETH Price:", ethPrice);
        console.log("BTC Price:", btcPrice);

        // Calculate ETH to BTC conversion rate
        uint256 conversionRate = ethPrice * 10**uint256(BTC_DECIMALS) / btcPrice;
        console.log("Conversion Rate (ETH to BTC):", conversionRate);

        // 0.02966708
    }

    // RUN
    // forge test --match-contract ChainLinkTest --match-test testBTCtoETHcalculator -vvv
    function testBTCtoETHcalculator() public view{
        (, int256 priceETH,,,) = chainLink_ETH.latestRoundData();
        (, int256 priceBTC,,,) = chainLink_BTC.latestRoundData();

        uint256 ethPrice = uint256(priceETH);
        uint256 btcPrice = uint256(priceBTC);

        console.log("ETH Price:", ethPrice);
        console.log("BTC Price:", btcPrice);

        // Calculate BTC to ETH conversion rate
        uint256 conversionRate = btcPrice * 10**uint256(ETH_DECIMALS) / ethPrice;
        console.log("Conversion Rate (BTC to ETH):", conversionRate);

        // 33.756595972390340889
    }
}