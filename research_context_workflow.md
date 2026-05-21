# Research Context Source-Grounded Writing Workflow

Purpose: write `chapters/01_introduccion.typ` → `Research Context` with the lowest possible hallucination risk. Every factual sentence should be traceable to a paper excerpt, not to model memory.

## Non-negotiable rule

No claim enters the manuscript unless it is backed by a source card containing:

- bibliographic key / DOI / URL;
- access route used: local PDF, publisher page, arXiv, institutional open copy, etc.;
- exact quoted excerpt copied from the source text;
- page number or section when available;
- atomic claim(s) supported by that excerpt;
- verdict: `DIRECT`, `PARTIAL`, or `BACKGROUND_ONLY`.

The manuscript should be drafted from the source cards, not from memory.

## Important access policy

Do **not** depend on Sci-Hub in the automated workflow. Use legal/reproducible routes:

1. local PDFs already in `papers/` or supplied by the author;
2. publisher pages / DOI landing pages;
3. arXiv / HAL / institutional repositories;
4. Unpaywall / OpenAlex / Crossref metadata to discover open copies;
5. university-library copies manually downloaded by the author, then processed locally.

If a paper is paywalled and no legal full text is available, use only metadata/abstract-level claims or ask the author to place the PDF in `sources/raw/`.

## Discovery layer

Recommended order:

1. Start from `LocalBibliography.bib` and the reference lists of the three included papers.
2. Use DOI/publisher pages to verify title, venue, year, and abstract.
3. Use Crossref for robust metadata lookup:

```bash
curl -L -s 'https://api.crossref.org/works?query=computing%20continuum%20orchestration&rows=5' \
  | python3 -m json.tool
```

4. Use Semantic Scholar for citation graph and open-access PDF links, but expect strict rate limits:

```bash
curl -L -s 'https://api.semanticscholar.org/graph/v1/paper/search?query=edge%20computing%20healthcare&limit=5&fields=title,year,abstract,citationCount,externalIds,isOpenAccess,openAccessPdf'
```

5. Use arXiv only for arXiv-hosted works. Respect rate limits; if it returns `Rate exceeded`, wait and retry later.
6. Google Scholar is useful for human discovery, but not reliable for automation: it currently returns an unusual-traffic block in this environment.

## Acquisition layer

For each selected source:

1. Prefer a DOI landing page and open PDF.
2. Save the PDF/HTML locally under:

```text
sources/raw/<bibkey>.pdf
sources/raw/<bibkey>.html
```

3. Record the URL and access date in a source ledger:

```text
sources/research-context/source_ledger.csv
```

Suggested columns:

```csv
bibkey,title,doi,url,access_route,accessed_date,local_file,status,notes
```

## Extraction layer

Use local extraction rather than relying on the model to read the PDF visually. On this machine, `fitz` / PyMuPDF is available.

Example extraction script:

```python
import fitz, re, pathlib
pdf = pathlib.Path('sources/raw/example.pdf')
doc = fitz.open(pdf)
for i, page in enumerate(doc, start=1):
    text = page.get_text()
    # save page-level text so quotes can be page-numbered
```

For existing thesis papers, extraction from the PDFs in `papers/` works with PyMuPDF.

## Source-card format

Create one Markdown source card per source:

```text
sources/research-context/cards/<bibkey>.md
```

Template:

```markdown
# <bibkey> — <short title>

- DOI/URL:
- Local file:
- Accessed:
- Where read: page(s)/section(s)

## Excerpts

### Excerpt 1
> exact quote

Supports:
- Atomic claim A.
- Atomic claim B.

Verdict: DIRECT / PARTIAL / BACKGROUND_ONLY

## Safe manuscript uses

- Safe sentence pattern 1...
- Safe sentence pattern 2...

## Unsafe / do not claim

- Things this paper does not prove.
```

## Claim ledger

Before drafting, build a claim ledger:

```text
sources/research-context/claim_ledger.md
```

Each row maps a candidate sentence to evidence:

| Candidate claim | Source card | Excerpt | Verdict | Manuscript sentence |
|---|---|---|---|---|

Rules:

- Split compound sentences into atomic claims.
- Use `DIRECT` evidence for central claims.
- Use `BACKGROUND_ONLY` only for broad context sentences.
- Do not use a citation just because the topic is similar.

## Drafting layer

Draft `Research Context` from the claim ledger in this order:

1. Computing Continuum as extension of cloud toward edge/fog resources.
2. Why microservices fit continuum applications.
3. Why continuum management is difficult: heterogeneity, distribution, resource constraints, dynamic workload.
4. Why evaluation/simulation is necessary before deployment.
5. Why prediction matters: reactive telemetry is late; CPU and energy should be forecast.
6. Why orchestration must become proactive and energy-aware.
7. Transition to this thesis: evaluate → predict → act.

Every paragraph should end with source-compatible citations already present in `LocalBibliography.bib` or newly added after verification.

## Verification pass

After drafting:

1. For each paragraph, list every factual claim.
2. Check each claim against its source card.
3. If an excerpt supports only part of the sentence, either narrow the sentence or add another source.
4. Run a citation audit table: `VALID`, `PARTIAL`, `INVALID`, `UNVERIFIED`.
5. Only then patch the Typst manuscript.

## Environment checks already performed

- Google Scholar automation test: blocked by Google unusual-traffic page in this environment.
- Crossref API: reachable.
- Semantic Scholar API: reachable but currently rate-limited (`429 Too Many Requests`) after requests; use sparingly.
- arXiv API: reachable but can return `Rate exceeded`; use slow retries.
- Local PDF extraction: works with PyMuPDF (`fitz`) for PDFs in `papers/`.
- `typst` CLI is not installed in this environment, so PDF compilation cannot currently be verified here.
