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
        if (msg.sender == children[0])
            children[0] = newChild;
        else if (msg.sender == children[1])
            children[1] = newChild;
        else if (msg.sender == children[2])
            children[2] = newChild;
        else
            revert("Unknown child");
    }

    receive() external payable {
        children[0].send(msg.value / 2);
        children[1].send(msg.value / 4);
        children[2].send(msg.value / 4);
    }
}
