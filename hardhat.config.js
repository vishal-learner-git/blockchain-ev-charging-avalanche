require("@nomicfoundation/hardhat-toolbox");
require("dotenv").config();

/** @type import('hardhat/config').HardhatUserConfig */
module.exports = {
  solidity: {
    version: "0.8.20",
    settings: {
      optimizer: {
        enabled: true,
        runs: 200
      }
    }
  },
  networks: {
    // Avalanche Mainnet
    avalanche: {
      url: "https://api.avax.network/ext/bc/C/rpc",
      chainId: 43114,
      accounts: process.env.PRIVATE_KEY !== undefined ? [process.env.PRIVATE_KEY] : [],
    },
    // Avalanche Fuji Testnet
    fuji: {
      url: "https://api.avax-test.network/ext/bc/C/rpc",
      chainId: 43113,
      accounts: process.env.PRIVATE_KEY !== undefined ? [process.env.PRIVATE_KEY] : [],
    },
    // Local development network
    hardhat: {
      chainId: 1337
    },
    // Localhost network (for connecting to running hardhat node)
    localhost: {
      url: "http://127.0.0.1:8545",
      chainId: 1337
    },
    // Meter L1 - Session Registry Chain
    meterchain: {
      url: "http://127.0.0.1:46197/ext/bc/24gwZzFXrnjykof67TCaeSFXiPQ7TWhMFz4gpwxzdDuNAdVJYt/rpc",
      chainId: 43001,
      accounts: process.env.PRIVATE_KEY !== undefined ? [process.env.PRIVATE_KEY] : [],
    },
    // Treasury L1 - Treasury and Settlement Chain
    treasurychain: {
      url: "http://127.0.0.1:38289/ext/bc/Q1EroJ2oHbEhVda4QVv5QEXfLdkZRPahkyXk3MqexZzY7gZPc/rpc", 
      chainId: 43002,
      accounts: process.env.PRIVATE_KEY !== undefined ? [process.env.PRIVATE_KEY] : [],
    }
  },
  etherscan: {
    apiKey: {
      avalanche: process.env.SNOWTRACE_API_KEY || "",
      avalancheFujiTestnet: process.env.SNOWTRACE_API_KEY || ""
    }
  }
};
