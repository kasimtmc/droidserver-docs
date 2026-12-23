# How to use

This guide is for people setting up DroidServer for the first time: it covers the basic steps from installing the app
to opening your server to the internet. The detailed technical documentation is on the
[documentation repository](https://github.com/kasimtmc/droidserver-docs) on GitHub; the **Help** icon in the app opens the same documents
offline.

## 1. Installing

DroidServer runs on Android 8.0 and later; no root is needed.

- **Google Play:** search for DroidServer on the Play Store and install it. You can try it free for a week from the
  first launch, then continue with a one-time purchase.

So that the server keeps running with the screen off, keep the phone on the charger and on Wi-Fi if you can.

## 2. First launch

After a short introduction comes the **How would you like to start?** page:

- **A ready-made example:** Blog, Shop and orders, Appointment or Task tracking. The wizard opens with the example; when
  you save, collections, access rules, sample records and a simple site are set up for you. This is the quickest way to
  try it out.
- **Start empty (choose a goal):** the **What do you want to do?** page opens (see below).

## 3. What do you want to do?

On this page you choose what you want to do with your server; each goal asks only its own steps. On a first setup the
server's name and port (8080 by default) are asked first.

- **Publish a website:** the static site, access and a summary.
- **API and data for my app:** the database (SQLite or PostgreSQL), collections, users, security, access and a summary.
  REST and GraphQL endpoints are created for each collection automatically; this is where you choose who can read and
  write.
- **Minecraft server**, **Run my own app** and **Move my server** open their own setup flows.
- **Share music, video, files** and **IoT / Home automation** are a guide that opens the related screens in order.
- **All settings:** the whole seven-step wizard (General, Database, Users, Collections, Security, Access, Summary and
  deploy).

In the summary step, **Save and apply** starts the server with the new settings. Later you change every setting in the
**Server** tab: features sit in groups such as Website, Data and API, Media services, and Access and security, and the
search on top searches them all. Each feature is edited on its own screen and applied with the **Save and apply** bar at
the bottom. In this guide, paths are written like **Server › Maintenance and developer › Backups**.

![Wizard, General step](../img/en/wizard-general.jpg)

## 4. Starting the server

Tap **Start** on the **Status** screen. Once the server is running its address appears (for example
`http://192.168.1.20:8080`). You can open this address from a computer or phone on the same Wi-Fi.

The Status screen summarizes the last hour's requests and errors, the battery, running processes and alerts. If
something isn't working, the **Troubleshooter** checks connectivity, access and permissions on one screen and tells you
what to do about each finding.

![Status screen](../img/en/status.jpg)

## 5. Connecting your app

Your app or script connects to the server with an API key:

- **Status → Client access / token** copies the key to the clipboard.
- **Status → Connect (QR)** shows the address and access details as a QR code.

For example, if you have a collection called `todos`, you read its records like this:

```
curl -H "Authorization: Bearer <key>" http://192.168.1.20:8080/api/collections/todos/records
```

To add a record, send JSON to the same address with `POST`. The server describes all its endpoints at
`/api/_openapi.json`; you can also try requests from inside the app with **Server › Data and API › API explorer**.

![API explorer](../img/en/api-explorer.jpg)

## 6. Publishing a site

Put your site's files (`index.html`, CSS, JavaScript, images) in a zip file, turn the site on in **Server › Website ›
Static site** and save, then pick the zip with **Upload zip**. Once the upload finishes the site is live; there's no need
to restart the server. For no-code list and detail pages use **Server › Website › Pages**, and for dashboards with
numbers and charts **Server › Data and API › Dashboards**.

![Static site and zip upload](../img/en/server.jpg)

## 7. The web panel

To manage records, users, logs and settings from a computer's browser:

1. Turn on the panel in **Server › Access and security › Web panel** and tap **Save and apply**.
2. Open `http://<phone-address>:8080/_admin` in the browser.
3. On the phone, tap **Status → Web panel → Create pairing code** and enter the code shown in the panel.

If the panel can also be reached from the internet (a tunnel or a domain name), turn on the authenticator code on the
same screen too.

## 8. Access from the internet

At first the server can only be reached from your home network. In **Server › Access and security › Access routes**
you can turn on these routes; they can also be on together (for example the site through Cloudflare and the game server
through an open port). On the same screen you choose which service opens through which route; settings such as the
port and the tunnel token are in **Route settings**.

- **Cloudflare Tunnel:** the easiest; works on mobile data too, no ports to open on the router. A quick tunnel without
  an account, or a permanent address with your own domain name.
- **Tailscale (only your own devices):** the server isn't exposed to the internet; only your own devices signed in to
  Tailscale can reach it.
- **Direct access (open port):** HTTPS on the phone's internet address; on Wi-Fi a port is opened on the router.

![Options for access from the internet](../img/en/wizard-access.jpg)

Before opening the server to the internet, review your collections' access rules and your API key.

## 9. Components

From the **Components** tab you can install side services such as PostgreSQL, Redis and Cloudflare Tunnel, and runtimes
for your own Node.js, Python or Java apps. **Install and run** downloads the component (from Google Play in the Play
version) and manages it together with the server.

![Components](../img/en/components.jpg)

## 10. Backups

**Server › Maintenance and developer › Backups › Back up now** writes the database, uploaded files, scripts and the site
into a single zip. On the same screen you can turn on scheduled backups and encrypted cloud backup; the **Automatic copy
folder** also writes a copy of each backup to a folder you choose (for example Google Drive).

For security, secrets (passwords, API keys, the tunnel token) aren't included in backups. If you're moving a backup to
another phone, also keep:

- If you have encrypted fields, **Server › Advanced › Database › Field encryption › Copy key**; on the new phone **Enter
  an existing key**.
- **Server › Apps and games › Environment and secrets (.env) › Export**; on the new phone **Import**.
- Re-enter the tunnel, Telegram and AI keys on the new phone.

## 11. Running in the background

Android may stop background apps to save battery. To keep the server running without interruption:

- Exempt DroidServer in **Settings → Battery optimization**.
- On phones such as Xiaomi, Huawei and Oppo, turn on **Autostart** in the app's settings and set its battery setting to
  "No restrictions".
- Turn on **Settings → Start when the device boots** so the server comes back after the phone restarts.

The **Troubleshooter** points out missing Android settings such as battery optimization; check the manufacturer's
autostart setting yourself.

![Troubleshooter](../img/en/troubleshooter.jpg)

## 12. Alerts and remote management

**Server › Messages and notifications › Health alerts**: you get a phone notification, an email or a Telegram message when the disk is
nearly full, errors increase, the battery gets hot or a backup fails. If you set up an admin chat on Telegram, you can
manage the server remotely with the bot's `/status`, `/backup`, `/logs`, `/startserver` and `/stopserver` commands.

## 13. Music, video and games

- **Music:** in Server › Media services › **Music**, pick your music folders and add a music user. Listen at home and over the internet
  with Subsonic-compatible apps such as Symfonium, Tempo or DSub (or with DroidServer Player).
- **Video:** in Server › Media services › **Video**, pick your video folders. Watch in a browser, in Kodi or in
  DroidServer Player; your position is remembered. Turn on **Show on TV** in Server › Media services › **Smart TV
  (DLNA)** and smart TVs find DroidServer over DLNA.
- **Minecraft:** first install Java from Components, then Server › Apps and games › **Minecraft server**. Java players connect
  directly, Bedrock players through Geyser; the world is included in backups.

![Music screen](../img/en/music.jpg)

![Setting up a Minecraft server](../img/en/minecraft.jpg)

## 14. DroidServer Player, Runner and Remote

Three free companion apps are installed from GitHub:

- **[DroidServer Player](https://github.com/kasimtmc/droidserver-player/releases/latest):** a player for DroidServer's music and videos. It runs on Android and Linux, with
  background playback, continue watching and downloads for listening without internet.
- **[DroidServer Runner](https://github.com/kasimtmc/droidserver-runner/releases/latest):** does two things Google Play's rules don't allow the Play app to do: sending SMS from
  the SIM automatically and running Docker images as containers. When Runner is installed, the SMS and container options
  appear in DroidServer; otherwise there is only an info card at the bottom of the Status screen.
- **[DroidServer Remote](https://github.com/kasimtmc/droidserver-remote/releases/latest):** connects to the phone from outside your home over an end-to-end encrypted
  channel. It shows and controls your MQTT devices in My area by section and watches messages live. Cloudflare or
  playit in between cannot read the content. It runs on Android and Linux. On the phone, open Server › IoT / Home automation ›
  **DroidServer Remote**, tap "Create pairing code" and paste the text into "Add server" in Remote; only devices you pair can connect.

![Add app: running as a container in Runner](../img/en/container.jpg)

## Help and support

See the [FAQ](faq.html) for common questions, and
[GitHub Discussions](https://github.com/kasimtmc/droidserver-docs/discussions) for questions and ideas. To report a problem,
tap Settings → **Community and feedback** → **Report a bug** in the app, or
[open an issue](https://github.com/kasimtmc/droidserver-docs/issues/new/choose) on GitHub; if you can, attach a screenshot of
the **Logs** screen.
