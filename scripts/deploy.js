const hre = require("hardhat");

async function main() {
  const Test = await hre.ethers.getContractFactory("IdentityVerification");
  const test = await Test.deploy();

  await test.waitForDeployment();

  console.log("Deployed at:", await test.getAddress());
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});