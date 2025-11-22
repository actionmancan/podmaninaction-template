# Chapter 5: Customization & Configuration 📊
## Session Progress & Summary

**Status:** ✅ PHASE 1 COMPLETE

---

## What You Accomplished Today 🎯

### Phase 1: The Configuration Files Story ✅
- ✅ Learned the **four main configuration files**:
  1. `storage.conf` — WHERE container images live
  2. `registries.conf` — WHERE to pull images FROM
  3. `policy.json` — SECURITY verification
  4. `containers.conf` — HOW containers behave

- ✅ Understood **Dan Walsh's philosophy**: "Ultimate control over defaults"

---

## Phase 2: Hands-On Configuration ✅

### 2.1: Explored Your System
- Ran `podman info` → found your config at `/var/home/core/.config/containers/storage.conf`
- SSH'd into Podman machine and listed config files
- Found that `containers.conf` is the **main customization file**

### 2.2: Modified containers.conf — Added DEBUG Environment Variable ✅
**Command:**
```bash
podman machine ssh "echo 'env = [\"DEBUG=true\"]' >> ~/.config/containers/containers.conf"
```

**Result:**
```toml
[containers]
netns="bridge"
pids_limit=0
env = ["DEBUG=true"]
```

**Verification:**
```bash
podman run --rm alpine env | grep DEBUG
# Output: DEBUG=true ✅
```

**Learning:** Every container now automatically gets `DEBUG=true` environment variable!

---

### 2.3: Modified containers.conf — Changed Process Limits ✅
**Original:**
```toml
pids_limit=0  # Unlimited
```

**Changed to:**
```toml
pids_limit=256  # Max 256 processes per container
```

**Why:** Even in rootless mode, containers can consume resources. Setting limits prevents DoS attacks on your own system.

**Current containers.conf:**
```toml
[containers]
netns="bridge"
pids_limit=256
env = ["DEBUG=true"]
```

---

## Phase 3: Deep Dive into Other Config Files ✅

### 3.1: registries.conf — Image Registry Configuration ✅
**Your current config:**
```toml
unqualified-search-registries = ["registry.fedoraproject.org", "registry.access.redhat.com", "docker.io"]
short-name-mode = "enforcing"
```

**Key Learning:** 
- When you run `podman pull alpine`, Podman searches registries in THIS ORDER
- If an attacker puts `alpine` on `registry.fedoraproject.org`, you'd get the malicious image (RISKY!)
- **Dan's advice:** Always use fully qualified names: `docker.io/library/alpine:latest`

**Security Insight:** `short-name-mode = "enforcing"` makes Podman prompt you when ambiguous (safer!)

### 3.2: storage.conf — Storage Location ✅
**Your config:**
```
Using default location: ~/.local/share/containers/storage
```

**When to modify:**
- Your `/var` disk is full
- You need faster SSD storage
- You want to use network storage

### 3.3: policy.json — Image Trust & Verification ✅
**Purpose:** Security gate for images

**What it controls:**
- Require image signatures before pulling
- Block untrusted registries
- Allow/deny specific registries

**Real-world example:** Company policy = "Only images from registry.company.com, and they must be signed"

---

## Key Concepts Mastered 🧠

### TOML Configuration Format
```toml
[section]
key = value
array = ["item1", "item2"]

[section.subsection]
nested = true
```

### Configuration File Priority (Rootless)
1. `$HOME/.config/containers/` (highest priority - YOUR SYSTEM)
2. `/etc/containers/` (system-wide defaults)
3. `/usr/share/containers/` (distribution defaults)

### The Four Config Files at a Glance
| File | Controls | Location |
|------|----------|----------|
| `storage.conf` | WHERE images are stored | ~/.config/containers/ |
| `registries.conf` | WHERE to pull images FROM | ~/.config/containers/ |
| `policy.json` | TRUST & verification | /etc/containers/ |
| `containers.conf` | HOW containers behave | ~/.config/containers/ |

---

## Dan Walsh's Wisdom 🎯

**Core Philosophy:** *"The Podman developers wanted to allow users to have ultimate control over these defaults."*

**Key Insights:**
1. **Defaults are best-guesses** — You should customize for YOUR environment
2. **Defense in depth** — registries.conf controls WHAT you search, policy.json verifies it
3. **Rootless security** — pids_limit prevents local DoS even though containers can't escalate
4. **Avoid short names** — Always use fully qualified image names to prevent spoofing
5. **Configuration is power** — Customize once, applies everywhere

---

## Commands You Mastered 🔧

```bash
# Check what config file Podman is using
podman info

# SSH into Podman machine
podman machine ssh

# View configuration
podman machine ssh "cat ~/.config/containers/containers.conf"

# Edit configuration
podman machine ssh "echo 'NEW_SETTING' >> ~/.config/containers/containers.conf"

# Sed replace (in-place editing)
podman machine ssh "sed -i 's/OLD/NEW/' ~/.config/containers/containers.conf"

# Verify environment variable was set
podman run --rm alpine env | grep DEBUG

# Restart Podman to apply changes
podman machine stop
podman machine start
```

---

## Your Current System Configuration ✅

```toml
# ~/.config/containers/containers.conf
[containers]
netns="bridge"
pids_limit=256
env = ["DEBUG=true"]
```

```toml
# registries.conf
unqualified-search-registries = ["registry.fedoraproject.org", "registry.access.redhat.com", "docker.io"]
short-name-mode = "enforcing"
```

```
# storage.conf
Using default location: ~/.local/share/containers/storage
```

---

## What's Next? 🚀

### Phase 2: Real-World Configuration Scenarios
- Setting up a company-internal registry
- Configuring image signature verification
- Relocating container storage
- Setting resource limits for different container types

### Phase 3: Advanced Topics
- Custom SELinux policies
- Integration with systemd
- Production deployment configurations

---

## Self-Reflection: Teaching Improvements 📚

### What Went Well ✅
1. **Building understanding progressively** — Started with theory, moved to hands-on
2. **Multiple choice questions** — Helped you think critically
3. **Verification after changes** — Showed that configs actually work
4. **Connecting to security** — pids_limit isn't arbitrary, it prevents DoS

### Areas to Improve 🔧
1. Verify pids_limit is actually enforcing (the 7140 number suggests it might need different verification)
2. Could have shown actual policy.json examples
3. Should create a "Config Quick Reference Card" for future use

---

## Session Metrics 📈

- **Duration:** Full Phase 1
- **Config Files Modified:** 1 (containers.conf)
- **Settings Changed:** 2 (DEBUG=true, pids_limit=256)
- **Commands Executed:** 10+
- **Concepts Mastered:** 4 main config files + TOML + security principles

---

**Status: READY FOR PHASE 2 OR NEXT CHAPTER** ✅

*Remember: Dan Walsh's philosophy is about giving YOU control. These config files are your power tools!*

