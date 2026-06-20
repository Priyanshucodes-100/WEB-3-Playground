// SPDX-License-Identifier: MIT
// FactoryContract.sol
pragma solidity ^0.8.0;

/*//////////////////////////////////////////////////////////////
                        CONCEPT: FACTORY PATTERN
//////////////////////////////////////////////////////////////
  A "factory" is a contract whose job is to DEPLOY other contracts
  on-chain at runtime, using the `new` keyword. Instead of you
  deploying each contract manually from outside, one factory call
  creates a brand-new, independent contract instance.

  WHY USE IT
  - Mass-produce identical contracts (e.g. one vault/escrow/token
    per user, one pair per trading pool — Uniswap's PairFactory is
    the classic example).
  - Keep an on-chain registry of everything you've deployed.
  - Guarantee every child is created from the exact same, audited
    bytecode (trust + consistency).

  HOW IT WORKS UNDER THE HOOD
  - `new CreatedContract()` compiles the child's bytecode INTO the
    factory and uses the EVM `CREATE` opcode to deploy it.
  - The child's address = keccak256(factoryAddress, factoryNonce),
    so it is NOT known before the tx is mined. (Use `CREATE2`
    via `new X{salt: ...}()` if you need a predictable address.)
  - Deploying is GAS-EXPENSIVE — cost scales with the child's
    bytecode size, so a big child makes every createContract() call
    costly.
*///////////////////////////////////////////////////////////////


// The "child" / "product" contract that the factory will create.
contract CreatedContract {
    address public creator; // who is allowed to control this instance
    uint public data;       // example piece of state

    constructor() {
        // IMPORTANT GOTCHA:
        // `msg.sender` here is whoever CALLED the constructor — and
        // when this is deployed via `new` inside FactoryContract,
        // that caller is the FACTORY's address, NOT the original
        // end-user (EOA) who triggered createContract().
        //
        // So with this code, `creator` becomes the factory, meaning
        // only the factory could ever call setData(). That is usually
        // NOT what you want.
        //
        // FIX: pass the real owner in explicitly, e.g.
        //   constructor(address _owner) { creator = _owner; }
        // and in the factory call:  new CreatedContract(msg.sender);
        // (Avoid `tx.origin` for this — it's a known security anti-pattern.)
        creator = msg.sender;
    }

    function setData(uint _data) external {
        // Access control: only the recorded creator may write.
        require(msg.sender == creator, "Only the creator can set data");
        data = _data;
    }
}


// The factory contract that creates instances of CreatedContract.
contract FactoryContract {
    // Events are the cheap, standard way to expose on-chain actions
    // to off-chain tools (dApps, indexers, The Graph). `indexed`
    // lets you filter logs by creator or by child address.
    event ContractCreated(address indexed creator, address indexed createdContract);

    function createContract() external {
        // Deploy a fresh, independent CreatedContract.
        // `new` returns a typed reference; each call yields a child
        // with its OWN address and its OWN separate storage.
        CreatedContract newContract = new CreatedContract();

        // Log the creation so the front-end / indexer can discover
        // the new child's address (since it can't be predicted before
        // the tx is mined).
        emit ContractCreated(msg.sender, address(newContract));

        // OPTIONAL — usually you also keep a registry so the factory
        // remembers what it built, e.g.:
        //   address[] public allContracts;
        //   allContracts.push(address(newContract));
        // and/or  mapping(address => address[]) public contractsOf;
    }
} // <-- this closing brace was missing in the original snippet