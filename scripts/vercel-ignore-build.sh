#!/bin/sh
# Vercel "Ignored Build Step": exit 0 skips the build, exit 1 runs it.
# Deploy only when the commit message contains --build.

msg="${VERCEL_GIT_COMMIT_MESSAGE:-$(git log -1 --pretty=%B 2>/dev/null)}"

case "$msg" in
  *--build*)
    echo "Commit message contains --build: building."
    exit 1
    ;;
  *)
    echo "No --build in the commit message: skipping the build."
    exit 0
    ;;
esac
