import styles from "../styles/Grimoire.module.css";
import { NavSection } from "../data/sections";

interface NavBarProps {
  sections: NavSection[];
  activeId: string;
}

/** Sticky navigation. The tab matching `activeId` gets the active style. */
export default function NavBar({ sections, activeId }: NavBarProps) {
  return (
    <nav className={styles.nav}>
      {sections.map((section) => (
        <a
          key={section.id}
          href={`#${section.id}`}
          className={activeId === section.id ? styles.active : undefined}
        >
          {section.label}
        </a>
      ))}
    </nav>
  );
}
