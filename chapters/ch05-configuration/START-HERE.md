# Chapter 5: Customization & Configuration Files 📋

**Status**: Ready to start!  
**Date**: November 5, 2025  
**Goal**: Master Podman configuration

---

## 🎯 What We're Learning Today

You've built containers and pods. Now we're learning **HOW TO CUSTOMIZE PODMAN** to work the way YOU want!

**The Big Picture:**
- Podman has hardcoded defaults (made by Dan Walsh's team)
- But every environment is different
- Configuration files let you override defaults
- Different config files control different things

**Real-World Example:**
- Dev machine: Use docker.io registry (lots of images)
- Production: Use only your company's private registry
- HPC systems: Configure SELinux labels differently
- All with the same Podman installation!

---

## 📚 Today's Approach (Flexible, 30-60 min)

We'll start simple and go deeper based on how much time you have:

### **CORE (30 minutes)** - Essential Configuration
- Phase 1: What Are Configuration Files? (5 min)
- Phase 2: Hands-On: Check Your Current Config (10 min)
- Phase 3: Real-World: Change a Registry (10 min)
- Phase 4: Dan Walsh Explains (5 min)

### **EXTENDED (45-60 minutes)** - Advanced Options
- Add Phases 5-6 if we have time
- Explore storage configuration
- Understand containers.conf options

---

## 🗂️ The Four Main Config Files (Dan's Architecture)

Dan organized Podman config around 4 libraries:

| File | Controls | When to Use |
|------|----------|-----------|
| **storage.conf** | Where images/containers live | Need more disk space |
| **registries.conf** | Which registries to search | Use private registry |
| **policy.json** | Image signature verification | Security-sensitive |
| **containers.conf** | Container defaults (everything else!) | Customize behavior |

**Key Insight from Dan:**
> "The problem with defaults is that they are best-guess estimates from developers. Not every environment has the same configuration."

---

## 💡 What Makes This Chapter Special

### **Unlike Previous Chapters:**
- Less "building things from scratch"
- More "understanding what's already there"
- More reading and less typing
- But still very practical!

### **Why This Matters:**
- You'll manage teams running Podman
- Different team members need different configs
- Knowing these files prevents config disasters
- This is "ops" knowledge

---

## 🚀 Let's Get Started!

**First question:** Which phase sounds good to start with?

**A)** Just CORE (30 min) - Understand the basics  
**B)** CORE + time permitting - Go as deep as we can  
**C)** Skip ahead to just trying to change something  

What's your preference? 🤔


