export const config = {
    sui: {
        network: 'testnet', // or 'mainnet'
        apiKey: 'YOUR_SUI_API_KEY',
        escrowContractAddress: 'YOUR_SUI_ESCROW_CONTRACT_ADDRESS',
    },
    evm: {
        network: 'rinkeby', // or 'mainnet'
        apiKey: 'YOUR_ETHEREUM_API_KEY',
        limitOrderContractAddress: 'YOUR_EVM_LIMIT_ORDER_CONTRACT_ADDRESS',
    },
    secrets: {
        hashAlgorithm: 'sha256',
        timelockDuration: 3600, // in seconds
    },
};