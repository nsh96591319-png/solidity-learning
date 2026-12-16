// SPDX-License-Identifier: MIT
pragma solidity ^0.9.0;

contract Day1Counter {
    uint256 public count;

    function increase() public {
        count = count + 1;
    }

    function setCount(uint256 newCount) public {
        require(newCount > 0, "zero not allowed");
        count = newCount;
    }
}
