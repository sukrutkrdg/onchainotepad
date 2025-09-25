const hre = require("hardhat");

async function main() {
  // Sözleşmeyi dağıtacak olan hesabı alıyoruz
  const [deployer] = await hre.ethers.getSigners();
  console.log("Sözleşmeyi dağıtan hesap:", deployer.address);

  // Sözleşme Factory'sini alıyoruz
  const Notepad = await hre.ethers.getContractFactory("Notepad");

  // Sözleşmeyi dağıtıyoruz
  const notepad = await Notepad.deploy();

  await notepad.waitForDeployment();

  console.log("Notepad sözleşmesi şu adrese dağıtıldı:", await notepad.getAddress());
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});