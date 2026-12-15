// SPDX-License-Identifier: CC-BY-SA-4.0
pragma solidity >=0.8.0 <0.9.0;

contract SlotMachine {
  uint constant public PRICE = 0.001 ether;

  constructor() payable {
    // require to be paid exactly PRICE * 10
  }

  function play() payable public returns (bool victory) {
    // require to be paid exactly PRICE

    // in 25% of the cases, 4 * PRICE goes to the caller and this function returns true;
    // in the remaing 75% of the cases, this function does nothing and returns false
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
