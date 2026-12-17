// SPDX-License-Identifier: MIT
pragma solidity ^0.9.0;

contract Day3Members {
enum Status { None, Active, Paused }

struct Member {
uint256 score;
Status status;
}

mapping(address => Member) public members;

function join(uint256 score) public {
require(members[msg.sender].status == Status.None, "already joined");
members[msg.sender] = Member(score, Status.Active);
}

function myScore() public view returns (uint256) {
return members[msg.sender].score;
}
}
