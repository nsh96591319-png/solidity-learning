# Day 7 - Constructor, Payable, CEI Withdrawal

Date: 2026-12-22

## Concepts

- `constructor`: runs once at deployment and stores the deployer as `owner`.
- `payable` and `msg.value`: only a payable function can receive ETH; `msg.value` is the amount sent.
- CEI withdrawal: check the balance, reduce it first, then send ETH with `call` and require success.

## Remix test

- Deployed `Day7Vault` in Remix VM with Solidity 0.9.0.
- `deposit()` with Value 100 wei succeeded.
- `withdraw(30)` succeeded and `balances(owner)` returned 70.
- Failure case: `withdraw(100)` failed because it exceeded the balance, and the balance stayed at 70.

## Mistakes

- Wrote `book` instead of `bool`, causing a DeclarationError.
- Wrote `-=` inside `require` instead of the comparison `>=`, causing a TypeError.
- First read `balances` with the wrong address and got 0; reading with the owner address returned 70.

## Security note

The balance is reduced before the external `call`, so a reentrant call cannot withdraw the same balance twice. The return value of `call` is checked with `require(ok)`.
