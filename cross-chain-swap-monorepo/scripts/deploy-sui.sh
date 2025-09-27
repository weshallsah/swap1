#!/bin/bash

# This script automates the deployment of Sui contracts to a specified network.

# Set the network to deploy to (e.g., devnet, testnet)
NETWORK="devnet"

# Build the Move package
echo "Building Move package..."
sui move build

# Deploy the escrow contract
echo "Deploying escrow contract to $NETWORK..."
sui move publish --network $NETWORK

# Output the deployment status
if [ $? -eq 0 ]; then
    echo "Escrow contract deployed successfully on $NETWORK."
else
    echo "Deployment failed. Please check the logs for errors."
fi