# Time Assistant – Downloads & Updates

Hier liegen nur die fertigen Versionen von Time Assistant (macOS 14 oder neuer, Intel und Apple Silicon).
Die installierte App holt sich neue Versionen automatisch aus diesem Repo.

## Installation

Terminal öffnen und diese Zeile einfügen:

```sh
curl -fsSL https://raw.githubusercontent.com/NM-MGNFY/time-assistant-releases/main/install.sh | zsh
```

Danach:

1. **Bedienungshilfen** erlauben, wenn macOS fragt (Systemeinstellungen → Datenschutz & Sicherheit → Bedienungshilfen → Time Assistant).
2. In den Einstellungen der App den **eigenen monday-Token** eintragen.

## Updates

Nichts zu tun. Die App prüft beim Start und alle 3 Stunden, ob es eine neue Version gibt.
Sie installiert das Update, sobald gerade keine Zeit läuft und kein Fenster offen ist, und startet sich neu.
Manuell: Einstellungen → Updates → „Nach Updates suchen“.

Den Installationsbefehl oben kann man jederzeit erneut ausführen, um die neueste Version neu zu installieren.
