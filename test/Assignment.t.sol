// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import "../src/Assignment.sol";

contract AssignmentTest is Test {
    function testUpgradePreservesState() public {
        CounterV1 impl=new CounterV1(); ERC1967Proxy proxy=new ERC1967Proxy(address(impl),abi.encodeCall(CounterV1.initialize,(address(this))));
        CounterV1 v1=CounterV1(address(proxy)); v1.set(41); CounterV2 impl2=new CounterV2();
        vm.prank(makeAddr("attacker")); vm.expectRevert(); v1.upgradeToAndCall(address(impl2),"");
        v1.upgradeToAndCall(address(impl2),""); CounterV2 v2=CounterV2(address(proxy)); assertEq(v2.number(),41); v2.increment(); assertEq(v2.number(),42); assertEq(v2.owner(),address(this));
    }
}
