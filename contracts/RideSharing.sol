// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;


contract RideSharing {
struct Ride {
address driver;
string origin;
string destination;
uint256 price;
bool available;
}


Ride[] public rides;


event RideCreated(uint256 rideId, address driver);
event RideBooked(uint256 rideId, address passenger);


function createRide(
string memory _origin,
string memory _destination,
uint256 _price
) public {
rides.push(Ride({
driver: msg.sender,
origin: _origin,
destination: _destination,
price: _price,
available: true
}));


emit RideCreated(rides.length - 1, msg.sender);
}


function bookRide(uint256 _rideId) public payable {
Ride storage ride = rides[_rideId];
require(ride.available, "Ride not available");
require(msg.value == ride.price, "Incorrect payment");


ride.available = false;
payable(ride.driver).transfer(msg.value);


emit RideBooked(_rideId, msg.sender);
}


function getRidesCount() public view returns (uint256) {
return rides.length;
}
}