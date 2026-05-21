// ============================================================
//  DHBW Stuttgart – Elementereferenz
//  Eigenständiges Dokument; wird NICHT in main.typ eingebunden.
//  Kompilieren mit:  typst compile examples.typ
// ============================================================

#import "config.typ": *
#import "template.typ": dhbw-document, dhbw-red, skript, formel
#import "acronyms.typ": acr, acrs, acrl, print-acronyms
#import "@preview/codly:1.3.0": *
#import "@preview/codly-languages:0.1.1": *

#show: dhbw-document

#counter(page).update(1)
#set page(numbering: "1")

// ══════════════════════════════════════════════════════════════
= Verzeichnisse
// ══════════════════════════════════════════════════════════════

In einer echten Arbeit stehen alle Verzeichnisse im Vorspann vor dem
ersten inhaltlichen Kapitel. Hier werden sie als eigenes Kapitel
gezeigt, damit das Ergebnis sichtbar ist.

== Inhaltsverzeichnis

Das Inhaltsverzeichnis wird mit `#outline()` erzeugt. `depth: 3`
begrenzt die Tiefe auf drei Gliederungsebenen; `indent: auto` rückt
Unterebenen proportional ein.

#outline(
  title:  none,
  depth:  3,
  indent: auto,
)

== Abbildungsverzeichnis

`target: figure.where(kind: image)` listet nur Abbildungen auf.

#outline(
  title:  none,
  target: figure.where(kind: image),
)

== Tabellenverzeichnis

`target: figure.where(kind: table)` listet nur Tabellen auf.

#outline(
  title:  none,
  target: figure.where(kind: table),
)

== Skriptverzeichnis

`target: figure.where(kind: "skript")` listet nur Skripte auf — der
eigene Zähler bleibt dabei getrennt von Abbildungen und Tabellen.

#outline(
  title:  none,
  target: figure.where(kind: "skript"),
)

== Formelverzeichnis

`target: figure.where(kind: "formel")` listet nur Formeln auf, die
mit `#formel()` eingebettet wurden.

#outline(
  title:  none,
  target: figure.where(kind: "formel"),
)

== Abkürzungsverzeichnis

`#print-acronyms()` aus `acronyms.typ` gibt alle definierten
Abkürzungen alphabetisch sortiert als zweispaltige Tabelle aus.

#print-acronyms()

// ══════════════════════════════════════════════════════════════
= Überschriften
// ══════════════════════════════════════════════════════════════

== Überschrift zweiter Ordnung

=== Überschrift dritter Ordnung

Text unter einer Überschrift dritter Ordnung. Gemäß DIN 1421 darf ein
Unterabschnitt nicht allein stehen — gibt es ein Kapitel 1.1.1, muss
auch ein 1.1.2 existieren.

=== Zweiter Abschnitt dritter Ordnung

Text des zweiten Abschnitts dritter Ordnung.

== Zweite Überschrift zweiter Ordnung

Text unter der zweiten Überschrift zweiter Ordnung.

// ══════════════════════════════════════════════════════════════
= Textformatierung
// ══════════════════════════════════════════════════════════════

== Hervorhebungen

*Fettgedruckter Text* wird mit `*Sternchen*` gesetzt.
_Kursiver Text_ wird mit `_Unterstrichen_` gesetzt.
*_Fett und kursiv_* lässt sich kombinieren.
#underline[Unterstrichener Text] wird mit `#underline[...]` erzeugt.
#strike[Durchgestrichener Text] wird mit `#strike[...]` erzeugt.
`Monospace-Text` (für Code im Fließtext) wird mit Backticks gesetzt.
#text(fill: dhbw-red)[Farbiger Text] ist mit `#text(fill: ...)` möglich.

== Fußnoten

Fußnoten werden direkt im Text platziert#footnote[Dies ist eine Fußnote.
Sie erscheint automatisch am unteren Seitenrand.] und automatisch nummeriert.

// ══════════════════════════════════════════════════════════════
= Listen
// ══════════════════════════════════════════════════════════════

== Aufzählungsliste (ungeordnet)

- Erster Punkt
- Zweiter Punkt
  - Eingerückter Unterpunkt
  - Weiterer Unterpunkt
- Dritter Punkt

== Nummerierte Liste (geordnet)

+ Erster Schritt
+ Zweiter Schritt
  + Untergeordneter Schritt
  + Weiterer Untergeordneter Schritt
+ Dritter Schritt

== Definitionsliste

/ Begriff: Kurze Definition des Begriffs.
/ Weiterer Begriff: Definition des weiteren Begriffs, die auch etwas
  länger ausfallen kann.

// ══════════════════════════════════════════════════════════════
= Abbildungen
// ══════════════════════════════════════════════════════════════

== Abbildung mit Platzhalter

#figure(
  rect(width: 10cm, height: 5cm, fill: rgb("#f0f0f0"), stroke: 0.5pt)[
    #align(center + horizon)[
      #text(fill: luma(120))[Platzhalter — echtes Bild mit \ `image("pfad/bild.png")` einbinden]
    ]
  ],
  kind: image,
  caption: [Abbildung mit Platzhaltergrafik],
) <fig-platzhalter>

Auf @fig-platzhalter ist ein grauer Platzhalter zu sehen. Querverweise
entstehen mit dem Label `<fig-platzhalter>` hinter der Abbildung und
`@fig-platzhalter` im Text.

== Echtes Bild

#figure(
  image("dhbw-logo.png", width: 6cm),
  caption: [DHBW-Logo als Beispielbild],
) <fig-logo>

Das DHBW-Logo in @fig-logo wird mit `image("dhbw-logo.png", width: 6cm)`
eingebunden.

// ══════════════════════════════════════════════════════════════
= Tabellen
// ══════════════════════════════════════════════════════════════

== Einfache Tabelle

#figure(
  table(
    columns: (3cm, 4cm, 3cm),
    table.header([*Parameter*], [*Wert*], [*Einheit*]),
    [Spannung],  [5],   [V],
    [Strom],     [2],   [A],
    [Leistung],  [10],  [W],
  ),
  caption: [Einfache Messtabelle],
) <tab-messung>

@tab-messung zeigt eine einfache Messtabelle. Tabellenverweise
funktionieren genauso wie Abbildungsverweise.

== Tabelle mit Spaltenausrichtung

#figure(
  table(
    columns: (1fr, auto, auto, auto),
    align: (left, center, right, right),
    table.header([*Bezeichnung*], [*Status*], [*Soll*], [*Ist*]),
    [Komponente A], [✓], [100 ms], [98 ms],
    [Komponente B], [✗], [50 ms],  [63 ms],
    [Komponente C], [✓], [200 ms], [195 ms],
  ),
  caption: [Tabelle mit gemischter Spaltenausrichtung],
)

// ══════════════════════════════════════════════════════════════
= Codeblöcke
// ══════════════════════════════════════════════════════════════

Alle Codeblöcke erhalten durch das codly-Package automatisch
Zeilennummern und Sprachicons. Inline-Code wie `printf("Hello, World!\n")`
bleibt davon unberührt.

== Automatische Zeilennummern

Jeder Codeblock bekommt durch `#show: codly-init.with()` in `template.typ`
automatisch Zeilennummern — kein zusätzlicher Aufwand nötig:

```python
def berechne_leistung(spannung: float, strom: float) -> float:
    return spannung * strom

leistung = berechne_leistung(5.0, 2.0)
print(f"Leistung: {leistung} W")
```

== Zeilennummer-Offset

Mit `#codly-offset(n)` beginnen Zeilennummern bei `n + 1` — nützlich
wenn ein Ausschnitt aus einer längeren Datei gezeigt wird:

#codly-offset(offset: 41)
```C
int main(void) {
    float u = 5.0f, i = 2.0f;
    printf("P = %.1f W\n", u * i);
    return 0;
}
```
#codly-offset(offset: 0)

== Codly deaktivieren

Mit `#no-codly[...]` lässt sich codly für einzelne Blöcke abschalten —
z.B. für Konsolenausgaben oder Pseudocode, die keine Zeilennummern
benötigen:

#no-codly[
```
$ typst compile main.typ
Compiling main.typ
Writing main.pdf (8 pages)
```
]

== Skript als nummerierte Abbildung

Codeblöcke, die im Text referenziert werden sollen, werden mit der
`#skript()`-Hilfsfunktion eingebettet. Diese erzeugt einen eigenen
„Skript"-Zähler getrennt von Abbildungen und Tabellen:

#skript(
```python
class Sensor:
    def __init__(self, name: str, einheit: str):
        self.name    = name
        self.einheit = einheit

    def lese_wert(self) -> float:
        raise NotImplementedError
```,
  caption: [Abstrakte Sensor-Basisklasse in Python],
) <lst-sensor>

@lst-sensor zeigt die abstrakte Basisklasse `Sensor`.
Die Methode `lese_wert` muss von konkreten Unterklassen implementiert werden.

// ══════════════════════════════════════════════════════════════
= Mathematische Ausdrücke
// ══════════════════════════════════════════════════════════════

== Inline-Mathematik

Die elektrische Leistung berechnet sich nach $P = U dot I$, wobei $U$
die Spannung in Volt und $I$ die Stromstärke in Ampere bezeichnet.

== Abgesetzte Formeln

Die Gleichung für die Kreisfläche lautet:

$ A = pi r^2 $

Mehrzeilige Umformung mit Ausrichtung:

$ P &= U dot I \
    &= frac(U^2, R) \
    &= I^2 dot R $

Formel mit Summenzeichen und Indizes:

$ overline(x) = frac(1, n) sum_(i=1)^n x_i $

== Nummerierte Formel

Formeln, die im Text referenziert werden sollen, werden mit
`#formel()` eingebettet. Sie erhalten einen eigenen „Formel"-Zähler
getrennt von Abbildungen und Tabellen:

#formel(
  $ P = U dot I = frac(U^2, R) = I^2 dot R $,
  caption: [Elektrische Leistung],
) <eq-leistung>

@eq-leistung zeigt die drei äquivalenten Ausdrücke für die
elektrische Leistung.

// ══════════════════════════════════════════════════════════════
= Blockzitate
// ══════════════════════════════════════════════════════════════

Wörtliche Zitate werden in doppelte Anführungszeichen gesetzt und mit
einer Quellenangabe versehen @mustermann2023.

Längere wörtliche Zitate (ab ca. vier Zeilen) werden als eingerückter
Block gesetzt:

#block(
  inset: (left: 1.5cm, right: 1cm),
  text(style: "italic")[
    „Ein wörtliches Zitat, das mehrere Zeilen umfasst, wird eingerückt
    dargestellt. Auslassungen werden mit \[…\] gekennzeichnet,
    Ergänzungen mit \[Zusatz\]."
  ]
)

// ══════════════════════════════════════════════════════════════
= Abkürzungen
// ══════════════════════════════════════════════════════════════

Das #acr("DHBW")-Template verwendet ein automatisches Abkürzungssystem.
Die erste Nennung gibt die Langform mit Kurzform in Klammern aus, jede
weitere nur noch die Kurzform: #acr("DHBW").

Weitere Beispiele:
- `#acr("API")` → #acr("API") (erste Nennung)
- `#acr("API")` → #acr("API") (zweite Nennung)
- `#acrs("CPU")` → erzwingt immer die Kurzform: #acrs("CPU")
- `#acrl("GUI")` → erzwingt immer die Langform: #acrl("GUI")

// ══════════════════════════════════════════════════════════════
= Querverweise und Zitate
// ══════════════════════════════════════════════════════════════

== Querverweise

Abbildungen, Tabellen und Abschnitte werden mit `@label` referenziert:

- Abbildung: @fig-platzhalter
- Tabelle: @tab-messung
- Kapitel: @sec-querverweise (Label mit `<sec-querverweise>` am Kapitel)

== Literaturzitate <sec-querverweise>

Zitate im IEEE-Stil werden mit `@schlüssel` gesetzt @mustermann2023.
Mehrere Quellen lassen sich direkt hintereinander zitieren
@tanenbaum2022 @mueller2021.

Mit Seitenangabe: #cite(<mustermann2023>, supplement: [S. 42]).

// ══════════════════════════════════════════════════════════════

#bibliography("references.bib", style: "ieee", title: "Quellenverzeichnis")
