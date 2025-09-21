// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract voting{
   string[] candidates=["Alice", "Bob", "Carol"];
   string[]  signs=["A","B","C"];
   mapping(string=> uint) private recievedVotes;
   mapping(address=>string) private VotedTo;
   mapping(string=>string) private sign; 
   mapping(address=> bool) private hasVoted;

   constructor() {
    sign["Alice"]= "A";
    sign["Bob"]="B";
    sign["Carol"]="C";
   }

function isValidVote(string memory _candidate) public view returns(bool){
    for(uint i=0;i<candidates.length;i++){
        if(keccak256(abi.encodePacked(_candidate)) == keccak256(abi.encodePacked(candidates[i]))){
            return true;
        }
    }
    return false;
}

function vote(string memory _candidate) public{
  require(!hasVoted[msg.sender], "you have already voted");
  require(isValidVote(_candidate), "Invalid Candidate");

   recievedVotes[_candidate] +=1;
   VotedTo[msg.sender]= _candidate;
   hasVoted[msg.sender]=true;
}

function showCandidates() public view returns(string[] memory,string[] memory){
    return ( candidates, signs);
}

function showMyVote() public view returns(string memory){ 
    return VotedTo[msg.sender];
}

function showVotes(string memory _candidate) public view returns(uint){
    return recievedVotes[_candidate];
}

function getAllVotes() public view returns (string[] memory, uint[] memory) {
    uint[] memory counts = new uint[](candidates.length);
    for (uint i = 0; i < candidates.length; i++) {
        counts[i] = recievedVotes[candidates[i]];
    }
    return (candidates, counts);
}
}
