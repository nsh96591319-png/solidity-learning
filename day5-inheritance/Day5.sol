// SPDX-License-Identifier: MIT
pragma solidity ^0.9.0;

library MathLib {
function double(uint256 x) internal pure returns (uint256) {
return x * 2;
}
}

interface ICounter {
function count() external view returns (uint256);
}

contract Base {
uint256 public baseScore;
function setBase(uint256 v) internal {
baseScore = v;
}
}

contract Day5 is Base {
using MathLib for uint256;

function saveDouble(uint256 v) public {
require(v > 0, "zero");
setBase(v.double());
}

function readCount(address target) public view returns (uint256) {
require(target != address(0), "zero address");
return ICounter(target).count();
}
}
