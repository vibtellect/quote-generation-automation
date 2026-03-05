# Demo-Anfragen für Quote Generation

Dieses Verzeichnis enthält 3 realistische Kundenanfragen zum Testen des Workflows.

## Dateien

### 1. anfrage-chatbot.json
**KI-Chatbot für E-Commerce (SMB, 15-25k EUR)**

- Unternehmen: Nordwerk GmbH (Online-Shop)
- Use-Case: Support-Automation mit Zendesk-Integration
- Budget: 15.000 - 25.000 EUR
- Timeline: Q3 2026

**Test:**
```bash
curl -X POST http://localhost:5680/webhook/quote-generation \
  -H "Content-Type: application/json" \
  -d @demo-data/anfrage-chatbot.json | jq .
```

**Erwartetes Output:**
- Angebotsnummer: ANG-2026-XXXX
- Leistungen: ~4-5 Positionen
- Gesamtpreis: ~18-22k EUR (netto)
- Zeitraum: 4-5 Wochen

---

### 2. anfrage-dokumentenverarbeitung.json
**KI-Dokumentenverarbeitung (Enterprise, 50-80k EUR)**

- Unternehmen: Bayerische Logistik Gruppe
- Use-Case: OCR + Bedrock + SAP-Integration für 4.000 Rechnungen/Monat
- Budget: 50.000 - 80.000 EUR (Pilot + Rollout)
- Timeline: Pilot Q2 2026, Rollout Q4 2026

**Test:**
```bash
curl -X POST http://localhost:5680/webhook/quote-generation \
  -H "Content-Type: application/json" \
  -d @demo-data/anfrage-dokumentenverarbeitung.json | jq .
```

**Erwartetes Output:**
- Angebotsnummer: ANG-2026-XXXX
- Leistungen: ~5-6 Positionen
- Gesamtpreis: ~48-65k EUR (netto)
- Zeitraum: 8-12 Wochen (Pilot + Rollout)

---

### 3. anfrage-datenanalyse.json
**KI-Datenanalyse (Mittelstand, 20-35k EUR)**

- Unternehmen: Musterfirma GmbH (B2B-Handel)
- Use-Case: Churn-Prediction, Demand Forecasting mit Snowflake + Dashboard
- Budget: 20.000 - 35.000 EUR
- Timeline: Start April 2026

**Test:**
```bash
curl -X POST http://localhost:5680/webhook/quote-generation \
  -H "Content-Type: application/json" \
  -d @demo-data/anfrage-datenanalyse.json | jq .
```

**Erwartetes Output:**
- Angebotsnummer: ANG-2026-XXXX
- Leistungen: ~4-5 Positionen
- Gesamtpreis: ~20-28k EUR (netto)
- Zeitraum: 5-7 Wochen

---

## Webhook-Payload Format

Alle Anfragen folgen diesem Schema:

```json
{
  "firma": "string - Firmenname (required)",
  "kontakt": {
    "name": "string - Ansprechpartner",
    "email": "string - E-Mail",
    "telefon": "string - Telefonnummer (optional)"
  },
  "projektart": "string - Art des Projekts (required)",
  "anforderungen": "string - Detaillierte Beschreibung (required)",
  "budget": "string - Budget-Rahmen (optional)",
  "zeitrahmen": "string - Zeitrahmen (optional)"
}
```

## Batch-Testing

Alle 3 Demo-Anfragen nacheinander testen:

```bash
#!/bin/bash
for file in anfrage-*.json; do
  echo "Testing: $file"
  curl -X POST http://localhost:5680/webhook/quote-generation \
    -H "Content-Type: application/json" \
    -d @"demo-data/$file" | jq .
  echo ""
  sleep 2
done
```

## Custom Anfrage erstellen

Kopiere eine der Demo-Anfragen und passe sie an:

```bash
cp demo-data/anfrage-chatbot.json demo-data/custom-anfrage.json
# Bearbeite custom-anfrage.json
curl -X POST http://localhost:5680/webhook/quote-generation \
  -H "Content-Type: application/json" \
  -d @demo-data/custom-anfrage.json | jq .
```

## Fehlerbehebung

### Error: "Pflichtfelder fehlen"
- Stelle sicher, dass `firma`, `projektart`, `anforderungen`, `kontakt` vorhanden sind
- `kontakt` muss `name` und `email` enthalten

### Error: "AWS Bedrock Access Denied"
- AWS Credentials in `.env` korrekt?
- Claude 3.5 Sonnet Model Access in AWS Bedrock aktiviert?
- Regionen-Zugriff (eu-central-1)?

### JSON-Output nicht valide
- Bedrock Response parsen fehlgeschlagen
- Logs ansehen: `make logs | grep error`
- Bedrock Model konfiguration überprüfen

## Performance-Erwartungen

| Operation | Dauer |
|-----------|-------|
| Webhook → Validation | < 500ms |
| AWS Bedrock Inference | 3-8 Sekunden |
| JSON Parsing | < 500ms |
| Gesamt Response Time | 4-10 Sekunden |

## Realistische Szenarien erweitern

Um weitere Szenarien zu unterstützen, erstelle neue JSON-Dateien:

- Cloud-Migration
- RAG-Chatbot-Implementierung
- E-Mail-Klassifikation
- Predictive Maintenance
- Contract Review Automation
- Etc.

Jede Demo-Anfrage kann dann entsprechend detaillierte, fachlich fundierte Angebote erzeugen.
