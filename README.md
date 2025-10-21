# 💸 DeFi Lending Protocol (Solidity + Hardhat)

A simplified **Aave-like lending protocol** built with **Solidity**, **Hardhat**, and **Chainlink Oracles**.  
This project demonstrates how decentralized finance (DeFi) lending works — enabling **collateralized deposits, borrowing, interest accrual**, and **liquidations**.

---

## 🚀 Features

- 🏦 **Collateralized Lending & Borrowing**
  - Users can deposit ETH or tokens as collateral and borrow assets against it.

- ⚖️ **Dynamic Interest Accrual**
  - Interest rates adjust dynamically based on liquidity and utilization.

- 🔗 **Chainlink Price Oracles**
  - Fetch real-time asset prices for secure collateral and liquidation calculations.

- 💣 **Liquidation Mechanism**
  - Automatically liquidates under-collateralized positions to maintain solvency.

- ⚡ **Gas Optimization**
  - Deployed and tested with Hardhat Gas Reporter & Ethers.js for efficiency.

---

## 🧰 Tech Stack

- **Solidity** (Smart Contracts)
- **Hardhat** (Development Framework)
- **Ethers.js** (Blockchain Interaction)
- **Chainlink** (Decentralized Oracles)
- **Alchemy** (Ethereum RPC Provider)
- **dotenv** (Environment Configuration)

---

## 📦 Project Setup

### 1️⃣ Clone the Repository

```shell
git clone https://github.com/<your-username>/defi-lending-protocol.git
cd defi-lending-protocol
```

### 2️⃣ Install Dependencies

```shell
npm install
```

### 3️⃣ Create .env File

Create a .env file in the project root with your Alchemy RPC URL and private key:

```shell
SEPOLIA_RPC_URL="https://eth-sepolia.g.alchemy.com/v2/YOUR_ALCHEMY_API_KEY"
PRIVATE_KEY="YOUR_WALLET_PRIVATE_KEY"
```

## ⚙️ Compile Smart Contracts

```shell
npx hardhat compile
```

## 🧪 Deploy to Sepolia Testnet

```shell
npx hardhat run scripts/deploy.js --network sepolia
```

## 📊 Run Tests

```shell
npx hardhat test
```

## 📈 Example Use Flow

Connect wallet (e.g., MetaMask) to the dApp.
Deposit ETH or tokens as collateral.
Borrow other assets based on your collateral ratio.
Repay borrowed amount and withdraw your collateral.

## 🧠 Learning Goals

This project helps you understand:
1. How DeFi lending protocols like Aave and Compound work under the hood.
2. Smart contract interactions with Chainlink price feeds.
3. Gas optimization and Hardhat testing workflows.

## 🛡️ Security Notes

This implementation is for educational purposes only.
Do not use in production or with real funds.
Audit before deploying on mainnet.
