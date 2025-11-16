// scripts/deploy.js

const hre = require("hardhat");

async function main() {
  console.log("🚀 Deploying MockUSDC...");
  const MockUSDC = await hre.ethers.getContractFactory("MockUSDC");
  const mockUSDC = await MockUSDC.deploy();
  await mockUSDC.waitForDeployment();

  console.log("MockUSDC deployed at:", mockUSDC.target);

  console.log("🚀 Deploying PayStream...");
  const PayStream = await hre.ethers.getContractFactory("PayStream");
  const payStream = await PayStream.deploy(mockUSDC.target);
  await payStream.waitForDeployment();

  console.log("PayStream deployed at:", payStream.target);
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});