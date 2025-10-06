// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "./ModelNFT.sol";

contract ImageNFT is ERC721, Ownable {
    uint256 public nextId;

    ModelNFT public modelContract;

    constructor(address _modelContract) ERC721("ImageNFT", "I-NFT") {
        modelContract = ModelNFT(_modelContract);
    }


    struct ImageData {
        uint256 modelId;
        string proofHash; // hash of inference output or metadata stored on IPFS
    }

    mapping(uint256 => ImageData) public images;

    event ImageMinted(uint256 indexed imageId, uint256 indexed modelId, address indexed owner, string proofHash);

    constructor() ERC721("ImageNFT", "I-NFT") {}

    /// @notice Mint an image generated from a specific model                               
    function mintImage(uint256 _modelId, string memory _proofHash, address _user) external onlyOwner {
        // Before minting any image, verify that the modelId exists
        require(modelContract.ownerOf(_modelId) != address(0), "Model does not exist");

        uint256 imageId = nextId++;
        _safeMint(_user, imageId);
        images[imageId] = ImageData(_modelId, _proofHash);
        emit ImageMinted(imageId, _modelId, _user, _proofHash);
    }


    /// @notice Retrieve proof data for a minted image
    function getImageData(uint256 _imageId) external view returns (ImageData memory) {
        return images[_imageId];
    }
}
