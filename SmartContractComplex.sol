// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Token {
    string public name;
    string public symbol;
    uint8 public decimals;
    uint256 public totalSupply;

    mapping(address => uint256) public balances; // vector
    mapping(address => mapping(address => uint256)) public allowances; // array
    
    event Transfer(address indexed from, address indexed to, uint256 value);
    event Allowance(address indexed owner, address indexed spender, uint256 value);

    constructor(uint256 initialSupply, string memory _name, string memory _symbol, uint8 _decimals) {
        name = _name;
        symbol = _symbol;
        decimals = _decimals;
        
        totalSupply = initialSupply * 10 ** uint256(decimals);
        balances[msg.sender] = totalSupply;
    }

    function allow(address spender, uint256 amount) public {
        allowances[msg.sender][spender] = amount;

        emit Allowance(msg.sender, spender, amount);
    }

    function transfer(address to, uint256 value) public {
        require(to != address(0), "Invalid address");
        require(balances[msg.sender] >= value, "Insufficient balance");

        balances[msg.sender] -= value;
        balances[to] += value;

        emit Transfer(msg.sender, to, value); 
    }

    function transferFrom(address from, address to, uint256 amount) public {
        require(from != address(0), "Invalid sender!");
        require(to != address(0), "Invalid reciever!");
        
        require(balances[from] >= amount, "Insufficient balance!");
        require(allowances[from][msg.sender] >= amount, "Allowance exceeded!");
        
        balances[from] -= amount;
        balances[to] += amount;
        allowances[from][msg.sender] -= amount;

        emit Transfer(from, to, amount);
    }
    
    function balanceOf(address account) public view returns (uint256) {
        return balances[account];
    }
}