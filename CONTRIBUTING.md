# Contributing to Quote Generation Automation

Vielen Dank für dein Interesse an diesem Projekt! Hier sind die Richtlinien zum Beitragen.

## Code of Conduct

Dieses Projekt folgt einem Verhaltenskodex. Wir erwarten respektvolle und inklusive Kommunikation von allen Beteiligten.

---

## Wie du beitragen kannst

### 1. Bug Reports

Hast du einen Bug gefunden?

1. **GitHub Issues** öffnen
2. Titel: Kurze Beschreibung des Problems
3. Beschreibung:
   - Was ist passiert?
   - Was sollte passieren?
   - Reproduktionsschritte
   - n8n Version, Docker Version, OS
   - Logs/Screenshots wenn relevant

**Beispiel:**
```
Title: Webhook returns 500 when kontakt.name is missing

Description:
When sending a quote request without kontakt.name, the webhook
returns a 500 error instead of a proper validation error.

Steps:
1. curl -X POST http://localhost:5680/webhook/quote-generation \
     -H "Content-Type: application/json" \
     -d '{"firma": "Test", "projektart": "test", ...}'
2. Expected: 400 Bad Request with error message
3. Actual: 500 Internal Server Error

Environment:
- n8n: 1.76.1
- Docker: 25.0
- AWS Region: eu-central-1
```

### 2. Feature Requests

Neue Funktionalität gewünscht?

1. **GitHub Discussions** starten (Bereich: Ideas)
2. Beschreibe:
   - Use Case
   - Gewünschtes Verhalten
   - Mögliche Implementierung
   - Alternativen

**Beispiel:**
```
Title: Auto-send quotes via email after generation

Use Case:
After a quote is generated, automatically send it to the
kontakt.email without manual intervention.

Desired Behavior:
- If SMTP_HOST is configured, send email automatically
- If not, just return JSON (current behavior)
- Email template should include quote summary

Possible Implementation:
- Add SMTP node after JSON validation
- Use Email template from templates/
- Return response with email_sent: true/false
```

### 3. Pull Requests

Willst du Code beitragen?

#### Setup für Entwicklung

```bash
# Fork repo & clone
git clone https://github.com/YOUR_USERNAME/quote-generation-automation.git
cd quote-generation-automation

# Create feature branch
git checkout -b feature/my-awesome-feature

# Setup development environment
make setup
make up

# Make your changes
# Test your changes
make smoke
curl ... # test your changes
```

#### Code-Style

- **n8n Workflows:** Export als JSON, nicht UI-Screenshots
- **Dokumentation:** Deutsch (de_DE), sauberes Markdown
- **Commits:** Aussagekräftige Messages auf Deutsch oder Englisch

**Commit Message Format:**
```
feat(workflow): add invoice-extraction demo scenario

- Add new demo-data/anfrage-rechnungsverarbeitung.json
- Update README with invoice use case
- Link to blog post section
```

#### Pull Request Checklist

```markdown
- [ ] Branch ist aktuell mit main
- [ ] Änderungen sind in Commits organisierten
- [ ] Dokumentation aktualisiert
- [ ] Neue Demo-Anfragen in demo-data/ mit README
- [ ] Alle Tests erfolgreich (make smoke + manual testing)
- [ ] Keine .env oder Secrets in Code
- [ ] IAM Policy angepasst (falls neue AWS Services)
```

#### Was nicht akzeptiert wird

- Ungetestete Änderungen
- Secrets in Code oder Commit History
- Großformatige binäre Dateien (PDFs, Bilder)
- Externe Abhängigkeiten ohne vorheriges Diskussion in Issues

---

## Projekt-Struktur für Contributions

### Neue Demo-Anfrage hinzufügen

1. **Datei erstellen:** `demo-data/anfrage-{projektart}.json`

```json
{
  "firma": "Kundenname",
  "kontakt": {
    "name": "Ansprechpartner",
    "email": "email@beispiel.de",
    "telefon": "+49 123 456789"
  },
  "projektart": "Projekttyp",
  "anforderungen": "Detaillierte Anforderungsbeschreibung...",
  "budget": "Budget-Range",
  "zeitrahmen": "Zeitrahmen"
}
```

2. **README aktualisieren:** `demo-data/README.md`
   - Neue Sektion mit Anfrage
   - Use Case beschreiben
   - curl-Beispiel
   - Erwartetes Output

3. **Main README aktualisieren:** Verlinkung hinzufügen

### Prompt anpassen

Falls du den Claude Prompt verbesserst:

1. **Änderung in:** `prompts/quote-writer.txt`
2. **Dokumentation:** Kommentaren hinzufügen
3. **Testing:** Mit alle 3 Demo-Anfragen testen
4. **Changelog:** Update README.md

### Workflow erweitern

Falls du n8n Workflow änderst:

1. **In n8n UI bearbeiten**
2. **Export als JSON:** Workflows → Download → quote-generation.json
3. **Replace:** `workflows/quote-generation.json`
4. **Test:** `make up`, Workflow importieren, `make test-*`
5. **Documentation:** Schritte in README dokumentieren

---

## Dokumentation verbessern

Schreibfehler gefunden? Dokumentation unklar?

1. **Fork & Edit** (direkt auf GitHub möglich)
2. **Seitenleiste:** "Edit" Button
3. **Änderungen machen**
4. **Commit message:** "docs: fix typo in README" oder "docs: clarify IAM setup steps"

---

## Review-Prozess

1. **PR eingereicht**
2. **Automatische Checks:** Linting, Format (falls vorhanden)
3. **Code Review:** Mindestens 1 Maintainer
4. **Feedback:** Suggestions via GitHub Review
5. **Approved:** PR wird gemergt

**Reviewer checken:**
- Ist die Änderung sinnvoll?
- Arbeitet der Code mit aktuellen Versionen?
- Ist Dokumentation aktuell?
- Sicherheit: Keine Credentials freigegeben?

---

## Versionierung & Releases

Folgt dem Semantic Versioning (MAJOR.MINOR.PATCH):

```
MAJOR - Breaking changes (z.B. neue AWS-Anforderungen)
MINOR - New features (z.B. neue Demo-Anfrage)
PATCH - Bug fixes (z.B. Validierung fix)
```

---

## Kommunikation

- **Issues:** Feature Requests & Bug Reports
- **Discussions:** Brainstorming & Fragen
- **PR Comments:** Code Review
- **Blog:** https://bojatschkin.de/blog/ki-angebotserstellung

---

## Deine Privatsphäre

- Commits werden mit deiner GitHub-Identity verknüpft
- PRs sind öffentlich
- keine persönlichen Daten in Code

---

## Fragen?

1. **README & Docs** lesen
2. **GitHub Discussions** starten
3. **Issues durchsuchen** (evtl. schon beantwortet)

---

## Danke!

Vielen Dank für jeden Beitrag, egal wie klein! 🙏

Made with ❤️ by [Vitalij Bojatschkin](https://bojatschkin.de)
