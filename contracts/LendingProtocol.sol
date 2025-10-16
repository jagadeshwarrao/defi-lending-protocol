// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

//import "@chainlink/contracts/src/v0.8/interfaces/AggregatorV3Interface.sol";

interface AggregatorV3Interface {
  function decimals() external view returns (uint8);
  function description() external view returns (string memory);
  function version() external view returns (uint256);
  function getRoundData(uint80 _roundId)
    external
    view
    returns (
      uint80 roundId,
      int256 answer,
      uint256 startedAt,
      uint256 updatedAt,
      uint80 answeredInRound
    );
  function latestRoundData()
    external
    view
    returns (
      uint80 roundId,
      int256 answer,
      uint256 startedAt,
      uint256 updatedAt,
      uint80 answeredInRound
    );
}

contract LendingProtocol {
    AggregatorV3Interface internal priceFeed;

    struct Position {
        uint256 collateral; // in ETH
        uint256 debt; // in DAI
        uint256 lastInterestBlock;
    }

    mapping(address => Position) public positions;
    uint256 public constant INTEREST_RATE = 5; // 5% per year
    uint256 public constant COLLATERAL_RATIO = 150; // 150%
    uint256 public constant LIQUIDATION_PENALTY = 10; // 10%

    constructor(address _priceFeed) {
        priceFeed = AggregatorV3Interface(_priceFeed);
    }

    function depositCollateral() external payable {
        positions[msg.sender].collateral += msg.value;
        positions[msg.sender].lastInterestBlock = block.number;
    }

    function getETHPrice() public view returns (uint256) {
        (, int price,,,) = priceFeed.latestRoundData();
        return uint256(price) * 1e10; // Convert to 18 decimals
    }

    function getCollateralValue(address user) public view returns (uint256) {
        uint256 ethPrice = getETHPrice();
        return (positions[user].collateral * ethPrice) / 1e18;
    }

    function borrow(uint256 amountDAI) external {
        accrueInterest(msg.sender);
        uint256 collateralValue = getCollateralValue(msg.sender);
        uint256 maxBorrow = (collateralValue * 100) / COLLATERAL_RATIO;
        require(amountDAI <= maxBorrow, "Exceeds collateral limit");
        positions[msg.sender].debt += amountDAI;
    }

    function repay(uint256 amountDAI) external {
        accrueInterest(msg.sender);
        positions[msg.sender].debt -= amountDAI;
    }

    function accrueInterest(address user) public {
        Position storage pos = positions[user];
        uint256 blocksPassed = block.number - pos.lastInterestBlock;
        uint256 interest = (pos.debt * INTEREST_RATE * blocksPassed) / (2102400 * 100);
        pos.debt += interest;
        pos.lastInterestBlock = block.number;
    }

    function liquidate(address user) external {
        uint256 collateralValue = getCollateralValue(user);
        if (collateralValue * 100 < positions[user].debt * COLLATERAL_RATIO) {
            uint256 penalty = (positions[user].collateral * LIQUIDATION_PENALTY) / 100;
            positions[user].collateral -= penalty;
            positions[user].debt = 0;
        } else {
            revert("Position is healthy");
        }
    }

    function withdrawCollateral(uint256 amount) external {
        accrueInterest(msg.sender);
        require(
            (getCollateralValue(msg.sender) - amount * getETHPrice() / 1e18) * 100 >= positions[msg.sender].debt * COLLATERAL_RATIO,
            "Cannot withdraw below collateral ratio"
        );
        positions[msg.sender].collateral -= amount;
        payable(msg.sender).transfer(amount);
    }
}
