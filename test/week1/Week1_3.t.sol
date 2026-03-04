// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.30;

import {Test} from "forge-std/Test.sol";
import {Week1_3} from "@src/week1/Week1_3.sol";

// RUN
// forge test
// forge test --match-contract Week1_3Test -vvv
// forge test --match-contract Week1_3Test --match-test testAddUser -vvv

contract Week1_3Test is Test {
    Week1_3 public week13;

    function setUp() public {
        week13 = new Week1_3();
    }

    // run
    // forge test --match-contract Week1_3Test --match-test testAddUser -vvv
    function testAddUser() public {
        week13.addUser("Alice", true);
        (uint256 id, string memory name, bool isStudent) = week13.user(address(this));
        assertEq(id, 1);
        assertEq(name, "Alice");
        assertTrue(isStudent);
    }

    // run
    // forge test --match-contract Week1_3Test --match-test testEditUser -
    function testEditUser() public {
        week13.addUser("Bob", false);
        week13.editUser("Bob Updated", true);
        (uint256 id, string memory name, bool isStudent) = week13.user(address(this));
        assertEq(id, 1);
        assertEq(name, "Bob Updated");
        assertTrue(isStudent);
    }
}