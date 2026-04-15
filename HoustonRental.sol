// SPDX-License-Identifier: MIT
pragma solidity >=0.8.0 <0.9.0;

contract HoustonHouseRental {
    // state variables
    address payable public owner;
    bool public available;
    uint public ratePerDay;

    event Log(address indexed sender, string message);

    constructor() {
        owner = payable(msg.sender);
        available = true;
        ratePerDay = 2 ether;
    }
    
    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can use this function.");
        _;
    }

    modifier validDays (uint numDay){
        require(numDay > 0, "Days must be greater than zero");
        _;
    }


    function bookHoustonHouse(uint numDay) public payable validDays (numDay) {
        // Check availability
        require(available , "Houston House is not available");

        // Check payment amount
        uint minOffer = ratePerDay * numDay;
        require(msg.value >= minOffer, "Take your broke ass home");

        // Recieve payment 
        // owner.transfer(msg.value);
        (bool sent, bytes memory data) = owner.call{value: msg.value}("");
        require(sent, "Failed to send Ether");

        // Make HoustonHouse unavailable
        available = false;
        emit Log(msg.sender, "I have the Houston House, :).");
         emit Log(owner, "Houston House has been booked.");
    }

    function makeHoustonHouseAvailable() public {
        require(msg.sender == owner, "Go away.");
        available = true;
    }

    function transferOwnership(address payable newOwner) public {
        require(msg.sender == owner, "Go Away");
        require(newOwner != address(0), "Invalid address");
        owner = newOwner;
    }

    function updateRate(uint newRate) public onlyOwner {
        ratePerDay = newRate;
        emit Log(msg.sender, "I have updated the Houston House rate.");    
        }

    
}