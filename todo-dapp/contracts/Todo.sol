// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Todo{
    struct Task{
        uint id;
        string content;
        bool completed;
    }

    mapping(address => Task[]) private userTask;

    function createTask(string memory _content) public{
        uint taskId = userTask[msg.sender].length;
        userTask[msg.sender].push(Task(taskId, _content, false));
    }

    function toggleTask(uint _id) public {
        require(_id < userTask[msg.sender].length, "Invited ID");
        userTask[msg.sender][_id].completed = !userTask[msg.sender][_id].completed;   
    }

    function getMyTask() public view returns (Task[] memory){
        return userTask[msg.sender];
    }
}