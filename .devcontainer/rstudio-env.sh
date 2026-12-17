#!/usr/bin/env bash
# Pass environment variables from the codespace to RStudio. RStudio Server
# starts R sessions with a cleaned-up environment, but R reads ~/.Renviron at
# startup, and the Git pane and terminal inherit the session's environment.
#   GITHUB_TOKEN, GITHUB_SERVER_URL: needed by the codespace's credential helper
#     (/.codespaces/bin/gitcredential_github.sh), so pushing from RStudio works
#   RENV_*: set in devcontainer.json (containerEnv), so renv in RStudio uses
#     precompiled packages and the cache in /workspaces
# Runs on every attach, because the token may change between starts.
set -eu
umask 077

renviron="$HOME/.Renviron"
vars="GITHUB_TOKEN GITHUB_SERVER_URL RENV_CONFIG_REPOS_OVERRIDE RENV_PATHS_CACHE"

# Diagnostic: record when this runs and which variable names it sees (no values)
echo "$(date -Is) run; vars: $(env | grep -E '^(GITHUB|CODESPACE|RENV)' | cut -d= -f1 | tr '\n' ' ')" >> "$HOME/rstudio-env.log"

touch "$renviron"
# Replace old values, keep any other lines
grep -v -E "^($(echo $vars | tr ' ' '|'))=" "$renviron" > "$renviron.tmp" || true
for v in $vars; do
  if [ -n "${!v:-}" ]; then
    printf '%s=%s\n' "$v" "${!v}" >> "$renviron.tmp"
  else
    echo "rstudio-env: $v not set; left out of $renviron" >&2
  fi
done
mv "$renviron.tmp" "$renviron"
chmod 600 "$renviron"

echo "rstudio-env: variables passed to RStudio (restart the R session to pick them up)"
