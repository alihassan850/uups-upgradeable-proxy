// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Script, console2} from "forge-std/Script.sol";
import "../src/Assignment.sol";
contract Deploy is Script {
    function run() external {
        vm.startBroadcast();
        CounterV1 impl=new CounterV1(); ERC1967Proxy p=new ERC1967Proxy(address(impl),abi.encodeCall(CounterV1.initialize,(vm.envAddress("ADMIN"))));
        console2.log("Implementation",address(impl)); console2.log("Proxy",address(p));
        vm.stopBroadcast();
    }
}
