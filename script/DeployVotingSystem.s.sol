// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import "forge-std/Script.sol";
import "../src/VotingSystem.sol";

contract DeployVotingSystem is Script {
    function run() external {
        vm.startBroadcast();  
        new VotingSystem();   // deploys your contract
        vm.stopBroadcast();
    }
}
