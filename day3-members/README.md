# Day 3 — Day3Members

Third contract in a one-year Solidity learning log (Day 3, 2026-12-18).

## What I learned

- `mapping` stores a value for each address.
- `struct` groups related values, such as score and status.
- `enum` limits status to fixed choices: None, Active, Paused.
- `require` can block duplicate joins by checking current status before changing state.

## Prediction test

- Same address calls `join(70)`, then `join(90)`.
- The second call fails because status is already Active, not None.
- `myScore()` stays 70.
- With different numbers, `join(40)` then failed `join(100)` keeps `myScore()` at 40.

## What I got wrong first

- I wrote `Score()` for a public variable named `score`. Solidity names are case-sensitive, so it is `score()`.
- I answered the value 20 when asked for the index of the second array item. The index is 1.
- I first thought the second join would succeed. It fails because `require` blocks duplicate state changes.

## Security note

State checks belong before state changes. A failed `require` must leave the old value untouched.

---

## 한국어 요약

2026-12-18, Solidity Day 3 기록입니다. 매핑, 구조체, enum을 공부했습니다. 같은 주소가 다시 가입하려 하면 `require`가 막고 기존 점수가 유지됩니다. 변수 이름 대소문자와 배열 인덱스 구분도 다시 고정했습니다.

## PC execution check

- Compiled and deployed in Remix VM on 2026-12-18.
- `join(70)` succeeded and `myScore()` returned 70.
- A second join attempt failed, and `myScore()` stayed 70.
