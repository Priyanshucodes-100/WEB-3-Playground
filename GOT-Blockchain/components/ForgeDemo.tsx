import { useState } from "react";
import styles from "../styles/Grimoire.module.css";

// one block in the chain
type Block = {
  index: number;
  data: string;
  prevHash: string;
  hash: string;
};

// not real crypto - just turns some text into a short hex string so the
// demo has something hash-looking to show
function forgeHash(input: string) {
  let h = 0;
  for (let i = 0; i < input.length; i++) {
    h = (Math.imul(31, h) + input.charCodeAt(i)) | 0;
  }
  return "0000" + (h >>> 0).toString(16).padStart(8, "0").slice(0, 6);
}

export default function ForgeDemo() {
  const [chain, setChain] = useState<Block[]>([]);
  const [text, setText] = useState("");

  function mine() {
    const data = text.trim() || (chain.length === 0 ? "The Genesis Block" : "");
    if (!data) return;

    const index = chain.length + 1;
    const prevHash = chain.length ? chain[chain.length - 1].hash : "0000000";

    setChain([...chain, { index, data, prevHash, hash: forgeHash(index + data + prevHash) }]);
    setText("");
  }

  return (
    <div>
      <p>
        <label htmlFor="forge-input">Inscribe a deed</label>
        <input
          id="forge-input"
          type="text"
          value={text}
          placeholder="e.g. Riya sends 5 BTC to Aman"
          onChange={(e) => setText(e.target.value)}
        />
      </p>
      <p>
        <button type="button" onClick={mine}>
          &#10013; Forge Block
        </button>{" "}
        <button type="reset" onClick={() => setChain([])}>
          Burn the Chain
        </button>
      </p>

      {chain.length === 0 ? (
        <p>
          <small>The chain is empty. Forge the first (Genesis) block!</small>
        </p>
      ) : (
        <p>
          <small>
            <strong>{chain.length}</strong> block(s) bound to the chain &mdash; each linked to the last by its hash.
          </small>
        </p>
      )}

      {chain.map((b, i) => (
        <div key={b.index}>
          {i > 0 && <div className={styles.linkArrow}>&#10015;</div>}
          <div className={styles.block}>
            <strong>
              Block {b.index}
              {b.index === 1 ? " — Genesis" : ""}
            </strong>
            <br />
            Data: <code>{b.data}</code>
            <br />
            Prev: <code>{b.prevHash}</code> &middot; Hash: <code>{b.hash}</code>
          </div>
        </div>
      ))}
    </div>
  );
}
