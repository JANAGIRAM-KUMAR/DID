const hre = require("hardhat");

async function main() {
  const contractAddress = "0xa3f521443AED958651487e5777008763c57dcE30";
  const institutionAddress = "0x13C191b705a5b3097562C883417932ffD8BBa8f9";

  const Identity = await hre.ethers.getContractAt(
    "IdentityVerification",
    contractAddress
  );

  const tx = await Identity.addInstitution(institutionAddress);
  await tx.wait();

  console.log("Institution registered:", institutionAddress);
}

main();
