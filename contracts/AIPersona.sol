// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract AIPersona is ERC721, Ownable {
    uint256 public nextId;
    string private _baseTokenURI;
    mapping(uint256 => string) public personalitySeed;
    mapping(uint256 => string) private _tokenURIs;

    // In OZ v5, Ownable takes the initial owner in the constructor
    constructor(string memory name_, string memory symbol_, string memory baseURI_)
        ERC721(name_, symbol_)
        Ownable(msg.sender)
    {
        _baseTokenURI = baseURI_;
    }

    function mint(string memory seed, string memory uri)
        external
        onlyOwner
        returns (uint256 id)
    {
        id = ++nextId;
        _safeMint(msg.sender, id);
        personalitySeed[id] = seed;
        _tokenURIs[id] = uri;
    }

    function upgradeSeed(uint256 tokenId, string memory newSeed) external onlyOwner {
        _requireOwned(tokenId); // ✅ OZ v5 way to assert existence
        personalitySeed[tokenId] = newSeed;
    }

    function tokenURI(uint256 tokenId) public view override returns (string memory) {
        _requireOwned(tokenId); // ✅ replaces _exists(tokenId) check
        return _tokenURIs[tokenId];
    }

    // Optional: if you later want a baseURI fallback, uncomment:
    // function _baseURI() internal view override returns (string memory) {
    //     return _baseTokenURI;
    // }
}
