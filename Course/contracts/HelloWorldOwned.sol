// SPDX-License-Identifier: CC-BY-SA-4.0
pragma solidity >=0.8.0 <0.9.0;

contract HelloWorldOwned {
  address public owner;
  string public greeting = "Bom dia, pessoal!";

  constructor() {
    owner = msg.sender;
  }

  function greet() public view returns (string memory) {
    require(owner == msg.sender, "I only greet my owner");
    return greeting;
  }
}
