// SPDX-License-Identifier: MIT
pragma solidity 0.8.28;

import "forge-std/Script.sol";
import "forge-std/console2.sol";
import "../src/Counter.sol";

contract CounterDeploy is Script {
    function run() external {
        vm.startBroadcast();
        Counter c = new Counter(0);
        vm.stopBroadcast();
        console2.log("Counter deployed at:", address(c));
    }
}
