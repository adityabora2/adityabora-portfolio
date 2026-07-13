# al-folio Profile Rebuild — Aditya Bora

**Date:** 2026-07-10
**Goal:** Replace the al-folio template's existing content (previously populated for Harshita Diddee) with Aditya Bora's information. Keep all sections for now; owner will trim later.

## Source of truth
All content extracted from `context-jekyll/`:
- `Aditya_Bora_Resume.pdf` — identity, education, experience, projects, skills, certs, links
- `general context:` — publications summary, extracurriculars, links
- `STATEMENT_OF_PURPOSE.pdf` — narrative material for bio (guitar/decompose story, DRDO, snore, Fortinet). Master's-application framing excluded.
- `snore_reduction_model_capstone_research_paper.pdf.pdf` — snore paper title, co-authors, abstract
- `fortinet-context/agentic-context.md` + `Aditya_Bora_Final_Semester_Report.pdf` — Fortinet project detail
- MITx certificates (18.6501x Statistics, 6.431x Probability)

## Decisions (confirmed with user)
- Photo: placeholder for now (no photo supplied)
- Bio: full narrative bio drafted from CV + SOP, framed as a personal bio (not a mission statement)
- Publications: all three papers
- Public email: adityabora101@gmail.com

## Identity
- Name: Aditya Bora
- Email (public): adityabora101@gmail.com
- GitHub: adityabora2 · LinkedIn: adityabora101
- No Twitter / Google Scholar / ORCID yet → clear those fields
- Roll no 102203467 · Thapar email abora_be22@thapar.edu (not necessarily public)

## Per-file plan
1. **_config.yml** — first/last name, email, description, url (placeholder), github/linkedin usernames, clear twitter/scholar, contact_note. Disable disqus default shortname if desired (leave).
2. **_pages/about.md** — subtitle, address block, advisors:false, full bio.
3. **_bibliography/papers.bib** — replace 2 diddee entries with 3 entries:
   - bora-2026-present-sbox (ICMC 2026, Springer LNNS), selected
   - bora-2026-reanet (IEEE InC4 2026), selected
   - bora-2026-snore (co-first-author capstone, under review), with abstract
4. **_data/cv.yml** — general info, education (TIET + Tagore), experience (Fortinet, DRDO SAG, Newgen), interests (guitar).
5. **_pages/cv.md** + copy resume into assets, link to it.
6. **_projects/1,2,3_project.md** — Adaptive RAG System, Selective Snore Noise Reduction, BioVista. Placeholder images.
7. **_news/** — trim 13 → ~3 relevant (papers accepted, Fortinet start). Delete rest.
8. **Cleanup** — delete CV_Harshita.pdf and friend's project images (crosspriv.jpeg, visionair.png, eyrc.jpg). Copy resume to assets/CV.pdf.
9. **_posts/** blog demos — leave as-is (owner decides later).
10. **context-jekyll/** — leave in place; gitignore so it doesn't publish.

## Out of scope
- Real project images (owner supplies later)
- Real profile photo
- Trimming/removing whole sections (owner decides later)
