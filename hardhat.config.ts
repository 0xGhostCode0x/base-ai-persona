// hardhat.config.ts
import { HardhatUserConfig } from "hardhat/config";
import "@nomicfoundation/hardhat-viem";

const config: HardhatUserConfig = {
  solidity: {
    compilers: [
      { version: "0.8.28" }, // Counter
      { version: "0.8.24" }, // AIPersona
    ],
    overrides: {
      "contracts/Counter.sol": { version: "0.8.28" },
      "contracts/Counter.t.sol": { version: "0.8.28" },
      // "contracts/AIPersona.sol": { version: "0.8.24" }, // uncomment if needed
    },
  },
};
export default config;
