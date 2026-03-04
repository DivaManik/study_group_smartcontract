// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.30;

contract Week1_2 {
    event SetBytes(string _encode);
    event SetBytesBytes(bytes _encode);

    address public owner;
    Type public isPaused;

    enum Type{
        Paused,
        Unpaused
    }

    bytes public encode;

    modifier whenPaused() {
        if (isPaused == Type.Paused) {
            revert("Contract is paused");
        }
        _;
    }

    modifier onlyOwner() {
        if (msg.sender != owner) {
            revert("Only owner can call this function");
        }
        _;
    }

    constructor(){
        owner = msg.sender;
    }
    
   function setBytesString(string calldata _encode) public whenPaused(){
       encode = bytes(_encode);
       emit SetBytes(_encode);
   }

   function setBytesBytes(bytes calldata _encode) public whenPaused() {
       encode = _encode;
       emit SetBytesBytes(_encode);
   }    

   function decodeBytesToString() public view returns (string memory) {
       return string(encode);
   }
}