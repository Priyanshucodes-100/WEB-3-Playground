import Head from "next/head";
import { useMemo } from "react";
import styles from "../styles/Grimoire.module.css";
import { navSections } from "../data/sections";
import { useScrollSpy } from "../components/useScrollSpy";
import NavBar from "../components/NavBar";
import Panel from "../components/Panel";
import Atmosphere from "../components/Atmosphere";
import Explainer from "../components/Explainer";
import ForgeDemo from "../components/ForgeDemo";

export default function Home() {
  // grab the ids once so the scrollspy hook isn't re-run on every render
  const ids = useMemo(() => navSections.map((s) => s.id), []);
  const activeId = useScrollSpy(ids);

  return (
    <>
      <Head>
        <title>A Song of Chains &amp; Ledgers — The Blockchain Grimoire</title>
      </Head>

      <div className={styles.grimoire}>
        <Atmosphere />

        {/* ===== banner ===== */}
        <header className={styles.banner} id="top">
          <div className={styles.crest}>&#10013;</div>
          <h1>A Song of Chains &amp; Ledgers</h1>
          <p className={styles.subtitle}>
            A maester&rsquo;s grimoire of Blockchain &amp; Web3 &mdash; the unbreakable ledgers upon which the Seven
            Kingdoms of crypto are built. Forged with Next.js, React &amp; TypeScript.
          </p>
          <p className={styles.words}>&laquo; Decentralization is Coming &raquo;</p>
          <hr className={styles.rule} />
        </header>

        <div className={styles.drips} aria-hidden="true" />

        {/* ===== nav (scrollspy) ===== */}
        <NavBar sections={navSections} activeId={activeId} />

        {/* ===== layout ===== */}
        <div className={styles.layout}>
          <main className={styles.main}>

            <Panel id="intro" title="What is Blockchain?">
              <p className={styles.lede}>
                <strong>Blockchain</strong> is a <mark>shared ledger</mark> recorded across countless machines at once.
                Once a deed is sealed within a block it is near impossible to alter &mdash; rendering the record{" "}
                <em>secure</em>, <u>transparent</u>, and bound for all time, like names written in the great books of
                the Citadel.
              </p>
              <blockquote>
                &ldquo;The blockchain is an incorruptible digital ledger of economic transactions.&rdquo;
                <cite>&mdash; Don &amp; Alex Tapscott</cite>
              </blockquote>
              <p>Its three sacred vows:</p>
              <ul>
                <li><strong>Decentralized</strong> &ndash; no single crown rules the realm</li>
                <li><strong>Immutable</strong> &ndash; the past cannot be unwritten, as Valyrian steel cannot be unforged</li>
                <li><strong>Transparent</strong> &ndash; every smallfolk may bear witness to the ledger</li>
              </ul>
            </Panel>

            <Panel id="how" title="How the Rite is Performed">
              <p className={styles.epigraph}>&ldquo;A raven is sent. The maesters confirm. The deed is bound.&rdquo;</p>
              <ol>
                <li>A soul requests a <abbr title="A transfer of value">transaction</abbr> &mdash; a raven takes flight.</li>
                <li>The request is carried to a network of machines (<dfn title="Computers that store and verify the whole ledger">nodes</dfn>), the maesters of the realm.</li>
                <li>The nodes verify the deed through <code>cryptography</code>, sealing it with wax and sigil.</li>
                <li>The blessed transaction joins others to forge a new <strong>block</strong>.</li>
                <li>The block is chained to all that came before &mdash; forevermore.</li>
              </ol>
              <h3>A Block, Inscribed</h3>
              <pre><code>{`{
  "index": 1,
  "timestamp": "2026-06-26",
  "data": "Riya sends 5 BTC to Aman",
  "previousHash": "0000a1b2",
  "hash": "0000f9e8"
}`}</code></pre>
            </Panel>

            <Panel id="explainer" title="Watch the Ritual — How Blockchain Works">
              <p className={styles.epigraph}>
                A moving scrying-glass: follow a single coin from sender, through the maesters, into the eternal chain.
                (It loops on its own.)
              </p>
              <Explainer />
            </Panel>

            <Panel id="chain" title="The Chain of Blocks">
              <p>Each block is shackled to the one before it through its <code>previousHash</code> &mdash; an unbroken line of succession:</p>
              <div className={styles.block}><strong>Block I &mdash; Genesis</strong><br />Data: <code>The first block ever forged</code><br />Hash: <code>0000aaa</code></div>
              <div className={styles.linkArrow}>&#10015;</div>
              <div className={styles.block}><strong>Block II</strong><br />Data: <code>Riya &rarr; Aman : 5 BTC</code><br />Prev: <code>0000aaa</code> &middot; Hash: <code>0000bbb</code></div>
              <div className={styles.linkArrow}>&#10015;</div>
              <div className={styles.block}><strong>Block III</strong><br />Data: <code>Aman &rarr; Sara : 2 ETH</code><br />Prev: <code>0000bbb</code> &middot; Hash: <code>0000ccc</code></div>
              <hr className={styles.sectionBreak} />
              <p><small>Should any traitor tamper with Block II, its hash is corrupted &mdash; severing the bond to Block III, and the whole realm sees the betrayal at once.</small></p>
            </Panel>

            <Panel id="forge" title="Forge Your Own Block — React & TypeScript">
              <p className={styles.epigraph}>
                An enchanted relic, powered by <strong>React</strong> and <strong>TypeScript</strong>: inscribe a deed,
                forge a block, and watch the chain grow before your eyes.
              </p>
              <ForgeDemo />
            </Panel>

            <Panel id="layers" title="Layer 1 & Layer 2 — The Throne and Its Roads">
              <p className={styles.epigraph}>&ldquo;The Iron Throne is mighty but slow to seat all who come. So roads were built to carry the crowds.&rdquo;</p>
              <p>A blockchain&rsquo;s power has limits &mdash; only so many transactions can be sealed each moment. To grow without breaking, the realm is built in <strong>layers</strong>.</p>
              <div className={styles.compare}>
                <div>
                  <h4>&#9819; Layer 1 — The Base Chain</h4>
                  <ul>
                    <li>The main blockchain &mdash; <strong>Bitcoin, Ethereum, Solana</strong></li>
                    <li>Holds the true ledger and final security</li>
                    <li>Secure, but can be slow &amp; costly when crowded</li>
                  </ul>
                </div>
                <div>
                  <h4>&#9822; Layer 2 — Built On Top</h4>
                  <ul>
                    <li>Built <em>atop</em> a Layer 1 to make it faster &amp; cheaper</li>
                    <li>Examples: <strong>Polygon, Arbitrum, Optimism, Base</strong></li>
                    <li>Inherit the security of the chain beneath them</li>
                  </ul>
                </div>
              </div>
              <h3>Rollups</h3>
              <p>A <dfn title="A Layer 2 that bundles many transactions into one, then posts a proof to Layer 1">rollup</dfn> gathers hundreds of transactions, processes them off the main chain, and writes a single compressed summary back to Layer 1 &mdash; the speed of the roads with the safety of the throne.</p>
            </Panel>

            <Panel id="nets" title="Mainnet & Testnet — Realm and Training Yard">
              <p>Before a knight rides into true battle, he trains with blunted steel. So too do builders test on a <strong>testnet</strong> before trusting the real <strong>mainnet</strong>.</p>
              <div className={styles.compare}>
                <div>
                  <h4>&#9876; Mainnet — The True Realm</h4>
                  <ul>
                    <li>The live blockchain with <strong>real coin</strong></li>
                    <li>Every transaction is permanent and costs real gas</li>
                  </ul>
                </div>
                <div>
                  <h4>&#9851; Testnet — The Training Yard</h4>
                  <ul>
                    <li>A practice copy using <strong>free "fake" coin</strong> from a <dfn title="A free service that gives test coins to developers">faucet</dfn></li>
                    <li>Examples: Sepolia, Holesky; Solana Devnet</li>
                  </ul>
                </div>
              </div>
              <div className={styles.block} style={{ maxWidth: "none" }}><small>&#9888; Never deploy to mainnet untested &mdash; a bug can drain a fortune, and the chain never forgets.</small></div>
            </Panel>

            <Panel id="web3" title="The Three Ages — What is Web3?">
              <p>Web3 is the next age of the internet, built on blockchains, where users own their data, their coin, and their identity.</p>
              <table>
                <caption>The succession of the web</caption>
                <thead><tr><th>Age</th><th>Power lay with&hellip;</th><th>You could&hellip;</th></tr></thead>
                <tbody>
                  <tr><td>Web1</td><td>The few who wrote</td><td>Only read static pages</td></tr>
                  <tr><td>Web2</td><td>Great platforms</td><td>Post, but they owned it</td></tr>
                  <tr><td>Web3</td><td><strong>You</strong></td><td><ins>Own</ins> your data &amp; assets</td></tr>
                </tbody>
              </table>
              <ul>
                <li><strong>Ownership</strong> &ndash; your keys, your kingdom</li>
                <li><strong>Permissionless</strong> &ndash; any soul may join</li>
                <li><strong>Trustless</strong> &ndash; the code keeps its word</li>
              </ul>
            </Panel>

            <Panel id="contracts" title="Smart Contracts — Pacts of Code">
              <p>A <strong>smart contract</strong> is a pact written in code that enforces itself. When the terms are met, it executes &mdash; no lord, no court, no broken vow. <em>The code is law.</em></p>
              <pre><code>{`// A vow that pays the heir once winter comes
contract Inheritance {
    address public heir;
    bool public winterHasCome = false;

    function claim() public {
        require(winterHasCome, "Winter is not yet here");
        payable(heir).transfer(address(this).balance);
    }
}`}</code></pre>
            </Panel>

            <Panel id="consensus" title="Consensus — Choosing the Truth">
              <p className={styles.epigraph}>&ldquo;When there is no king, how do ten thousand maesters agree on what is true?&rdquo;</p>
              <div className={styles.compare}>
                <div>
                  <h4>&#9876; Proof of Work</h4>
                  <ul><li>Miners burn <strong>energy</strong> solving puzzles</li><li>Secure, but hungry as a dragon</li></ul>
                </div>
                <div>
                  <h4>&#9819; Proof of Stake</h4>
                  <ul><li>Validators <strong>stake</strong> coin as collateral</li><li>Greener, swifter, cheaper</li></ul>
                </div>
              </div>
            </Panel>

            <Panel id="tech" title="The Arcane Arts — Web3 Technologies">
              <div className={styles.cards}>
                {[
                  { ico: "⛇", h: "Gas", t: "the toll of passage", s: "Fee to process your transaction." },
                  { ico: "♓", h: "Tokens", t: "coin of many kinds", s: "Fungible assets (ERC-20)." },
                  { ico: "⚡", h: "Stablecoins", t: "steady as stone", s: "Pegged to a steady value (USDC)." },
                  { ico: "👁", h: "Oracles", t: "eyes beyond the wall", s: "Bring real-world data on-chain." },
                  { ico: "🌉", h: "Bridges", t: "roads between realms", s: "Move assets across chains." },
                  { ico: "🗂", h: "IPFS", t: "the scattered library", s: "Decentralized file storage." },
                  { ico: "★", h: "Sharding", t: "splitting the load", s: "Divide the chain to scale." },
                  { ico: "🔒", h: "ZK Proofs", t: "truth without telling", s: "Prove a fact, reveal nothing." },
                  { ico: "⚙", h: "dApps", t: "apps without masters", s: "Run on smart contracts." },
                  { ico: "👑", h: "Staking", t: "pledge for reward", s: "Lock coin, earn yield." },
                ].map((c) => (
                  <div className={styles.card2} key={c.h}>
                    <div className={styles.ico}>{c.ico}</div>
                    <h4>{c.h}</h4>
                    <p className={styles.tagline}>{c.t}</p>
                    <small>{c.s}</small>
                  </div>
                ))}
              </div>
            </Panel>

            <Panel id="wallets" title="Wallets & Keys — Guard Them Well">
              <p>A <strong>wallet</strong> holds not coins, but <em>keys</em> &mdash; proof that the coin upon the chain is yours.</p>
              <ul>
                <li><strong>Public key / address</strong> &ndash; like your banner; share it freely</li>
                <li><strong>Private key</strong> &ndash; <mark>never reveal it.</mark> Whoever holds it holds your fortune</li>
                <li><strong>Seed phrase</strong> &ndash; twelve words that restore your whole vault</li>
              </ul>
              <blockquote>&ldquo;Not your keys, not your coin.&rdquo;<cite>&mdash; an old saying of the realm</cite></blockquote>
            </Panel>

            <Panel id="defi" title="DeFi & NFTs — Treasures of the Realm">
              <h3>DeFi — Decentralized Finance</h3>
              <p>Rebuilds banks and exchanges as open code &mdash; lend, borrow, trade, all without a counting-house.</p>
              <h3>NFTs — Non-Fungible Tokens</h3>
              <p>A one-of-a-kind token proving ownership of a unique thing. Where one BTC equals any other, each NFT is singular, like the Iron Throne itself.</p>
            </Panel>

            <Panel id="dao" title="The DAO — A Council Without a King">
              <p>A <strong>DAO</strong> is a guild ruled by its members through code, not a single lord. Token-holders vote on every decree, and smart contracts carry out the verdict.</p>
              <p className={styles.epigraph}>&ldquo;A council of equals, where the code is the only crown.&rdquo;</p>
            </Panel>

            <Panel id="houses" title="The Great Houses of Crypto">
              <div className={styles.cards}>
                {[
                  { ico: "♝", h: "House Bitcoin", t: "“The First and the Eternal”", s: "BTC · 2009 · Digital gold" },
                  { ico: "♦", h: "House Ethereum", t: "“Code is Law”", s: "ETH · 2015 · Forge of contracts" },
                  { ico: "✦", h: "House Solana", t: "“Swift as the Wind”", s: "SOL · 2020 · Speed above all" },
                ].map((c) => (
                  <div className={styles.card2} key={c.h}>
                    <div className={styles.ico}>{c.ico}</div>
                    <h4>{c.h}</h4>
                    <p className={styles.tagline}>{c.t}</p>
                    <small>{c.s}</small>
                  </div>
                ))}
              </div>
              <h3>The Spread of the Faith</h3>
              <div className={styles.progressWrap}>
                <label htmlFor="adopt">Global adoption</label>
                <progress id="adopt" value={42} max={100} />
                <span>42%</span>
              </div>
            </Panel>

            <Panel id="realworld" title="Blockchain in the Real World">
              <p className={styles.epigraph}>&ldquo;The chain is no mere fancy of crypto &mdash; its magic already serves the realm beyond.&rdquo;</p>
              <div className={styles.cards}>
                {[
                  { ico: "🏦", h: "Finance & DeFi", s: "Borderless payments, lending, and trading without banks." },
                  { ico: "📦", h: "Supply Chain", s: "Track goods farm-to-table; prove origin, stop fraud." },
                  { ico: "⚕", h: "Healthcare", s: "Secure, patient-controlled records that can't be altered." },
                  { ico: "🗳", h: "Voting", s: "Tamper-proof ballots anyone can audit, none can forge." },
                  { ico: "🆔", h: "Digital Identity", s: "Own your ID; prove who you are without giving up data." },
                  { ico: "🎮", h: "Gaming", s: "True ownership of in-game items as NFTs." },
                  { ico: "🏠", h: "Real Estate", s: "Property deeds & fractional ownership on-chain." },
                  { ico: "🎨", h: "Art & Music", s: "Artists sell directly and earn royalties forever." },
                  { ico: "📜", h: "Certificates", s: "Diplomas issued on-chain, instantly verifiable." },
                ].map((c) => (
                  <div className={styles.card2} key={c.h}>
                    <div className={styles.ico}>{c.ico}</div>
                    <h4>{c.h}</h4>
                    <small>{c.s}</small>
                  </div>
                ))}
              </div>
            </Panel>

            <Panel id="dev" title="The Builder's Arsenal — React, Next.js & TypeScript">
              <p className={styles.epigraph}>&ldquo;A chain needs a face. These are the blades a builder wields to forge the dApps mortals can touch.&rdquo;</p>
              <p>This very page is built with all three. The blockchain is the back-end vault; the <strong>front-end</strong> lets people use it.</p>
              <div className={styles.cards}>
                <div className={styles.card2}><div className={styles.ico}>&#9883;</div><h4>React</h4><p className={styles.tagline}>the loyal smith</p><small>Builds interfaces from reusable components.</small></div>
                <div className={styles.card2}><div className={styles.ico}>&#9650;</div><h4>Next.js</h4><p className={styles.tagline}>the fortified keep</p><small>A framework on React adding routing, SSR &amp; SEO.</small></div>
                <div className={styles.card2}><div className={styles.ico}>&#128290;</div><h4>TypeScript</h4><p className={styles.tagline}>the watchful maester</p><small>JS with types &mdash; catches mistakes before they cost coin.</small></div>
              </div>
              <h3>How They Join the Chain</h3>
              <pre><code>{`// React + TypeScript: connect a wallet with ethers.js
import { ethers } from "ethers";

async function connectWallet(): Promise<string> {
  const provider = new ethers.BrowserProvider(window.ethereum);
  await provider.send("eth_requestAccounts", []);
  const signer = await provider.getSigner();
  return await signer.getAddress();
}`}</code></pre>
            </Panel>

            <Panel id="glossary" title="A Lexicon for the Initiate">
              <dl className={styles.glossary}>
                <dt>Gas</dt><dd>The fee to have the network forge your transaction.</dd>
                <dt>Mining</dt><dd>Burning energy to solve puzzles and forge a block (PoW).</dd>
                <dt>Staking</dt><dd>Locking coin to secure the chain and earn reward (PoS).</dd>
                <dt>Hash</dt><dd>A unique fingerprint of data; change one letter and it all changes.</dd>
                <dt>Rollup</dt><dd>A Layer 2 that bundles many transactions before settling on Layer 1.</dd>
                <dt>Faucet</dt><dd>A free spring of test coins, for practising on a testnet.</dd>
              </dl>
            </Panel>

            <Panel id="join" title="Swear the Oath">
              <form>
                <p><label htmlFor="name">Thy Name</label><input type="text" id="name" name="name" placeholder="Enter your name" /></p>
                <p><label htmlFor="email">Thy Raven&rsquo;s Address</label><input type="email" id="email" name="email" placeholder="you@email.com" /></p>
                <p>
                  <label htmlFor="coin">Coin of Allegiance</label>
                  <select id="coin" name="coin"><option>Bitcoin</option><option>Ethereum</option><option>Solana</option><option>Other</option></select>
                </p>
                <p>
                  <label>Experience Level</label><br />
                  <input type="radio" id="beg" name="level" /><label htmlFor="beg">Beginner</label>
                  <input type="radio" id="pro" name="level" /><label htmlFor="pro">Expert</label>
                </p>
                <p><label htmlFor="msg">Why dost thou seek the chain?</label><textarea id="msg" name="msg" rows={3} placeholder="Inscribe thy reason..." /></p>
                <p><input type="checkbox" id="agree" /><label htmlFor="agree">I bind myself to the covenant of decentralization.</label></p>
                <button type="submit">Seal the Oath</button>{" "}
                <button type="reset">Recant</button>
              </form>
            </Panel>

          </main>

          {/* ===== sidebar ===== */}
          <aside className={styles.aside}>
            <section className={styles.panel}>
              <h3>Forbidden Lore</h3>
              <ul>
                <li>The first block is the <strong>Genesis Block</strong></li>
                <li>Bitcoin&rsquo;s phantom creator: <strong>Satoshi Nakamoto</strong></li>
                <li>Ethereum&rsquo;s boy-king: <strong>Vitalik Buterin</strong></li>
                <li>Bitcoin&rsquo;s supply is capped at <strong>21 million</strong></li>
              </ul>

              <h3 className={styles.spaced}>Words of the Houses</h3>
              <ul>
                <li><em>&ldquo;Decentralization is Coming&rdquo;</em></li>
                <li><em>&ldquo;Not your keys, not your coin&rdquo;</em></li>
                <li><em>&ldquo;Code is Law&rdquo;</em></li>
              </ul>

              <h3 className={styles.spaced}>Tomes Beyond</h3>
              <p>
                <a href="https://bitcoin.org" target="_blank" rel="noopener noreferrer">&#10013; Bitcoin.org</a><br />
                <a href="https://ethereum.org" target="_blank" rel="noopener noreferrer">&#10013; Ethereum.org</a><br />
                <a href="https://solana.com" target="_blank" rel="noopener noreferrer">&#10013; Solana.com</a>
              </p>

              <h3 className={styles.spaced}>The Sigil</h3>
              <span className={styles.sigil}>&#9883;</span>
              <p className={styles.sigilCaption}>Mark of the Decentralized Order</p>

              <hr className={styles.sectionBreak} />
              <p style={{ textAlign: "center" }}><a className={styles.totop} href="#top">&#8593; Return Above</a></p>
            </section>
          </aside>
        </div>

        {/* ===== footer ===== */}
        <footer className={styles.footer}>
          <div className={styles.crest}>&#10013;</div>
          <p>&copy; 2026 A Song of Chains &amp; Ledgers &middot; Built with Next.js, React &amp; TypeScript</p>
          <p className={styles.words} style={{ color: "var(--ash)", letterSpacing: "3px" }}>&laquo; The Code is the Only Crown &raquo;</p>
          <address>Send thy ravens to <a href="mailto:info@blockchainworld.com">info@blockchainworld.com</a></address>
        </footer>
      </div>
    </>
  );
}
