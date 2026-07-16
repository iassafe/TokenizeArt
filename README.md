# TokenizeArt

An ERC-721 NFT deployed on the Ethereum Sepolia testnet, created for the 42
School TokenizeArt project.

## Author

- Login: iassafe
- Network: Sepolia Testnet (Ethereum)
- Contract Address: 0x9a0D0455d4bfC45949f8E97aeBFd04CA36e886e8
- Etherscan: https://sepolia.etherscan.io/tx/0xed0effa70637a75687f8fc1b16d9b4b8e2d2e2855ece241bca040df1cddaad43

## Choices Made

### Blockchain — Ethereum (Sepolia Testnet)

Ethereum has the largest NFT ecosystem and the most documentation. Sepolia
is the recommended Ethereum testnet, requiring no real funds.

### Standard — ERC-721

ERC-721 is the official Ethereum standard for non-fungible tokens. It
guarantees each token is unique and ownership is verifiable on-chain via
`ownerOf()`.

### Storage — IPFS via Pinata

The image and metadata are stored on IPFS, a decentralized network where
files are content-addressed and immutable. Pinata is used to pin the files
so they stay available.

### IDE — Remix

Remix is a browser-based Solidity IDE with built-in MetaMask integration,
requiring no local setup.

## Repository Structure

```
README.md          ← you are here
code/               ← smart contract source
deployment/         ← deployment info
mint/               ← candidate artworks, metadata, minting steps
documentation/      ← whitepaper and usage guide
```

## NFT

- Name: 42 TokenizeArt
- Symbol: 42NFT
- Metadata: ipfs://<METADATA_CID>
- Image: ipfs://<IMAGE_CID>
- Image (view in browser): https://gateway.pinata.cloud/ipfs/<IMAGE_CID>

Five artworks were designed as candidates (`mint/images/`,
`mint/metadata/`); one was selected and minted on-chain (see `mint/README.md`
for the full mint details).
