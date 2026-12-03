# Validierung des synthetischen Datensatzes

## Datensatzbeschreibung

- Tabelle: transactions_normal
- Anzahl der Datensätze: 1.000.000
- Mögliche Kunden: 10.000
- Kategorien: 20
- Zeitraum: 01.01.2025 bis 31.12.2025
- Verteilung: annähernd gleichmäßig
- Zufallsseed: 0.42
- Payload: 96 Zeichen

## Validierungsergebnisse

| Metrik | Erwartet | Gemessen |
|---|---:|---:|
| Anzahl der Datensätze | 1000000 | 1000000 |
| Eindeutige IDs | 1000000 | TODO |
| Eindeutige Kunden | 10000 | TODO |
| Kategorien | 20 | TODO |
| Anzahl der Monate | 12 | TODO |
| Minimale Transaktionssumme | ca. 1 | TODO |
| Maximale Transaktionssumme | ca. 1000 | TODO |
| Tabellengröße ohne Indizes | - | TODO |
| Datensätze bei customer_id <= 100 | 10000 | 10020 |
| Selektivität | 1 % | 1,002 % |

## Interpretation

Die gemessene Selektivität von 1,002 % liegt
sehr nahe am theoretischen Erwartungswert von 1 %.

Die relative Abweichung beträgt 0,2 %.
Diese geringe Abweichung ist mit der
pseudozufälligen Datengenerierung vereinbar.

## Validierungsskript

sql/06_validate_data.sql