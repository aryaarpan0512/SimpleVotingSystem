# SimpleVotingSystem
A simple Solidity voting contract for two candidates, with one vote per wallet and an admin-controlled on/off switch.
# Simple Voting System (Solidity)

A two-candidate voting contract with one vote per wallet and an admin-controlled on/off switch.

## Functions
| Function | Who can call | What it does |
|---|---|---|
| `vote(candidateId)` | Any wallet, once | Votes for candidate `1` or `2` while voting is active |
| `getVotes()` | Anyone | Returns both vote counts |
| `setVotingStatus(active)` | Admin only | Turns voting on or off |
| `admin`, `votingActive`, `hasVoted(address)` | Anyone | Read the contract state |

## Design decisions
- The deployer becomes `admin` (`immutable`, so it cannot change).
- Voting starts **off**, so nobody can vote before the admin opens it.
- `mapping(address => bool)` checks for a repeat vote without looping over voters.
- Turning voting off and on again does not reset votes.
- `Voted` and `VotingStatusChanged` events log activity.

## Run it in Remix
1. Open https://remix.ethereum.org and create `VotingSystem.sol` with this code.
2. Compile with compiler 0.8.20 or newer.
3. In **Deploy & Run**, pick a Remix VM environment and click **Deploy**.
4. Call `setVotingStatus(true)` from the deploying account.
5. Switch accounts, call `vote(1)` or `vote(2)`, then `getVotes()`.

## Test cases
| Action | Expected result |
|---|---|
| Vote before voting is on | Reverts: `Voting is not active` |
| Same wallet votes twice | Reverts: `Already voted` |
| `vote(3)` | Reverts: `Invalid candidate` |
| Non-admin calls `setVotingStatus` | Reverts: `Only admin` |

## Limitations
One wallet is not one person (someone can create many wallets), and votes are publicly visible on-chain.
