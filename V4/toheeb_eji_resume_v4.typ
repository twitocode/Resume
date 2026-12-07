// ───────────────────────────────────────────────────────────────────────────
//  Toheeb Eji — Résumé
//  V4: Typst port of V3 (LaTeX)
//
//  Build:   typst compile toheeb_eji_resume_v4.typ
//  Watch:   typst watch   toheeb_eji_resume_v4.typ
// ───────────────────────────────────────────────────────────────────────────

#set document(title: "Toheeb Eji - Resume", author: "Toheeb Eji")

// Letter paper, LaTeX geometry: margin=.55in, top/bottom=.38in
#set page(
  paper: "us-letter",
  margin: (x: 0.55in, top: 0.38in, bottom: 0.38in),
)

// V3 renders in Caladea (Cambria-metric clone) at 11pt — Cambria is the
// closest system match and reproduces V3's line breaks almost exactly.
// (On Linux, install Caladea and put "Caladea" first.)
#set text(
  font: ("Cambria", "Georgia"),
  size: 11pt,
  lang: "en",
)

// \raggedright, \parindent=0, 11pt baselineskip ≈ 13.6pt
#set par(justify: false, leading: 0.57em, spacing: 0.8em)
#set par(first-line-indent: 0pt)

// itemize: leftmargin=.45in, labelsep=.11in, itemsep=1pt, topsep=1.5pt
#set list(
  marker: [•],
  indent: 0.24in,
  body-indent: 0.16in,
  spacing: 7.3pt,
)

// keep bullets snug against the entry heading above them
#show list: set block(above: 7.5pt, below: 1.5pt)

// underlined, blue links (was \newcommand{\link}[2])
#let lk(url, body) = link(url, underline(text(fill: rgb(0, 0, 255), body)))

// Section heading: bold caps + hairline rule underneath
// (V3: \titleformat{\section}{\bfseries\large} + \rule; 12pt = \large at 11pt)
#let section(title) = block(
  width: 100%,
  above: 14pt,
  below: 12.2pt,
  stroke: (bottom: 0.6pt),
  inset: (bottom: 7pt),
  text(size: 12pt, weight: "bold", upper(title)),
)

// Left title / right date row (was "\hfill")
#let entry(head, tail) = grid(
  columns: (1fr, auto),
  align: (left, right),
  column-gutter: 10pt,
  head,
  tail,
)

#let sep = [ | ]

// ═══════════════════════════════════════════════════════════════════════════
//  HEADER
// ═══════════════════════════════════════════════════════════════════════════

#align(center, stack(
  spacing: 9.3pt,
  text(size: 17.28pt, weight: "bold")[Toheeb Eji],
  text(size: 11pt)[
    (647) 207-6299 #sep toheebeji\@gmail.com #sep
    #lk("https://linkedin.com/in/toheebeji")[LinkedIn] #sep
    #lk("https://github.com/twitocode")[GitHub] #sep
    #lk("https://toheebeji.com")[Portfolio]
  ],
))

// ═══════════════════════════════════════════════════════════════════════════
//  EDUCATION
// ═══════════════════════════════════════════════════════════════════════════

// V3's header sits 8pt above the first rule (LaTeX had \vspace{-8pt})
#v(4pt)
#section[Education]

#entry(
  [*McMaster University* #sep Hamilton, ON],
  [*Sep. 2025 - Expected Apr. 2029*],
)
// degree line hugs the entry row (V3 used a bare \\ inside the same paragraph)
#v(-2.6pt)*_B.A.Sc. in Computer Science, Minor in Statistics - 3.78 GPA_*\
_Relevant Coursework: Data Structures & Algorithms, Computer Architecture, Discrete Mathematics, Linear Algebra, Probability & Statistics_

// ═══════════════════════════════════════════════════════════════════════════
//  EXPERIENCE
// ═══════════════════════════════════════════════════════════════════════════

#section[Experience]

#entry(
  [*Software Developer* #sep *Google Developer Group* (_Sentinel_)],
  [#lk("https://github.com/DSC-McMaster-U/sentinel")[GitHub] #h(9pt) *Sep. 2026 - Present*],
)
- Built the standalone *MCP* server for Sentinel in *Python* with a lifespan-managed *GitHub API* adapter and injectable HTTP transport for deterministic offline testing.
- Implemented MCP tools for agentic PR security reviews (*Pydantic* schema normalization and `ToolError` handling), validated with *pytest* unit tests.

#v(10.3pt)
#entry(
  [*Web Developer* #sep *McMaster Computer Science Society (CSS)*],
  [*Sep. 2026 - Present*],
)
- Developed and maintained the society's public web platform in *Next.js*, *React*, and *TypeScript*, refactoring core UI components and data schemas for maintainability and extensibility.
- Improved cross-browser consistency and responsive mobile layouts in *Tailwind CSS*, while standardizing code formatting and repository tooling across team pull requests.

// ═══════════════════════════════════════════════════════════════════════════
//  PROJECTS
// ═══════════════════════════════════════════════════════════════════════════

#section[Projects]

#entry(
  [*Sift* #sep _Go, React, TypeScript, SQLite_],
  [#lk("https://github.com/twitocode/sift")[GitHub] #h(9pt) *Jul. 2026 - Aug. 2026*],
)
- Built a search engine in *Go* crawling 500k pages in ∼30 min (256 spiders) and indexing in ∼3 min; cut a 20k-URL crawl by ∼70% (∼7 to ∼2 min) via a cooldown *min-heap* frontier and *DNS negative cache*.
- Scaled indexing to 500k pages and cut indexer RAM from 7 GB to 2 GB by replacing full-table loads with batched parallel workers and *optimizing Go struct alignment and field sizes.*
- Eliminated duplicate URLs and near-duplicate HTML pages from scratch using a custom *bitset Bloom filter* (*xxh3* double hashing) and asynchronous *SimHash fingerprinting* with *union-find clustering*.
- Built a *memory-mapped* binary inverted index and a *Top-K min-heap* *BM25* ranker with Snowball stemming and token-coverage scoring.

#v(9.3pt)
#entry(
  [*Serene* #sep _React, Next.js, TypeScript, Tailwind CSS, C\#, ASP.NET Core, PostgreSQL_],
  [#lk("https://github.com/twitocode/serene")[GitHub] #h(9pt) *Jul. 2025 - Jan. 2026*],
)
- Built and deployed a full-stack mental health platform for McMaster students using *Next.js*, *ASP.NET Core*, *Entity Framework Core*, and *PostgreSQL* on *Vercel* and *Railway*.
- Personalized resource recommendations via a custom *RAG pipeline* over *pgvector* using cached *Qwen3* embeddings on *OpenRouter*, and automated daily prompts with *Google Gemini* and Quartz.NET.
- Automated build and regression checks with *GitHub Actions CI pipelines* running *xUnit* backend tests, *React Testing Library* unit tests, and *Playwright* E2E flows with MSW mocking.

#v(9.3pt)
#entry(
  [*Waypoint* (*DeltaHacks 12*) #sep _TypeScript, React, Tailwind CSS, Mapbox GL JS, Docker_],
  [#lk("https://github.com/twitocode/deltahacks-2026")[GitHub] #h(9pt) *Jan. 2026*],
)
- Built the *React*, *TypeScript*, and *Mapbox GL JS* 3D visualization client with *TanStack Query* to render predictive search-and-rescue probability heatmaps and 12-hour forecast intervals in real time.
- Defined the frontend--backend API contract for time-stepped heatmap payloads, built interactive map tooltips and loading states, and containerized the *FastAPI* backend with *Docker* for *Google Cloud Run*.

// ═══════════════════════════════════════════════════════════════════════════
//  TECHNICAL SKILLS
// ═══════════════════════════════════════════════════════════════════════════

#section[Technical Skills]

*Languages:* Go, C\#, TypeScript, JavaScript, Python, SQL, HTML/CSS, Java\
*Frameworks:* React, Next.js, ASP.NET Core, EF Core, FastAPI, Tailwind CSS\
*Libraries:* MCP, Pydantic, pgvector, Playwright, xUnit, pytest, Zod, Zustand, shadcn/ui, Mapbox GL JS\
*Developer Tools:* Git, GitHub Actions, Docker, PostgreSQL, SQLite, Google Cloud Run, Vercel, Railway
