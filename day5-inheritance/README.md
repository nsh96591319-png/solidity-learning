# Day 5 — Inheritance, Interface, Library

Fifth day in a one-year Solidity learning log (Day 5, 2026-12-20). Mobile learning completed; PC Remix execution is still pending.

## What I learned

- Inheritance with `is`: `Day5` inherits `baseScore` and the `internal` function `setBase` from `Base`.
- `internal` functions can be used inside the contract and inheriting contracts, but not called by anyone outside.
- `interface` declares which functions another contract has, without implementation.
- `library` plus `using MathLib for uint256;` lets a value call `v.double()`.
- An external contract reached through an interface is someone else's code, so the address is checked against the zero address first.

## Prediction test

- `saveDouble(21)` sets `baseScore` to 42. Predicted correctly.
- `saveDouble(0)` fails at `require(v > 0, "zero")`.
- When the call fails, the old value stays. With `baseScore` at 50, a failed `saveDouble(0)` keeps it at 50. Confirmed correctly after correction.

## What I got wrong first

- I first thought `saveDouble(0)` would succeed. It fails because 0 is not greater than 0.
- I then answered that the stored value would become 0. A failed `require` stops before the assignment, so the previous value is kept.
- Function reading was hard at first. In `function readCount(address target) public view returns (uint256)`, I confused the input name `target` with its type. The type is `address`; `target` is the name.
- After step-by-step practice: name `readCount`, input `address target`, access `public`, returns `uint256`.

## Security note

Check inputs before changing state, and treat external contracts as untrusted. A failed check must leave the old value untouched.

---

## 한국어 요약

2026-12-20, Solidity Day 5 기록입니다. 상속 `is`, 인터페이스 `interface`, 라이브러리 `library`와 `using for`를 공부했습니다. `saveDouble(21)` 후 `baseScore`가 42가 되는 것은 맞혔지만, `saveDouble(0)`은 처음 성공으로 틀렸고 기존 값도 0으로 틀렸습니다. `require`가 실패하면 기존 값이 유지된다는 확인 문제에서 50 유지를 맞혔습니다. 함수 읽기는 처음 몰랐고 입력 자료형 `address`를 `target`으로 혼동했으나, 단계별 안내 후 이름·입력·접근·반환을 읽었습니다. PC Remix 실행은 아직 하지 않았습니다.
