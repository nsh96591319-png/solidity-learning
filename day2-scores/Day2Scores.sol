// SPDX-License-Identifier: MIT
pragma solidity ^0.9.0;

contract Day2Scores {
    uint256[] public scores;

    function addScore(uint256 s) public {
        scores.push(s);
    }

    function grade(uint256 s) public pure returns (string memory) {
        if (s >= 90) {
            return "A";
        } else {
            return "B";
        }
    }

    function getScore(uint256 i) public view returns (uint256) {
        require(i < scores.length, "out of range");
        return scores[i];
    }

    function total() public view returns (uint256) {
        uint256 sum = 0;
        for (uint256 i = 0; i < scores.length; i++) {
            sum += scores[i];
        }
        return sum;
    }
}
