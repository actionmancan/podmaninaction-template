# Chapter 1: Hands-On Exercises

## 🎯 Your Turn! (15 minutes)

After watching the demos, now YOU try these commands. I'll be here to help if anything goes wrong.

---

## Exercise 1: Verify Your Podman Installation ⭐

**Goal**: Confirm Podman is working and understand your setup

```bash
# Check version
podman --version

# See detailed info
podman info

# Check if rootless
podman info --format '{{.Host.Security.Rootless}}'
```

**Questions to answer:**
- [ ] What version of Podman do you have?
- [ ] Are you running rootless or rootful?
- [ ] What OCI runtime is being used? (runc or crun?)

**Expected Result**: You should see version 5.5.0 and likely rootless=true

---

## Exercise 2: Run Your First Container ⭐⭐

**Goal**: Experience the basic container workflow

```bash
# Run a simple container
podman run --rm alpine echo "Hello, I'm learning Podman!"

# Run an interactive container
podman run --rm -it alpine sh
# Once inside, try:
#   cat /etc/os-release
#   ps aux
#   exit
```

**Questions to answer:**
- [ ] Did the image download automatically?
- [ ] Could you run commands inside the container?
- [ ] What happened after you exited?

**Expected Result**: Container runs, you see output, then it cleans up automatically

---

## Exercise 3: Container Lifecycle ⭐⭐

**Goal**: Understand how to manage running containers

```bash
# Start a container in background
podman run -d --name my-nginx nginx:alpine

# List running containers
podman ps

# See container logs
podman logs my-nginx

# Stop the container
podman stop my-nginx

# List ALL containers (including stopped)
podman ps -a

# Remove the container
podman rm my-nginx

# Verify it's gone
podman ps -a
```

**Questions to answer:**
- [ ] What does the `-d` flag do?
- [ ] How do you see what's running?
- [ ] What's the difference between `stop` and `rm`?

**Expected Result**: You can start, monitor, stop, and remove containers

---

## Exercise 4: Working with Images ⭐⭐

**Goal**: Learn image management commands

```bash
# Pull an image explicitly
podman pull docker.io/library/python:3.11-alpine

# List your images
podman images

# Inspect an image
podman inspect python:3.11-alpine | head -50

# Remove an image
podman rmi python:3.11-alpine

# Verify it's gone
podman images
```

**Questions to answer:**
- [ ] Where do images come from by default?
- [ ] How much disk space are your images using?
- [ ] Can you remove an image if a container is using it?

**Expected Result**: You can pull, list, inspect, and remove images

---

## Exercise 5: Create Your First Pod ⭐⭐⭐

**Goal**: Understand Podman's unique pod feature

```bash
# Create a pod with port mapping
podman pod create --name mypod -p 8888:80

# List pods
podman pod ps

# Add a container to the pod
podman run -d --pod mypod --name web nginx:alpine

# Check what's running
podman ps --pod

# Test it (in a new terminal or browser)
curl http://localhost:8888

# Clean up
podman pod stop mypod
podman pod rm mypod
```

**Questions to answer:**
- [ ] What's in a pod besides your container?
- [ ] How is port mapping different with pods?
- [ ] Why might pods be useful?

**Expected Result**: You create a pod, run a container in it, access it via localhost

---

## Exercise 6: Docker Compatibility Test ⭐

**Goal**: Prove Docker and Podman command compatibility

```bash
# Try "docker-style" commands
podman run --rm ubuntu:22.04 cat /etc/os-release
podman run --rm -p 9999:80 -d --name test-server nginx:alpine
podman exec test-server nginx -v
podman logs test-server
podman stop test-server
podman rm test-server
```

**Questions to answer:**
- [ ] Did all "docker-like" commands work?
- [ ] Do you need to change your workflow from Docker?

**Expected Result**: Commands work identically to Docker

---

## Exercise 7: Rootless Exploration ⭐⭐⭐

**Goal**: Understand what rootless means in practice

```bash
# Start a container in background
podman run -d --name rootless-test nginx:alpine

# In another terminal, check process ownership
ps aux | grep nginx

# Check what user owns the container
podman top rootless-test

# Check the user namespace
podman inspect rootless-test | grep -A 5 "User"

# Clean up
podman stop rootless-test
podman rm rootless-test
```

**Questions to answer:**
- [ ] What user owns the nginx process on the host?
- [ ] How is this different from Docker?
- [ ] Why is this more secure?

**Expected Result**: Processes run as YOUR user, not root

---

## 🎓 Bonus Challenge: Compare with Docker (if you have Docker installed)

**Goal**: See the architectural differences firsthand

```bash
# Check for Docker daemon
ps aux | grep dockerd

# If Docker is installed, compare:
docker run --rm alpine echo "Docker"
podman run --rm alpine echo "Podman"

# Check running processes
ps aux | grep dockerd
ps aux | grep podman

# Notice: Docker has daemon, Podman doesn't!
```

---

## ✅ Self-Assessment Checklist

After completing these exercises, you should be able to:

- [ ] Run containers with Podman
- [ ] Manage container lifecycle (start, stop, remove)
- [ ] Work with images (pull, list, remove)
- [ ] Create and use pods
- [ ] Understand rootless mode
- [ ] Explain how Podman differs from Docker architecturally

---

## 🆘 Common Issues & Solutions

### Issue: "permission denied"
**Solution**: Make sure you're running rootless. Check with:
```bash
podman info --format '{{.Host.Security.Rootless}}'
```

### Issue: "image not found"
**Solution**: Specify the full registry:
```bash
podman pull docker.io/library/nginx
```

### Issue: Port already in use
**Solution**: Use a different port or check what's using it:
```bash
lsof -i :8080
```

---

## 📝 Reflection Questions

1. **As a manager, how would you explain Podman's security advantages to your team?**

2. **What use cases in your organization would benefit most from rootless containers?**

3. **How does the pod concept relate to your Kubernetes strategy?**

---

**Time to complete**: ~15-20 minutes

**Next**: After completing exercises, review `05-chapter-summary.md`

