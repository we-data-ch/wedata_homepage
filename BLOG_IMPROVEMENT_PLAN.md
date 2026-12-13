# Blog Improvement Plan — Task List

> Progress tracker. Check off tasks as they complete. Update "Status" when stopping
> so work can resume mid-task. Last updated: see git log.

## Phase 1 — Correctness fixes (blocks everything else)

- [x] **1.1** Remove case-duplicate `Index.md` from git for `blog/Coding_road_map` and `blog/R_road_map`; ensure a lowercase `index.md` is tracked in every post folder (use `git mv` case rename). DONE via `git mv` two-step rename.
- [x] **1.2** Normalize YAML dates to ISO `YYYY-MM-DD` (quoted): `blog/Coding_road_map` (`10.07.2023` → `2023-07-10`). NOTE: `2026-05-hotpatchR_release` (2026-05-05) and `2026-05-Help_me_help_you` (2026-04-04) are future-dated — NEEDS USER DECISION: are these scheduled dates, or typos to fix to 2025?
- [x] **1.3** Fix broken `(...)[...]` markdown link pattern across all posts (scan found only `2025-12-02_TypR_release` one; fixed).
- [x] **1.4** Merge/deduplicate the two echarts posts: deleted `blog/2022-12-echarts4r/` (iframe-only, redundant with the real `Echarts4r` tutorial).
- [ ] **1.5** Rename post folders to `YYYY-MM-DD-slug` convention where missing (optional; breaks URLs — left undone pending decision).

## Phase 2 — Blog landing page (`blog.qmd`)

- [x] **2.1** Enable `feed: true`, `sort-ui: true`, `filter-ui: true` in `blog.qmd` listing. DONE — also added `paginate: 12` (old posts stay reachable) and `reading-time` field. Rendered OK.
- [ ] **2.2** Add missing `description:` and `image:` to all incomplete posts; add a default fallback image in `blog/_metadata.yml`.
- [ ] **2.3** Show reading-time + categories on listing cards.
- [ ] **2.4** Define clean category vocabulary; update inconsistent category lists across posts.

## Phase 3 — Per-post engagement

- [ ] **3.1** Add prev/next post navigation + "More posts" section at bottom of each post.
- [ ] **3.2** Verify OG/twitter-card meta renders per post (needs 2.2 done first).
- [ ] **3.3** Add post-footer CTA (contact, GitHub, follow links) via `blog/_metadata.yml`.
- [ ] **3.4** Enable `toc: true` in `blog/_metadata.yml` for all posts.

## Phase 4 — Homepage & navigation

- [ ] **4.1** Replace homepage "most recent" EJS with "Latest from the blog" 3-post section + "View all posts" link.
- [ ] **4.2** Restructure navbar: group Exercises/Projects/Activities into a dropdown.

## Status / Resume notes

- DONE through 1.4 (plus the Coding_road_map date fix). Next up: **Phase 2.1** (enable feed/sort-ui/filter-ui in blog.qmd). Pending user decisions: (a) future-dated 2026 posts, (b) folder renames (1.5).
