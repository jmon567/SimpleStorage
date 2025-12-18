// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SimpleStorage {
    // State variable to store our number
    uint256 private storedData;
    
    // Variable to store the address of the contract deployer
    address public owner;

    // The constructor sets the deployer as the initial owner
    constructor() {
        owner = msg.sender;
    }

    // Modifier to restrict access to specific functions
    modifier onlyOwner() {
        require(msg.sender == owner, "Error: Caller is not the owner");
        _;
    }

    /**
     * @dev Stores a new value in storedData. 
     * Restricted to the contract owner via the onlyOwner modifier.
     */
    function set(uint256 _data) public onlyOwner {
        storedData = _data;
    }

    /**
     * @dev Returns the value currently stored in storedData.
     */
    function get() public view returns (uint256) {
        return storedData;
    }
}