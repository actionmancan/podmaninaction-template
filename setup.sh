#!/bin/bash

# Podman Learning Journey - Setup Script
# This script initializes your personalized Podman learning environment

set -e

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  🎓 PODMAN IN ACTION - LEARNING JOURNEY 🎓"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "Welcome to your Podman mastery journey!"
echo "This course will take you from beginner to expert."
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# Prompt for learner's name
read -p "Enter your name: " LEARNER_NAME

if [ -z "$LEARNER_NAME" ]; then
    echo "Error: Name cannot be empty!"
    exit 1
fi

echo ""
echo "Great to meet you, $LEARNER_NAME! 👋"
echo ""
echo "Setting up your learning environment..."
echo ""

# Create learner info file
cat > LEARNER-INFO.md << EOF
# Learner Profile 🎓

**Name**: $LEARNER_NAME  
**Started**: $(date +"%B %d, %Y")  
**Course**: Podman in Action (11 Chapters)  
**Goal**: Master Podman from beginner to production expert!

---

## Your Journey

- [ ] Chapter 1: Podman Next Generation
- [ ] Chapter 2: Command Line
- [ ] Chapter 3: Volumes & Persistence
- [ ] Chapter 4: Pods
- [ ] Chapter 5: Configuration
- [ ] Chapter 6: Rootless Containers
- [ ] Chapter 7: systemd Integration
- [ ] Chapter 8: Kubernetes Integration
- [ ] Chapter 9: Podman as a Service
- [ ] Chapter 10: Security Isolation
- [ ] Chapter 11: Production Security

---

**Completion Status**: 0/11 chapters (0%)

Good luck on your journey! 🚀
EOF

# Update CURRENT-STATUS.md with learner's name
sed -i '' "s/YOUR_NAME_HERE/$LEARNER_NAME/g" CURRENT-STATUS.md 2>/dev/null || sed -i "s/YOUR_NAME_HERE/$LEARNER_NAME/g" CURRENT-STATUS.md

# Update FINAL-CERTIFICATE template
sed -i '' "s/YOUR_NAME_HERE/$LEARNER_NAME/g" FINAL-CERTIFICATE.md 2>/dev/null || sed -i "s/YOUR_NAME_HERE/$LEARNER_NAME/g" FINAL-CERTIFICATE.md

echo "✅ Created LEARNER-INFO.md"
echo "✅ Personalized CURRENT-STATUS.md"
echo "✅ Prepared your certificate template"
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  🎉 Setup Complete! 🎉"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "Next steps:"
echo "1. Read AI-START-HERE.md (for AI assistants)"
echo "2. Read README.md (course overview)"
echo "3. Start with chapters/ch01-podman-next-gen/START-HERE.md"
echo ""
echo "When ready, tell your AI assistant:"
echo "  \"I'm ready to start Chapter 1!\""
echo ""
echo "Good luck, $LEARNER_NAME! 🚀"
echo ""

