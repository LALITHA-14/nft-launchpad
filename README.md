# NFT Launchpad

## Architecture
Frontend: Next.js
Smart Contracts: Solidity
Blockchain: Hardhat Local Network

## Features
- NFT Minting
- Wallet connection with MetaMask
- Supply tracking
- Local blockchain deployment

## Smart Contract
- ERC721 NFT
- Mint function
- Supply limit

## Allowlist
Merkle Tree allowlist implemented for whitelist minting.

## Metadata
NFT metadata stored on IPFS.

## Docker Setup

Run the entire project using Docker.

docker-compose up --build

Frontend:
http://localhost:3000

Hardhat Node:
http://localhost:8545

## How to Run

1 Install dependencies

npm install

2 Compile contracts

npx hardhat compile

3 Start local blockchain

npx hardhat node

4 Deploy contract

npx hardhat run scripts/deploy.js --network localhost

5 Start frontend

cd frontend
npm run dev