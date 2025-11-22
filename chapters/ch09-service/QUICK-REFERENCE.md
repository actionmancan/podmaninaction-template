# Chapter 9: Podman as a Service - Quick Reference Card 📋

---

## 🎯 Essential Commands

### Service Management (systemd socket activation)
| Command | Purpose | Notes |
|---------|---------|-------|
| `systemctl --user enable podman.socket` | Enable Podman socket | Starts on boot |
| `systemctl --user start podman.socket` | Start Podman socket | Begin listening |
| `systemctl --user status podman.socket` | Check socket status | See if active |
| `systemctl --user stop podman.socket` | Stop socket service | Disable API access |
| `podman system service` | Manual service start | Exits after 5 sec idle |
| `podman system service --time 0` | Run until stopped | No timeout |

### Testing the API (curl)
| Command | Purpose | API Type |
|---------|---------|----------|
| `curl --unix-socket $XDG_RUNTIME_DIR/podman/podman.sock http://d/v1.0.0/libpod/version` | Get version | Libpod API |
| `curl --unix-socket $XDG_RUNTIME_DIR/podman/podman.sock http://d/v1.41/containers/json` | List containers | Docker API |
| `curl --unix-socket $XDG_RUNTIME_DIR/podman/podman.sock http://d/v1.0.0/libpod/pods/json` | List pods | Libpod API |
| `curl --unix-socket $XDG_RUNTIME_DIR/podman/podman.sock http://localhost/_ping` | Test connection | Either API |

### Remote Podman
| Command | Purpose | Notes |
|---------|---------|-------|
| `podman --remote ps` | List containers remotely | Via REST API |
| `podman --remote run ...` | Run container remotely | Same syntax |
| `podman system connection list` | Show connections | SSH endpoints |
| `podman version` | Check client/server | See Mac → VM setup |

### Docker Compatibility
| Command | Purpose | Notes |
|---------|---------|-------|
| `export DOCKER_HOST=unix://$XDG_RUNTIME_DIR/podman/podman.sock` | Point Docker tools to Podman | Essential! |
| `docker-compose up` | Run compose with Podman | After DOCKER_HOST set |

---

## 📍 Key Socket Locations

| Mode | Socket Path |
|------|-------------|
| **Rootless** | `$XDG_RUNTIME_DIR/podman/podman.sock` |
| **Rootless (explicit)** | `/run/user/$UID/podman/podman.sock` |
| **Rootful** | `/run/podman/podman.sock` |

---

## 🔗 API Endpoints Quick Guide

### Docker API (Compatibility)
- Base: `/v1.41/...`
- Containers: `/v1.41/containers/json`
- Images: `/v1.41/images/json`
- **Cannot** see pods!

### Libpod API (Podman Native)
- Base: `/v1.0.0/libpod/...`
- Containers: `/v1.0.0/libpod/containers/json`
- Images: `/v1.0.0/libpod/images/json`
- **Pods**: `/v1.0.0/libpod/pods/json` ✅

---

## 🎯 Dan's Pro Tips

1. **Use systemd socket activation** - Not manual `podman system service`
2. **SSH for remote access** - Never expose TCP sockets!
3. **Prefer Kubernetes YAML** - Over docker-compose for new projects
4. **Use Libpod API** - For new code (unless you need Docker compatibility)
5. **Mac/Windows users** - You're already using podman-remote!

---

## 🔐 Security Notes

✅ **DO**:
- Use SSH for remote connections
- Use systemd socket activation
- Use UNIX sockets (not TCP)

❌ **DON'T**:
- Expose TCP sockets without authentication
- Run service manually with `--time 0` in production
- Forget to set DOCKER_HOST for Docker tools

---

**Quick Copy-Paste Setup:**

```bash
# Enable Podman Service
systemctl --user enable podman.socket
systemctl --user start podman.socket

# Set Docker compatibility
export DOCKER_HOST=unix://$XDG_RUNTIME_DIR/podman/podman.sock

# Test it works
curl --unix-socket $XDG_RUNTIME_DIR/podman/podman.sock http://localhost/_ping
```

---

**Chapter 9 Complete!** 🎉
