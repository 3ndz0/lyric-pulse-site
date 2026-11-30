#!/bin/bash
# .git/hooks/pre-commit
# Automated Git pre-commit script to log human authorship metrics.
# Save this file as '.git/hooks/pre-commit' and run: chmod +x .git/hooks/pre-commit

LOG_FILE=".git/authorship_audit.log"
TIMESTAMP=$(date +"%Y-%m-%d %H:%M:%S")
CURRENT_USER=$(git config user.name)
CURRENT_EMAIL=$(git config user.email)

echo "========================================" >> "$LOG_FILE"
echo "Timestamp: $TIMESTAMP" >> "$LOG_FILE"
echo "Author:    $CURRENT_USER <$CURRENT_EMAIL>" >> "$LOG_FILE"

echo "Staged changes summary:" >> "$LOG_FILE"
git diff --cached --stat >> "$LOG_FILE"
SIGN_COMMITS=$(git config --bool commit.gpgsign)
echo "Cryptographic signing enabled: ${SIGN_COMMITS:-false}" >> "$LOG_FILE"
if [ -d "$HOME/.wakatime" ]; then
    echo "WakaTime integration: Detected" >> "$LOG_FILE"
else
    echo "WakaTime integration: Not found locally" >> "$LOG_FILE"
fi

echo "Authorship audit log updated successfully."
exit 0
