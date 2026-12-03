# Related Work

## 1. Kostenbasierte Anfrageoptimierung

Selinger et al. (1979) untersuchten die automatische Auswahl von Zugriffspfaden im relationalen Datenbanksystem System R. Dabei wurden statistische Informationen, Selektivität sowie geschätzte CPU- und I/O-Kosten berücksichtigt.

Die vorliegende Untersuchung greift dieses Prinzip auf und analysiert experimentell, welche Zugriffsmethoden PostgreSQL bei unterschiedlichen Selektivitäten auswählt.

## 2. Kardinalitätsschätzung

Leis et al. (2015) untersuchten die Qualität von Anfrageoptimierern anhand realistischer Daten und komplexer Join-Abfragen. Die Ergebnisse verdeutlichen die Bedeutung korrekter Kardinalitätsschätzungen für die Auswahl geeigneter Ausführungspläne.

Im Gegensatz dazu verwendet das vorliegende Projekt einen synthetischen Datensatz und einfache Filterabfragen. Verglichen werden geschätzte und tatsächliche Zeilenanzahlen, Ausführungszeiten sowie Seitenzugriffe.

## 3. Tabellenpartitionierung

Die PostgreSQL-Dokumentation beschreibt Partition Pruning als Mechanismus zum Ausschluss irrelevanter Partitionen. Dadurch kann die Menge der zu untersuchenden Daten reduziert werden.

Das vorliegende Projekt demonstriert diesen Mechanismus anhand monatlicher Partitionen und untersucht dessen Kombination mit B-Tree-Indizes.

## Literaturverzeichnis

[1] Selinger, P. G. et al. (1979). Access Path Selection in a Relational Database Management System. ACM SIGMOD, S. 23–34.
https://doi.org/10.1145/582095.582099

[2] Leis, V. et al. (2015). How Good Are Query Optimizers, Really? Proceedings of the VLDB Endowment, 9(3), S. 204–215.
https://ir.cwi.nl/pub/24379

[3] PostgreSQL Global Development Group. PostgreSQL Documentation: Table Partitioning.
https://www.postgresql.org/docs/current/ddl-partitioning.html

Selinger	Baza de date alege strategia în funcție de costurile estimate.
Leis	Estimările optimizatorului nu sunt întotdeauna corecte.
PostgreSQL	Partiționarea permite eliminarea zonelor irelevante din căutare.