# 📦 Release Notes Monorepo

Sistema centralizzato per la generazione e pubblicazione di release notes automatizzate.

## 📂 Struttura del Progetto

```
/
├── .gitlab-ci.yml          # Pipeline CI/CD di GitLab
├── assets/                 # Risorse condivise (CSS, Loghi)
├── scripts/                # Script di utilità (generazione HTML)
└── products/               # Cartelle specifiche per prodotto
    ├── prodotto-alpha/     # Nome del prodotto (deve coincidere col tag)
    │   └── changelog.md    # File Markdown delle note di rilascio
    └── prodotto-beta/
        └── changelog.md
```

## 🚀 Come rilasciare una nuova versione

Il flusso è guidato interamente dai **Git Tags**. Non serve lanciare pipeline manualmente.

1.  **Modifica il Changelog**:
    Aggiorna il file `changelog.md` nella cartella del prodotto desiderato (es. `products/prodotto-alpha/changelog.md`).

2.  **Commit & Push**:
    Salva le modifiche sul branch `main`.

3.  **Crea un Tag**:
    Il tag **DEVE** seguire questo formato rigoroso:
    `nome-cartella-prodotto/versione`

    Esempi validi:
    *   `prodotto-alpha/v1.0.1`
    *   `prodotto-beta/v2.3.0-qa`

    Comando git:
    ```bash
    git tag prodotto-alpha/v1.2.0-qa
    git push origin prodotto-alpha/v1.2.0-qa
    ```

4.  **Automazione**:
    La creazione del tag scatena la pipeline GitLab che:
    *   Identifica il prodotto (`prodotto-alpha`).
    *   Converte il markdown in HTML usando `pandoc` e lo stile in `assets/style.css`.
    *   Pubblica il risultato su JFrog nella path corrispondente.

## 🛠 Setup Locale (Per testare)

Puoi generare le release note in locale in due modi: usando **Docker** (consigliato) o installando i tool necessari sul tuo PC.

### 🐳 Opzione 1: Con Docker (Nessuna installazione richiesta)

Requisito: Docker installato e attivo.

```bash
# Esegui la build usando Docker
make docker-build
```

Per versioni personalizzate:
```bash
make docker-build PRODUCT=prodotto-alpha VERSION=v1.0.0-docker-test
```

### 💻 Opzione 2: Installazione Manuale

Prerequisiti: [Pandoc](https://pandoc.org/) installato.

Per testare la generazione in locale:

```bash
# Permessi di esecuzione
chmod +x scripts/convert.sh

# Esegui lo script simulando i parametri
./scripts/convert.sh prodotto-alpha v1.0.0-local-test
```

Troverai il file generato in `public/prodotto-alpha/v1.0.0-local-test/index.html`.
