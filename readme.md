# Theme

A slightly updated and focused version of [itotm's theme](https://github.com/itotm/plymouth-themes).

Changes:

- Updated mode texts (reboot, update, etc)
- Less visual clutter (removed unnecessary keyboard indicators)
- Updated prompt position

## Installing

Kinda the whole point of this repo is to have a single .deb package that you could just install. 

Head to [Releases](https://github.com/maddsua/plymouth-theme-debian-red/releases/latest) and grab the package file there. You know what to do next.

To actually activate the theme run:

```bash
plymouth-set-default-theme debian-red
```

and then:

```bash
update-initramfs -u
```

### Screenshots

<img src="previews/main.png" />
<img src="previews/luks_unlock.png" />
