// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface IERC20 {
    function transfer(address recipient, uint256 amount) external returns (bool);
    function approve(address spender, uint256 amount) external returns (bool);
    function balanceOf(address account) external view returns (uint256);
}

contract LimitOrderIntegration {
    struct LimitOrder {
        address maker;
        address token;
        uint256 amount;
        uint256 price;
        uint256 expiry;
        bytes32 hashlock;
        bool filled;
    }

    mapping(bytes32 => LimitOrder) public orders;

    event OrderPlaced(bytes32 indexed orderId, address indexed maker, address token, uint256 amount, uint256 price, uint256 expiry, bytes32 hashlock);
    event OrderFilled(bytes32 indexed orderId, address indexed taker);
    event OrderCancelled(bytes32 indexed orderId);

    function placeOrder(address token, uint256 amount, uint256 price, uint256 expiry, bytes32 hashlock) external returns (bytes32) {
        require(expiry > block.timestamp, "Order has expired");
        
        bytes32 orderId = keccak256(abi.encodePacked(msg.sender, token, amount, price, expiry, hashlock));
        orders[orderId] = LimitOrder(msg.sender, token, amount, price, expiry, hashlock, false);
        
        emit OrderPlaced(orderId, msg.sender, token, amount, price, expiry, hashlock);
        return orderId;
    }

    function fillOrder(bytes32 orderId) external {
        LimitOrder storage order = orders[orderId];
        require(order.maker != address(0), "Order does not exist");
        require(!order.filled, "Order already filled");
        require(block.timestamp < order.expiry, "Order has expired");

        // Hashlock and timelock checks would be implemented here

        order.filled = true;
        emit OrderFilled(orderId, msg.sender);
    }

    function cancelOrder(bytes32 orderId) external {
        LimitOrder storage order = orders[orderId];
        require(order.maker == msg.sender, "Only maker can cancel the order");
        require(!order.filled, "Order already filled");

        delete orders[orderId];
        emit OrderCancelled(orderId);
    }
}