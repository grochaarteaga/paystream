# 💸 PayStream  
### On-chain payment request system built on Ethereum (Sepolia testnet)

**PayStream** is a lightweight on-chain system that lets users create, approve, and settle payment requests using an ERC-20 token (USDC-style).  
It is a real blockchain version of an invoice approval workflow, but automated, transparent, and cryptographically secure.

This project is built fully from scratch using:

- Solidity  
- Hardhat  
- Streamlit (Python UI)  
- web3.py  
- Alchemy RPC (Sepolia)  

It is ideal for learning **real-world tokenized payment flows** and how B2B USDC automation works onchain.

---

## 🧠 Why I Built PayStream
I wanted to learn how on-chain money workflows really work — not in theory, but with **real smart contracts**, **real deployments**, and **real transactions**.

PayStream is my personal project to understand:

- How token approvals work  
- How automated stablecoin transfers happen  
- How treasury/payment operations could be built on Ethereum  
- How companies could settle invoices instantly with USDC  
- How to design, deploy, and interact with smart contracts from a frontend  

It reflects real fintech use cases such as:

- Invoice approval  
- Supplier payments  
- Recurring settlement  
- B2B crypto treasury automation  
- Stablecoin-based financial operations  

---

## 🚀 Features

### ✔ Create a payment request  
Payer → Payee, amount, metadata stored onchain.

### ✔ Approve a request  
The smart contract automatically transfers USDC using `transferFrom`.

### ✔ Cancel a request  
Allowed only if still pending.

### ✔ View request details  
Anyone can inspect a request by its ID.

### ✔ Full transparency  
All actions are emitted as blockchain events.

### ✔ Uses mock USDC for safe testnet experiments  
No real USDC required.  
No real money risk.

---

## 🧱 Architecture Overview

paystream/
├── contracts/
│ ├── MockUSDC.sol # Test USDC token (6 decimals)
│ └── PayStream.sol # Core on-chain payment request engine
├── scripts/
│ └── deploy.js # Deployment script for Sepolia
├── frontend/
│ └── app.py # Streamlit UI (web3.py)
├── hardhat.config.js
├── package.json
└── README.md


---

## 🛠 Tech Stack

### **Smart Contracts**
- Solidity 0.8.x  
- Hardhat 2.x  
- OpenZeppelin

### **Frontend**
- Python 3.13  
- Streamlit  
- web3.py  

### **Network**
- Ethereum Sepolia Testnet  
- Alchemy RPC

---

## 📦 Contracts

### `MockUSDC.sol`
- ERC-20 token with 6 decimals  
- Mints 1,000 test USDC to deployer  
- Used to simulate real USDC flows safely

### `PayStream.sol`
Core logic for:
- creating requests  
- approving requests  
- cancelling requests  
- transferring USDC on approval  

Stores all data onchain in a simple, traceable format.

