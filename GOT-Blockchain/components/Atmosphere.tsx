import { CSSProperties } from "react";
import styles from "../styles/Grimoire.module.css";

// Each ember: where it starts and how long/late it drifts upward.
const embers: { left: string; duration: string; delay: string }[] = [
  { left: "6%", duration: "9s", delay: "0s" },
  { left: "16%", duration: "11s", delay: "2s" },
  { left: "27%", duration: "8s", delay: "4s" },
  { left: "38%", duration: "12s", delay: "1s" },
  { left: "49%", duration: "10s", delay: "5s" },
  { left: "60%", duration: "9s", delay: "3s" },
  { left: "71%", duration: "13s", delay: "6s" },
  { left: "82%", duration: "8s", delay: "2.5s" },
  { left: "92%", duration: "11s", delay: "4.5s" },
];

/** Drifting fog, a breathing vignette, and rising embers. */
export default function Atmosphere() {
  return (
    <>
      <div className={styles.fog} aria-hidden="true" />
      <div className={styles.vignette} aria-hidden="true" />
      <div className={styles.embers} aria-hidden="true">
        {embers.map((e, i) => {
          const style: CSSProperties = {
            left: e.left,
            animationDuration: e.duration,
            animationDelay: e.delay,
          };
          return <span key={i} style={style} />;
        })}
      </div>
    </>
  );
}
