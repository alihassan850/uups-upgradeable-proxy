// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Initializable} from "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol";
import {UUPSUpgradeable} from "@openzeppelin/contracts-upgradeable/proxy/utils/UUPSUpgradeable.sol";
import {OwnableUpgradeable} from "@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol";
import {ERC1967Proxy} from "@openzeppelin/contracts/proxy/ERC1967/ERC1967Proxy.sol";

contract CounterV1 is Initializable,OwnableUpgradeable,UUPSUpgradeable {
    uint256 public number;
    constructor(){_disableInitializers();}
    function initialize(address admin) external initializer {__Ownable_init(admin);__UUPSUpgradeable_init();}
    function set(uint256 x) external {number=x;}
    function _authorizeUpgrade(address) internal override onlyOwner {}
}
contract CounterV2 is CounterV1 {function increment() external {number++;}}
