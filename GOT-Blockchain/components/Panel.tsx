import { ReactNode } from "react";
import styles from "../styles/Grimoire.module.css";

interface PanelProps {
  id?: string;
  title: string;
  children: ReactNode;
}

/** A reusable gothic panel with a flickering cross mark before its title. */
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
