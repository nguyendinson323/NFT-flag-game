/**
 * Script to register a flag on the blockchain
 * Usage: npx hardhat run scripts/register-flag.js --network amoy
 */
const { ethers } = require("hardhat");

async function main() {
  // Configuration - change these as needed
  const FLAG_ID = 67;
  const CATEGORY = 0;  // 0=Standard, 1=Plus, 2=Premium
  const PRICE = ethers.parseEther("0.01");  // Price in MATIC

  // Contract address from deployment
  const CONTRACT_ADDRESS = "0x4c8019631F4025B70cbF7C8713734dc4904dBdcE";

  console.log("Registering flag on blockchain...");
  console.log(`Flag ID: ${FLAG_ID}`);
  console.log(`Category: ${CATEGORY}`);
  console.log(`Price: ${ethers.formatEther(PRICE)} MATIC`);
  console.log(`Contract: ${CONTRACT_ADDRESS}`);

  // Get the contract
  const MunicipalFlagNFT = await ethers.getContractFactory("MunicipalFlagNFT");
  const contract = MunicipalFlagNFT.attach(CONTRACT_ADDRESS);

  // Get signer
  const [signer] = await ethers.getSigners();
  console.log(`\nUsing account: ${signer.address}`);

  // Check owner
  const owner = await contract.owner();
  console.log(`Contract owner: ${owner}`);

  if (signer.address.toLowerCase() !== owner.toLowerCase()) {
    console.error("\nERROR: Your wallet is not the contract owner!");
    console.error("Only the contract owner can register flags.");
    process.exit(1);
  }

  // Check if flag already registered
  try {
    const exists = await contract.isFlagRegistered(FLAG_ID);
    if (exists) {
      console.log(`\nFlag ${FLAG_ID} is already registered on the blockchain!`);
      process.exit(0);
    }
  } catch (e) {
    console.log("Could not check if flag exists, proceeding with registration...");
  }

  // Register the flag
  console.log("\nSending transaction...");
  const tx = await contract.registerFlagSimple(FLAG_ID, CATEGORY, PRICE);
  console.log(`Transaction hash: ${tx.hash}`);

  // Wait for confirmation
  console.log("Waiting for confirmation...");
  const receipt = await tx.wait();
  console.log(`Transaction confirmed in block ${receipt.blockNumber}`);

  // Verify registration
  try {
    const existsNow = await contract.isFlagRegistered(FLAG_ID);
    console.log(`\nFlag ${FLAG_ID} registered: ${existsNow}`);
  } catch (e) {
    console.log("\nRegistration completed (could not verify)");
  }

  console.log("\nDone! Flag is now available for purchase.");
  console.log(`View on PolygonScan: https://amoy.polygonscan.com/tx/${tx.hash}`);
}

main()
  .then(() => process.exit(0))
  .catch((error) => {
    console.error(error);
    process.exit(1);
  });
