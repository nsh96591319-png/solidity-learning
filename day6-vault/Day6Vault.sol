// SPDX-License-Identifier: MIT
pragma solidity ^0.9.0;

contract Day6Vault {
    uint256 public vaultBalance;

    function deposit(uint256 amount) public {
        require(amount > 0, "zero");
        vaultBalance = vaultBalance + amount;
    }

    function withdraw(uint256 amount) public {
        require(amount <= vaultBalance, "too much");
        vaultBalance = vaultBalance - amount;
    }
}
