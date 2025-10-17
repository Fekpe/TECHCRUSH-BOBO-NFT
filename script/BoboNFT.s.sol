// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

import {Script} from "../lib/forge-std/src/Script.sol";
import {BOBO_NFT} from "../src/BoboNFT.sol";
import {Base64} from "../lib/openzeppelin-contracts/contracts/utils/Base64.sol";
import {console} from "../lib/forge-std/src/console.sol";

contract Bobo_NFTScript is Script {

    string public symbol = "BOBO";
    string public name = "BOBO NFT";

    BOBO_NFT public bobo_nft;

    string public svgBase64 = string(
    abi.encodePacked(
        "data:image/svg+xml;base64,",
            Base64.encode(
                bytes(
                    '<svg width="400" height="400" xmlns="http://www.w3.org/2000/svg">'
                    '<rect width="400" height="400" fill="#1a1a1a"/>'
                    '<circle cx="200" cy="200" r="80" stroke="#00ff00" stroke-width="8" fill="#ffff00"/>'
                    '<text x="200" y="350" font-family="Arial" font-size="24" fill="#ffffff" text-anchor="middle">Tech Crush NFT</text>'
                    '</svg>'
                    )
            )
        )
    );      


    function  run() external {
        vm.startBroadcast();

        bobo_nft = new BOBO_NFT(name, symbol, svgBase64);

        bobo_nft.mintNFT(msg.sender);
        console.log("BOBO NFT Contract Address: ", address(bobo_nft));
        console.log("BOBO NFT Name: ", bobo_nft.NFTName());
        console.log("BOBO NFT Symbol: ", bobo_nft.NFTSymbol());

        vm.stopBroadcast();

        console.log("BOBO NFT Deployed Successfully");
        address bobo_nft_address = address(bobo_nft);
        console.log("BOBO NFT Contract Address: ", bobo_nft_address);

        string memory nftMemory = bobo_nft.tokenURI(1);
        console.log("BOBO NFT TokenURI: ", nftMemory);

    }

}