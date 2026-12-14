// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Script, console2} from "forge-std/Script.sol";
import "../src/Assignment.sol";
contract Upgrade is Script {function run() external {address p=vm.envAddress("PROXY");vm.startBroadcast();CounterV2 next=new CounterV2();CounterV1(p).upgradeToAndCall(address(next),"");vm.stopBroadcast();console2.log("Proxy",p);console2.log("V2",address(next));}}
