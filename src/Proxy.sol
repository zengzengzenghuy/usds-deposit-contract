// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {Script} from "forge-std/Script.sol";
import {TransparentUpgradeableProxy} from "@openzeppelin/contracts/proxy/transparent/TransparentUpgradeableProxy.sol";

contract Proxy {
    constructor() {
        address router = 0x691c025Efa7ea1c87DF256F2Da9208E5345D40b1; // Current bridge router implementation
        address initialOwner = 0x30Fb61178F39c0452cED4AD9A7FEC3344CB10B2E;
        TransparentUpgradeableProxy bridgeRouterProxy = new TransparentUpgradeableProxy(
            address(router), initialOwner, abi.encodeWithSignature("initialize(address)", initialOwner)
        );
    }
}
