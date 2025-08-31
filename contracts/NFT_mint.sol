// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.7.0 <0.9.0;



import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";

contract NFT is ERC721URIStorage{

    string private baseURI;
    uint public counter;
    uint public maxMint = 10;

    constructor(string memory baseUri) ERC721("NFT", "cs"){
        baseURI = baseUri;
    }

    //Getting the baseuri or the meta data for each index of NFT 
    function _baseURI() internal override  view returns(string memory){
        return baseURI;
    }

    //minting function

    function mint(address _to) public returns(uint){
        uint newCountId = counter++;
        require(newCountId < maxMint, "The NFT is all minted"); //checking id there is enough meta data

        _mint(_to, newCountId); //minting the NFT for the input user

        counter = newCountId; //setting the counter to be the new count uint

        return newCountId;

    }
}