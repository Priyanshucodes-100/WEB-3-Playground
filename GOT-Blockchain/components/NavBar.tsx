import styles from "../styles/Grimoire.module.css";
import { NavSection } from "../data/sections";

type Props = {
  sections: NavSection[];
  activeId: string;
};

export default function NavBar({ sections, activeId }: Props) {
  return (
    <nav className={styles.nav}>
      {sections.map((s) => (
        <a
          key={s.id}
          href={`#${s.id}`}
          className={s.id === activeId ? styles.active : undefined}
        >
          {s.label}
        </a>
      ))}
    </nav>
  );
}
