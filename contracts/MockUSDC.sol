// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract MockUSDC is ERC20 {
    constructor() ERC20("MockUSDC", "mUSDC") {
        // Mint 1,000 USDC (with 6 decimals) to the deployer
        _mint(msg.sender, 1_000_000_000); // 1,000 * 10^6
    }

    function decimals() public pure override returns (uint8) {
        return 6; // Match USDC
    }
}