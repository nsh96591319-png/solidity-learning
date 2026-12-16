# Day 1 — Day1Counter

First contract in a one-year Solidity learning log (started 2026-12-16).
Goal: reach an employable level for global blockchain companies such as OKX or Binance, with public evidence instead of private notes.

## What I learned

- State variables and data types (`uint256`, `int256`, `bool`, `address`, `string`)
- `public` on a state variable creates a getter, so `count` is read from outside by calling `count()`
- Functions change state; `setCount` replaces the value, it does not add to it
- `require` is input validation: if the condition fails, execution reverts before any state changes

## What I tested (Remix VM, 2026-12-16)

1. Typed the contract myself, fixed compile errors, deployed to the Remix VM.
2. Called `increase()` three times → `count` became 3.
3. Called `setCount(0)` → the call failed with "zero not allowed", and `count` stayed 3.

## What I got wrong first

- I thought `setCount` added to the existing value. It replaces it.
- I thought `setCount(0)` would set `count` to 0. The `require` check stops execution before the assignment, so the old value survives.

## Security note

Validating inputs with `require` before changing state is the first line of defense. A failed check must leave state untouched — that is exactly what the `setCount(0)` test proves.

---

## 한국어 요약

2026-12-16, Solidity 1년 학습의 Day 1 기록입니다. 변수·자료형·함수와 `require` 입력 검증을 공부했고, Day1Counter를 직접 타이핑해 Remix 가상 환경에 배포했습니다. `increase` 3회 후 `count` 3을 확인했고, `setCount(0)`은 실패하며 기존 값이 유지되는 것까지 확인했습니다. 처음에는 `setCount`가 더하기인 줄 알았고 0으로 바뀔 줄 알았는데, 둘 다 틀렸습니다.
