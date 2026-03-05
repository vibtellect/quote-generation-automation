# HTML Templates für Angebots-Generierung

Dieses Verzeichnis enthält HTML Templates zur Umwandlung von Angebots-JSON in druckbare PDF/HTML-Formate.

## Datei: angebot-template.html

HTML-Template für die Angebots-Ausgabe, das mit Angebots-JSON-Daten gefüllt wird.

### Verwendung

```javascript
// In n8n Node (Code/Script):
const json = $input.first().json;  // Angebots-JSON
const html = `<html>...${json.angebotsnummer}...</html>`;
```

### Struktur

Template beinhaltet:

1. **Header**
   - Firmenlogo
   - Firmenname & Kontakt
   - Angebotsnummer
   - Gültigkeitsdatum

2. **Projekt-Info**
   - Kunde
   - Ansprechpartner
   - Projektbeschreibung

3. **Leistungen (Table)**
   - Titel
   - Beschreibung
   - Tage
   - Tagessatz
   - Gesamtpreis

4. **Summen**
   - Netto
   - MwSt
   - Brutto

5. **Bedingungen**
   - Zeitraum
   - Zahlungsbedingungen
   - Anmerkungen

6. **Footer**
   - Firmendaten
   - Rechtliche Hinweise

### CSS-Klassen

Template nutzt CSS für:
- Responsive Design (Print-optimiert)
- Farbig gekennzeichnete Bereiche
- Tabellen-Styling
- Page Breaks für mehrseitige Angebote

### Variables (Platzhalter)

Template nutzt folgende Placeholder-Formate:

```html
{{angebotsnummer}}
{{datum}}
{{gueltig_bis}}
{{projektbeschreibung}}
{{leistungen}}  <!-- Loop über Array -->
{{gesamtpreis_netto}}
{{mwst}}
{{gesamtpreis_brutto}}
{{zeitraum}}
{{zahlungsbedingungen}}
{{anmerkungen}}
```

## PDF-Generierung (Optional)

### Option 1: wkhtmltopdf (Docker)

```dockerfile
FROM n8nio/n8n:1.76.1
RUN apt-get update && apt-get install -y wkhtmltopdf
```

```javascript
// In n8n: HTML → PDF
const spawn = require('child_process').spawn;
const child = spawn('wkhtmltopdf', ['--quiet', '/dev/stdin', '/tmp/out.pdf']);
```

### Option 2: Puppeteer (Node.js)

```javascript
const puppeteer = require('puppeteer');
const browser = await puppeteer.launch();
const page = await browser.newPage();
await page.setContent(htmlContent);
await page.pdf({ path: 'output.pdf' });
```

### Option 3: External Service

```bash
# Pdfshift API (0.01-0.05 EUR pro PDF)
curl https://api.pdfshift.io/v3/convert/pdf \
  -F 'source=<html>' \
  -H 'Authorization: Basic API_KEY'
```

## Anpassung für deine Firma

1. **Logo anpassen:** `<img src="{COMPANY_LOGO_URL}">`
2. **Firmenname:** `{COMPANY_NAME}`
3. **Kontakt:** `{COMPANY_EMAIL}`, `{COMPANY_PHONE}`, `{COMPANY_ADDRESS}`
4. **Farben:** CSS Variables anpassen
5. **Schriftarten:** Web Fonts oder System Fonts

## Mehrsprachigkeit

Current: Deutsch (de_DE)

Für Englisch: Kopie `angebot-template.html` → `quote-template.en.html` mit englischen Labels.

## Testing

1. **Manuell im Browser:**
   ```bash
   # HTML lokal öffnen
   open templates/angebot-template.html
   ```

2. **In n8n:**
   - n8n UI öffnen
   - Workflow test
   - HTTP Response Node nutzen mit HTML Content-Type

3. **PDF Preview:**
   - Browser Print (Ctrl+P)
   - "Als PDF speichern"

## Fehlersuche

### Template-Variablen werden nicht ersetzt

Check in n8n Node:
```javascript
// FALSCH
const html = `<html>${json.angebotsnummer}</html>`;

// RICHTIG (wenn handlebars/ejs)
const ejs = require('ejs');
const html = ejs.render(template, json);
```

### Schriftarten laden nicht

- Web Fonts in Print möglich? → System Fonts verwenden
- CSS: `@media print` für Print-Optimierungen

### Page Breaks funktionieren nicht

CSS für PDF:
```css
.page-break { page-break-after: always; }
```

## Best Practices

1. **Print-Optimiert:** Template mit `@media print` testen
2. **Responsive:** auch auf Mobile korrekt aussehen
3. **Performance:** Bilder komprimieren (Logo)
4. **Accessibility:** Alt-Text für Bilder, semantisches HTML
5. **Einheitlichkeit:** Font, Farben, Spacing konsistent halten

## Zukünftige Verbesserungen

- [ ] Multi-Language Support (EN, FR, IT)
- [ ] Branding Varianten (Hell/Dunkel)
- [ ] Signature Field für PDF
- [ ] QR-Code mit Angebots-Link
- [ ] Dynamische Leistungs-Tabellen-Styles
- [ ] SEPA-Zahlung QR-Code

---

Weitere Info: [Hauptdokumentation](../README.md)
