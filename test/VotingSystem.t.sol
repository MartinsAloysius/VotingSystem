// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import "forge-std/Test.sol";
import "../src/VotingSystem.sol";

contract VotingSystemTest is Test {
    VotingSystem voting;

    address owner = address(0xABCD);
    address voter1 = address(0x1111);

    function setUp() public {
        vm.prank(owner); // next deploy is from "owner"
        voting = new VotingSystem();
    }

    function testStartVotingOnlyOwner() public {
        vm.prank(owner);
        voting.startVoting();
        assertEq(voting.votingActive(), true);
    }

    function testStartVotingFailsForNonOwner() public {
        vm.prank(address(0x1234));
        vm.expectRevert("Not the owner");
        voting.startVoting();
    }

    function testAddCandidate() public {
        vm.prank(owner);
        voting.addCandidate("Alice");
        (uint256 id, string memory name, uint256 voteCount) = voting.candidates(1);
        assertEq(id, 1);
        assertEq(name, "Alice");
        assertEq(voteCount, 0);
    }
}
