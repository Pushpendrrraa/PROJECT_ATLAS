# Product requirements: Project Atlas MVP

## Product intent
Help an analyst capture, compare, and prioritize business opportunity hypotheses while preserving a visible link between claims and public evidence. The tool must distinguish a source-backed signal from an inference and from an untested assumption.

## Primary user
An early-stage researcher, founder, incubator analyst, or product strategist who needs to scan many ideas and decide what to validate next.

## MVP user journey
1. Open a cross-industry landscape of opportunities.
2. Search by idea, problem, buyer, and filter by industry.
3. Compare scores using a disclosed 6-part weighted rubric.
4. Open an opportunity to inspect problem, target customer, public evidence IDs, assumptions, and score components.
5. Save or remove candidates from a local shortlist.
6. Add a new research hypothesis; it is clearly labeled unsourced until the author attaches evidence.
7. Use the research register to trace each source and its limitations.

## Functional requirements
- Display the initial 50 opportunity hypotheses across the requested industries.
- Search and filter the catalogue and sort by score or name.
- Show score dimensions: pain (25%), evidence (20%), recurring revenue (15%), ease (15%), competitive whitespace (10%), scalability (15%).
- Shortlist opportunities in the browser's local storage.
- Add new ideas with name, industry, and problem; persist them in local storage and assign a low default score until researched.
- Responsive layout for desktop and phone widths.
- Provide source-register links and evidence-status labels.

## Non-functional requirements and limits
- Current prototype is static local HTML, CSS, and JavaScript; it needs no account, API key, or external service.
- Current records are illustrative hypotheses constructed from desk research. Source references support adjacent problem areas, not each concept's willingness to pay.
- No customer interviews, document uploads, live market data, collaboration, authentication, or external integrations are implemented.
- Local storage is browser-specific and not a secure database. Do not place real confidential financial, health, or customer data in this prototype.
- External font import is cosmetic; system fonts remain fallback.

## MVP acceptance checks
- Catalogue opens locally and renders all seeded opportunity cards.
- Search, sector filter, shortlist, detail view, and add-opportunity flow respond to user input.
- Unsourced additions are visibly marked unvalidated and score conservatively.
- Every score can be explained from its component ratings and published weights.
