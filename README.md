# 🎓 Podman in Action - Learning Template

**Your Personal Journey to Podman Mastery**

This is a structured, interactive learning environment to master Podman from beginner to production expert!

---

## 🚀 Quick Start

### Step 1: Run Setup

```bash
./setup.sh
```

This will:
- Ask for your name
- Create your personalized learning profile
- Initialize your progress tracking
- Prepare your completion certificate

### Step 2: Start Learning!

1. **For AI Assistants**: Read `AI-START-HERE.md` first (CRITICAL!)
2. **For You**: Read this README
3. **Begin**: `chapters/ch01-podman-next-gen/START-HERE.md`

---

## 📚 Course Overview

**11 Chapters | 70+ Hours | Production-Ready Skills**

```
Chapter 1:  Podman Next Generation      (Daemonless architecture!)
Chapter 2:  Command Line                (Master the CLI)
Chapter 3:  Volumes & Persistence       (Data management)
Chapter 4:  Pods                        (Multi-container apps)
Chapter 5:  Configuration               (Customize Podman)
Chapter 6:  Rootless Containers         (Revolutionary security!)
Chapter 7:  systemd Integration         (Services & automation)
Chapter 8:  Kubernetes Integration      (Portable YAML)
Chapter 9:  Podman as a Service         (RESTful API)
Chapter 10: Security Isolation          (Deep dive into security)
Chapter 11: Production Security         (Deploy with confidence!)
```

---

## 🎯 What You'll Learn

### Foundation Skills
- Container lifecycle management
- Image building and distribution
- Volume and storage strategies
- Pod orchestration
- Configuration customization

### Advanced Capabilities
- Rootless container technology
- systemd service integration
- Kubernetes YAML workflows
- RESTful API management
- Remote Podman operations

### Production Expertise
- Security isolation mechanisms (namespaces, capabilities, SELinux)
- Secrets management
- Resource limits and hardening
- Image trust and verification
- Defense-in-depth strategies

---

## 📖 How This Course Works

### The Learning Method

**Hands-On First Approach:**
1. **Phase 1-4**: Interactive hands-on exercises (40-45 min)
2. **Phase 5**: Book reinforcement - Dan Walsh's insights (10-15 min)
3. **Phase 6**: Consolidation - Lock it in with retrieval practice (5 min)

### Key Principles

✅ **You build commands** - Not copy/paste! Multiple choice command building  
✅ **You run commands** - Hands-on in your terminal  
✅ **Visual learning** - Diagrams and visual explanations  
✅ **Theory + Practice intermingled** - Understand the "why" while doing the "how"  
✅ **Safety first** - Never alter your host system during learning  

---

## 🤖 For AI Assistants

**READ `AI-START-HERE.md` BEFORE EVERY CHAPTER!**

This file contains:
- Complete teaching methodology
- Learner preferences and style
- What works and what doesn't
- Critical safety rules

**Key Teaching Rules:**
- Build commands via multiple choice (never give complete commands first)
- User runs all commands in their terminal
- Use ASCII diagrams for visual concepts
- Provide progress updates every 10-15 minutes
- Intermingle theory with hands-on practice
- **NEVER suggest commands that alter the host system**

---

## 📁 Repository Structure

```
podman-learning-template/
├── setup.sh                    # Run this first!
├── README.md                   # This file
├── AI-START-HERE.md           # For AI assistants (read first!)
├── CURRENT-STATUS.md          # Your progress dashboard
├── LEARNER-INFO.md            # Created by setup.sh
├── FINAL-CERTIFICATE.md       # Your completion certificate (hidden until done!)
│
├── chapters/
│   ├── ch01-podman-next-gen/
│   ├── ch02-command-line/
│   ├── ch03-volumes/
│   ├── ch04-pods/
│   ├── ch05-configuration/
│   ├── ch06-rootless/
│   ├── ch07-systemd/
│   ├── ch08-kubernetes/
│   ├── ch09-service/
│   ├── ch10-security-isolation/
│   └── ch11-security-considerations/
│
├── reference/
│   └── podman-cheatsheet.md
│
└── Podman-in-Action-FULL-TEXT.txt  # Dan Walsh's complete book
```

### Each Chapter Contains:
- `START-HERE.md` - Chapter introduction
- `README.md` - Chapter overview
- `SESSION-PROGRESS.md` - Live progress tracker
- `MY-LEARNINGS.md` - Your personal notes (empty template)
- `DAN-WALSH-WISDOM.md` - Dan's insights from the book
- `QUICK-REFERENCE.md` - Command cheatsheet

---

## 🎓 About the Author

**Dan Walsh** - Creator of Podman, SELinux expert, Red Hat Principal Software Engineer

This course is based on **"Podman in Action"** published by O'Reilly Media.

Dan's philosophy: *"Containers should be secure by default, not as an afterthought."*

---

## ⚙️ Prerequisites

### Required:
- Basic command line knowledge
- Terminal/shell access
- Podman installed (or Podman Machine for Mac/Windows)

### Optional but Helpful:
- Docker experience (but not required!)
- Basic Linux knowledge
- Understanding of containers concepts

### Installation:

**Linux:**
```bash
sudo dnf install podman  # Fedora/RHEL
sudo apt install podman  # Ubuntu
```

**Mac:**
```bash
brew install podman
podman machine init
podman machine start
```

**Windows:**
```powershell
winget install RedHat.Podman
podman machine init
podman machine start
```

---

## 🎯 Learning Tips

### For Success:
1. **Take your time** - This is a 70+ hour journey
2. **Do the hands-on** - Don't just read, DO!
3. **Use the AI assistant** - It's your pair programming partner
4. **Take notes** - Fill in your MY-LEARNINGS.md files
5. **Practice retrieval** - Phase 6 of each chapter locks it in
6. **Ask questions** - Curiosity drives learning

### Common Pitfalls to Avoid:
- ❌ Skipping hands-on exercises
- ❌ Just copying commands without understanding
- ❌ Rushing through chapters
- ❌ Not using visual diagrams
- ❌ Skipping Dan's wisdom sections

---

## 🏆 Completion & Certification

When you complete all 11 chapters:
- ✅ You'll have mastered 100+ Podman commands
- ✅ You'll be production-ready
- ✅ You'll earn your completion certificate
- ✅ You'll be a **Podman Expert**!

Your `FINAL-CERTIFICATE.md` will be personalized with:
- Your name
- Completion date
- Skills mastered
- Achievement highlights

---

## 🚀 Ready to Begin?

### Right Now:
```bash
./setup.sh
```

### Then:
1. AI reads `AI-START-HERE.md`
2. You read `chapters/ch01-podman-next-gen/START-HERE.md`
3. Tell your AI: **"I'm ready to start Chapter 1!"**

---

## 📞 Support

- **Book**: "Podman in Action" by Dan Walsh (O'Reilly)
- **Official Docs**: https://podman.io
- **Community**: https://github.com/containers/podman

---

## 🙏 Credits

This learning template is based on a proven methodology that successfully taught Podman from zero to expert level.

Special thanks to:
- **Dan Walsh** - For creating Podman and writing an excellent book
- **Red Hat** - For supporting open source container technology
- **The Podman Community** - For building amazing tools

---

**Now let's get started on your Podman mastery journey!** 🎓🚀

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  From zero to hero - Your journey begins now!
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

