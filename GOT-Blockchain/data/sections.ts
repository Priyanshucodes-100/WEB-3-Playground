// A typed list of the navigation sections.
// `NavSection` is a TypeScript interface describing each entry's shape.
export interface NavSection {
  id: string;
  label: string;
}

export const navSections: NavSection[] = [
  { id: "intro", label: "Ledger" },
  { id: "how", label: "Rite" },
  { id: "explainer", label: "Watch" },
  { id: "chain", label: "Chain" },
  { id: "forge", label: "Forge" },
  { id: "layers", label: "Layers" },
  { id: "nets", label: "Realms" },
  { id: "web3", label: "Web3" },
  { id: "contracts", label: "Contracts" },
  { id: "consensus", label: "Consensus" },
  { id: "tech", label: "Arcane Arts" },
  { id: "wallets", label: "Wallets" },
  { id: "defi", label: "DeFi" },
  { id: "dao", label: "DAO" },
  { id: "houses", label: "Houses" },
  { id: "realworld", label: "Real World" },
  { id: "dev", label: "Arsenal" },
  { id: "glossary", label: "Lexicon" },
  { id: "join", label: "Oath" },
];
