# SourceGit in Docker

Voraussetzung ist Docker mit Linux-Containern und Docker Compose. Das Image verwendet das offizielle Linux-Paket von SourceGit v2026.25 für x64 oder ARM64 und prüft beim Build dessen SHA-256-Prüfsumme.

Im Verzeichnis mit der Compose-Datei ausführen:

```powershell
docker compose pull
docker compose up -d
```

Die Oberfläche über [noVNC im Browser](http://127.0.0.1:6080/vnc.html?autoconnect=1&resize=scale) öffnen. Der Port ist an den lokalen Rechner gebunden. Die Oberfläche hat keine eigene Anmeldung.

Der Ordner `repos` neben der Compose-Datei erscheint in SourceGit als `/workspace`. Änderungen an den dort geöffneten Repositorys werden auf den Host geschrieben. Einstellungen und Git-Konfiguration im Benutzerverzeichnis bleiben im Docker-Volume `sourcegit-home` erhalten.

Mit `docker compose down` lässt sich der Container stoppen.
