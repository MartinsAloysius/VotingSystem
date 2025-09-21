✅ Step 1 — Create a README.md

# 🗳️ Voting System Smart Contract

A decentralized voting system built with **Solidity** and deployed using **Foundry** on the **Sepolia Testnet**.  
This project is part of my Solidity learning journey and portfolio before joining hackathons and applying for jobs.

---

## 🚀 Features
- **Owner-controlled** voting session (start/end).
- **Candidate registration** (only owner can add).
- **One vote per address** (prevents double voting).
- **Vote tracking** with event logs.
- **Deployed to Sepolia Testnet** for testing.

---

## 📂 Project Structure
VotingSystem/
│── src/ # Smart contracts
│ └── VotingSystem.sol
│── script/ # Deployment scripts
│── test/ # Unit tests (Foundry)
│── .env.example # Example environment file
│── foundry.toml # Foundry config
│── README.md # Project documentation


---

## ⚡ Getting Started

### 1. Clone the repo
```bash
git clone https://github.com/<YOUR_USERNAME>/VotingSystem.git
cd VotingSystem

2. Install dependencies

Foundry setup:
forge install

3. Setup environment

Create a .env file based on .env.example:
SEPOLIA_RPC_URL=https://eth-sepolia.g.alchemy.com/v2/YOUR_API_KEY
PRIVATE_KEY=your_private_key_here

4. Compile contracts

forge build

5. Run tests

    forge test

6. Deploy to Sepolia

forge script script/DeployVotingSystem.s.sol:DeployVotingSystem \
  --rpc-url $SEPOLIA_RPC_URL --private-key $PRIVATE_KEY --broadcast


🏗️ How It Works

Once deployed, the contract allows an owner to manage a voting session, add candidates, and let participants cast votes.

1. Start Voting

Only the owner can start the voting session:

cast send <CONTRACT_ADDRESS> "startVoting()" \
  --rpc-url $SEPOLIA_RPC_URL --private-key $PRIVATE_KEY

2. Add Candidates

The owner can add candidates by name:

cast send <CONTRACT_ADDRESS> "addCandidate(string)" "Alice" \
  --rpc-url $SEPOLIA_RPC_URL --private-key $PRIVATE_KEY


Repeat for more candidates (e.g., “Bob”).

3. Cast a Vote

Any unique address can vote once by providing the candidate’s ID:

cast send <CONTRACT_ADDRESS> "vote(uint256)" 1 \
  --rpc-url $SEPOLIA_RPC_URL --private-key <VOTER_PRIVATE_KEY>


👉 Example: 1 means the candidate with ID 1 (e.g., Alice).

4. End Voting

The owner can end the session to prevent further votes:

cast send <CONTRACT_ADDRESS> "endVoting()" \
  --rpc-url $SEPOLIA_RPC_URL --private-key $PRIVATE_KEY

5. Check Results

You can query the vote count directly:

cast call <CONTRACT_ADDRESS> "candidates(uint256)" 1 \
  --rpc-url $SEPOLIA_RPC_URL


This returns:

id    = 1
name  = Alice
votes = 5


That way, anyone can deploy → add candidates → vote → check results on Sepolia testnet.


🛠️ Tech Stack

Solidity ^0.8.20

Foundry

Alchemy Sepolia RPC

📜 License

MIT License. Free to use and modify.