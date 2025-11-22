# Chapter 6: Rootless Containers - Quick Reference 📋

## Essential Commands

### Check UID Mapping
```bash
# View how UIDs inside container map to outside
podman run --rm alpine cat /proc/self/uid_map

# Expected output:
#   0    501      1        # UID 0 inside → UID 501 outside (your user)
#   1    100000   1000000  # UIDs 1-1000000 inside → UIDs 100000-1100000 outside
```

### Check GID Mapping
```bash
# View how GIDs inside container map to outside
podman run --rm alpine cat /proc/self/gid_map

# Similar to UID mapping
```

### Verify File Ownership
```bash
# Create file inside container, check ownership outside
podman run --rm alpine touch /tmp/testfile && ls -l /tmp/testfile

# File created as root inside = owned by YOUR user outside
```

### Check Container Capabilities
```bash
# View capabilities the container has
podman run --rm alpine cat /proc/self/status | grep Cap

# Look for dropped capabilities (SYS_ADMIN, SYS_MODULE, etc.)
```

### Check Effective UID
```bash
# Who am I inside the container?
podman run --rm alpine id

# Output: uid=0(root) gid=0(root) groups=0(root)
# (Even though you're UID 501 on the host!)
```

### Run Container in Background
```bash
# Start container in background
podman run -d --name test-sleep alpine sleep 300

# Or with &
podman run --name test-sleep alpine sleep 300 &

# Verify it's still running
podman ps
```

### Check Process on Host
```bash
# Find container process on host
ps aux | grep sleep

# You'll see it running as YOUR user (UID 501), not root!
```

### View Namespaces
```bash
# Check which namespaces the container is using
podman run --rm alpine cat /proc/self/ns/*

# Shows PID, network, mount, IPC namespaces
```

---

## Key Concepts at a Glance

### Blast Radius Model

**Rootful (Docker with daemon):**
```
Compromise → Root Daemon → ROOT access → System takeover 💀
```

**Rootless (Podman):**
```
Compromise → User Process → YOUR user access → Limited damage 🛡️
```

### UID Mapping Quick Reference

| Inside Container | Outside Host | Description |
|------------------|--------------|-------------|
| UID 0 (root) | UID 501 (your user) | Root inside = you outside |
| UID 1 (daemon) | UID 100001 | First subordinate UID |
| UID 2 (bin) | UID 100002 | Second subordinate UID |
| ... | ... | ... |
| UID 1000000 | UID 1100000 | Last subordinate UID |

### Security Layers

1. **UID Remapping** → User namespaces
2. **Capability Dropping** → Remove dangerous capabilities
3. **Namespace Isolation** → PID, network, mount, IPC
4. **No Daemon** → No root process to attack

---

## Configuration Files

### Subordinate UIDs/GIDs
```bash
# View your subordinate UID range
cat /etc/subuid

# Expected: username:100000:1000000
# (1 million UIDs available for mapping)

# View your subordinate GID range
cat /etc/subgid

# Expected: username:100000:1000000
```

### Verify Rootless Setup
```bash
# Check if rootless mode is active
podman info | grep -i rootless

# Output: rootless: true
```

---

## Troubleshooting

### Problem: "permission denied" errors
```bash
# Check if you have subordinate UIDs/GIDs assigned
cat /etc/subuid
cat /etc/subgid

# If empty, add them:
# sudo usermod --add-subuids 100000-165535 username
# sudo usermod --add-subgids 100000-165535 username
```

### Problem: Container can't bind to port < 1024
```bash
# Rootless containers can't bind privileged ports by default
# Solution 1: Use port >= 1024
podman run -p 8080:8080 nginx

# Solution 2: Use port mapping
podman run -p 127.0.0.1:80:8080 nginx
# (Maps host port 80 to container port 8080)
```

### Problem: Storage issues
```bash
# Check rootless storage location
podman info | grep -A 5 store

# Rootless storage is typically:
# $HOME/.local/share/containers/storage/
```

---

## Comparison: Rootful vs Rootless

| Feature | Rootful | Rootless |
|---------|---------|----------|
| **Requires root/sudo** | ✅ Yes | ❌ No |
| **Daemon process** | ✅ Yes (as root) | ❌ No daemon |
| **UID inside container** | 0 (real root) | 0 (mapped to your user) |
| **If compromised** | Attacker = root 💀 | Attacker = your user 🛡️ |
| **Blast radius** | Entire system | Your user account |
| **Privileged ports** | ✅ Yes (< 1024) | ❌ No (>= 1024 only) |
| **Multi-user isolation** | ❌ Shared daemon | ✅ Each user isolated |
| **Storage location** | /var/lib/containers | ~/.local/share/containers |

---

## Testing Security

### Test 1: Verify UID Remapping
```bash
# Inside container, you're root
podman run --rm alpine id
# uid=0(root)

# But on host, you're your user
ps aux | grep alpine
# nesmith  12345  ...
```

### Test 2: Try Privileged Operation
```bash
# Try to load kernel module (should fail)
podman run --rm alpine modprobe dummy
# modprobe: can't change directory to '/lib/modules': No such file or directory

# Can't access because you're not real root!
```

### Test 3: Check Capabilities
```bash
# Root inside container doesn't have dangerous capabilities
podman run --rm alpine sh -c 'cat /proc/self/status | grep Cap'

# CapEff should NOT include:
# - CAP_SYS_ADMIN (system administration)
# - CAP_SYS_MODULE (load kernel modules)
# - Many others...
```

---

## Dan Walsh Quotes (Quick Version)

> **"Don't try to make containers perfectly secure. Just make sure that if a container is compromised, the attacker only gets your user privileges, not root."**

> **"Rootless containers are as secure as running a regular app as your user."**

> **"The fork/exec model is how Unix was meant to work."**

> **"No daemon means no single point of failure."**

---

## Real-World Usage Patterns

### Development Workflow
```bash
# Run database for development
podman run -d --name dev-db -p 5432:5432 postgres

# Run web app
podman run -d --name dev-app -p 8080:8080 myapp

# No sudo needed!
# Each developer isolated from others!
```

### Production Deployment (Preview)
```bash
# Generate systemd service file
podman generate systemd --new --name myapp > ~/.config/systemd/user/myapp.service

# Enable at boot
systemctl --user enable myapp.service

# Start service
systemctl --user start myapp.service

# (More in Chapter 7!)
```

---

## Common Pitfalls

### ❌ Don't: Mix rootful and rootless
```bash
# Bad: Running some containers with sudo, others without
sudo podman run ...  # Rootful
podman run ...       # Rootless
# These use different storage locations and can't see each other!
```

### ✅ Do: Pick one mode and stick with it
```bash
# Good: Always rootless (preferred)
podman run ...
podman run ...
```

### ❌ Don't: Expect privileged ports to work
```bash
# Bad: Trying to bind port 80 in rootless mode
podman run -p 80:80 nginx
# Permission denied!
```

### ✅ Do: Use port mapping or higher ports
```bash
# Good: Map high port to high port
podman run -p 8080:80 nginx

# Good: Map privileged port on host to high port in container
podman run -p 127.0.0.1:80:8080 nginx
```

---

## Architecture Quick Reference

### Fork/Exec Model
```
1. User runs: podman run alpine sleep 100
2. Podman process starts (UID 501)
3. Podman sets up namespaces
4. Podman forks → child process
5. Child execs → sleep 100
6. Conmon monitors
7. Podman exits → container keeps running
```

### Process Tree
```
systemd (PID 1)
  └─ bash (your shell)
      └─ podman run ...
          └─ conmon
              └─ sleep 100 (in namespace, thinks it's PID 1)
```

On host, sleep runs as YOUR user.  
Inside namespace, sleep thinks it's PID 1 and UID 0.

---

## Next Steps After Chapter 6

With rootless mastered, you're ready for:

- ✅ **Chapter 7: systemd Integration** (production deployments)
- ✅ Running containers as system services
- ✅ Logging with journald
- ✅ Socket activation
- ✅ Production-grade container management

---

## Quick Mental Model

**Rootless containers are just regular processes with fancy namespace tricks.**

- They think they're special (root, PID 1, isolated network)
- They're actually just YOUR user, in a namespace
- Kernel enforces the boundaries
- No magic, just good engineering

**That's it.** 🎯

---

## One-Line Summary

> **Rootless containers use user namespaces to map UID 0 inside to YOUR UID outside, limiting blast radius and eliminating the need for a root daemon.**

---

**Chapter 6 Mastery: ✅ COMPLETE**

*Quick reference created — keep this handy for future deployments!*

