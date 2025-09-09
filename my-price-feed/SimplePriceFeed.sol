// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SimplePriceFeed {
    // Store prices (in cents to avoid decimals)
    mapping(string => uint256) public prices;
    address public owner;
    
    constructor() {
        owner = msg.sender;
        // Set initial prices (in cents) - Current as of September 2024
        prices["BTC"] = 10900000;  // $109,000.00
        prices["ETH"] = 440000;    // $4,400.00
        prices["NEAR"] = 240;      // $2.40
        prices["AURORA"] = 8;      // $0.08
    }
    
    // Get price of a token
    function getPrice(string memory token) public view returns (uint256) {
        return prices[token];
    }
    
    // Update price (only owner can do this)
    function updatePrice(string memory token, uint256 newPrice) public {
        require(msg.sender == owner, "Only owner!");
        prices[token] = newPrice;
    }
}
