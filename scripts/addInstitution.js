const hre = require("hardhat");

async function main() {
  const contractAddress = process.env.CONTRACT_ADDRESS;
  const institutionAddress = "0xCA55DcA7471c8BB56fcbf60fD0a21B4495377AA0";

  const Identity = await hre.ethers.getContractAt(
    "IdentityVerification",
    contractAddress
  );

  const tx = await Identity.addInstitution(institutionAddress);
  await tx.wait();

  console.log("Institution registered:", institutionAddress);
}

main();
