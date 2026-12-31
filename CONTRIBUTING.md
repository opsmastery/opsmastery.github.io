# Contributing

Thanks for helping with this site.

- **Set up your clone once:** `git config core.hooksPath .githooks`. It turns on the git hooks.
- **Before you open a pull request:** run `scripts/ci.sh`, then open the pages you changed in a browser, in the dark and light themes if the page has both. Paste the last lines of the script's output in the pull request.
- **Plain HTML and CSS.** No build step and no new external fonts or scripts.
- **Claims need a source.** A number or a feature on a page has to match a release of the tool it describes.
- **A merge to `main` publishes the site.** Keep one change per pull request.

Commits use Conventional Commits, for example `docs(site): correct the install command`.
