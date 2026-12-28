# NFT Marketplace — Token to NFT

## 1. Project Overview

A simple NFT Marketplace developed using Solidity, OpenZeppelin,
and Remix IDE.

This project allows users to mint one ERC721 NFT by spending
5 ERC20 tokens. It demonstrates how multiple smart contracts
interact with each other.

## 2. Smart Contracts

| Contract | Description |
|---|---|
| MyToken.sol | Creates and manages ERC20 tokens. |
| MyNFT.sol | Creates and manages ERC721 NFTs. |
| TokenToNFT.sol | Collects ERC20 tokens and requests NFT minting. |

## 3. Concepts Covered

- ERC20 and ERC721 Standards
- Contract-to-Contract Interaction
- Local Imports
- Constructor Arguments
- Ownership Transfer
- Token Approval and Allowance
- Token Transfers using transferFrom()
- NFT Minting using _safeMint()
- Transaction Atomicity

## 4. How It Works

1. The user obtains ERC20 tokens.
2. The user approves the marketplace to spend 5 tokens.
3. The user calls the mintWithTokens() function.
4. The marketplace collects 5 ERC20 tokens.
5. One NFT is minted to the user's address.

If NFT minting fails, the entire purchase transaction reverts.

## 5. Technologies Used

- Solidity
- OpenZeppelin Contracts v5.4.0
- Remix IDE
- Remix VM

## 6. How to Run

1. Open Remix IDE.
2. Create all three Solidity files.
3. Compile TokenToNFT.sol.
4. Deploy MyToken and MyNFT.
5. Deploy TokenToNFT using both contract addresses.
6. Transfer MyNFT ownership to TokenToNFT.
7. Mint ERC20 tokens using the owner account.
8. Approve the marketplace to spend 5 tokens.
9. Call mintWithTokens() to receive an NFT.

## 7. Example Output

| Property | Before Purchase | After Purchase |
|---|---|---|
| User ERC20 Balance | 100 | 95 |
| Marketplace Balance | 0 | 5 |
| User NFT Balance | 0 | 1 |
| Total Minted | 0 | 1 |

## 8. Learning Outcomes

- Understanding how multiple smart contracts interact.
- Working with ERC20 payments and ERC721 minting.
- Understanding ownership transfer and spending permissions.
- Deploying and manually testing interconnected smart contracts.

---

**Author:** Muhammad Hashim Khatri

**Program:** Blockchain & Smart Contract Development
