
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "./MyToken.sol";
import "./MyNFT.sol";

contract TokenToNft {
    MyToken public paymentToken;
    MyNFT public nftContract;

    uint256 public mintPrice = 5 * 10 ** 18;
    uint256 public totalMinted;

    constructor(address tokenAddress, address nftAddress) {
        paymentToken = MyToken(tokenAddress);
        nftContract = MyNFT(nftAddress);
    }

    function mintWithTokens() public {

        require(
            paymentToken.transferFrom(
                msg.sender,
                address(this),
                mintPrice
            ),
            "Payment failed"
        );

        nftContract.mintNFT(msg.sender);

        totalMinted++;
    }
}
