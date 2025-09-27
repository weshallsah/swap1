# Demo Flow for Cross-Chain Swap

This document outlines the step-by-step process for executing a cross-chain swap using the Sui and Ethereum blockchains. The demo flow will cover locking funds on one chain and completing the swap on the other, as well as handling refund scenarios.

## Prerequisites

- Ensure that the Sui and Ethereum environments are set up and running.
- Deploy the necessary contracts on both chains using the provided deployment scripts.
- Have wallets ready with sufficient funds for testing.

## Step 1: Lock Funds on Sui

1. **Initiate Escrow on Sui:**
   - Use the Sui frontend to fill in the swap details (amount, recipient, etc.).
   - Confirm the transaction to lock the funds in the escrow contract.

2. **Verify Escrow Creation:**
   - Check the Sui blockchain explorer to confirm that the escrow has been created successfully.

## Step 2: Complete Swap on Ethereum

1. **Monitor Sui Escrow:**
   - The resolver service will watch for the escrow event on the Sui blockchain.

2. **Execute Swap on Ethereum:**
   - Once the escrow is confirmed, the resolver will trigger the corresponding transaction on Ethereum using the Limit Order Protocol.
   - Confirm the transaction in the Ethereum wallet.

3. **Verify Completion:**
   - Check the Ethereum blockchain explorer to ensure that the swap has been completed successfully.

## Step 3: Lock Funds on Ethereum

1. **Initiate Escrow on Ethereum:**
   - Use the Ethereum frontend to fill in the swap details (amount, recipient, etc.).
   - Confirm the transaction to lock the funds in the escrow contract.

2. **Verify Escrow Creation:**
   - Check the Ethereum blockchain explorer to confirm that the escrow has been created successfully.

## Step 4: Complete Swap on Sui

1. **Monitor Ethereum Escrow:**
   - The resolver service will watch for the escrow event on the Ethereum blockchain.

2. **Execute Swap on Sui:**
   - Once the escrow is confirmed, the resolver will trigger the corresponding transaction on Sui.
   - Confirm the transaction in the Sui wallet.

3. **Verify Completion:**
   - Check the Sui blockchain explorer to ensure that the swap has been completed successfully.

## Step 5: Refund Scenario

1. **Trigger Refund:**
   - If the swap cannot be completed within the specified timelock, the resolver will initiate a refund process.
   - Confirm the refund transaction on the respective blockchain.

2. **Verify Refund:**
   - Check both blockchains to ensure that the funds have been returned to the original wallets.

## Conclusion

This demo flow provides a comprehensive guide to executing cross-chain swaps between Sui and Ethereum. Ensure to monitor the resolver service for any errors or issues during the process. Happy swapping!