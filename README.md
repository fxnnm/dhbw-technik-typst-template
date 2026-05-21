# DHBW Stuttgart – Typst-Vorlage

Inoffizielle Typst-Vorlage für wissenschaftliche Arbeiten (Projektarbeit, Studienarbeit, Bachelorarbeit) an der DHBW Stuttgart, orientiert an den *Leitlinien zur Bearbeitung und Dokumentation* (Nov. 2025), Fakultät Technik.

---

## Schnellstart

1. **Persönliche Daten** in [`config.typ`](config.typ) eintragen
2. **Kapitel** in `content/01_einleitung.typ` … `content/05_fazit.typ` schreiben
3. **Quellen** in [`references.bib`](references.bib) pflegen
4. Kompilieren:

   ```bash
   typst compile main.typ
   ```

---

## Dateistruktur

```txt
├── main.typ              Hauptdokument – Reihenfolge aller Abschnitte
├── config.typ            Alle persönlichen Einstellungen (hier anpassen)
├── template.typ          Seitenlayout, Schrift, Überschriften, Zähler
├── title-page.typ        Titelseite
├── declarations.typ      Sperrvermerk, Ehrenwörtliche Erklärung, KI-Anmerkung
├── abstract.typ          Kurzfassung / Abstract (zweisprachig)
├── acronyms.typ          Abkürzungssystem
├── references.bib        Literaturverzeichnis (BibTeX)
├── dhbw-logo.png         DHBW-Logo
├── examples.typ          Elementereferenz (eigenständig, nicht in main.typ)
└── content/
    ├── kurzfassung.typ
    ├── vorwort.typ        (optional, in main.typ auskommentiert)
    ├── abkuerzungen.typ
    ├── 01_einleitung.typ
    ├── 02_grundlagen.typ
    ├── 03_methodik.typ
    ├── 04_ergebnisse.typ
    ├── 05_fazit.typ
    └── anhang.typ         (optional, in main.typ auskommentiert)
```

---

## Konfiguration (`config.typ`)

| Variable | Beschreibung |
| --- | --- |
| `work-type` | `"Bachelorarbeit"`, `"Projektarbeit"`, `"Studienarbeit"`, `"Hausarbeit"` |
| `work-title` | Titel der Arbeit |
| `study-program` | Studiengang |
| `dhbw-location` | Standort (z. B. `"Stuttgart"`) |
| `author` | Vollständiger Name |
| `matriculation-number` | Matrikelnummer |
| `course` | Kurs (z. B. `"TIT22"`) |
| `submission-date` | Abgabedatum |
| `processing-period` | Bearbeitungszeitraum |
| `dual-partner-name` | Name und Ort des Dualen Partners |
| `dual-partner-logo` | `none` oder `image("logo.png", height: 1.5cm)` |
| `has-confidentiality-notice` | `true` → Sperrvermerk einblenden |
| `electronic-only-submission` | `true` → Satz über Druckfassung entfällt |
| `uses-ai-tools` | `true` → KI-Anmerkung am Ende einblenden |

---

## Optionale Abschnitte

In `main.typ` können folgende Abschnitte durch Auskommentieren deaktiviert werden:

- **Vorwort** (`content/vorwort.typ`)
- **Abbildungsverzeichnis**, **Tabellenverzeichnis**, **Formelverzeichnis**, **Skriptverzeichnis**
- **Anhang** (`content/anhang.typ`)

---

## Abkürzungen (`acronyms.typ`)

Neue Abkürzungen in `_acronyms` in `acronyms.typ` eintragen:

```typst
"REST": ("REST", "Representational State Transfer"),
```

Im Text verwenden:

| Funktion | Ausgabe (1. Nennung) | Ausgabe (Folgenennung) |
| --- | --- | --- |
| `#acr("REST")` | Representational State Transfer (REST) | REST |
| `#acrs("REST")` | REST | REST |
| `#acrl("REST")` | Representational State Transfer | Representational State Transfer |

Jede Abkürzung im Text ist als Link zum Abkürzungsverzeichnis hinterlegt. Im Verzeichnis erscheinen nur tatsächlich verwendete Abkürzungen.

---

## Elementereferenz

[`examples.typ`](examples.typ) ist ein eigenständiges Dokument (nicht in `main.typ` eingebunden) und zeigt alle verfügbaren Elemente mit Beispielcode:

```bash
typst compile examples.typ
```

---

## Voraussetzungen

- [Typst](https://typst.app) ≥ 0.12
- Packages (werden beim ersten Kompilieren automatisch heruntergeladen):
  - `@preview/codly:1.3.0`
  - `@preview/codly-languages:0.1.1`
