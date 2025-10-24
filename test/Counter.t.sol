// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test} from "forge-std/Test.sol";

contract Poc {
    int256 public param = -1;

    function increment() public {
        param++;
    }
}

contract PocUint {
    uint256 public param;

    function increment() public {
        param++;
    }
}

contract PocTest is Test {
    PocUint public poc;

    function setUp() public {
        poc = PocUint(address(new Poc()));
    }

    function testParam() public {
        // This passes
        assertEq(poc.param(), type(uint256).max);

        // This call also passes, hence the test fails.
        vm.expectRevert();
        poc.increment();
    }
}
