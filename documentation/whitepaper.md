# TokenizeArt — Documentation

## What is this?

TokenizeArt is a single-collection ERC-721 NFT built for the 42 School
TokenizeArt project. It mints a unique artwork featuring the number 42,
with the image and metadata stored on IPFS and ownership tracked on the
Ethereum Sepolia testnet.

## How it works

1. The artwork is uploaded to IPFS via Pinata, producing an image CID.
2. A metadata.json file (name, description, image link, attributes) is
   also uploaded to IPFS, producing a metadata CID.
3. The contract stores that metadata CID as the token's URI when minted.

## Why these choices?

- ERC-721 is the standard for unique, non-fungible tokens on Ethereum, and
  gives `ownerOf()` for free to prove ownership.
- The contract builds on OpenZeppelin's audited `ERC721URIStorage` and
  `Ownable` implementations instead of a hand-written token standard.
- Minting is owner-only, keeping the demo simple and avoiding spam minting.
- Sepolia lets the full NFT lifecycle be demonstrated without real funds.
- IPFS via Pinata keeps the artwork and metadata available without relying
  on a single centralized server.

## How to verify it

Call `ownerOf(tokenId)` on the contract (via Remix or Etherscan's "Read Contract"
tab) — it returns the current owner's wallet address, proving on-chain
ownership.

## Security considerations

- `mintNFT` uses OpenZeppelin's `_safeMint`, which checks that the
  receiving address can correctly receive ERC-721 tokens.
- Minting is restricted to the contract owner.
- The contract holds no funds and has no payable functions.
