#!/bin/bash
# Chapter 1: Live Demo Commands
# I will run these while you observe and we discuss

set -e

echo "=========================================="
echo "CHAPTER 1: PODMAN DEMONSTRATION"
echo "=========================================="
echo ""

# ============================================
# DEMO 1: Basic Podman Information
# ============================================
echo "📋 DEMO 1: Checking Podman Installation"
echo "------------------------------------------"
echo "Command: podman --version"
podman --version
echo ""

echo "Command: podman info | head -20"
podman info | head -20
echo ""

echo "💡 What we see:"
echo "   - Podman version (you have 5.5.0!)"
echo "   - Running rootless or rootful"
echo "   - Storage location"
echo "   - OCI runtime being used"
echo ""
read -p "Press Enter to continue..."

# ============================================
# DEMO 2: Running First Container (Rootless)
# ============================================
echo ""
echo "🐳 DEMO 2: Running Your First Container"
echo "------------------------------------------"
echo "Command: podman run --rm -it alpine echo 'Hello from Podman!'"
podman run --rm -it alpine echo 'Hello from Podman!'
echo ""

echo "💡 What just happened:"
echo "   1. Podman pulled alpine image (if not present)"
echo "   2. Created a container from it"
echo "   3. Ran 'echo' command inside"
echo "   4. Cleaned up (--rm flag)"
echo "   5. ALL WITHOUT ROOT PRIVILEGES!"
echo ""
read -p "Press Enter to continue..."

# ============================================
# DEMO 3: Comparing Process Ownership
# ============================================
echo ""
echo "👤 DEMO 3: Process Ownership (Rootless)"
echo "------------------------------------------"
echo "Let's run a container in the background and see who owns it..."
echo ""

echo "Command: podman run -d --name demo-nginx nginx:alpine"
podman run -d --name demo-nginx nginx:alpine
echo ""

echo "Command: podman ps"
podman ps
echo ""

echo "Command: ps aux | grep nginx | grep -v grep"
ps aux | grep nginx | grep -v grep || echo "Process tree is complex, let's check differently"
echo ""

echo "💡 Key Insight:"
echo "   - Container runs under YOUR user ID"
echo "   - No root daemon involved"
echo "   - You own the process!"
echo ""

echo "Cleaning up..."
podman stop demo-nginx
podman rm demo-nginx
echo ""
read -p "Press Enter to continue..."

# ============================================
# DEMO 4: Docker Compatibility
# ============================================
echo ""
echo "🔄 DEMO 4: Docker Command Compatibility"
echo "------------------------------------------"
echo "Podman uses SAME commands as Docker:"
echo ""

echo "Command: podman run --rm alpine cat /etc/os-release"
podman run --rm alpine cat /etc/os-release
echo ""

echo "💡 This works exactly like 'docker run'!"
echo "   - Same flags"
echo "   - Same images"
echo "   - Same behavior"
echo ""
read -p "Press Enter to continue..."

# ============================================
# DEMO 5: Introduction to Pods (Preview)
# ============================================
echo ""
echo "🎯 DEMO 5: Pods - Podman's Superpower (Preview)"
echo "------------------------------------------"
echo "Create a pod (group of containers):"
echo ""

echo "Command: podman pod create --name demo-pod -p 8080:80"
podman pod create --name demo-pod -p 8080:80
echo ""

echo "Command: podman pod ps"
podman pod ps
echo ""

echo "💡 What's a Pod?"
echo "   - Group of containers that share network/IPC"
echo "   - Similar to Kubernetes pods"
echo "   - Docker doesn't have this!"
echo ""

echo "Cleaning up..."
podman pod rm -f demo-pod
echo ""
read -p "Press Enter to continue..."

# ============================================
# DEMO 6: Rootless vs Rootful Comparison
# ============================================
echo ""
echo "🔒 DEMO 6: Rootless Mode Demonstration"
echo "------------------------------------------"
echo "Check what mode we're running in:"
echo ""

echo "Command: podman info --format '{{.Host.Security.Rootless}}'"
ROOTLESS=$(podman info --format '{{.Host.Security.Rootless}}')
echo "Rootless: $ROOTLESS"
echo ""

if [ "$ROOTLESS" = "true" ]; then
    echo "✅ We're running in ROOTLESS mode!"
    echo ""
    echo "This means:"
    echo "   - No root privileges required"
    echo "   - Enhanced security"
    echo "   - User namespace isolation"
    echo "   - Perfect for development"
else
    echo "⚠️  Running in ROOTFUL mode"
    echo ""
    echo "Note: Rootful mode has root privileges"
    echo "Rootless is recommended for most use cases"
fi
echo ""
read -p "Press Enter to continue..."

# ============================================
# DEMO 7: Image Compatibility
# ============================================
echo ""
echo "📦 DEMO 7: Container Image Compatibility"
echo "------------------------------------------"
echo "Podman works with ALL OCI/Docker images:"
echo ""

echo "Command: podman pull docker.io/library/redis:alpine"
podman pull docker.io/library/redis:alpine
echo ""

echo "Command: podman images | grep redis"
podman images | grep redis
echo ""

echo "💡 Image sources that work:"
echo "   - docker.io (Docker Hub)"
echo "   - quay.io (Red Hat's registry)"
echo "   - ghcr.io (GitHub Container Registry)"
echo "   - Any OCI-compatible registry"
echo ""

echo "Cleaning up..."
podman rmi redis:alpine
echo ""
read -p "Press Enter to continue..."

# ============================================
# DEMO 8: No Daemon Running
# ============================================
echo ""
echo "🚫 DEMO 8: No Daemon (The Big Difference)"
echo "------------------------------------------"
echo "Let's prove there's no daemon:"
echo ""

echo "Command: ps aux | grep -E '(dockerd|containerd)' | grep -v grep"
ps aux | grep -E '(dockerd|containerd)' | grep -v grep || echo "✅ No Docker daemons found!"
echo ""

echo "Command: ps aux | grep 'podman' | grep -v grep"
PODMAN_PROCS=$(ps aux | grep 'podman' | grep -v grep | wc -l)
if [ $PODMAN_PROCS -eq 0 ]; then
    echo "✅ No background Podman processes!"
else
    echo "Only active Podman commands (no daemon)"
fi
echo ""

echo "💡 Key Insight:"
echo "   - Docker requires always-running daemons"
echo "   - Podman spawns processes on-demand"
echo "   - Cleaner, simpler, more secure"
echo ""
read -p "Press Enter to continue..."

# ============================================
# SUMMARY
# ============================================
echo ""
echo "=========================================="
echo "✅ CHAPTER 1 DEMO COMPLETE"
echo "=========================================="
echo ""
echo "What we demonstrated:"
echo "  1. ✅ Podman installation and info"
echo "  2. ✅ Running containers rootless"
echo "  3. ✅ Process ownership (user-owned)"
echo "  4. ✅ Docker command compatibility"
echo "  5. ✅ Pods introduction"
echo "  6. ✅ Rootless mode verification"
echo "  7. ✅ Image compatibility"
echo "  8. ✅ No daemon architecture"
echo ""
echo "Key Takeaways:"
echo "  🔒 More secure (rootless, no daemon)"
echo "  🔄 100% Docker compatible"
echo "  🎯 Unique features (pods)"
echo "  🚀 Simpler architecture"
echo ""

