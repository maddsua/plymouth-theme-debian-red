# Theme

A slightly updated and focused version of [itotm's theme](https://github.com/itotm/plymouth-themes).

Changes:

- Updated mode texts (reboot, update, etc)
- Less visual clutter (removed unnecessary keyboard indicators)
- Updated prompt position

## Installing

Kinda the whole point of this repo is to have a single .deb package that you could just install. 

Head to [Releases](https://github.com/maddsua/plymouth-theme-debian-red/releases/latest) and grab the package file there. You know what to do next.

For those who want to build it themselves there is a makefile available.

```sh
make build
```

Now, enabling the theme requires a few more steps:

### 1. Set it as the default theme

Use `plymouth-set-default-theme` to do just that:

```bash
sudo plymouth-set-default-theme debian-red
```

### 2. Update your initramfs

This one is self explanatory:

```bash
sudo update-initramfs -u
```

### 3. Make sure you have `splash` enabled in kernel cmdline

#### With GRUB

**3.1.** Make sure that the line `GRUB_CMDLINE_LINUX_DEFAULT` contains following values: `quiet splash`.

Example:

```conf
GRUB_DEFAULT=0
GRUB_TIMEOUT=0
GRUB_CMDLINE_LINUX_DEFAULT="ro quiet splash"
```

**3.2.** Update grub config by running:
```sh
sudo uptage-grub
````

#### With systemd-boot

**3.1.** Update `/etc/kernel/cmdline` to include following values: `quiet splash`.

Example:

```conf
ro quiet splash pci=noaer
```

**3.2.** Update bootloader by running:
```sh
sudo bootctl install
```


### 4. Reboot

Rebooting machine should display the new splash screen right after inital bootloader (grub or systemd-boot) is done. Enjoy!

### Screenshots

<img src="previews/main.png" />
<img src="previews/luks_unlock.png" />
