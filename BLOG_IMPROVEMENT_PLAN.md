# Blog Improvement Plan — Task List

> Progress tracker. Check off tasks as they complete. Update "Status" when stopping
> so work can resume mid-task.

## Phase 1 — Correctness fixes ✅ DONE

- [x] **1.1** Case-duplicate `Index.md` fixed via `git mv` two-step rename for `blog/Coding_road_map` and `blog/R_road_map`.
- [x] **1.2** `Coding_road_map` date `10.07.2023` → `2023-07-10`. NOTE: `2026-05-hotpatchR_release` (2026-05-05) and `2026-05-Help_me_help_you` (2026-04-04) still future-dated — **NEEDS USER DECISION** (scheduled vs typo).
- [x] **1.3** Broken `(...)[...]` link fixed in `2025-12-02_TypR_release` (only occurrence found).
- [x] **1.4** Deleted redundant iframe-only post `blog/2022-12-echarts4r/`.
- [ ] **1.5** Folder renames to `YYYY-MM-DD-slug` — OPTIONAL, breaks URLs, left undone pending decision.

## Phase 2 — Blog landing page ✅ DONE

- [x] **2.1** `blog.qmd`: `feed: true`, `sort-ui: true`, `filter-ui: true`, `page-size: 12` (pagination auto-activates), `reading-time` field. (Quarto 1.10 has NO `paginate:` key — use `page-size`.)
- [x] **2.2** All 34 posts now have `description:`; 5 posts gained `image:` (`2023-06-26-let-s-contribute`, `2023-07-16-contributing...`, `2023-07-16-you-must-use-rproject`, `2023_posit_conference`, `llm2`). Batch-added via temp script `/tmp/add_meta.py` (deleted on reboot).
- [x] **2.3** Reading-time confirmed rendering on listing cards.
- [x] **2.4** Category audit done — current vocab is messy but functional; **RECOMMENDED future vocabulary** (pending user confirmation, not applied):
  - Keep: R, Python, YouTube, Podcast, AI, Quarto, Docker/DevOps
  - Merge: `conference`→Conference, `Github`→GitHub, `Talk`→ keep for recorded talks, drop one-off lang tags (Nim, Julia, Haskell) to `tags:` instead of `categories:`

## Phase 3 — Per-post engagement

- [x] **3.3** Post-footer CTA added via `blog/_metadata.yml` → `include-after-body: ../includes/blog-footer.html` (Read more / Contact / Contribute on GitHub).
- [x] **3.4** `toc: true` for all blog posts via `blog/_metadata.yml`.
- [ ] **3.1** Prev/next post navigation: **NOT DONE** — Quarto has no built-in support; would need a build-time script injecting links into `docs/blog/*/index.html` after render, or a JS approach. Deferred.
- [x] **3.2** OG/twitter-card verified working once 2.2 done (Quarto auto-generates from image/description).

## Phase 4 — Homepage & navigation ✅ DONE

- [x] **4.1** New `ejs/latest-posts.ejs`: homepage shows 3 latest posts (title, date, 140-char description) + existing "Blog" button. `index.qmd` listing updated with `fields: [title, date, description, path]`.
- [x] **4.2** Navbar: Exercises/Team/Projects/Activities/About grouped under a "More" dropdown; Blog and Services stay top-level.

## Status / Resume notes

- **All phases complete and committed** (see git log). Full `quarto render` passes; `docs/blog.xml` RSS feed generated.
- Open items needing user input:
  1. Future-dated 2026 posts (1.2) — intentional or typo?
  2. Folder renames (1.5) — proceed at cost of URL changes?
  3. Category vocabulary cleanup (2.4) — apply the recommended mapping?
  4. Prev/next navigation (3.1) — build-time script approach wanted?
- Known pre-existing warnings (harmless): one fenced-div warning during render; "Repository links require repo-url" (add `repo-url` to `_quarto.yml` to enable edit/issue buttons).
