# System architecture

## Current prototype

```mermaid
flowchart LR
  U[Research analyst] --> UI[Static responsive dashboard]
  UI --> D[Seeded opportunity catalogue]
  UI --> L[Browser local storage: shortlist and added hypotheses]
  UI --> R[Markdown source register]
  D --> S[Weighted scoring rubric]
```

## Components
- `prototype/index.html`: app shell, navigation, dashboard, details panel, add-idea dialog.
- `prototype/styles.css`: responsive visual system.
- `prototype/data.js`: generated seed catalogue sourced from `data/OPPORTUNITY_DATABASE.csv`.
- `prototype/app.js`: search/filter/sort, detail rendering, weighted-score display, local shortlist, add-idea form.
- `research/SOURCE_REGISTER.md`: source IDs, supported observations, geography/date, limits.

## Intended production evolution
1. Replace browser local storage with a relational database for users, opportunities, sources, evidence claims, competitors, and scoring versions.
2. Add source ingestion only through lawful public APIs or user-provided URLs; keep raw URL, retrieval date, title, and excerpt provenance.
3. Store claims separately from sources and require evidence status, geography, date, and confidence for each claim.
4. Make scoring weights/version visible and retain a score history.
5. Add authenticated collaboration, role-based access, audit log, exports, and organization workspaces.
6. Integrate financial statements or regulated datasets only after security, privacy, consent, and legal review.

## Data model (conceptual)
- `Opportunity(id, name, industry, problem, buyer, solution, alternatives, revenue_model, implementation_notes, status)`
- `Source(id, url, title, publisher, published_at, retrieved_at, geography, source_type, limitations)`
- `EvidenceClaim(id, opportunity_id, source_id, claim, evidence_type, confidence, analyst_note)`
- `Score(id, opportunity_id, rubric_version, pain, demand, recurring, ease, whitespace, scalability, total)`
- `Competitor(id, opportunity_id, company, product, pricing, audience, strengths, weaknesses, differentiation, source_ids)`
- `ValidationTest(id, opportunity_id, hypothesis, method, metric, owner, result, date)`

## Security and reliability notes
The present demo stores only low-sensitivity local sample data. A production finance or healthcare product would require access controls, encryption, secure document handling, retention/deletion controls, vendor risk review, and jurisdiction-specific compliance analysis. None are implemented by this prototype. The demo does not connect to a lender, payer, EHR, or AI model.
