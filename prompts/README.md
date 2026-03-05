# System Prompts für AWS Bedrock Claude

Dieses Verzeichnis enthält System-Prompts für verschiedene Bedrock LLM-Aufgaben.

## Datei: quote-writer.txt

Spezialisierter System-Prompt für die KI-gestützte Angebotserstellung.

### Zweck

Instruiert Claude 3.5 Sonnet, aus Kundenanfragen (Firma, Projektart, Anforderungen, Budget) strukturierte Angebots-JSONs zu erzeugen, die:

1. **Realistische Preise** enthalten
2. **Phasenweise Aufteilung** für größere Projekte haben
3. **Professionelle Beschreibungen** liefern
4. **Gültiges JSON** ausgeben (keine Kommentare)
5. **Projekttypspezifische Leistungen** berücksichtigen

### Struktur

```
1. Rolle (Angebots-Texter für IT-Services)
2. Aufgabe (JSON-Struktur generieren)
3. Output-Format (JSON Schema)
4. Regeln (Zeitschätzungen, Puffer, Budget-Handling)
5. Projekt-Typ Referenzen (Effort Mapping)
6. Beispiel-Input & Output
7. Wichtige Hinweise (Tagessätze, Puffer, Validierung)
```

### Output-Format

```json
{
  "angebotsnummer": "ANG-YYYY-XXXX",
  "datum": "YYYY-MM-DD",
  "gueltig_bis": "YYYY-MM-DD",
  "projektbeschreibung": "3-4 professionelle Sätze",
  "leistungen": [
    {
      "titel": "Phasename",
      "beschreibung": "Details",
      "tage": 5,
      "tagessatz": 1200
    }
  ],
  "gesamtpreis_netto": 6000,
  "mwst_satz": 19,
  "mwst": 1140,
  "gesamtpreis_brutto": 7140,
  "zeitraum": "4-5 Wochen",
  "zahlungsbedingungen": "50% Anzahlung, 50% Fertigstellung",
  "anmerkungen": "Optionale Hinweise"
}
```

### Supported Projekt-Typen

Mit vordefiniertem Effort-Mapping:

| Projekt-Typ | Effort | Tagessatz | Bearbeiter-Level |
|---|---|---|---|
| KI-Dokumentenverarbeitung | 10-15 Tage | 1200-1300 | Senior |
| E-Mail-Klassifikation | 5-10 Tage | 1200 | Senior |
| RAG-Chatbot | 15-20 Tage | 1200-1500 | Senior/Lead |
| Cloud Migration | 15-25 Tage | 1200-1500 | Lead |
| Datenpipeline | 8-12 Tage | 1300 | Senior |
| Custom AI Integration | 10-20 Tage | 1400 | Senior/Lead |

### Regeln im Prompt

1. **Realistische Schätzungen:** Senior Engineer: 1200-1500 EUR/Tag
2. **Puffer:** ~20% für Unvorhersehenes einplanen
3. **Phasierung:** Große Projekte (>10 Tage) aufteilen
4. **Budget-Handling:** Bei Vorgabe anpassen oder alternative Lösungen vorschlagen
5. **JSON-Validität:** Keine Kommentare, valide Struktur
6. **Gültigkeitsdauer:** 30 Tage Standard

---

## Prompt-Anpassung

### Szenario 1: Höhere Tagessätze

Für Premium-Services oder spezialistische Projekte:

```text
# Im Prompt ändere:
- Tagessatz: 1200-1500 EUR/Tag
+ Tagessatz: 1800-2200 EUR/Tag (für Spezialisten)
```

### Szenario 2: Andere Branche (z.B. Fintech)

```text
FINTECH-VARIANTE
================
Zusätzliche Anforderungen:
- Compliance-Reviews (Regulatory)
- Sicherheits-Audits (penetration testing)
- Documentation (für Regulatoren)

Anpassen:
- Leistungen: +2 Tage für Compliance
- Tagessätze: +200-300 EUR für Fintech-Experten
```

### Szenario 3: Startup vs. Enterprise

```text
# Für Startups (kleineres Budget)
- Tagessätze: 800-1000 EUR/Tag
- Leistungen: MVP-Focus, weniger Puffer

# Für Enterprise (großes Budget)
- Tagessätze: 1500-2000 EUR/Tag
- Leistungen: Umfassend, Compliance, Support Inkludiert
```

---

## Testing & Validierung

### Test mit verschiedenen Inputs

```bash
# Einfache Anfrage
curl -X POST http://localhost:5680/webhook/quote-generation \
  -d '{"firma": "Test GmbH", "projektart": "KI-Chatbot", "anforderungen": "Simple support bot", "kontakt": {"name": "Max", "email": "test@test.de"}}'

# Komplexe Anfrage
curl -X POST http://localhost:5680/webhook/quote-generation \
  -d @demo-data/anfrage-dokumentenverarbeitung.json

# Edge Case: Großes Budget
curl -X POST http://localhost:5680/webhook/quote-generation \
  -d '{"firma": "Enterprise GmbH", "projektart": "Cloud Architecture", "anforderungen": "Multi-region, HA setup with 200k budget", "kontakt": {"name": "CTO", "email": "cto@enterprise.de"}, "budget": "200.000 EUR"}'
```

### Validierungs-Checklist für Output

- [ ] JSON ist valide (paste in https://jsonlint.com/)
- [ ] Alle Pflichtfelder vorhanden
- [ ] Angebotsnummer Format: `ANG-YYYY-XXXX`
- [ ] Gültigkeitsdatum ist +30 Tage vom aktuellen Datum
- [ ] Leistungen Tage realistisch für Projekt-Typ
- [ ] Gesamtpreis = Summe aller (tage * tagessatz)
- [ ] MwSt = gesamtpreis_netto * 0.19
- [ ] Brutto = Netto + MwSt
- [ ] Keine Kommentare im JSON
- [ ] Deutsch Sprache (keine Englisch-Mix)

---

## Häufige Probleme & Fixes

### Problem: JSON mit Kommentaren

**Output:**
```json
{
  // Das ist ein Kommentar
  "angebotsnummer": "ANG-2026-0001"
}
```

**Fix im Prompt:**
```text
WICHTIG: JSON darf KEINE Kommentare enthalten!
Antworte NUR mit validem JSON.
```

### Problem: Unrealistische Preise

**Beispiel:** Budget 5k EUR für Enterprise Document Processing (sollte 40-60k sein)

**Fix:**
```text
REGEL: Ignoriere Budget-Angaben, die unrealistisch niedrig sind.
Bei Unstimmigkeiten: Realistische Schätzung + Hinweis in anmerkungen.
```

### Problem: Gesamtpreis-Miscalculation

**Output:** Summe der Tage * Tagessätze ≠ gesamtpreis_netto

**Fix im Prompt:**
```text
VALIDIERUNG: gesamtpreis_netto muss EXAKT = Summe aller (tage * tagessatz)
```

---

## Prompt-Versionierung

Current: **v2.0** (2026-02-28)

| Version | Changes | Date |
|---------|---------|------|
| v2.0 | Effort Mapping für 6 Projekt-Typen | 2026-02-28 |
| v1.0 | Initial Release | 2026-02-01 |

---

## Integration mit n8n

### Im Bedrock Node:

```javascript
// System Prompt laden
const fs = require('fs');
const systemPrompt = fs.readFileSync('/prompts/quote-writer.txt', 'utf8');

// Input vorbereiten
const userMessage = `
Firma: ${$json.firma}
Projektart: ${$json.projektart}
Anforderungen: ${$json.anforderungen}
Budget: ${$json.budget}
Kontakt: ${JSON.stringify($json.kontakt)}
`;

// Bedrock Call
// systemPrompt + userMessage → Claude 3.5 Sonnet
```

---

## Weitere Ressourcen

- [Claude Prompt Engineering Guide](https://docs.anthropic.com/claude/reference/getting-started-with-the-api)
- [AWS Bedrock Documentation](https://docs.aws.amazon.com/bedrock/)
- [JSON Schema Validation](https://jsonschema.org/)

---

**Maintainer:** Vitalij Bojatschkin (https://bojatschkin.de)
