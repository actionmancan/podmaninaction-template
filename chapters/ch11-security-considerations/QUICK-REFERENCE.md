# Chapter 11: Quick Reference - Production Security 🛡️

**Quick access to production security commands and patterns**

---

## 🔐 Secrets Management

### Create and Use Secrets

```bash
# Create a secret from file
echo "my_secret_value" > /tmp/secret.txt
podman secret create my_secret /tmp/secret.txt

# List secrets
podman secret ls

# Use secret as file in container
podman run --secret my_secret alpine cat /run/secrets/my_secret

# Use secret as environment variable
podman run --secret my_secret,type=env alpine env | grep my_secret

# Remove a secret
podman secret rm my_secret

# Inspect a secret (shows metadata only, not content!)
podman secret inspect my_secret
```

**Key Point:** Secrets are **NEVER** saved when you commit a container to an image!

---

## 🛡️ Production Security Template

### The Ultimate Secure Container

```bash
podman run -d \
  --name secure-app \
  --user 1000 \                              # Non-root user
  --memory 512m \                            # Memory limit
  --cpus 1 \                                 # CPU limit
  --read-only \                              # Immutable root FS
  --tmpfs /tmp:rw,size=100m \               # Writable temp (100MB max)
  --security-opt no-new-privileges \         # No escalation
  --secret db_password \                     # Secret management
  --cap-drop=all \                           # Drop all capabilities
  --cap-add=NET_BIND_SERVICE \              # Add only needed caps
  myapp:latest
```

---

## 👤 Running as Non-Root

```bash
# Run as specific UID
podman run --user 1000 alpine id

# Run as UID:GID
podman run --user 1000:1000 alpine id

# Check who you're running as
podman run --rm alpine id
```

---

## 💾 Resource Limits

### Memory Limits

```bash
# Limit to 512 MB
podman run --memory 512m alpine

# Limit with swap (memory + swap = total)
podman run --memory 512m --memory-swap 1g alpine

# Memory reservation (soft limit)
podman run --memory-reservation 256m alpine
```

### CPU Limits

```bash
# Limit to 1 CPU
podman run --cpus 1 alpine

# Limit to 0.5 CPU (50% of one core)
podman run --cpus 0.5 alpine

# CPU shares (relative weight)
podman run --cpu-shares 512 alpine
```

### PID Limits

```bash
# Limit number of processes
podman run --pids-limit 100 alpine

# Unlimited PIDs (not recommended!)
podman run --pids-limit -1 alpine
```

---

## 📁 Read-Only Filesystem

```bash
# Make root filesystem read-only
podman run --read-only alpine touch /testfile
# ↑ Fails with "Read-only file system"

# Read-only + writable temp
podman run --read-only --tmpfs /tmp alpine touch /tmp/testfile
# ↑ Works! /tmp is writable

# Multiple tmpfs mounts
podman run --read-only \
  --tmpfs /tmp \
  --tmpfs /var/log \
  --tmpfs /run \
  alpine
```

---

## 🔒 Security Options

### No New Privileges

```bash
# Prevent privilege escalation
podman run --security-opt no-new-privileges alpine

# Label-based security
podman run --security-opt label=level:s0:c100,c200 alpine
```

### Capabilities

```bash
# Drop all capabilities
podman run --cap-drop=all alpine

# Drop all, add specific ones
podman run --cap-drop=all --cap-add=NET_BIND_SERVICE alpine

# Drop specific capability
podman run --cap-drop=CAP_CHOWN alpine
```

---

## 🔍 Image Trust

### View Trust Policy

```bash
# Show current trust settings
podman image trust show

# Output:
# TRANSPORT   NAME                     TYPE     ID      STORE
# all         default                  accept
# repository  registry.redhat.io       signed   security@redhat.com
```

### Set Trust Policy (requires root/sudo)

```bash
# Block all registries by default
sudo podman image trust set --type=reject default

# Accept specific registry
sudo podman image trust set --type=accept quay.io/mycompany

# Require signed images
sudo podman image trust set --type=signedBy \
  --pubkey /path/to/key.gpg \
  registry.company.com

# View trust policy file directly
cat /etc/containers/policy.json
```

---

## 📊 Audit & Logging

### Check Login UID

```bash
# Check container's loginuid
podman run --rm alpine cat /proc/self/loginuid

# Check your own loginuid
cat /proc/self/loginuid

# View audit logs (requires root)
sudo ausearch -k passwd
```

---

## 🎯 Production Deployment Checklist

```bash
# Pre-deployment validation script
cat > validate-container.sh << 'EOF'
#!/bin/bash

echo "🔍 Container Security Validation"
echo "================================"

# Check 1: Non-root user
if podman inspect $1 --format '{{.Config.User}}' | grep -q "^0$\|^root$\|^$"; then
    echo "❌ Running as root!"
else
    echo "✅ Running as non-root"
fi

# Check 2: Resource limits
if podman inspect $1 --format '{{.HostConfig.Memory}}' | grep -q "^0$"; then
    echo "❌ No memory limit!"
else
    echo "✅ Memory limit set"
fi

# Check 3: Read-only root
if podman inspect $1 --format '{{.HostConfig.ReadonlyRootfs}}' | grep -q "true"; then
    echo "✅ Read-only filesystem"
else
    echo "❌ Writable root filesystem!"
fi

# Check 4: Capabilities
CAPS=$(podman inspect $1 --format '{{.EffectiveCaps}}')
if [ "$CAPS" = "[]" ] || [ "$CAPS" = "" ]; then
    echo "✅ Minimal capabilities"
else
    echo "⚠️  Has capabilities: $CAPS"
fi

echo "================================"
EOF

chmod +x validate-container.sh

# Usage
./validate-container.sh mycontainer
```

---

## 🚀 Common Production Patterns

### Web Application

```bash
podman run -d \
  --name webapp \
  --user 1000 \
  --memory 1g \
  --cpus 2 \
  --read-only \
  --tmpfs /tmp \
  --tmpfs /var/cache \
  --security-opt no-new-privileges \
  -p 8080:8080 \
  webapp:latest
```

### Database (with secret)

```bash
# Create DB password secret
echo "db_secure_password" | podman secret create db_root_password -

# Run database
podman run -d \
  --name database \
  --user 999 \
  --memory 2g \
  --cpus 2 \
  --secret db_root_password \
  --security-opt no-new-privileges \
  -v db_data:/var/lib/mysql \
  mysql:8
```

### API Service

```bash
podman run -d \
  --name api \
  --user 1000 \
  --memory 512m \
  --cpus 1 \
  --read-only \
  --tmpfs /tmp:rw,noexec,nosuid,size=50m \
  --security-opt no-new-privileges \
  --cap-drop=all \
  --cap-add=NET_BIND_SERVICE \
  -p 3000:3000 \
  api:latest
```

---

## 🔧 Troubleshooting Security

### Permission Denied Errors

```bash
# Check what user container runs as
podman run --rm alpine id

# Check file permissions
podman run --rm -v /host/path:/data:Z alpine ls -la /data

# Test with different user
podman run --rm --user 1000 alpine touch /tmp/test
```

### Capability Issues

```bash
# Check current capabilities
podman run --rm alpine cat /proc/self/status | grep Cap

# Test with specific capability
podman run --cap-add=NET_RAW alpine ping -c 1 google.com

# See which capabilities are available
podman run --rm alpine apk add libcap && capsh --print
```

### SELinux Issues

```bash
# Check SELinux context
podman run --rm alpine cat /proc/self/attr/current

# Run with different SELinux label
podman run --security-opt label=type:container_runtime_t alpine

# Disable SELinux labeling (not recommended!)
podman run --security-opt label=disable alpine
```

---

## 📚 Additional Resources

- `man podman-secret`
- `man podman-run` (security options)
- `/etc/containers/policy.json` (image trust configuration)
- SELinux contexts: `semanage fcontext -l | grep container`

---

**Remember: Security is not optional - make it the default!** 🛡️
