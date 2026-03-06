// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/token/common/ERC2981.sol";
import "@openzeppelin/contracts/utils/cryptography/MerkleProof.sol";
import "@openzeppelin/contracts/utils/Strings.sol";

contract MyNFT is ERC721, Ownable, ERC2981 {

    using Strings for uint256;

    enum SaleState {Paused, Allowlist, Public}

    uint256 public price = 0.01 ether;
    uint256 public maxSupply = 10000;
    uint256 public totalMinted;

    bytes32 public merkleRoot;

    string public baseURI;
    string public revealedURI;

    bool public isRevealed;

    SaleState public saleState;

    mapping(address => uint256) public walletMinted;

    uint256 public maxPerWallet = 5;

    constructor() ERC721("MyNFT", "MNFT") Ownable(msg.sender) {
        _setDefaultRoyalty(msg.sender, 500);
    }

    function setPrice(uint256 newPrice) external onlyOwner {
        price = newPrice;
    }

    function setBaseURI(string calldata newBaseURI) external onlyOwner {
        baseURI = newBaseURI;
    }

    function setRevealedURI(string calldata newURI) external onlyOwner {
        revealedURI = newURI;
    }

    function setMerkleRoot(bytes32 newRoot) external onlyOwner {
        merkleRoot = newRoot;
    }

    function setSaleState(SaleState newState) external onlyOwner {
        saleState = newState;
    }

    function reveal() external onlyOwner {
        isRevealed = true;
    }

    function allowlistMint(bytes32[] calldata proof, uint256 quantity) external payable {

        require(saleState == SaleState.Allowlist, "Allowlist not active");

        require(
            MerkleProof.verify(proof, merkleRoot, keccak256(abi.encodePacked(msg.sender))),
            "Not allowlisted"
        );

        require(totalMinted + quantity <= maxSupply, "Supply exceeded");

        require(walletMinted[msg.sender] + quantity <= maxPerWallet, "Wallet limit");

        require(msg.value == price * quantity, "Wrong ETH");

        walletMinted[msg.sender] += quantity;

        for(uint i = 0; i < quantity; i++){
            totalMinted++;
            _safeMint(msg.sender, totalMinted);
        }
    }

    function publicMint(uint256 quantity) external payable {

        require(saleState == SaleState.Public, "Public sale not active");

        require(totalMinted + quantity <= maxSupply, "Supply exceeded");

        require(walletMinted[msg.sender] + quantity <= maxPerWallet, "Wallet limit");

        require(msg.value == price * quantity, "Wrong ETH");

        walletMinted[msg.sender] += quantity;

        for(uint i = 0; i < quantity; i++){
            totalMinted++;
            _safeMint(msg.sender, totalMinted);
        }
    }

    function tokenURI(uint256 tokenId) public view override returns (string memory) {

        require(tokenId <= totalMinted, "Token not exist");

        if(!isRevealed){
            return string(abi.encodePacked(baseURI, "/", tokenId.toString(), ".json"));
        }

        return string(abi.encodePacked(revealedURI, "/", tokenId.toString(), ".json"));
    }

    function withdraw() external onlyOwner {
        payable(owner()).transfer(address(this).balance);
    }

    function supportsInterface(bytes4 interfaceId)
        public
        view
        override(ERC721, ERC2981)
        returns (bool)
    {
        return super.supportsInterface(interfaceId);
    }
}