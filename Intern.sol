/* In this contract I just made a simple Token that is named "FallenToken".
i took some details about that token which like name, symbol, totalSuplly etc.
then I just made two simple function that will ensure minting of coins and Transfer to a address properly,
but at the end I emitted those as events.*/

//SPDX-License-Identifier:MIT
pragma solidity ^0.8.30;

//I'm assuming the name of the token is FallenToken

contract Internship
{
    //these are the token variables
    string public name = "FallenToken";
    string public symbol = "FLT";
    uint8 public decimals = 18;
    uint public totalSupply;
    address public owner;
    //this is mapping, every address will have a amount of balance
    mapping (address => uint256) public balanceOf;

    //constructor to set the owner

    constructor(){
        owner = msg.sender;
    }

    //Event for Transfers and minting
    event Transfer(address indexed from, address indexed to, uint value);
    event Minting(address indexed to, uint value);

    //only owner can access some function that's why a modifier is needed
    modifier onlyOwner(){
        require(msg.sender == owner,"Not authorized");
        _;
    }
    /*
    We need to mint new token and assign them to an address
    can only be called by contract owner
    to Address to receive the new tokens.
    amount Number of tokens to mint.
    */
    function mint(address to, uint256 amount) public onlyOwner {
        require(to != address(0), "Invalid address");
        totalSupply += amount;
        balanceOf[to] += amount;
        emit Minting(to, amount);
    }
    /*
    Paramters:-
    1.Transfer tokens from sender to another address.
    2.to Recipient address.
    3.amount Number of tokens to transfer.
    */
    function transfer(address to, uint256 amount) public {
        require(to != address(0), "Invalid address");
        require(balanceOf[msg.sender] >= amount, "Insufficient balance");

        balanceOf[msg.sender] -= amount;
        balanceOf[to] += amount;

        emit Transfer(msg.sender, to, amount);
    }
}
/*Decentralization is important because it removes the reliance on a single government/authority/institute/country.
It's also much more transparent than a centralized platform and much more secure.
Smart contracts that we use becomes immutable after deployment.
So, you cannot tamper with it.*/
