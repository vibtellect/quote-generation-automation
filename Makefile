.PHONY: setup up down logs smoke import help

# Default target
.DEFAULT_GOAL := help

# ============================================================================
# Help
# ============================================================================
help:
	@echo "Automatisierte Angebotserstellung mit KI - n8n + AWS Bedrock"
	@echo ""
	@echo "Available targets:"
	@echo "  make setup     - .env aus .env.example erstellen"
	@echo "  make up        - Docker Compose starten (Hintergrund)"
	@echo "  make down      - Container stoppen & entfernen"
	@echo "  make logs      - Live-Logs folgen (Ctrl+C zum Beenden)"
	@echo "  make smoke     - Health Check (n8n erreichbar?)"
	@echo "  make import    - Workflow-Import vorbereiten"
	@echo "  make help      - Diese Hilfe anzeigen"
	@echo ""
	@echo "Quickstart:"
	@echo "  1. make setup"
	@echo "  2. Bearbeite .env mit deinen AWS Credentials"
	@echo "  3. make up"
	@echo "  4. make smoke"
	@echo "  5. Browser: http://localhost:5680"
	@echo ""

# ============================================================================
# Setup
# ============================================================================
setup:
	@if [ ! -f .env ]; then \
		cp .env.example .env; \
		echo "✅ .env wurde aus .env.example erstellt."; \
		echo "⚠️  Bitte AWS_ACCESS_KEY_ID und AWS_SECRET_ACCESS_KEY in .env eintragen."; \
		echo "📝 Weitere optionale Variablen: COMPANY_NAME, COMPANY_EMAIL, SMTP_* ..."; \
	else \
		echo "✅ .env existiert bereits. Keine Änderungen."; \
	fi

# ============================================================================
# Docker Compose
# ============================================================================
up:
	@echo "🚀 Starte Docker Container..."
	docker compose up -d
	@echo ""
	@echo "✅ n8n läuft auf http://localhost:5680"
	@echo "📊 Für Live-Logs: make logs"
	@echo "🧪 Für Health Check: make smoke"

down:
	@echo "🛑 Stoppe Docker Container..."
	docker compose down
	@echo "✅ Container entfernt."

logs:
	@echo "📋 Live-Logs von n8n (Ctrl+C zum Beenden)..."
	docker compose logs -f

# ============================================================================
# Health Check / Smoke Test
# ============================================================================
smoke:
	@echo "🧪 Überprüfe n8n Erreichbarkeit auf http://localhost:5680 ..."
	@if curl -fsS http://localhost:5680 > /dev/null 2>&1; then \
		echo "✅ n8n UI ist erreichbar auf http://localhost:5680"; \
		echo ""; \
		echo "Nächste Schritte:"; \
		echo "1. Browser öffnen: http://localhost:5680"; \
		echo "2. Workflows → Import from File"; \
		echo "3. workflows/quote-generation.json auswählen"; \
		echo "4. AWS Bedrock Node konfigurieren"; \
		echo "5. Workflow aktivieren"; \
		echo "6. Test-Anfrage senden:"; \
		echo "   curl -X POST http://localhost:5680/webhook/quote-generation \\"; \
		echo "     -H 'Content-Type: application/json' \\"; \
		echo "     -d @demo-data/anfrage-chatbot.json"; \
	else \
		echo "❌ n8n ist NICHT erreichbar."; \
		echo ""; \
		echo "Debugging:"; \
		echo "1. Container läuft? → make up"; \
		echo "2. Logs ansehen? → make logs"; \
		echo "3. .env korrekt? → cat .env | grep AWS"; \
	fi

# ============================================================================
# Workflow Import (preparation)
# ============================================================================
import:
	@echo "📥 Workflow-Import Vorbereitung..."
	@echo ""
	@echo "Schritt-für-Schritt:"
	@echo "1. Browser öffnen: http://localhost:5680"
	@echo "2. Im Menü auf 'Workflows' klicken"
	@echo "3. 'Import from File' auswählen"
	@echo "4. Datei wählen: workflows/quote-generation.json"
	@echo "5. Workflow wird automatisch importiert"
	@echo "6. Bedrock Node öffnen und AWS Credentials eintragen"
	@echo "7. Workflow mit Play-Button aktivieren"
	@echo ""
	@echo "Danach: make smoke (zum Testen)"

# ============================================================================
# Development / Testing
# ============================================================================
.PHONY: test-chatbot test-document test-analytics

test-chatbot:
	@echo "🧪 Test: KI-Chatbot Anfrage..."
	curl -X POST http://localhost:5680/webhook/quote-generation \
	  -H "Content-Type: application/json" \
	  -d @demo-data/anfrage-chatbot.json | jq .

test-document:
	@echo "🧪 Test: Dokumentenverarbeitung Anfrage..."
	curl -X POST http://localhost:5680/webhook/quote-generation \
	  -H "Content-Type: application/json" \
	  -d @demo-data/anfrage-dokumentenverarbeitung.json | jq .

test-analytics:
	@echo "🧪 Test: Datenanalyse Anfrage..."
	curl -X POST http://localhost:5680/webhook/quote-generation \
	  -H "Content-Type: application/json" \
	  -d @demo-data/anfrage-datenanalyse.json | jq .

# ============================================================================
# Convenience
# ============================================================================
ps:
	docker compose ps

restart: down up
	@echo "✅ Container neu gestartet."

clean: down
	@echo "🗑️  Entferne n8n Daten-Volume..."
	docker volume rm quote-generation-automation_n8n_data || true
	@echo "✅ Clean abgeschlossen."

version:
	@echo "n8n Version in docker-compose.yml:"
	@grep "n8n:" docker-compose.yml -A 1 | grep "image:"
	@echo ""
	@echo "Docker & Docker Compose Versionen:"
	docker --version
	docker compose version

# ============================================================================
# Documentation
# ============================================================================
readme:
	@echo "📖 README.md öffnen..."
	@command -v open >/dev/null 2>&1 && open README.md || cat README.md | less

docs:
	@echo "📚 Dokumentation:"
	@echo "- README.md: Vollständige Dokumentation"
	@echo "- iam/n8n-automation-policy.json: AWS IAM Policy"
	@echo "- prompts/quote-writer.txt: Claude System-Prompt"
	@echo "- templates/angebot-template.html: HTML Template für PDF"
	@echo "- demo-data/: Beispiel-Anfragen"
	@echo ""
	@echo "Weitere Ressourcen:"
	@echo "- n8n Docs: https://docs.n8n.io"
	@echo "- AWS Bedrock: https://docs.aws.amazon.com/bedrock/"
	@echo "- Blog: https://bojatschkin.de/blog/ki-angebotserstellung"
