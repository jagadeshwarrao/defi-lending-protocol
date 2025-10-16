const { ethers } = require("hardhat");

async function main() {
  const [deployer] = await ethers.getSigners();

  console.log("Deploying with:", deployer.address);

  const priceFeed = "0x694AA1769357215DE4FAC081bf1f309aDC325306"; // ETH/USD (Sepolia)
  const Lending = await ethers.getContractFactory("LendingProtocol");
  const contract = await Lending.deploy(priceFeed);
  await contract.waitForDeployment();

  console.log("Lending Protocol deployed to:", await contract.getAddress());
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
