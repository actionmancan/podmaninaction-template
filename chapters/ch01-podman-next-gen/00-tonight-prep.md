# Tonight's Prep - Chapter 1
## Get Ready for Tomorrow's Interactive Session

**Time Required**: 20 minutes  
**Goal**: Build foundational vocabulary and mental models

---

## 📋 Pre-Session Checklist

### 1. Verify Your Setup (5 min)

```bash
# Run these quick checks:

# 1. Podman version
podman --version
# Expected: 5.5.0 or similar

# 2. Are you running rootless?
podman info --format '{{.Host.Security.Rootless}}'
# Expected: true

# 3. Can you pull an image?
podman pull alpine:latest
# Should download successfully

# 4. Can you run a container?
podman run --rm alpine echo "Ready for tomorrow!"
# Should print: Ready for tomorrow!
```

**✅ If all 4 work, you're set!**

**⚠️ If anything fails**: Make a note, we'll troubleshoot together tomorrow.

---

## 📖 Skim These Visuals (10 min)

Open: `02-visuals.md`

**Just look at these 3 diagrams** (don't read everything):

1. **Section 2**: Docker Architecture: The Daemon Problem
   - Notice the layers
   - Spot the "root" warnings

2. **Section 3**: Podman Architecture: Fork/Exec Simplicity  
   - Compare to Docker
   - Notice what's MISSING

3. **Section 4**: The Rootless Revolution
   - See the multi-user scenarios

**Quick Mental Note**: What's the biggest visual difference you notice?

---

## 🤔 Pre-Session Questions (5 min)

**Jot down quick answers** (just for yourself):

1. **From your experience (5/10 comfort):**
   - What's ONE thing you find confusing about containers?
   - What's ONE thing you'd like to be able to do confidently?

2. **As a manager:**
   - What's the #1 thing your team needs to understand about Podman?
   - What security question might leadership ask you?

3. **For tomorrow:**
   - Morning person or afternoon? (When's your best focus time?)
   - Prefer shorter frequent breaks or longer stretches?

**Don't overthink these - gut reactions are fine!**

---

## 🎯 Tomorrow's Session Preview

### **What We'll Do (60 min interactive)**

**Part 1: "Let me show you" (20 min)**
- I run commands, you observe
- We discuss what's happening
- Ask questions anytime
- No pressure to remember everything

**Part 2: "Let's try together" (20 min)**
- You drive, I navigate
- We solve problems collaboratively
- Intentional mistakes (learning opportunity!)
- Troubleshooting practice

**Part 3: "Your turn" (15 min)**
- You run exercises independently
- I'm available for help
- Focus on confidence-building
- No judgment, just learning

**Part 4: "Reflection" (5 min)**
- What worked for you?
- What should we adjust for Chapter 2?
- Set up spacing/review

---

## 💡 What to Expect Tomorrow

### **My Teaching Style (based on your preferences):**

✅ **Mix it up**: We'll experiment with different approaches
- Some demos
- Some hands-on
- Some discussion
- See what clicks for you

✅ **Interactive**: Not a lecture
- I ask YOU questions
- You predict outcomes
- We discover together
- Real-time adjustments

✅ **Mid-level pacing** (your comfort = 5/10)
- Not too basic (won't bore you)
- Not too advanced (won't lose you)
- Definitions when needed
- Build on what you know

✅ **Multiple goals addressed**:
- Technical understanding ✓
- Teaching your team ✓  
- Hands-on skills ✓

---

## 🎯 Success = Tomorrow You Can...

1. **Explain** to a colleague: "Here's why Podman is different from Docker"
2. **Run** basic commands confidently
3. **Understand** what's happening under the hood
4. **Troubleshoot** simple container issues
5. **Decide** what learning approach works best for YOU

---

## 📝 Optional Tonight (If You're Curious)

**Only if you have extra time/energy:**

- Skim `01-executive-summary.md` (5 min)
- Open the PDF to page 15 (just look at diagrams)
- Try one more podman command: `podman info | less`

**But don't overdo it!** We want fresh energy tomorrow.

---

## ⏰ Tomorrow's Plan

**When should we meet?**
- Your best focus time?
- Morning (8-9am)? 
- Mid-morning (10-11am)?
- Afternoon (2-3pm)?

**Format:**
- You tell me when you're ready
- We start with quick check-in (your questions/observations)
- 60-min interactive session
- Can extend if you're on a roll
- Can pause/resume if needed

---

## 🛌 Tonight's Task

1. ✅ Run the 4 setup checks above
2. ✅ Skim 3 visual diagrams
3. ✅ Think about the pre-session questions
4. ✅ Get good rest!
5. ✅ Come ready to learn interactively tomorrow

---

## 🎯 Tomorrow's Mindset

**Remember:**
- Mistakes = learning opportunities
- Questions = signs of engagement
- Confusion = normal part of process
- We adjust based on what works for YOU

**Your role:** Active participant, not passive receiver

**My role:** Guide, not lecturer

---

**See you tomorrow! 🚀**

*P.S. - If you try the setup checks and something's broken, don't stress. We'll fix it together as part of the learning!*

