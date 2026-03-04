// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.30;

contract Week1_3{
    error UserExists();

    struct User{
        uint256 id;
        string name;
        bool isStudent;
    }

    User[] public users;

    mapping(address => User) public user;

    modifier userExists() {
        _userExists();
        _;
    }
    
    function addUser(string calldata name, bool isStudent) public userExists {
        // array
        users.push(User({id: users.length + 1, name: name, isStudent: isStudent}));

        // mapping
        user[msg.sender] = User({id: users.length, name: name, isStudent: isStudent});
    }

    function editUser(string calldata name, bool isStudent) public{
        user[msg.sender] = User({id : user[msg.sender].id, name: name, isStudent: isStudent});
    }

    function _userExists() internal view {
        if (user[msg.sender].id != 0) {
            revert UserExists();
        }
    }
}