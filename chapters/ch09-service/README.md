# Chapter 9: Podman as a Service

## Overview

This chapter explores how Podman can provide a REST API service, enabling remote access and Docker-compatible tooling. You'll learn to run Podman as a socket-activated service, use docker-compose with Podman, and control Linux containers from Windows or Mac.

## Learning Objectives

1. Understand the Podman REST API
2. Start and configure the Podman service
3. Use docker-compose with Podman
4. Access Podman remotely from different operating systems
5. Configure secure remote connections

## Key Commands

- `podman system service` - Start the Podman API service
- `systemctl --user start podman.socket` - Enable socket activation
- `podman --remote` - Use Podman remotely
- `docker-compose` with `DOCKER_HOST` environment variable

## Prerequisites

- Completed Chapters 1-8
- Understanding of systemd (Chapter 7)
- Basic networking knowledge
- Familiarity with REST APIs

## Estimated Time

60-75 minutes

## Why This Matters

- Run docker-compose without Docker
- Remote container management
- Programmatic API access
- Cross-platform development
- Tool compatibility (docker-py, Portainer, etc.)

## Success Criteria

You've mastered Chapter 9 when you can:

1. Start the Podman service with systemd
2. Configure docker-compose to use Podman
3. Access Podman remotely from another machine
4. Understand Docker API compatibility
5. Troubleshoot connection issues

## Ready to Begin?

Open `START-HERE.md` when ready to start learning!

