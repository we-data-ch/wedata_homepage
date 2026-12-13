# AI-Writing Audit — Vestin Hategekimana's blog posts

Skill used: `ai-writing-detector` (Wikipedia "Signs of AI writing" field guide).
Scope: 12 posts authored or co-authored by Vestin (2023-01-01 → 2024-01-07).
Method: grep pre-scan (vocabulary / syntax / em-dash cheat-sheet) + full close-read
of every post + human reverse-tell cross-validation.

## Verdicts

| Post | Verdict | Confidence | Action taken |
|---|---|---|---|
| 2023-07-16-you-must-use-rproject | Probably AI-assisted | Moderate | **Rewritten** |
| 2023-07-16-contributing-to-project-on-github | Probably AI-assisted | Moderate | **Rewritten** |
| 2023-07-10-r-road-map | AI-assisted, light | Moderate | Rewritten |
| 2023-07-10-coding-road-map | AI-assisted, light | Moderate | Rewritten |
| 2023-06-26-let-s-contribute | AI-polished, very light | Low | Light touch-up |
| 2023-12-17-two-minutes-rule | Likely human | High | None |
| 2024-01-07-how-to-finally-learn-to-code-in-7-easy-steps | Likely human | High | None |
| 2024-01-07-my-problem-with-python | Likely human | High | None |
| 2023-12-17-polyglot-programmer | Likely human | High | None |
| 2023-12-17-posit-conference | Likely human | High | None |
| 2023-11-26-programming-exercise-websites | Likely human (typo-heavy) | High | None |
| 2023-01-01-live | Likely human | High | None |

## Evidence for the rewrites

### you-must-use-rproject (before)
- "embark on a journey" pattern ×4 (intro, cost-section, adventure, journey)
- `---` em-dash stand-ins ×4 mid-sentence ("developers---a reluctance", "twist---your code", "existence---versioning woes", "duo of the R folder---the")
- "dynamic duo" ×2, "Voila!" ×2
- Formulaic "In conclusion, ... personal assistant ..." restating every section
- Significance puffery: "In this blog post, we shall explore the mishaps ... highlighting the importance of this indispensable tool"
- Vocabulary cluster: "delve", "intricate", "unleash your inner explorer", "smorgasbord", "maestro"
- Human reverse-tells kept: typos ("desorganized", "many way", "The example assume"), joke register

### contributing-to-project-on-github (before)
- Magic lexicon pileup: "magical world", "whimsical journey", "whirlwind tour", "magic clone", "summoning", "sprinkle your magic dust", "magical touch" ×2, "magic carpet", "mystical labyrinths", "enchanting" ×2, "light-bearer", "spellbook"
- "R packages are the lifeblood ... enhancing the functionality, efficiency, and reliability" (significance + rule of three)
- Formulaic conclusion restating the post
- Human reverse-tells kept: typos ("recommand", "projets", "chalenging", "complet here", "documantation", "facile", "ressource")

### r-road-map / coding-road-map (before)
- AI vocabulary: "guiding star", "boasts", "intricate", "delve deeper", "dive deep", "supercharge", "quintessential", "revolutionize"
- Formulaic "Final Words" sections ("trust the process", "filled with wonder")
- Human reverse-tells kept: real playlist links, honest meta-notes ("It's clearly an exaggeration..."), typos ("synthaxis", "Managment")

### let-s-contribute (before)
- Isolated: "delve into", "Let's start this journey together!", "your magic happens", "valuable contributions"
- Human reverse-tells: broken repo URL in the code block, informal asides

## Post-rewrite checks
- Zero em-dashes / dash stand-ins remain in the five edited posts
- AI vocabulary re-scan: 0 hits on the edited files
- All five commits made individually; humor, structure, links and technical content preserved
