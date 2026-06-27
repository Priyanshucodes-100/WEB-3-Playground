import { CSSProperties } from "react";
import styles from "../styles/Grimoire.module.css";

// Pulse-rings for each validating node, staggered so they shimmer in turn.
const nodes: { cx: number; cy: number; delay: string }[] = [
  { cx: 360, cy: 120, delay: "0s" },
  { cx: 440, cy: 120, delay: "0.4s" },
  { cx: 400, cy: 160, delay: "0.8s" },
  { cx: 362, cy: 185, delay: "1.2s" },
  { cx: 438, cy: 185, delay: "1.6s" },
];

/** An original animated SVG diagram of how a transaction becomes a block. */
export default function Explainer() {
  return (
    <div className={styles.explainer}>
      <svg
        viewBox="0 0 800 360"
        xmlns="http://www.w3.org/2000/svg"
        role="img"
        aria-label="Animated diagram: a transaction travels from a sender to validating nodes, becomes a block, and is added to the chain."
      >
        <defs>
          <radialGradient id="exGlow" cx="50%" cy="50%" r="50%">
            <stop offset="0" stopColor="#3ad98a" stopOpacity="0.5" />
            <stop offset="100%" stopColor="#3ad98a" stopOpacity="0" />
          </radialGradient>
          <linearGradient id="exCoin" x1="0" y1="0" x2="0" y2="1">
            <stop offset="0" stopColor="#e8d58f" />
            <stop offset="1" stopColor="#c9a44c" />
          </linearGradient>
          <linearGradient id="exBlock" x1="0" y1="0" x2="0" y2="1">
            <stop offset="0" stopColor="#1b2620" />
            <stop offset="1" stopColor="#0c130e" />
          </linearGradient>
        </defs>

        <rect width="800" height="360" fill="#060a07" />

        <text x="90" y="40" className={styles.svgLabel}>1 &middot; SENDER</text>
        <text x="350" y="40" className={styles.svgLabel}>2 &middot; NODES VERIFY</text>
        <text x="610" y="40" className={styles.svgLabel}>3 &middot; THE CHAIN</text>

        {/* sender house */}
        <g>
          <rect x="60" y="120" width="90" height="70" fill="#131b16" stroke="#243329" />
          <polygon points="52,120 105,82 158,120" fill="#0c130e" stroke="#243329" />
          <rect x="92" y="150" width="26" height="40" fill="#c9a44c" opacity="0.7" />
          <text x="105" y="215" textAnchor="middle" className={styles.svgSub}>your wallet</text>
        </g>

        {/* node cluster */}
        <g>
          <circle cx="400" cy="150" r="60" fill="url(#exGlow)" />
          {nodes.map((n, i) => {
            const ringStyle: CSSProperties = { animationDelay: n.delay };
            return (
              <g key={i} className={styles.ecNode}>
                <circle cx={n.cx} cy={n.cy} r={12} fill="#1d8a57" stroke="#3ad98a" strokeWidth={2} />
                <circle className={styles.ecRing} cx={n.cx} cy={n.cy} fill="none" stroke="#3ad98a" style={ringStyle} />
              </g>
            );
          })}
          <g stroke="#243329" strokeWidth={1}>
            <line x1="360" y1="120" x2="440" y2="120" />
            <line x1="360" y1="120" x2="400" y2="160" />
            <line x1="440" y1="120" x2="400" y2="160" />
            <line x1="362" y1="185" x2="400" y2="160" />
            <line x1="438" y1="185" x2="400" y2="160" />
            <line x1="362" y1="185" x2="438" y2="185" />
          </g>
          <text x="400" y="232" textAnchor="middle" className={styles.svgSub}>the maesters check the deed</text>
        </g>

        {/* flying coin */}
        <g className={styles.ecCoin}>
          <circle cx="150" cy="150" r="13" fill="url(#exCoin)" stroke="#0d4a30" strokeWidth={2} />
          <text x="150" y="155" textAnchor="middle" fontSize="13" fontWeight="bold" fill="#0d4a30">&#9580;</text>
        </g>

        {/* the chain */}
        <g>
          <rect x="560" y="120" width="64" height="48" rx="3" fill="url(#exBlock)" stroke="#1d8a57" />
          <text x="592" y="148" textAnchor="middle" className={styles.svgSub} fill="#c9a44c">#1</text>
          <line x1="624" y1="144" x2="650" y2="144" stroke="#c9a44c" strokeWidth={2} />
          <rect x="650" y="120" width="64" height="48" rx="3" fill="url(#exBlock)" stroke="#1d8a57" />
          <text x="682" y="148" textAnchor="middle" className={styles.svgSub} fill="#c9a44c">#2</text>

          <line className={styles.ecLink} x1="714" y1="144" x2="740" y2="144" stroke="#3ad98a" strokeWidth={2} />
          <g className={styles.ecNewblock}>
            <rect x="740" y="120" width="64" height="48" rx="3" fill="url(#exBlock)" stroke="#3ad98a" strokeWidth={2} />
            <text x="772" y="148" textAnchor="middle" className={styles.svgSub} fill="#e8d58f">#3</text>
          </g>
          <text x="660" y="210" textAnchor="middle" className={styles.svgSub}>the new block joins the chain &mdash; forever</text>
        </g>

        <text x="400" y="320" textAnchor="middle" className={styles.svgLabel} fill="#8f968a">
          SENDER &#8594; NODES &#8594; BLOCK &#8594; CHAIN
        </text>
      </svg>

      <div className={styles.bar}>
        <span className={styles.play}>&#9654;</span>
        <span className={styles.track} />
        <span>Looping &middot; The Rite of the Chain</span>
      </div>
    </div>
  );
}
