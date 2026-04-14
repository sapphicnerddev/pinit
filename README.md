# pinit

`pinit` is the init system for [Prism](https://github.com/sapphicnerddev/prism) — it's the first process the kernel hands control to (PID 1), and its job is to bring up services in the right order and handle basic housekeeping before handing the system off to the user.

It's intentionally minimal. No socket activation, no journaling, no D-Bus. Just a dependency-ordered service runner and a zombie reaper.

## Services

Service definitions live in `/etc/pservices/` as plain text key-value files:

```
# this is a comment!
name = getty
exec = /sbin/agetty tty1 linux
after = fsck
oneshot = false
```

`after` declares a dependency by name. `oneshot = true` marks services that are expected to run and exit rather than stay alive.

## Building

```sh
make ARCH=<target>
```

Supported `ARCH` values mirror Prism's own build targets.

## License

MIT — see `LICENSE`.
