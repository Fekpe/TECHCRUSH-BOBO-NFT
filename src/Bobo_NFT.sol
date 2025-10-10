// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity 0.8.30;

import {ERC721} from "../lib/openzeppelin-contracts/contracts/token/ERC721/ERC721.sol";
import {Base64} from "../lib/openzeppelin-contracts/contracts/utils/Base64.sol";
import {Strings} from "../lib/openzeppelin-contracts/contracts/utils/Strings.sol";

contract BOBO_NFT is ERC721 {

    error NFTDetailsCannotBeEmpty();
    error MaxNFTMinted(uint256 _count);

    string public NFTName;
    string public NFTSymbol;
    string public baseURL;
    uint256 private lastNFTid;
    uint256 public constant MAX_NFT = 100;

    constructor (string memory _NFTName, string memory _NFTSymbol, string memory _baseURL) ERC721(_NFTName, _NFTSymbol) {
        NFTName = _NFTName;
        NFTSymbol = _NFTSymbol;
        baseURL = _baseURL;

        if ((bytes(_NFTName).length == 0) ||
            (bytes(_NFTSymbol).length == 0) ||
            (bytes(_baseURL).length == 0)) {
            revert NFTDetailsCannotBeEmpty();
        }

    }

    // function baseURL
    function baseURI(uint256 id) public view returns (string memory) {
        return tokenURI(id);
    }

    function tokenURI(uint256 tokenId) public view override returns (string memory) {
        // abi.encode -- ABC + CD = "ABC""CD"
        // abi.encodePacked -- ABC + CD = "ABCCD"
        string memory json = Base64.encode(
            abi.encodePacked(
                '{"name": "', NFTName, ' #', 
                    Strings.toString(tokenId), '",',
                '"description": "BOBO is a collection of 100 NFTs that gives you access to the BOBO Club.",',
                '"image":"', baseURL, '",', 
                '"attributes":[{"trait_type":"Learning","value":"Web3"}]',
                '}'
            )
        );
        string memory dataURI = string(abi.encodePacked("data:application/json;base64,", json));
        return dataURI;

    }

    // mintNFT
    function mintNFT(address _to) public {

        if(lastNFTid >= MAX_NFT) {
            revert MaxNFTMinted(lastNFTid);
        }
        lastNFTid++;
        _safeMint(msg.sender, lastNFTid);
    }

    // setURI
    function _baseURI() internal view override returns (string memory) {
        return baseURL;
    }

    // totalSupply
    function totalSupply() public view returns (uint256) {
        return lastNFTid;
    }
    
}