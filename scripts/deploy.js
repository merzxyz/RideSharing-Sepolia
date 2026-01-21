const hre = require("hardhat");


async function main() {
const RideSharing = await hre.ethers.getContractFactory("RideSharing");
const rideSharing = await RideSharing.deploy();


await rideSharing.deployed();


console.log("RideSharing deployed to:", rideSharing.address);
}


main().catch((error) => {
console.error(error);
process.exitCode = 1;
});