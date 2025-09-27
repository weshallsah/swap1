Step 1: Initialize Project

Goal: Setup monorepo structure with folders for contracts, resolver, frontend, and scripts.

Files/Changes:

Create directory tree (contracts/evm, contracts/sui, resolver, frontend, scripts).

Add .gitignore and root README.md.

Commit:

git add .
git commit -m "chore: initialize project structure with base folders"

Step 2: Sui Escrow Contract (Move)

Goal: Implement escrow with hashlock + timelock.

Files/Changes:

contracts/sui/Move.toml

contracts/sui/sources/escrow.move

contracts/sui/tests/escrow.test.move

Commit:

git add contracts/sui
git commit -m "feat(sui): add escrow contract with hashlock and timelock"

Step 3: Ethereum Contract Integration (LOP)

Goal: Create Solidity wrapper that uses Limit Order Protocol fillOrderArgs with hashlock + timelock checks.

Files/Changes:

contracts/evm/LimitOrderIntegration.sol

contracts/evm/IERC20Mock.sol (for local testing)

contracts/evm/hardhat.config.js

Commit:

git add contracts/evm
git commit -m "feat(evm): add LimitOrderIntegration using 1inch LOP with hashlock/timelock"

Step 4: Resolver Service

Goal: Off-chain agent to coordinate swaps.

Watches Sui escrow + Ethereum orders

Creates mirrored escrow/order

Reveals secret when counterpart executes

Files/Changes:

resolver/index.ts

resolver/services/suiService.ts

resolver/services/evmService.ts

resolver/services/crypto.ts

resolver/config.ts

Commit:

git add resolver
git commit -m "feat(resolver): add cross-chain agent to monitor escrows and orders"

Step 5: Frontend UI Skeleton

Goal: React + Vite app to connect wallets and show swap form.

Files/Changes:

frontend/src/App.tsx

frontend/src/components/SwapForm.tsx

frontend/src/components/StatusDisplay.tsx

frontend/src/hooks/useSui.ts

frontend/src/hooks/useEthereum.ts

frontend/src/utils/crypto.ts

Commit:

git add frontend
git commit -m "feat(frontend): add React UI skeleton with swap form and wallet hooks"

Step 6: Deployment Scripts

Goal: Automate deployments for devnets.

Files/Changes:

scripts/deploy-evm.ts

scripts/deploy-sui.sh

scripts/demo-flow.md

Commit:

git add scripts
git commit -m "chore(scripts): add deploy scripts and demo guide"

Step 7: End-to-End Demo Flow

Goal: Connect all components, run real swap demo.

Lock funds on Sui → complete on Ethereum

Lock funds on Ethereum → complete on Sui

Refund scenario

Files/Changes:

Update README.md with full demo steps

Add screenshots or explorer links (optional)

Commit:

git add README.md
git commit -m "docs: add end-to-end demo flow instructions"