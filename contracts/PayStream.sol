// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/token/ERC20/utils/SafeERC20.sol";

contract PayStream {
    using SafeERC20 for IERC20;

    enum Status { Pending, Approved, Cancelled }

    struct PaymentRequest {
        uint256 id;
        address payer;
        address payee;
        uint256 amount;
        Status status;
    }

    uint256 public nextId;
    IERC20 public token;
    mapping(uint256 => PaymentRequest) public requests;

    /// EVENTS
    event RequestCreated(
        uint256 indexed id,
        address indexed payer,
        address indexed payee,
        uint256 amount,
        Status status
    );

    event RequestApproved(
        uint256 indexed id,
        address indexed payer,
        address indexed payee,
        uint256 amount,
        Status status
    );

    event RequestCancelled(
        uint256 indexed id,
        address indexed payer,
        address indexed payee,
        uint256 amount,
        Status status
    );

    constructor(address _token) {
        token = IERC20(_token);
    }

    function createRequest(address payee, uint256 amount) external returns (uint256) {
        require(amount > 0, "Amount > 0");

        nextId++;
        requests[nextId] = PaymentRequest(
            nextId,
            msg.sender,
            payee,
            amount,
            Status.Pending
        );

        emit RequestCreated(
            nextId,
            msg.sender,
            payee,
            amount,
            Status.Pending
        );

        return nextId;
    }

    function approveRequest(uint256 id) external {
        PaymentRequest storage r = requests[id];

        require(r.payer == msg.sender, "Not payer");
        require(r.status == Status.Pending, "Not pending");

        r.status = Status.Approved;

        token.safeTransferFrom(r.payer, r.payee, r.amount);

        emit RequestApproved(
            id,
            r.payer,
            r.payee,
            r.amount,
            Status.Approved
        );
    }

    function cancelRequest(uint256 id) external {
        PaymentRequest storage r = requests[id];

        require(r.payer == msg.sender, "Not payer");
        require(r.status == Status.Pending, "Not pending");

        r.status = Status.Cancelled;

        emit RequestCancelled(
            id,
            r.payer,
            r.payee,
            r.amount,
            Status.Cancelled
        );
    }
}
