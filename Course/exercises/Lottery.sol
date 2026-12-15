// SPDX-License-Identifier: CC-BY-SA-4.0
pragma solidity >=0.8.0 <0.9.0;

contract Lottery {
    uint constant public TICKET_PRICE = 1000 wei;
    address public owner;
    uint public ticketingCloses;
    address payable[] public players;

    constructor (uint duration) {
        owner = msg.sender;
        ticketingCloses = block.timestamp + duration; // seconds
    }

    function buy() public payable {
        // require to receive at least TICKET_PRICE weis
        // require the lottery to still be open
        // add msg.sender to the players
    }

    receive() external payable {
        buy(); // who sends money, gets a ticket
    }

    function drawWinner() public {
        // require the caller to be the owner
        // require that there is at least one player
        // require that the lottery is already closed
        // require this function to be called only once
        // identify the winner, randomly
        // send all the money inside this contract to the winner
    }

    bytes32 private randomValue;

    // Yields a "random" number between 0 and max-1;
    // the number is different for different addresses
    function random(uint max, address addr) private returns (uint) {
      randomValue = keccak256(bytes.concat(
        randomValue, // we embed the previous value
        bytes32(block.difficulty),
        blockhash(block.number - 1),
        bytes32(bytes20(addr))
      ));
      return uint(randomValue) % max;
    }
}
