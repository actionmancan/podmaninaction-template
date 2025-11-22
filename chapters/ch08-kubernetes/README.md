# Chapter 8: Working with Kubernetes

## Overview

This chapter explores how Podman integrates with Kubernetes, allowing you to work with Kubernetes YAML files locally without needing a full Kubernetes cluster. You'll learn to generate Kubernetes manifests from existing containers and run Kubernetes YAML files using Podman.

## Learning Objectives

By completing this chapter, you will:

1. Understand Podman's relationship with Kubernetes
2. Generate Kubernetes YAML from containers and pods
3. Run Kubernetes manifests locally with `podman play kube`
4. Convert between container-native and Kubernetes-native workflows
5. Debug Kubernetes applications on your local machine

## Key Commands

- `podman generate kube` - Generate Kubernetes YAML from containers/pods
- `podman play kube` - Run Kubernetes YAML files with Podman
- `podman kube down` - Stop and remove resources from K8s YAML

## Prerequisites

- Completed Chapters 1-7
- Understanding of pods (Chapter 4)
- Basic familiarity with YAML syntax
- Knowledge of container networking (Chapter 2)

## Estimated Time

60-75 minutes

## Topics Covered

1. **Kubernetes Integration** - Why and how Podman works with K8s
2. **Generating YAML** - Creating K8s manifests from existing workloads
3. **Playing YAML** - Running K8s files locally
4. **Development Workflow** - Local development → K8s deployment cycle
5. **Debugging** - Testing K8s manifests before production deployment

## Real-World Applications

- **Local Development**: Develop K8s applications without a cluster
- **Testing**: Validate K8s manifests before deployment
- **Debugging**: Reproduce K8s issues locally
- **Migration**: Move applications between local and cluster environments
- **CI/CD**: Test deployments in pipelines

## Why This Matters

Kubernetes is the industry standard for container orchestration. This chapter shows you how to:
- Develop K8s applications locally
- Test K8s YAML without a cluster
- Debug production issues on your laptop
- Use K8s YAML as an alternative to docker-compose

## Success Criteria

You've mastered Chapter 8 when you can:

1. Generate Kubernetes YAML from a multi-container pod
2. Run a Kubernetes manifest using Podman
3. Explain the advantages of K8s YAML over docker-compose
4. Convert a local Podman setup to Kubernetes-ready manifests
5. Debug a K8s application locally

## Files in This Chapter

- `START-HERE.md` - Chapter introduction and roadmap
- `SESSION-PROGRESS.md` - Track your progress through phases
- `MY-LEARNINGS.md` - Your personal summary (created at end)
- `DAN-WALSH-WISDOM.md` - Dan's insights (created during book reading)
- `QUICK-REFERENCE.md` - Command cheatsheet (created at end)
- `CERTIFICATE.md` - Achievement recognition (created at end)

## Book Reference

**Chapter 8** in "Podman in Action" by Dan Walsh  
**Pages**: Approximately 145-168  
**Focus**: Kubernetes YAML integration with Podman

## Ready to Begin?

Open `START-HERE.md` and say "I'm ready" when you want to start learning!

