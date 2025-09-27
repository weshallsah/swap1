module.exports = {
  solidity: "0.8.0",
  networks: {
    hardhat: {},
    // Add other network configurations here
  },
  paths: {
    sources: "./contracts/evm",
    tests: "./contracts/evm/tests",
    cache: "./cache",
    artifacts: "./artifacts",
  },
  mocha: {
    timeout: 20000,
  },
};