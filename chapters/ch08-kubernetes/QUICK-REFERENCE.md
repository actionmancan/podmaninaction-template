# Chapter 8: Working with Kubernetes - Quick Reference Card 📋

---

## 🎯 Essential Commands

### Generating Kubernetes YAML

| Command | Purpose | Example |
|---------|---------|---------|
| `podman generate kube <pod>` | Generate K8s YAML from pod | `podman generate kube myweb` |
| `podman generate kube <pod> > file.yaml` | Save YAML to file | `podman generate kube myweb > app.yaml` |
| `podman generate kube <container>` | Generate from container | `podman generate kube myapp` |

### Running Kubernetes YAML

| Command | Purpose | Example |
|---------|---------|---------|
| `podman play kube <file>` | Run K8s YAML locally | `podman play kube app.yaml` |
| `podman kube down <file>` | Stop/remove K8s resources | `podman kube down app.yaml` |

---

## 🔧 Common Patterns

### Pattern 1: Create Pod → Generate YAML → Deploy

```bash
# 1. Create a pod with port mapping
podman pod create --name myweb -p 8080:80

# 2. Add containers to the pod
podman run -d --pod myweb nginx:alpine
podman run -d --pod myweb redis:alpine

# 3. Generate Kubernetes YAML
podman generate kube myweb > myweb.yaml

# 4. Test locally
curl localhost:8080

# 5. Deploy to Kubernetes cluster
kubectl apply -f myweb.yaml
```

### Pattern 2: Test K8s YAML Locally

```bash
# 1. You have a kubernetes.yaml file (from cluster or teammate)

# 2. Test it locally without K8s
podman play kube kubernetes.yaml

# 3. Verify it works
podman ps --pod

# 4. Clean up when done
podman kube down kubernetes.yaml
```

### Pattern 3: Round-Trip Development

```bash
# Develop locally
podman pod create --name app -p 8080:80
podman run -d --pod app myapp:latest

# Generate production YAML
podman generate kube app > app.yaml

# Test the YAML
podman pod rm -f app
podman play kube app.yaml

# Deploy to production
kubectl apply -f app.yaml
```

### Pattern 4: Debug Production Issues Locally

```bash
# 1. Get YAML from K8s cluster
kubectl get pod mypod -o yaml > prod-issue.yaml

# 2. Run it locally with Podman
podman play kube prod-issue.yaml

# 3. Debug on your laptop
podman logs <container>
podman exec -it <container> /bin/sh

# 4. Fix and test locally

# 5. Update production
kubectl apply -f prod-issue-fixed.yaml
```

---

## ⚠️ Common Gotchas

### Gotcha 1: Port Mapping at Pod Level

**Issue**: Adding `-p` to `podman run` when container is in a pod doesn't work.

**Solution**: Port mapping must be on the pod, not the container!

```bash
# ❌ Wrong
podman pod create --name myweb
podman run -d -p 8080:80 --pod myweb nginx  # Port ignored!

# ✅ Right
podman pod create --name myweb -p 8080:80  # Port on pod!
podman run -d --pod myweb nginx
```

### Gotcha 2: Generated YAML Has Random Names

**Issue**: Podman generates random container names if you didn't specify them.

**Solution**: Name your containers explicitly!

```bash
# ❌ Random names
podman run -d --pod myweb nginx  # Gets name like "festive_turing"

# ✅ Explicit names
podman run -d --name web --pod myweb nginx
```

### Gotcha 3: Need to Clean Up Before Re-running play kube

**Issue**: `podman play kube` fails if resources already exist.

**Solution**: Use `podman kube down` first!

```bash
# Clean up existing resources
podman kube down app.yaml

# Then re-run
podman play kube app.yaml
```

---

## 💡 Pro Tips

### Tip 1: Use Fully Qualified Image Names

Generated YAML includes full image paths (docker.io/library/nginx:alpine). This is GOOD for production - explicit is better!

### Tip 2: Inspect Before Deploying

Always review generated YAML before deploying to production:

```bash
podman generate kube mypod > app.yaml
cat app.yaml  # Review it!
kubectl apply -f app.yaml
```

### Tip 3: Version Your YAML Files

Store Kubernetes YAML in git:

```bash
podman generate kube mypod > app.yaml
git add app.yaml
git commit -m "Generated K8s manifest for mypod"
```

### Tip 4: Use K8s YAML as Your "Source of Truth"

Instead of documenting how to run your app, just share the YAML:

```bash
# Instead of documenting:
# "Run podman pod create --name X with flags A, B, C..."

# Just share:
app.yaml  # Everything is defined here!
```

### Tip 5: Test Multi-Architecture Builds

If deploying to different architectures, test locally first:

```bash
podman build --platform linux/amd64,linux/arm64 -t myapp .
podman generate kube myapp > app.yaml
podman play kube app.yaml  # Test it works!
```

---

## 🚀 Quick Workflow Cheatsheet

```bash
# DEVELOPMENT WORKFLOW
podman pod create --name app -p 8080:80    # Create pod
podman run -d --pod app myimage            # Add container
podman generate kube app > app.yaml       # Generate YAML

# TESTING WORKFLOW  
podman play kube app.yaml                  # Test locally
curl localhost:8080                        # Verify works
podman kube down app.yaml                  # Clean up

# PRODUCTION WORKFLOW
kubectl apply -f app.yaml                  # Deploy to K8s
kubectl get pods                           # Check status
kubectl logs <pod>                         # View logs

# DEBUG WORKFLOW
kubectl get pod <name> -o yaml > debug.yaml  # Get from K8s
podman play kube debug.yaml                  # Run locally
podman exec -it <container> /bin/sh          # Debug
```

---

## 📊 Command Comparison

| Task | Podman Command | Kubernetes Command |
|------|----------------|-------------------|
| Run from YAML | `podman play kube app.yaml` | `kubectl apply -f app.yaml` |
| Stop/remove | `podman kube down app.yaml` | `kubectl delete -f app.yaml` |
| View resources | `podman ps --pod` | `kubectl get pods` |
| View logs | `podman logs <container>` | `kubectl logs <pod>` |
| Execute command | `podman exec -it <c> sh` | `kubectl exec -it <pod> sh` |

**Same concepts, different environments!**

---

## 🎯 The One-Liner Workflows

```bash
# Create pod and save YAML in one go
podman pod create --name app -p 8080:80 && \
podman run -d --pod app nginx && \
podman generate kube app > app.yaml

# Test, cleanup, retest from YAML
podman kube down app.yaml; podman play kube app.yaml

# Generate and deploy to K8s directly
podman generate kube mypod | kubectl apply -f -
```

---

## 📚 Additional Resources

- **Kubernetes YAML syntax**: yaml.org
- **K8s concepts**: kubernetes.io/docs/concepts
- **Podman K8s support**: docs.podman.io/en/latest/markdown/podman-kube.1.html

---

**Keep this reference handy for quick lookups!** 📋
