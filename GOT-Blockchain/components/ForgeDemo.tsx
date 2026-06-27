import { useState, ChangeEvent } from "react";
import styles from "../styles/Grimoire.module.css";

// A typed Block — the heart of a blockchain.
interface Block {
  index: number;
  data: string;
  prevHash: string;
  hash: string;
}

// A tiny demo "hash" (not real cryptography) — typed input and output.
function forgeHash(input: string): string {
  let h = 0;
  for (let i = 0; i < input.length; i++) {
    h = (Math.imul(31, h) + input.charCodeAt(i)) | 0;
  }
  return "0000" + (h >>> 0).toString(16).padStart(8, "0").slice(0, 6);
}

/** Interactive React + TypeScript demo: forge blocks and watch the chain grow. */
export default function ForgeDemo() {
  const [chain, setChain] = useState<Block[]>([]);
  const [text, setText] = useState<string>("");

  const mine = (): void => {
    const data: string = text.trim() || (chain.length === 0 ? "The Genesis Block" : "");
    if (!data) return;
    const index: number = chain.length + 1;
    const prevHash: string = chain.length ? chain[chain.length - 1].hash : "0000000";
    const hash: string = forgeHash(String(index) + data + prevHash);
    setChain([...chain, { index, data, prevHash, hash }]);
    setText("");
  };

  const reset = (): void => setChain([]);

  const onChange = (e: ChangeEvent<HTMLInputElement>): void => setText(e.target.value);

  return (
    <div>
      <p>
        <label htmlFor="forge-input">Inscribe a deed</label>
        <input
          id="forge-input"
          type="text"
          value={text}
          placeholder="e.g. Riya sends 5 BTC to Aman"
          onChange={onChange}
        />
      </p>
      <p>
        <button type="button" onClick={mine}>
          &#10013; Forge Block
        </button>{" "}
        <button type="reset" onClick={reset}>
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
          {i > 0 ? <div className={styles.linkArrow}>&#10015;</div> : null}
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
