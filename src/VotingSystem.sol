// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.30;

contract VotingSystem {
   address public owner;
   bool public votingActive;
   

   struct Candidate {
    uint id;
    string name;
    uint voteCount;
   }

   mapping(uint => Candidate) public candidates;
   mapping(address => bool) public hasVoted;
    
    uint public candidateCount;
    uint public totalVotes;

    constructor() {
        owner = msg.sender;
    }

    modifier onlyOwner() {
    require(msg.sender == owner, "Not the owner");
    _;
}

modifier votingIsActive() {
    require(votingActive, "Voting not active");
    _;
}
function addCandidate(string memory _name) public onlyOwner {
    candidateCount++;
    candidates[candidateCount] = Candidate(candidateCount, _name, 0);
}

event CandidateAdded(uint id, string name);
event VoteCast(address voter, uint candidateId);
event VotingStarted();
event VotingEnded();
function startVoting() public onlyOwner {
    votingActive = true;
    emit VotingStarted();
}
function endVoting() public onlyOwner {
    votingActive = false;
    emit VotingEnded();
}

function vote(uint _candidateId) public votingIsActive {
    require(!hasVoted[msg.sender], "Already voted");
    require(_candidateId > 0 && _candidateId <= candidateCount, "Invalid candidate");

    hasVoted[msg.sender] = true;
    candidates[_candidateId].voteCount++;
    totalVotes++;

    emit VoteCast(msg.sender, _candidateId);
}



}
