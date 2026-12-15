# Lab 39: Keep secrets out of Git

**Needs:** Lab 32, [gitleaks](https://github.com/gitleaks/gitleaks) 8.30 and Python 3. **Files:** `.pre-commit-config.yaml`, `.github/workflows/ci.yaml`, `.github/rulesets/main.json`

Copy this lab's `finished` files into `book-review-devops` (they are hidden files, so copy the two names above).

```bash
gitleaks git . --redact          # scan every commit that you have
pip install pre-commit
pre-commit install

# a fake key, in the AWS format
KEY=AKIA$(openssl rand -base64 200 | tr -dc 'A-Z2-7' | head -c 16)
printf "AWS_ACCESS_KEY_ID=$KEY\nAWS_SECRET_ACCESS_KEY=$(openssl rand -base64 30)\n" > config.env
git switch -c demo/leak && git add config.env && git commit -m "feat: add config"
```

**You should see:** `Failed`, and no commit. If you skip the hook with `--no-verify`, GitHub refuses the push.

Then add the rule for `main`, and try to merge a pull request with a key:

```bash
REPO=$(gh api user --jq .login)/book-review-devops
gh api repos/$REPO/rulesets --input .github/rulesets/main.json --jq .enforcement
```

**Two traps that we found:**
- The `gitleaks-system` hook in version 8.30.1 needs `pass_filenames: false`. Without it, the hook scans nothing and says `Passed`.
- Gitleaks ignores the example key from the AWS documentation. Test with a random key.

**Before Lab 48:** remove the rule, because the next labs push directly to `main`.
