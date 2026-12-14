# UUPS Upgradeable Counter

Assignment 16 | Solidity 0.8.24 | Foundry

## Objective
Deploy V1 behind ERC1967 proxy; upgrade to V2 and preserve old state at the same proxy address.

## Project layout
- `src/Assignment.sol` — implementation
- `test/Assignment.t.sol` — local Foundry tests
- `script/Deploy.s.sol` — deployment entry point
- `setup.sh` — pinned library installation
- `.github/workflows/ci.yml` — build/test workflow

## Getting started
Install Foundry from https://getfoundry.sh/introduction/installation/ and Git. From this repository:

```bash
bash setup.sh
forge build
forge test -vvv
```

## Deploy
Start `anvil` in a separate terminal. Import a dedicated test-only signer with `cast wallet import test-deployer --interactive` (never commit keys). Set any variables documented below; use `cp .env.example .env`, edit, then `set -a; source .env; set +a`.

```bash
forge script script/Deploy.s.sol:Deploy --rpc-url http://127.0.0.1:8545 --account test-deployer --sender YOUR_SIGNER_ADDRESS --broadcast
```

Replace the RPC URL with a configured testnet URL for live testing. Fund the signer with test ETH. Do not use mainnet or real funds.

## Demonstration and design notes
Set `ADMIN` to the dedicated signer. Interact with the proxy, set a value, then deploy V2 and call `upgradeToAndCall` through the proxy using the owner. The included `Upgrade.s.sol` performs the upgrade; set `PROXY` and use the same forge command with `script/Upgrade.s.sol:Upgrade`. In production, validate storage layout changes with upgrade tooling and secure the upgrade admin.

## Verification status
Educational starter project. Source and tests supplied; not independently compiled or executed in the generation environment. Run the commands above and record actual output before claiming passing tests or deployed addresses. Not audited or production-ready.
