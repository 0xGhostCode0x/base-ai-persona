// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract Counter {
    uint256 public value;

    event Increment(address indexed caller, uint256 amount, uint256 newValue);

    constructor(uint256 _initialValue) {
        value = _initialValue;
    }

    function inc(uint256 amount) public {
        // Simple increment; Solidity 0.8+ reverts on overflow automatically
        value += amount;

        emit Increment(msg.sender, amount, value);
    }
}
