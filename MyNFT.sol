// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts@5.4.0/token/ERC721/ERC721.sol";


contract MyNFT is ERC721 {

    address public owner;
    uint256 public nextTokenId;

    constructor() ERC721("HSM Marketplace NFT", "HSM_NFT") {
        owner = msg.sender;
    }
    
    function mintNFT(address to) public {
        require(msg.sender == owner, "Only owner");

        uint256 tokenId = nextTokenId;
        nextTokenId++;

        _safeMint(to, tokenId);
    }

    function transferOwnership(address newOwner) public {
        require(msg.sender == owner, "Only owner");
        require(newOwner != address(0), "Invalid address");

        owner = newOwner;
    }

    
}
