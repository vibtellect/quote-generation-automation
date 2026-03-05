# Repository Structure - Automatisierte Angebotserstellung mit KI

Complete GitHub repository for `vibtellect/quote-generation-automation`.

**Location:** `/sessions/laughing-fervent-fermat/github-repos/quote-generation-automation/`

---

## Verzeichnisbaum

```
quote-generation-automation/
│
├── 📄 README.md                          # Hauptdokumentation (Deutsch)
├── 📄 CONTRIBUTING.md                    # Beitrag-Richtlinien
├── 📄 SECURITY.md                        # Sicherheits-Policy
├── 📄 LICENSE                            # MIT License (2026 Vitalij Bojatschkin)
├── 📄 REPOSITORY_STRUCTURE.md            # Dieses Dokument
│
├── ⚙️ Makefile                           # Automation Targets (setup, up, down, smoke, logs, import, test-*)
├── 📝 docker-compose.yml                 # n8n 1.76.1 + Volumes + Health Checks
├── 📋 .env.example                       # Template für Umgebungsvariablen
├── 🚫 .gitignore                         # Git-Ignorier-Muster (Secrets, Logs, etc.)
│
├── 📁 .github/
│   ├── workflows/
│   │   └── ci.yml                        # GitHub Actions CI (JSON validation, Docker build, secret scan)
│   └── ISSUE_TEMPLATE/
│       ├── bug_report.md                 # Bug Report Template
│       └── feature_request.md            # Feature Request Template
│
├── 📁 workflows/                         # n8n Workflows (JSON)
│   └── quote-generation.json             # Hauptworkflow (Webhook → Bedrock → JSON)
│                                         # Knoten: Webhook, Validation, Bedrock LLM, Response
│
├── 📁 prompts/                           # System Prompts für Claude
│   ├── quote-writer.txt                  # Spezialisierter Prompt für Angebotserstellung
│   │                                     # - Format-Spezifikation
│   │                                     # - Projekt-Typ Effort Mapping
│   │                                     # - Beispiele (Input/Output)
│   │                                     # - Validierungsregeln
│   └── README.md                         # Dokumentation für Prompt-Anpassung
│
├── 📁 templates/                         # HTML/PDF Templates
│   ├── angebot-template.html             # HTML-Template für Angebots-PDF
│   │                                     # - Responsive Design
│   │                                     # - Print-optimiert
│   │                                     # - CSS Variables für Anpassung
│   └── README.md                         # Dokumentation zu Template-Verwendung
│
├── 📁 demo-data/                         # Demo-Anfragen (JSON)
│   ├── anfrage-chatbot.json              # KI-Chatbot für E-Commerce (SMB, 15-25k)
│   ├── anfrage-dokumentenverarbeitung.json  # OCR + Bedrock + SAP (Enterprise, 50-80k)
│   ├── anfrage-datenanalyse.json         # Snowflake Analytics (Mittelstand, 20-35k)
│   ├── anfrage-hr-automatisierung.json   # HR-Recruiting Automation
│   ├── anfrage-predictive-maintenance.json # IoT Predictive Maintenance
│   └── README.md                         # Demo-Anfragen Dokumentation
│
└── 📁 iam/                               # AWS IAM Policy
    ├── n8n-automation-policy.json        # Komplette IAM Policy
    │                                     # - Bedrock: InvokeModel
    │                                     # - S3: GetObject, PutObject
    │                                     # - Lambda: InvokeFunction
    │                                     # - Textract, SES, SQS, SNS, Logs
    │                                     # - Explizite Denies für Destruktives
    └── README.md                         # IAM Setup & Best Practices
```

---

## Datei-Übersicht

### Root Level Files

| Datei | Größe | Zweck |
|-------|-------|-------|
| `README.md` | ~8KB | Hauptdokumentation, Quickstart, API-Doku |
| `Makefile` | ~3KB | 8 Targets für Automation |
| `docker-compose.yml` | ~2KB | n8n Service Definition |
| `.env.example` | ~1KB | Template für AWS/SMTP Credentials |
| `.gitignore` | ~1.5KB | Secrets, Logs, Dependencies ignorieren |
| `CONTRIBUTING.md` | ~5KB | Beitrag-Richtlinien |
| `SECURITY.md` | ~6KB | Sicherheits-Policy, Best Practices |
| `LICENSE` | ~0.5KB | MIT License 2026 |

### Configuration & Infrastructure

| Datei | Format | Größe | Dokumentation |
|-------|--------|-------|---|
| `docker-compose.yml` | YAML | ~2KB | Inline + README.md |
| `.env.example` | ENV | ~1KB | Inline Comments |
| `Makefile` | Make | ~3KB | Inline Help Target |
| `.github/workflows/ci.yml` | YAML | ~4KB | GitHub Actions Workflow |

### n8n Workflow

| Datei | Format | Größe | Struktur |
|-------|--------|-------|----------|
| `workflows/quote-generation.json` | JSON | ~50KB | Webhook → Validation → Bedrock → Response |

### Prompts

| Datei | Format | Größe | Zeilen |
|-------|--------|-------|--------|
| `prompts/quote-writer.txt` | TXT | ~8KB | 122 Zeilen |
| `prompts/README.md` | MD | ~6KB | Dokumentation & Anpassungsguides |

### Templates

| Datei | Format | Größe | Komponenten |
|-------|--------|-------|------------|
| `templates/angebot-template.html` | HTML | ~15KB | Header, Leistungen, Summen, Footer |
| `templates/README.md` | MD | ~5KB | Template-Dokumentation |

### Demo Data

| Datei | Projekt-Typ | Budget | Zeilen |
|-------|---|---|---|
| `anfrage-chatbot.json` | KI-Chatbot | 15-25k EUR | ~12 |
| `anfrage-dokumentenverarbeitung.json` | OCR + Bedrock | 50-80k EUR | ~12 |
| `anfrage-datenanalyse.json` | Analytics | 20-35k EUR | ~12 |
| `anfrage-hr-automatisierung.json` | HR Tech | n/a | ~12 |
| `anfrage-predictive-maintenance.json` | IoT + ML | n/a | ~12 |
| `demo-data/README.md` | MD | ~8KB | Dokumentation |

### IAM

| Datei | Format | Größe | Statements |
|-------|--------|-------|-----------|
| `iam/n8n-automation-policy.json` | JSON | ~6KB | 13 Policy Statements |
| `iam/README.md` | MD | ~8KB | Setup & Best Practices |

---

## Makefile Targets

```bash
make help            # Alle Targets anzeigen
make setup           # .env aus .env.example erstellen
make up              # Docker Compose starten
make down            # Container stoppen
make logs            # Live-Logs folgen
make smoke           # Health Check (n8n erreichbar?)
make import          # Workflow-Import Vorbereitung
make test-chatbot    # Test: KI-Chatbot Anfrage
make test-document   # Test: Dokumentenverarbeitung
make test-analytics  # Test: Datenanalyse
make ps              # Container-Status
make restart         # down + up
make clean           # down + Volume löschen
make version         # n8n & Docker Versionen
make readme          # README anzeigen
make docs            # Dokumentation Übersicht
```

---

## Webhook API

```
POST /webhook/quote-generation
Content-Type: application/json
```

**Pflichtfelder:**
- `firma` (string)
- `projektart` (string)
- `anforderungen` (string)
- `kontakt.name` (string)
- `kontakt.email` (string)

**Optional:**
- `kontakt.telefon`
- `budget`
- `zeitrahmen`

**Response:** Strukturiertes Angebots-JSON mit:
- Angebotsnummer (ANG-{YYYY}-{ID})
- Leistungen (Array mit Titel, Beschreibung, Tage, Tagessatz)
- Preise (Netto, MwSt, Brutto)
- Zeitraum, Zahlungsbedingungen

---

## Docker Image & Services

```yaml
Service: n8n
Image: n8nio/n8n:1.76.1
Port: 5680 (external) → 5678 (internal)
Volumes:
  - n8n_data: /home/node/.n8n (persistiert)
  - workflows/: /workflows (read-only)
  - templates/: /templates (read-only)
  - prompts/: /prompts (read-only)
Network: automation-network (bridge)
Health Check: curl http://localhost:5678/health
```

---

## AWS Services Integration

| Service | Aktion | Konfiguration |
|---------|--------|---|
| **Bedrock** | InvokeModel | Region: eu-central-1, Model: claude-3-5-sonnet |
| **S3** | Optional: GetObject, PutObject | Bucket: bojatschkin-*, n8n-demo-* |
| **Lambda** | Optional: InvokeFunction | PDF-Generierung, Custom Logic |
| **SES/SMTP** | Optional: SendEmail | E-Mail-Versand |
| **Textract** | Optional: AnalyzeDocument | OCR für Dokumente |

**IAM Policy:** `iam/n8n-automation-policy.json` (13 Statements, mit expliziten Denies)

---

## GitHub Actions Workflows

**Datei:** `.github/workflows/ci.yml`

**Trigger:** push (main/develop), pull_request

**Jobs:**

1. **validate**
   - JSON Syntax prüfen (demo-data, IAM Policy)
   - Markdown validieren
   - Secrets scannen
   - docker-compose.yml validieren

2. **docker** (nur auf main)
   - Docker Image bauen

3. **test-webhook** (nur auf PR)
   - JSON Schema Validation
   - Pflichtfelder prüfen

4. **lint**
   - Makefile Syntax
   - Hardcoded Secrets suchen

5. **notify**
   - Status zusammenfassen

---

## Größe & Performance

| Metrisch | Wert |
|---|---|
| Repository Size | ~250 KB |
| Workflow File | ~50 KB |
| Demo Data Total | ~60 KB |
| Docker Image | ~500 MB (n8n base) |
| Container Memory (running) | 1-2 GB |
| Webhook Response Time | 4-10 Sekunden |

---

## Dependencies

**Externe Abhängigkeiten:**

- Docker & Docker Compose (v23+)
- AWS Bedrock Access (Claude 3.5 Sonnet)
- AWS IAM User mit n8n-automation-policy
- n8n 1.76.1 (via Docker Image)
- curl / Postman (für Webhook-Tests)

**Keine Node Dependencies** (n8n läuft im Docker Image)

---

## Sicherheit

**Secrets:** 
- ✅ `.env` in `.gitignore` (nicht im Repo)
- ✅ `.env.example` mit nur Placeholders
- ✅ `.github/workflows/ci.yml` scannt auf Secrets
- ✅ IAM Policy mit expliziten Denies

**SSL/TLS:**
- Docker Compose: HTTP (Development)
- Production: Reverse Proxy mit HTTPS empfohlen

**Authentifizierung:**
- n8n: Standardmäßig keine Auth (Development)
- Production: Basic Auth oder OAuth aktivieren

Siehe: `SECURITY.md`

---

## Deployment Strategien

### 1. Local Development
```bash
make setup
make up
# Öffne http://localhost:5680
```

### 2. Docker Compose (Single Server)
```bash
docker compose -f docker-compose.yml up -d
```

### 3. Kubernetes (Future)
```bash
# K8s Manifest generieren möglich
# Nicht in aktueller Version enthalten
```

### 4. AWS (CDK / CloudFormation)
Siehe: https://bojatschkin.de (Kontakt für Implementation)

---

## Lizenz & Copyright

**MIT License** - See `LICENSE`

Copyright © 2026 Vitalij Bojatschkin / BOJATSCHKIN LTD

Verwendbar für:
- ✅ Kommerziell
- ✅ Privat
- ✅ Modifizierungen
- ✅ Distribution

Bedingung:
- ✅ Lizenztext mitgeben

---

## Links & Ressourcen

| Ressource | URL |
|-----------|-----|
| Website | https://bojatschkin.de |
| Blog Post | https://bojatschkin.de/blog/ki-angebotserstellung |
| n8n Docs | https://docs.n8n.io |
| AWS Bedrock | https://docs.aws.amazon.com/bedrock/ |
| Claude Docs | https://www.anthropic.com/claude |
| GitHub Issues | https://github.com/vibtellect/quote-generation-automation/issues |
| GitHub Discussions | https://github.com/vibtellect/quote-generation-automation/discussions |

---

## Roadmap & Future Features

- [ ] Multi-Language Support (EN, FR, IT)
- [ ] PDF Auto-Generation (wkhtmltopdf)
- [ ] E-Mail Auto-Sending (SMTP Integration)
- [ ] CRM Integration (HubSpot, Pipedrive)
- [ ] Approval Workflow für Angebote
- [ ] Angebots-Versionierung & Archivierung
- [ ] Analytics Dashboard (Quote Generation Metrics)
- [ ] Custom AI Model Fine-Tuning
- [ ] Kubernetes Deployment
- [ ] Mobile-Friendly Quote Preview

---

**Last Updated:** 2026-03-05
**Repository:** https://github.com/vibtellect/quote-generation-automation
**Maintainer:** Vitalij Bojatschkin (https://bojatschkin.de)
