# source this: exports GH_TOKEN from the git credential manager login (DataCraftsmanAU); prints nothing.
export PATH="$PATH:/c/Program Files/GitHub CLI"
export GH_TOKEN="$(printf 'protocol=https\nhost=github.com\nusername=DataCraftsmanAU\n\n' | GCM_INTERACTIVE=never git credential fill 2>/dev/null | sed -n 's/^password=//p')"
