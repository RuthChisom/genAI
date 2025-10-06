// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/token/common/ERC2981.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract ModelNFT is ERC721, ERC2981, Ownable {
    uint256 public nextId;
    mapping(uint256 => string) public modelURI; // IPFS hash of model weights/metadata

    event ModelMinted(uint256 indexed modelId, address indexed creator, string ipfsHash);

    constructor() ERC721("ModelNFT", "M-NFT") {}

    /// @notice Mint a new fine-tuned model as an NFT
    function mintModel(string memory _ipfsHash, address _creator) external onlyOwner {
        uint256 tokenId = nextId++;
        _safeMint(_creator, tokenId);
        modelURI[tokenId] = _ipfsHash;

        // Default royalty: 10%
        _setTokenRoyalty(tokenId, _creator, 1000);
        emit ModelMinted(tokenId, _creator, _ipfsHash);
    }

    /// @notice View model metadata
    function tokenURI(uint256 tokenId) public view override returns (string memory) {
        return modelURI[tokenId];
    }

    /// @notice Required override
    function supportsInterface(bytes4 interfaceId)
        public
        view
        override(ERC721, ERC2981)
        returns (bool)
    {
        return super.supportsInterface(interfaceId);
    }
}
