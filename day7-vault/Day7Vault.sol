// SPDX-License-Identifier: MIT
pragma solidity ^0.9.0;

contract Day7Vault {
address public owner;
mapping(address => uint256) public balances;
event Deposited(address user, uint256 amount);
error ZeroAmount();

constructor() {
owner = msg.sender;
}

function deposit() public payable {
if (msg.value == 0) revert ZeroAmount();
balances[msg.sender] += msg.value;
emit Deposited(msg.sender, msg.value);
}

function withdraw(uint256 amount) public {
require(balances[msg.sender] >= amount, "too much");
balances[msg.sender] -= amount;
(bool ok, ) = payable(msg.sender).call{value: amount}("");
require(ok, "send failed");
}
}
