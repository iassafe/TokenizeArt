# Minting

Five candidate artworks were designed for this NFT (`images/img1.png`
through `img5.png`, each with a matching `metadata/metadataN.json`).

## 1. Upload each image to IPFS

1. Create a free account at https://app.pinata.cloud
2. Upload each file in `images/`
3. Copy each resulting CID into the matching `metadata/metadataN.json`'s
   `image` field
4. To view any file in a browser, use
   `https://gateway.pinata.cloud/ipfs/<CID>`

## 2. Upload the metadata

1. Upload each finished `metadata/metadataN.json` file to Pinata
2. Copy the CID of the metadata file you want to mint

## 3. Mint the token

1. In Remix, go to Deploy & Run Transactions → expand the deployed
   `TokenizeArt` contract instance
2. Call `mintNFT(to, uri)` with your wallet address and
   `ipfs://<METADATA_CID>`
3. Confirm in MetaMask
4. Note the returned `tokenId` and the transaction hash

## 4. Verify ownership

Call the read-only `ownerOf(tokenId)` function — it returns the wallet
address the token was minted to, proving on-chain ownership.
