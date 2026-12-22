# Day 6 — Gas, ERC Standards, and Security Basics

Date: 2026-12-21

## What I studied
- Gas: execution and storage cost, and why long loops and state writes get expensive.
- ERC standards: shared function-name promises such as ERC-20, so other tools can call a contract the same way.
- Security basics: check inputs and permissions first, and treat external calls as untrusted.

## Contract
`Day6Vault.sol` (Solidity ^0.9.0) keeps one `vaultBalance`.
- `deposit(amount)` rejects 0 with `require(amount > 0, "zero")`, then adds the amount.
- `withdraw(amount)` rejects more than the balance with `require(amount <= vaultBalance, "too much")`, then subtracts.

## Verified in Remix
- `deposit(100)` succeeded.
- `withdraw(30)` left `vaultBalance` at 70.
- `withdraw(100)` failed and `vaultBalance` stayed at 70.

## Failure I fixed
A missing `{` after `deposit` caused a ParserError, and the state variable name got mixed between `balance` and `vaultBalance` while fixing it. `+=` and the name `balance` were not the cause.

## Still weak
Reading a function in order — name, inputs (type and name), access, returns. That is the first review item tomorrow.
