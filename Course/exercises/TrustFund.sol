// SPDX-License-Identifier: CC-BY-SA-4.0
pragma solidity >=0.8.0 <0.9.0;

contract TrustFund {
    address payable[3] public children;

    constructor(address payable child0, address payable child1, address payable child2) {
        children[0] = child0;
	    children[1] = child1;
	    children[2] = child2;
    }

    function updateChild(address payable newChild) public {
        if (msg.sender is one of the children)
            replace it with newChild
        else
            revert("Unknown child"); // throws an exception
    }

    receive() external payable {
        // send 50% of the received money (ie, msg.value) to the first child,
        // 25% of the received money to the second child
        // and 25% of the received money to the third child
    }
}
