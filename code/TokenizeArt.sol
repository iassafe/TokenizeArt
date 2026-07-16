// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";
import "@openzeppelin/contracts/access/Ownable.sol";


contract TokenizeArt is ERC721URIStorage, Ownable {
    uint256 public tokenCount;

    string public artist = "iassafe";

    constructor() ERC721("TokenizeArt", "42NFT") Ownable(msg.sender) {}

    /// @notice Mint a new token to `to` with metadata at `uri` (e.g. "ipfs://<CID>").
    function mintNFT(address to, string memory uri) public onlyOwner returns (uint256) {
        tokenCount++;
        _safeMint(to, tokenCount);
        _setTokenURI(tokenCount, uri);
        return tokenCount;
    }
}
