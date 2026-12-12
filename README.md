<p align="center"><img src="assets/icon.png" width="160" alt="CompuCoffee icon: a cup of coffee"></p>
<h1 align="center">CompuCoffee</h1>
<p align="center">Keeps your computer awake while the window is open.</p>

Open it before a long download, build or Claude Code run. Your screen stays on and the computer won't fall asleep from sitting idle. Click **Stop Keep-Awake** to go back to normal.

## Download

- **macOS:** [CompuCoffee-macOS.zip](https://github.com/lienpolansky/CompuCoffee/releases/latest/download/CompuCoffee-macOS.zip)
- **Windows:** [CompuCoffee-Windows.exe](https://github.com/lienpolansky/CompuCoffee/releases/latest/download/CompuCoffee-Windows.exe)
- **Linux (Debian, Ubuntu, Mint):** [CompuCoffee-Linux.deb](https://github.com/lienpolansky/CompuCoffee/releases/latest/download/CompuCoffee-Linux.deb)
- **Linux (everything else):** [CompuCoffee-Linux.tar.gz](https://github.com/lienpolansky/CompuCoffee/releases/latest/download/CompuCoffee-Linux.tar.gz)

## First launch

The apps aren't signed with a paid developer certificate, so macOS and Windows warn you the first time.

**macOS:** Unzip it and drag CompuCoffee to Applications. Open it and dismiss the warning, then go to System Settings > Privacy & Security and click **Open Anyway**.

**Windows:** Run the exe. If SmartScreen appears, click **More info**, then **Run anyway**. There is nothing to install.

**Linux:** Install the .deb with `sudo apt install ./CompuCoffee-Linux.deb`. For the tarball, unpack it and run `./install.sh`, which installs for your user only. It needs Python 3 with GTK 3, and tells you the package names if they're missing. If your desktop can't keep the screen on, the window says so.

Closing a laptop lid can still put it to sleep.

## How it works

Each version asks the operating system to stay awake and withdraws the request when it closes.

- **macOS:** the built-in `caffeinate` command
- **Windows:** `SetThreadExecutionState`
- **Linux:** the `org.freedesktop.ScreenSaver` and `systemd-logind` inhibitors

## Build

Run `macos/build.sh` on a Mac, `windows/build.ps1` on Windows, or `linux/build.sh` on Debian or Ubuntu. Output goes to `dist/`. Pushing a `v*` tag builds all three and publishes a release.
