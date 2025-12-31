PRODUCT ?= prodotto-alpha
VERSION ?= v1.2.0-local

.PHONY: help build clean docker-build force-clean

help:
	@echo "🛠️  Gestione Release Notes (Linux/WSL)"
	@echo "Comandi disponibili:"
	@echo "  make build                     # Compila il prodotto di default (richiede pandoc locale)"
	@echo "  make docker-build              # Compila usando Docker (non richiede pandoc locale)"
	@echo "  make build PRODUCT=xyz VERSION=1.2.3   # Compila una versione specifica"
	@echo "  make force-clean            # Rimuove la cartella public con sudo (forza pulizia)"

build:
	@chmod +x scripts/convert.sh
	./scripts/convert.sh "$(PRODUCT)" "$(VERSION)"

docker-build:
	@echo "🐳 Building with Docker..."
	docker run --rm -u "$$(id -u):$$(id -g)" -v "$(CURDIR):/data" -w /data --entrypoint /bin/sh pandoc/core scripts/convert.sh "$(PRODUCT)" "$(VERSION)"

clean:
	rm -rf public/

force-clean:
	@echo "⚠️  Force cleaning (requires sudo)"
	sudo rm -rf public/
