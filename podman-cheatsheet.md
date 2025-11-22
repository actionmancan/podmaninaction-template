# Podman Quick Reference

**Last Updated**: October 27, 2024 (Chapter 1)  
**Note**: This will grow as we progress through chapters

---

## 🚀 Essential Commands

### **Container Basics**
```bash
# Run a container
podman run [OPTIONS] IMAGE [COMMAND]

# Common options:
-d                    # Detached (background)
-it                   # Interactive + TTY
--rm                  # Remove after exit
--name NAME           # Give it a name
-p HOST:CONTAINER     # Port mapping

# List containers
podman ps             # Running only
podman ps -a          # All (including stopped)

# Stop/Start/Remove
podman stop NAME
podman start NAME
podman rm NAME
```

### **Images**
```bash
# Pull an image
podman pull IMAGE

# List images
podman images

# Remove an image
podman rmi IMAGE

# Inspect an image
podman inspect IMAGE
```

### **Pods** (Podman-specific!)
```bash
# Create a pod
podman pod create --name NAME -p HOST:CONTAINER

# List pods
podman pod ps

# Start/Stop a pod
podman pod start NAME
podman pod stop NAME

# Remove a pod
podman pod rm NAME
```

---

## 🔍 Useful Info Commands

```bash
# System info
podman info

# Check if rootless
podman info --format '{{.Host.Security.Rootless}}'

# Version
podman --version

# Help for any command
podman COMMAND --help
```

---

## 🎯 Quick Examples

```bash
# Run nginx in background
podman run -d --name web -p 8080:80 nginx

# Access a running container
podman exec -it web /bin/sh

# See container logs
podman logs web

# Run and remove automatically
podman run --rm alpine echo "Hello!"
```

---

## 💡 Key Concepts (Chapter 1)

**Daemon**: Podman has NONE (unlike Docker)  
**Rootless**: Can run as regular user  
**Pods**: Group containers (like Kubernetes)  
**OCI**: Industry standard for containers  
**Fork/exec**: Direct process spawning  

---

*More commands will be added as we progress through chapters!*

