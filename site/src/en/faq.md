# Frequently asked questions

## General

### Does it need root?

No. DroidServer is a regular Android app; it runs on Android 8.0 and later.

### Where is my data?

On your phone. Records, files, user accounts, logs and backups stay on the phone; the developer collects no data. Data
only goes to the places you choose, through features you turn on (for example cloud backup or an AI provider). Details
are in the [privacy policy](privacy.html).

### Does it work without internet?

Yes. The server serves devices on the same Wi-Fi without an internet connection. For access from the internet you can
turn on a Cloudflare tunnel, Tailscale or direct access with a domain name, alone or together (**Server › Access and
security › Access routes**).

### What happens if the phone turns off?

Your server and sites are reachable while the phone is on. If the phone turns off or loses its connection, they can't
be reached; with **Settings → Start when the device boots** on, the server starts by itself when the phone comes back on.

### The server stops in the background, what should I do?

Android and some manufacturers stop background apps to save battery. Exempt DroidServer from battery optimization; on
phones such as Xiaomi, Huawei and Oppo, turn on **Autostart** in the app's settings and set its battery setting to "No
restrictions". **Status → Troubleshooter** points out missing settings.

### What do you recommend for battery and heat?

Keep the phone on the charger; if your phone supports it, limit charging to 80% for battery health. Health alerts tell
you when the battery gets hot.

## Purchase and trial (Play version)

### How does the trial work?

The Google Play version can be tried free for 7 days from the first launch. The days left are shown in **Settings →
Google Play → Full version**; you can also buy there before the trial ends.

### What happens when the trial ends?

Your server, sites, API and automations keep running and your data isn't deleted. The app and the web panel become
**read-only**: status, logs and settings are visible, but every button that changes something (save, deploy, install a
component, restore a backup…) opens the purchase screen instead. After a reboot the server doesn't start by itself;
you can start it from the app. Once you buy, everything opens right away.

### Is it a subscription?

No, it's a one-time purchase. The price is shown on Google Play before you buy.

### I switched to a new phone, do I need to pay again?

No. The purchase is tied to your Google account: on a phone set up with the same account, tap **Restore purchase** on
the purchase screen.

### Can I get a refund?

Refunds follow Google Play's refund policy; you can request one through Google Play. A refunded purchase turns the full
version off.

### Does uninstalling and reinstalling renew the trial?

No. The moment the trial started is stored with your Google account.

## Versions

### Where do I get DroidServer?

For now DroidServer is distributed only on [Google Play](https://play.google.com/store/apps/details?id=com.plyg.droidserver); updates and components come from there too. The
companion apps [DroidServer Player](https://github.com/kasimtmc/droidserver-player/releases/latest) , [DroidServer Runner](https://github.com/kasimtmc/droidserver-runner/releases/latest) and [DroidServer Remote](https://github.com/kasimtmc/droidserver-remote/releases/latest) are free and installed from GitHub.

### Why doesn't the Play version send SMS from the SIM or run Docker containers by itself?

Google Play's rules don't let an app send SMS from the SIM automatically or run programs it downloads. Those two jobs
live in DroidServer Runner: once Runner is installed, the SMS and container options appear in DroidServer.

### How do I send codes to my users for free in the Play version?

For SMS from the SIM, install DroidServer Runner (see above). Without Runner, the free, automatic way is Telegram: add
your own bot in Server › Data and API › Users › Settings › **Telegram**; users link their account once, and sign-in codes and notifications go
through this bot. You can also use e-mail codes, an authenticator app (two-step verification) and SMS providers (Netgsm,
İleti Merkezi, Twilio).

## Backups and moving

### How do I move my server to another phone?

On the old phone, take a backup with **Server › Maintenance and developer › Backups › Back up now** and export it; on the new phone load it with
**Restore from file**. For security, secrets aren't included in backups: if you have encrypted fields, also move the
field encryption key and the **Environment and secrets (.env)** file, and re-enter the tunnel, Telegram and AI keys.
Details are in the [How to use](how-to-use.html) guide.

## Support

### I found a problem, how do I report it?

In the app, tap Settings → **Community and feedback** → **Report a bug**: an issue opens on GitHub with the version and
Android details filled in. Or [open an issue](https://github.com/kasimtmc/droidserver-docs/issues/new/choose) on GitHub
yourself; include your phone model, the app version and, if you can, a screenshot of the **Logs** screen.

### Where can I ask a question or share an idea?

On [GitHub Discussions](https://github.com/kasimtmc/droidserver-docs/discussions): setup and usage questions, ideas and your
own setups.
