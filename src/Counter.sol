// SPDX-License-Identifier: MIT
pragma solidity 0.8.28;

contract Counter {
    address public owner;
    uint256 public value; // public getter used by tests

    event Increment(address indexed caller, uint256 amount, uint256 newValue);
    error NotOwner();

    constructor(uint256 _initialValue) {
        owner = msg.sender;
        value = _initialValue;
    }

    modifier onlyOwner() {
        if (msg.sender != owner) revert NotOwner();
        _;
    }

    function inc(uint256 amount) public onlyOwner {
        value += amount;
        emit Increment(msg.sender, amount, value);
    }
}
