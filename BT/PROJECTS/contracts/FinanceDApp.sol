// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SimplePayment {
    struct Tx {
        address sender;
        address receiver;
        uint amount;
        uint time;
    }

    Tx[] public history;

    event Sent(address from, address to, uint amount, uint time);

    function sendPayment(address payable _to) public payable {
        require(msg.value > 0, "Send some Ether!");
        _to.transfer(msg.value);

        history.push(Tx(msg.sender, _to, msg.value, block.timestamp));
        emit Sent(msg.sender, _to, msg.value, block.timestamp);
    }

    function getAllTransactions() public view returns (Tx[] memory) {
        return history;
    }
}
