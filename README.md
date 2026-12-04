<p align="center">
  <img src="https://raw.githubusercontent.com/nebocamin/schulze-vote/main/public/logo.svg" alt="Logo" width="96" height="96">
</p>

# Schulze-Abstimmung for YunoHost

[YunoHost](https://yunohost.org) package for [Schulze-Abstimmung](https://github.com/nebocamin/schulze-vote): let a team rank options on their phones and find a fair winner using the [Schulze method](https://en.wikipedia.org/wiki/Schulze_method).

*Deutsch: siehe unten.*

<p align="center">
  <img src="doc/screenshots/lobby.png" alt="Lobby with QR code" width="220">
  <img src="doc/screenshots/voting.png" alt="Ranking options" width="220">
  <img src="doc/screenshots/result.png" alt="Result" width="220">
</p>

**Shipped version:** 1.1.1~ynh2

## Installation

From the command line of your YunoHost server:

```sh
sudo yunohost app install https://github.com/nebocamin/schulze-vote_ynh
```

Or in the webadmin: *Applications → Install → (scroll down) Install a custom app* and enter
`https://github.com/nebocamin/schulze-vote_ynh`.

You will be asked for a domain and a path (default `/abstimmung`). Keep the access permission at **visitors**, because participants join via QR code without a YunoHost account.

### Upgrade

```sh
sudo yunohost app upgrade schulze-vote -u https://github.com/nebocamin/schulze-vote_ynh
```

## Overview

- Create a vote with 2–20 options, others join by QR code or link
- Everybody ranks the options (ties allowed) and can change their vote until the end
- Live status of who joined and who voted
- Transparent result: winner, full ranking, pairwise matrix, strongest paths, anonymous ballots

More details in [doc/DESCRIPTION.md](doc/DESCRIPTION.md) and [doc/ADMIN.md](doc/ADMIN.md).

---

## Deutsch

YunoHost-Paket für die [Schulze-Abstimmung](https://github.com/nebocamin/schulze-vote): Team-Abstimmungen per Handy mit QR-Code-Beitritt, fair ausgewertet nach der Schulze-Methode.

**Installieren** auf der Kommandozeile des YunoHost-Servers:

```sh
sudo yunohost app install https://github.com/nebocamin/schulze-vote_ynh
```

Oder in der Weboberfläche: *Applikationen → Installieren → (ganz unten) Eigene App installieren* und
`https://github.com/nebocamin/schulze-vote_ynh` eingeben.

Abgefragt werden Domain und Pfad (Standard: `/abstimmung`). Die Berechtigung bitte auf **visitors** (Besucher) lassen, denn Teilnehmende treten per QR-Code ohne YunoHost-Konto bei.

**Aktualisieren:**

```sh
sudo yunohost app upgrade schulze-vote -u https://github.com/nebocamin/schulze-vote_ynh
```

Mehr in [doc/DESCRIPTION_de.md](doc/DESCRIPTION_de.md) und [doc/ADMIN_de.md](doc/ADMIN_de.md).

## License

The package is licensed under the [AGPL-3.0](LICENSE), like the app itself.
