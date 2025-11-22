# Chapter 7: systemd Integration - Quick Reference 📋

## Essential `systemctl` Commands (for Podman)

**Remember:** On macOS, you must run `podman machine ssh` first! All these commands are run *inside* the Linux VM. The `--user` flag is critical for rootless containers.

### Managing Service Files

**Reload systemd after adding/editing a file:**
```bash
systemctl --user daemon-reload
```

**Enable a service to start at boot:**
```bash
systemctl --user enable <service-name>.service
```
*(Example: `systemctl --user enable container-web-service.service`)*

**Disable a service from starting at boot:**
```bash
systemctl --user disable <service-name>.service
```

### Controlling Services

**Start a service NOW:**
```bash
systemctl --user start <service-name>.service
```

**Stop a service NOW:**
```bash
systemctl --user stop <service-name>.service
```

**Restart a service:**
```bash
systemctl --user restart <service-name>.service
```

**Check the status of a service:**
```bash
systemctl --user status <service-name>.service
```

### Socket Activation Commands

**Enable and start a socket:**
```bash
systemctl --user enable <socket-name>.socket
systemctl --user start <socket-name>.socket
```

**Check socket status:**
```bash
systemctl --user status <socket-name>.socket
```
*(Look for "active (listening)")*

## `podman generate systemd` Command

**Generate a unit file for a container:**
```bash
podman generate systemd --name <container-name>
```

**Generate a unit file that creates a NEW container on start (Recommended!):**
```bash
podman generate systemd --new --name <container-name>
```

**Save the output directly to the correct location:**
```bash
# Create the directory if it doesn't exist
mkdir -p ~/.config/systemd/user/

# Generate and save the file
podman generate systemd --new --name <name> > ~/.config/systemd/user/container-<name>.service
```

## Unit File Cheatsheet (`.service` file)

A typical generated file contains these key lines:

```ini
[Unit]
# Description of the service
Description=Podman container-web-service.service
# When to start (after the network is up)
After=network.target

[Service]
# The command to start the container (creates a new one!)
ExecStart=/usr/bin/podman run --name web-service ...

# The command to stop the container
ExecStop=/usr/bin/podman stop ...

# The command to remove the container after it stops
ExecStopPost=/usr/bin/podman rm ...

# Automatically restart if the container crashes (non-zero exit code)
Restart=on-failure

# Gives the container process a name systemd can track
Environment="PODMAN_SYSTEMD_UNIT=%n"

[Install]
# Tells systemd to start this service at boot for a normal multi-user session
WantedBy=default.target
```

## Unit File Cheatsheet (`.socket` file)

A file for socket activation contains these key lines:

```ini
[Unit]
Description=My App Socket

[Socket]
# The port systemd should listen on
ListenStream=8080

[Install]
# Tells systemd to enable this socket at boot
WantedBy=sockets.target
```
**Important:** The `.socket` file and its corresponding `.service` file must have the same base name (e.g., `myapp.socket` and `myapp.service`).

## Troubleshooting Workflow

**Problem: My service won't start!**

1.  **Check the status for errors:**
    ```bash
    systemctl --user status <service-name>.service
    ```
    Look for red text and error messages.

2.  **Look at the detailed logs (journald):**
    ```bash
    journalctl --user -u <service-name>.service
    ```
    This will show you the output from Podman, including why a container might have failed to start (e.g., "port already in use").

**Problem: I edited the file, but nothing changed!**

-   You forgot to reload systemd!
    ```bash
    systemctl --user daemon-reload
    systemctl --user restart <service-name>.service
    ```

**Problem: My container didn't restart after I stopped it!**

-   You probably used `podman stop`, which is a clean exit (`status=0`). `Restart=on-failure` only triggers on a **crash** (non-zero exit code).
-   To test it, use `podman kill <container-name>`.
