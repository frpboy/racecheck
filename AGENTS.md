This is a Blood package (`package.blood` + `.blood` files).
Run `blood guide` for syntax/laws, `blood guide std` for typed stdlib signatures, and `blood guide list` for all topics.
Run `blood check` and `blood test` after edits (both auto-sync disk).

Web companion: `web/index.html`, deployed on Vercel at https://racecheck.frpboy.in
(browser-side probing only; no public server-side arbitrary-URL probing).

Git: public repo https://github.com/frpboy/racecheck, remote
`git@ssh.github.com:frpboy/racecheck.git`. On the Muse VM, SSH port 22 is
blocked; push over port 443 with the registered VM key:
`GIT_SSH_COMMAND='ssh -p 443 -i ~/.ssh/id_ed25519 -o IdentitiesOnly=yes' git push`
