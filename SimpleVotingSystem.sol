// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract SimpleVotingSystem {

    address public immutable administrator;

    uint256 private candidate1Votes;
    uint256 private candidate2Votes;

    bool public votingActive;

    mapping(address => bool) public hasVoted;

    event VoteCast(address indexed voter, uint256 indexed candidateId);
    event VotingStatusChanged(bool active);

    constructor() {
        administrator = msg.sender;
        votingActive = false;
    }

    modifier onlyAdministrator() {
        require(
            msg.sender == administrator,
            "Only administrator can do this"
        );
        _;
    }

    function setVotingStatus(bool active)
        external
        onlyAdministrator
    {
        votingActive = active;
        emit VotingStatusChanged(active);
    }

    function vote(uint256 candidateId) external {

        require(votingActive, "Voting is not active");

        require(
            !hasVoted[msg.sender],
            "You have already voted"
        );

        require(
            candidateId == 1 || candidateId == 2,
            "Invalid candidate ID"
        );

        hasVoted[msg.sender] = true;

        if (candidateId == 1) {
            candidate1Votes += 1;
        } else {
            candidate2Votes += 1;
        }

        emit VoteCast(msg.sender, candidateId);
    }

    function getVotes()
        external
        view
        returns (uint256 candidate1, uint256 candidate2)
    {
        return (candidate1Votes, candidate2Votes);
    }
}