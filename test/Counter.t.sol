// SPDX-License-Identifier: MIT
pragma solidity 0.8.28;

import "forge-std/Test.sol";
import "../src/Counter.sol";

contract CounterTest is Test {
    Counter internal counter;

    // Re-declare the event so expectEmit/emit works here
    event Increment(address indexed caller, uint256 amount, uint256 newValue);

    function setUp() public {
        counter = new Counter(0);
    }

    function testInitialValueIsZero() public {
        assertEq(counter.value(), 0);
    }

    function testOwnerCanIncrement() public {
        counter.inc(5);
        assertEq(counter.value(), 5);
    }

    function testNonOwnerCannotIncrement() public {
        address notOwner = address(0xBEEF);
        vm.prank(notOwner);
        vm.expectRevert(Counter.NotOwner.selector);
        counter.inc(1);
    }

    function test_Event_EmitsOnInc() public {
        vm.expectEmit(true, false, false, true);
        emit Increment(address(this), 7, 7);
        counter.inc(7);
    }

    function testFuzz_Inc(uint256 amt) public {
        vm.assume(amt <= 1e18);
        uint256 beforeVal = counter.value();
        counter.inc(amt);
        assertEq(counter.value(), beforeVal + amt);
    }
}
