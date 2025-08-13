// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * @title ShahrokhToken
 * @dev Custom ERC20 token with owner-only minting and max supply limit
 */

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract ShahrokhToken is ERC20, Ownable {

    uint256 public constant MAX_SUPPLY = 1000000 * 10 ** 18; // سقف عرضه 1 میلیون توکن

    constructor(uint256 initialSupply) ERC20("ShahrokhToken", "SHK") {
        require(initialSupply <= MAX_SUPPLY, "Initial supply exceeds max supply");
        _mint(msg.sender, initialSupply * (10 ** decimals()));
    }

    // فقط صاحب قرارداد می‌تواند توکن جدید ایجاد کند
    function mint(address to, uint256 amount) public onlyOwner {
        require(totalSupply() + (amount * (10 ** decimals())) <= MAX_SUPPLY, "Exceeds max supply");
        _mint(to, amount * (10 ** decimals()));
    }
}
