# Chapter 5: Quick Reference Card 📋

## The Four Config Files at a Glance

```
┌─────────────────────────────────────────────────────────────┐
│ storage.conf      │ WHERE images live                       │
├─────────────────────────────────────────────────────────────┤
│ registries.conf   │ WHERE to pull images FROM               │
├─────────────────────────────────────────────────────────────┤
│ policy.json       │ WHAT to trust (signatures)              │
├─────────────────────────────────────────────────────────────┤
│ containers.conf   │ HOW containers behave                   │
└─────────────────────────────────────────────────────────────┘
```

---

## Essential Commands 🔧

### Explore Your System
```bash
# Find your config files
podman info

# SSH into Podman machine
podman machine ssh

# View a config file
podman machine ssh "cat ~/.config/containers/containers.conf"
```

### Modify Configuration
```bash
# Edit with sed (in-place substitution)
podman machine ssh "sed -i 's/OLD/NEW/' FILE"

# Append a line
podman machine ssh "echo 'NEW_LINE' >> FILE"

# Restart to apply changes
podman machine stop
podman machine start
```

### Verify Changes
```bash
# Check environment variables
podman run --rm alpine env | grep YOUR_VAR

# Check actual config
podman machine ssh "cat ~/.config/containers/containers.conf"
```

---

## TOML Syntax Quick Reference

```toml
# Comments start with #

# Sections with brackets
[section_name]

# Simple key-value pairs
key = value
string = "text"
number = 256
boolean = true

# Arrays
array = ["item1", "item2", "item3"]

# Nested sections
[section.subsection]
nested_key = nested_value
```

**Real Example:**
```toml
[containers]
netns="bridge"
pids_limit=256
env = ["DEBUG=true", "LOG_LEVEL=info"]
```

---

## Configuration Locations

### Rootless User (That's You!)
```
Priority Order:
1. $HOME/.config/containers/storage.conf
2. /etc/containers/storage.conf
3. /usr/share/containers/storage.conf
```

### What Gets Used?
Podman reads ONLY ONE config file, in this priority order:
1. Your custom config (if it exists) ← WINS
2. System config (if it exists)
3. Distribution default

---

## Common Configuration Changes

### Add Environment Variable to All Containers
```toml
[containers]
env = ["DEBUG=true"]
```

### Limit Processes Per Container
```toml
[containers]
pids_limit=256
```

### Change Storage Location
```toml
[storage]
graphroot = "/mnt/big-disk/containers/storage"
```

### Set Search Registries
```toml
unqualified-search-registries = ["quay.io", "docker.io"]
short-name-mode = "enforcing"
```

---

## Security Quick Tips 🛡️

| Scenario | Solution |
|----------|----------|
| Prevent process bombing | Set `pids_limit=256` in containers.conf |
| Avoid image spoofing | Use fully qualified names: `docker.io/library/alpine:latest` |
| Control registry search | Edit `unqualified-search-registries` in registries.conf |
| Require signed images | Configure `policy.json` with signature verification |
| System-wide security | Edit `/etc/containers/policy.json` |

---

## Configuration File Size Comparison

```
containers.conf     ~4 lines (what we saw)
registries.conf     ~475 lines (mostly comments!)
storage.conf        ~50 lines (mostly defaults)
policy.json         ~50 lines (mostly defaults)
```

**Key Insight:** Most files are mostly COMMENTS explaining what you CAN do!

---

## Troubleshooting

### "Config not applied?"
→ Restart the machine: `podman machine stop && podman machine start`

### "Where's my config?"
→ Check with: `podman machine ssh "cat ~/.config/containers/containers.conf"`

### "Want to see what's available?"
→ Read the comments in the actual config files! They have great documentation.

### "Which file should I modify?"
→ Use this flowchart:
```
Want to change...
├─ WHERE images are stored? → storage.conf
├─ WHERE to pull from? → registries.conf
├─ WHAT to trust? → policy.json
└─ HOW containers run? → containers.conf
```

---

## Real-World Use Cases

### "I want DEBUG mode on all containers"
```toml
# containers.conf
[containers]
env = ["DEBUG=true"]
```

### "Block Docker Hub access"
```toml
# registries.conf
[[registry]]
location = "docker.io"
blocked = true
```

### "Only allow internal registry"
```toml
# registries.conf
unqualified-search-registries = ["registry.company.com"]
```

### "Require signed images"
```json
// policy.json
{
  "default": [{"type": "reject"}],
  "transports": {
    "docker": {
      "registry.company.com": [
        {"type": "signedBy", "keyPath": "/path/to/key"}
      ]
    }
  }
}
```

---

## Dan Walsh's Three Rules 📖

1. **"Understand your defaults"**
   → Don't just use defaults blindly

2. **"Customize for YOUR environment"**
   → One size doesn't fit all

3. **"Layer your security"**
   → registries.conf + policy.json + containers.conf together

---

## Your Current Configuration ✅

```toml
[containers]
netns="bridge"
pids_limit=256
env = ["DEBUG=true"]
```

**What this does:**
- ✅ Every container gets `DEBUG=true`
- ✅ Max 256 processes per container
- ✅ Bridge network mode

---

## Next Steps 🚀

- [ ] Read DAN-WALSH-WISDOM.md for deeper understanding
- [ ] Experiment with adding more environment variables
- [ ] Try modifying registries.conf (backup first!)
- [ ] Explore policy.json for image signing
- [ ] Ready for Chapter 6: Rootless Containers

---

**Remember:** Configuration files are your power tools. They make Podman do what YOU want, not what the defaults dictate! 💪

