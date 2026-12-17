# devuan-auto

A preseed file, `iso/preseed/preseed.cfg`, that answers most of the Devuan Excalibur installer's questions.

The installer still asks for:

- a password for the user, `dao`
- the disk, if there is more than one, and whether to erase it
- a passphrase to encrypt the disk
- the desktop: choose Xfce
- the disk to start from, on computers with BIOS

**Back up first: everything on the disk you choose is erased.** Unplug other disks you want to keep.

The [workstation](https://github.com/Waywyrd/workstation) repository sets up the rest. After the first login:

```sh
sudo apt update && sudo apt install -y git gh && gh auth login && gh repo clone Waywyrd/workstation && workstation/bootstrap.sh
```

Then restart.
