# Cross-Chain Swap Monorepo

## Overview
This project implements a cross-chain swap mechanism between the Sui and Ethereum blockchains. It utilizes escrow contracts with hashlock and timelock features to ensure secure transactions. The architecture is designed as a monorepo, containing separate folders for smart contracts, resolver services, frontend application, and deployment scripts.

## Project Structure
```
cross-chain-swap-monorepo
├── contracts
│   ├── evm                # Ethereum smart contracts
│   └── sui                # Sui smart contracts
├── resolver               # Off-chain resolver service
├── frontend               # Frontend application
├── scripts                # Deployment scripts
├── .gitignore             # Git ignore file
└── README.md              # Project documentation
```

## Getting Started

### Prerequisites
- Node.js (version >= 14)
- Yarn or npm
- Hardhat (for Ethereum contracts)
- Sui CLI (for Sui contracts)

### Installation
1. Clone the repository:
   ```
   git clone <repository-url>
   cd cross-chain-swap-monorepo
   ```

2. Install dependencies:
   ```
   cd frontend
   npm install
   cd ../resolver
   npm install
   cd ../contracts/evm
   npm install
   cd ../sui
   npm install
   ```

### Running the Project
1. **Deploy Contracts**:
   - For Ethereum:
     ```
     cd scripts
     node deploy-evm.ts
     ```
   - For Sui:
     ```
     cd scripts
     ./deploy-sui.sh
     ```

2. **Start the Resolver Service**:
   ```
   cd resolver
   node index.ts
   ```

3. **Run the Frontend**:
   ```
   cd frontend
   npm run dev
   ```

### Usage
- Use the frontend application to connect your wallet and initiate swaps between Sui and Ethereum.
- Monitor the resolver service for transaction statuses and escrow events.

## Contributing
Contributions are welcome! Please open an issue or submit a pull request for any enhancements or bug fixes.

## License
This project is licensed under the MIT License. See the LICENSE file for details.