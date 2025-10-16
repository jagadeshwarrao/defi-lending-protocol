const { expect } = require("chai");
const { ethers } = require("hardhat");

describe("LendingProtocol", function () {
  it("should allow deposit and borrow", async function () {
    const [owner] = await ethers.getSigners();
    const priceFeed = "0x694AA1769357215DE4FAC081bf1f309aDC325306"; // Sepolia ETH/USD
    const Lending = await ethers.getContractFactory("LendingProtocol");
    const lending = await Lending.deploy(priceFeed);

    await lending.depositCollateral({ value: ethers.parseEther("1") });
    await lending.borrow(ethers.parseUnits("100", 18));

    const pos = await lending.positions(owner.address);
    expect(pos.debt).to.be.gt(0);
  });
});
