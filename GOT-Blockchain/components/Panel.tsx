import { ReactNode } from "react";
import styles from "../styles/Grimoire.module.css";

type PanelProps = {
  id?: string;
  title: string;
  children: ReactNode;
};

// little wrapper so every section looks the same without copy-pasting markup
export default function Panel({ id, title, children }: PanelProps) {
  return (
    <section id={id} className={styles.panel}>
      <h2>
        <span className={styles.mark}>&#10013;</span> {title}
      </h2>
      {children}
    </section>
  );
}
