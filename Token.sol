// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title TaakInCoin (TAAKIN)
 * @author [Jesus Santillan Minila]
 * @notice Created as a custom ERC-20 token project for technical evaluation.
 * @dev Deployed using Python, Web3.py, and automated deployment scripts.
 */

contract TaakInCoin {
    string public name = "TaakIn";
    string public symbol = "TAAKIN";
    string public creator = "Jesus Santillan Minila";
    uint8 public decimals = 18;
    uint256 public totalSupply;

    mapping(address => uint256) public balanceOf;

    // 1. Declare the official ERC-20 Transfer event log
    event Transfer(address indexed from, address indexed to, uint256 value);

    constructor(uint256 _initialSupply) {
        totalSupply = _initialSupply * 10 ** uint256(decimals);
        balanceOf[msg.sender] = totalSupply;
        
        // 2. Broadcast the creation transaction so Etherscan catches it!
        emit Transfer(address(0), msg.sender, totalSupply);
    }

    function transfer(address _to, uint256 _value) public returns (bool success) {
        require(balanceOf[msg.sender] >= _value, "Insufficient balance");
        balanceOf[msg.sender] -= _value;
        balanceOf[_to] += _value;
        
        // 3. Broadcast standard transfers
        emit Transfer(msg.sender, _to, _value);
        return true;
    }
}