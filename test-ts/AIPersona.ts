/* eslint-disable @typescript-eslint/no-unused-vars */
import "mocha";
import { expect } from "chai";
import { artifacts, viem } from "hardhat";

// Helper to deploy and return { address, abi }
async function deployAIPersona() {
  const { address } = await viem.deployContract("AIPersona", [
    "AIPersonas", // name
    "AIP",        // symbol
    "",           // base URI
  ]);
  const { abi } = await artifacts.readArtifact("AIPersona");
  return { address, abi };
}

describe("AIPersona", function () {
  it("mints with seed and tokenURI", async function () {
    const { address, abi } = await deployAIPersona();
    const [owner] = await viem.getWalletClients();
    const pub = await viem.getPublicClient();

    // Mint
    const txHash = await owner.writeContract({
      address,
      abi,
      functionName: "mint",
      args: ["seed:test", "https://example.com/1.json"],
    });
    await pub.waitForTransactionReceipt({ hash: txHash });

    // nextId == 1
    const nextId = (await viem.readContract({
      address,
      abi,
      functionName: "nextId",
    })) as bigint;
    expect(nextId).to.equal(1n);

    // seed(1) == "seed:test"
    const seed = (await viem.readContract({
      address,
      abi,
      functionName: "personalitySeed",
      args: [1n],
    })) as string;
    expect(seed).to.equal("seed:test");

    // tokenURI(1) == https://example.com/1.json
    const uri = (await viem.readContract({
      address,
      abi,
      functionName: "tokenURI",
      args: [1n],
    })) as string;
    expect(uri).to.equal("https://example.com/1.json");
  });

  it("lets owner upgrade seed", async function () {
    const { address, abi } = await deployAIPersona();
    const [owner] = await viem.getWalletClients();
    const pub = await viem.getPublicClient();

    // Mint
    const mintHash = await owner.writeContract({
      address, abi, functionName: "mint",
      args: ["seed:old", "https://example.com/1.json"],
    });
    await pub.waitForTransactionReceipt({ hash: mintHash });

    // Upgrade
    const upHash = await owner.writeContract({
      address, abi, functionName: "upgradeSeed",
      args: [1n, "seed:new"],
    });
    await pub.waitForTransactionReceipt({ hash: upHash });

    const newSeed = (await viem.readContract({
      address, abi, functionName: "personalitySeed", args: [1n],
    })) as string;
    expect(newSeed).to.equal("seed:new");
  });
});
