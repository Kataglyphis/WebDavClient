<!-- Aus privacy.toml gebaut. Dort ändern, dann privacy_facts.py --write aus ANTfrastructure starten. -->

# Datenschutzerklärung für WebDavClient

Für das Python-Paket. Stand: 2. Januar 2027. [English](PRIVACY.md)

**Kurz gesagt:** WebDavClient verbindet sich nur mit dem Server, den du angibst. Mir wird nichts gesendet, und es gibt keinen Nutzungsbericht.

Verantwortlich: Jonas Heinle, [contact@jonasheinle.de](mailto:contact@jonasheinle.de)

## Womit es arbeitet

| Daten | Was damit geschieht |
| --- | --- |
| Dein Benutzername und dein Passwort | Gehen mit jeder Anfrage an den Server, den du angibst, und werden nicht gespeichert. Nutze eine Adresse mit `https://`: Bei `http://` können andere auf dem Weg sie mitlesen. |
| Dateien, die du herunterlädst | Liegen in dem Ordner, den du angibst. |
| Ein Protokoll | Die Adressen und Dateinamen, die es liest, in `logs/downloadMd_s.log` unter dem Ordner, in dem du es startest. Nie das Passwort, und es wird nie gesendet. |

## Verbindungen zu anderen Firmen

Es gibt keine Verbindung zu anderen Firmen.

## Deine Daten löschen

Lösche den Ordner, in den du heruntergeladen hast, und das Protokoll.

## Deine Rechte

Ich bekomme von dem Programm keine Daten. Deshalb habe ich keine, die ich zeigen, berichtigen oder
löschen könnte. Wenn du mir schreibst, nutze ich deine Nachricht nur für die Antwort. Bei Fragen,
oder wenn hier etwas nicht stimmt, schreib an die Adresse oben. Du kannst dich auch bei einer
Datenschutzbehörde beschweren.

## Änderungen

Eine neue Fassung dieser Seite ersetzt diese. Der
[Verlauf](https://github.com/Kataglyphis/WebDavClient/commits/develop/PRIVACY.de.md) zeigt jede Änderung.
