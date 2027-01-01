# Resume notes: paused 1 January 2027

## Portfolio (manishlalwani0410.github.io)

**Live now (main, b466b2f):** the "9:00 AM" time-loop office game, with:
- the phone sprite and layout fix;
- `/plain/` as a game save file;
- blog post `/blog/blood-portfolio.html`.

Deploys go through GitHub Actions: `.github/workflows/deploy.yml` runs `site/build.sh`.

**Paused: Part B, the game on Mumbai time.** It's on branch `feat/mumbai-time` (a66ee2c, pushed to origin). The local worktree is `..\pf-mumbai-time`.
- **Built so far:**
  - Time arrives through `web.Env.now_ms` at mount. Testing params: `?scene=office|commute|weekend&commute=1..5&spot=<slug>&now=<epoch>`.
  - New files: `pf/clock`, `pf/commute`, `pf/weekend`, `pf/scenes`, `pf/scenes_tests`, and `public/scenes.css`, which is linked from `chrome.head`.
  - `game.State` has a `world` field, and the office wall clock advances 75 min per fragment.
- **Status:** `blood check` passes, all 30 tests pass, and it builds. The wasm is 236,718 B, up from 194,495. The `?now=` scene-picker browser checks had started passing.
- **Remaining:**
  1. Finish the browser checks: each commute game's win path, the weekend spots, the office clock, `play.py` (47 checks) and `mfix.py` (51).
  2. Rebase onto `origin/main`. Main changed `blog.blood`, `plain.blood`, `content.blood` and `styles.css`.
  3. Rerun every check, including `a4check.py` (26).
  4. Review the screenshots, push to main and verify the live site.
  5. Add a short Mumbai-time section to the blog post.
- **Helpers in %TEMP%:**
  - checkpoint: `mb_checkpoint.md`;
  - scripts: `gr_b.ps1`, `mb_py.ps1`, `mb_check.py`, `play_b.py`, `mfix_b.py`;
  - main-site helpers: `gr.ps1`, `a4.sh`, `play.py`, `mfix.py`, `a4check.py`.
- **Codespace `airflow-dev-x4wq4g546p4h674w` (stopped):**
  - Part B build dir: `/root/pfB/site`. The main build dir is `/root/pf/site`.
  - Run `source /root/env.sh` before any build. It also strips the `/tmp` ACL.

## Open source

**Airflow:** at the 5-open-PR limit. Open PRs are #80181, #80003, #79891, #79892 and #79895.
- **Queued, waiting for a free slot:** two Databricks fixes, already pushed to the fork. Descriptions are in %TEMP%.
  1. `fix/databricks-pipeline-name-exact-match` (`af_pr_db_pipeline.md`). Open this one first.
  2. `fix/databricks-sql-avro-temporal-columns` (`af_pr_db_avro.md`).
- **Waiting on maintainers:**
  - PyIceberg #5052 and #5061 are approved.
  - You approved DataFusion #1879.
  - Hamilton #1898 is merged.
