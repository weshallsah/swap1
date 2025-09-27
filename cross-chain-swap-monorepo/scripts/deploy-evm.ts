import { ethers } from "hardhat";

async function main() {
    const [deployer] = await ethers.getSigners();

    console.log("Deploying contracts with the account:", deployer.address);

    const LimitOrderIntegration = await ethers.getContractFactory("LimitOrderIntegration");
    const limitOrderIntegration = await LimitOrderIntegration.deploy();

    console.log("LimitOrderIntegration deployed to:", limitOrderIntegration.address);
}

// Execute the deployment script
main()
    .then(() => process.exit(0))
    .catch((error) => {
        console.error(error);
        process.exit(1);
    });