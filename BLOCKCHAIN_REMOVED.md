# Blockchain Components Removed

The following blockchain-related files are no longer needed:
- contracts/Voting.sol
- hardhat.config.cjs
- scripts/deploy_ethers.js
- ethers dependency

The system now uses:
- Cryptographic hash generation (SHA-256 based)
- Supabase database for vote storage
- Secure random transaction IDs

All voting functionality remains intact without blockchain dependency.
