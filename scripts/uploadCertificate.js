const hre = require("hardhat");

async function main() {
  const contractAddress =
   "0xCA55DcA7471c8BB56fcbf60fD0a21B4495377AA0";

  const studentAddress =
   "0x9f30AB93048fe091699f2e488efFC161355D797D";

  const certHash =
   "0x5cf39c10a961b1619535b4273b8297a58b1ed799d0747c5d9b49dc414c6a9f2d";

  const Identity = await hre.ethers.getContractAt(
    "IdentityVerification",
    contractAddress
  );

  const tx = await Identity.uploadCertificate(
    studentAddress,
    certHash,
    "B.Tech Computer Science"
  );

  await tx.wait();
  console.log("Certificate uploaded");
}

main();
