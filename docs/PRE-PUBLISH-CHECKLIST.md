# Before the first public push

- Choose the public Git author and committer email. Confirm the licence and
  ownership are appropriate for publication.
- If the existing commit metadata should stay private, keep the original
  history offline. Work in a disposable clone with a recoverable copy of the
  original refs. Configure the chosen identity in that clone. Review a root
  rebase that resets the author at each commit. For this linear history, one
  option is `git rebase --root --exec 'git commit --amend --no-edit --reset-author'`.
  Inspect all author and committer fields on the branch you plan to publish,
  confirm no branch or tag selected for publication points to the old history,
  compare the final tree with the backup, and rerun verification. The rewritten
  commits will have new hashes.
- Choose the public host, repository name, and final URLs. Set `REPO_URL` in
  `tools/build_site.py`, update the names and examples in `DEPLOY.md`, and
  rebuild and check the site at its intended path.
- Have a Malaysian lawyer read the nine genuine rows and the disclaimer before
  making any public claim that the flagged references are legal drafting faults.

## Decisions made

- Author and committer email: the history was rewritten to `Shinn Chong <shinnyx@gmail.com>` before publication.
- Public host and names: the source repository is `shinnc/malaysia-law-lean` on GitHub. The site is on Cloudflare Pages as project `malaysia-law-lean`, at https://malaysia-law-lean.pages.dev/.
- `REPO_URL` in `tools/build_site.py` is set to https://github.com/shinnc/malaysia-law-lean, and the site metadata uses the Pages address as its canonical URL.
- Still open: have a Malaysian lawyer read the nine genuine rows and the disclaimer before making any public claim that the flagged references are legal drafting faults.
