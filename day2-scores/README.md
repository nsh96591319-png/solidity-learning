# Day 2 — Day2Scores

Second contract in a one-year Solidity learning log (Day 2, 2026-12-17).

## What I learned

- `if / else` chooses a branch by condition.
- `for` repeats code; longer arrays cost more gas.
- Arrays store values in order. `push` adds, `length` counts, and indexes start at 0.
- A `public` variable named `total` is read by calling `total()`, not `count()`.

## Prediction test

After `addScore(80)`, `addScore(95)`, and `addScore(60)`:

- `total()` returns 235.
- `grade(95)` returns "A".
- `getScore(1)` returns 95 because indexes start at 0.
- `getScore(5)` fails because `require(5 < 3)` is false.

## What I got wrong first

- I answered `count()` for a public variable named `total`. The getter uses the variable name: `total()`.
- I did not know the task answers before explanation, especially array indexing.

## Security note

Check array bounds with `require` before access. A failed check stops execution before invalid state is read or changed.

---

## 한국어 요약

2026-12-17, Solidity Day 2 기록입니다. 조건문, 반복문, 배열을 공부했습니다. 배열 인덱스는 0부터 시작하고, `public` 변수 이름이 `total`이면 조회도 `total()`로 합니다. 범위 밖 접근은 `require`로 막습니다.

## PC execution check (Remix VM, 2026-12-17)

- Deployed Day2Scores and called `addScore(80)`, `addScore(95)`, `addScore(60)`.
- `total()` returned 235.
- `scores(1)` returned 95.
- `getScore(3)` failed as expected.
- During testing, extra scores made `total()` return 630 and later 240. The contract has no reset function, so I redeployed a fresh contract to start from an empty array.
