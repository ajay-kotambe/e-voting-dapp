// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

contract Voting {
    address public owner;
    string[] public candidates;
    mapping(string => uint256) public votes;
    mapping(address => bool) public hasVoted;

    constructor() {
        owner = msg.sender;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can do this");
        _;
    }

    function addCandidate(string memory name) public onlyOwner {
        candidates.push(name);
    }

    function vote(string memory name) public {
        require(!hasVoted[msg.sender], "You already voted");
        bool valid = false;
        for (uint i = 0; i < candidates.length; i++) {
            if (keccak256(abi.encodePacked(candidates[i])) == keccak256(abi.encodePacked(name))) {
                valid = true;
                break;
            }
        }
        require(valid, "Invalid candidate");
        votes[name]++;
        hasVoted[msg.sender] = true;
    }

    function getResults() public view returns (string[] memory, uint256[] memory) {
        uint256[] memory counts = new uint256[](candidates.length);
        for (uint i = 0; i < candidates.length; i++) {
            counts[i] = votes[candidates[i]];
        }
        return (candidates, counts);
    }
}
