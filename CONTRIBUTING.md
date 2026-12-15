# Contributing

Tools change faster than videos. If a version, flag or file in a lab no longer works, your fix helps everyone after you. It is also real open-source practice.

## Two kinds of pull request
| You want to | Change files in | Please include |
|---|---|---|
| Fix a lab, a version or the app | `labs/`, `app/`, `setup/` | What broke, the error, and a link to the release note or docs |
| Share your own project | `community/<your-github-name>/<project>/` | A README that says what it does and how to run it |

Keep the two apart, and fix one thing per pull request.

## Steps
1. Fork the repo and create a branch: `git switch -c fix-lab-20-postgres-version`.
2. Make the change. If a later lab has the same file in its `finished/` folder, change it there too. Find copies with `grep -rn "the old text" labs/`.
3. Run `./check.sh`. For the app, also run `npm run lint` and `npm test`.
4. Open the pull request and fill in the template.

If your fork also holds your own lab work, branch from the course repo so that work stays out of the pull request:

```bash
git remote add upstream https://github.com/pravinmishraaws/advanced-devops-labs.git
git fetch upstream
git switch -c fix-lab-20-postgres-version upstream/main
```

## Never commit
- AWS keys, tokens, passwords or `.env` files
- Your AWS account ID: use `123456789012`
- Real company or client names

If you pushed a key by mistake, revoke it first. Deleting the commit is not enough.
