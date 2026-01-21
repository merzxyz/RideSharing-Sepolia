const { expect } = require("chai");


describe("RideSharing", function () {
it("Should create a ride", async function () {
const RideSharing = await ethers.getContractFactory("RideSharing");
const rideSharing = await RideSharing.deploy();
await rideSharing.deployed();


await rideSharing.createRide("A", "B", ethers.parseEther("0.01"));
const count = await rideSharing.getRidesCount();


expect(count).to.equal(1);
});
});