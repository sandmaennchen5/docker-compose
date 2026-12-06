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

## Zugriff im LAN

Für den Zugriff über `http://172.30.10.20:40504/` auf dem Docker-Host eine `.env` neben der Compose-Datei anlegen oder die Variablen in der Stack-Verwaltung setzen.

```dotenv
SOURCEGIT_BIND_IP=172.30.10.20
SOURCEGIT_PORT=40504
```

Der Docker-Host muss diese IP besitzen und TCP-Port 40504 für die gewünschten Clients freigeben. noVNC hat keine eigene Anmeldung. Zugriff nur aus einem vertrauenswürdigen Netz erlauben. Bei einer separaten Portkonfiguration in der Stack-Verwaltung ist 40504 der Host-Port und 6080 der Container-Port.

Nach dem erneuten Bereitstellen des Stacks die [SourceGit-Oberfläche](http://172.30.10.20:40504/) öffnen. Bei einem älteren Image direkt [vnc.html](http://172.30.10.20:40504/vnc.html?autoconnect=1&resize=scale) aufrufen.

## Dateirechte

`PUID` und `PGID` in der Stack-Verwaltung oder in der `.env` auf die numerischen IDs des gewünschten Benutzers und der Gruppe auf dem Docker-Host setzen. Beide Werte sind standardmäßig `1000`. Die passenden Werte auf dem Host mit `id <benutzer>` ermitteln.

SourceGit läuft unter diesen IDs. Der Container passt bei Bedarf die Eigentümerschaft seiner gespeicherten Einstellungen an. Für den eingebundenen Repository-Ordner gelten die vorhandenen Rechte auf dem Host.
