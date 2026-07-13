---
layout: page
permalink: /Advice/
title: Advice
description: Very few tips from my experience
nav: true
nav_order: 5
---

Here are some very terse tips that _might_ help you at any point of your life as a student. An advisory, take everything that I am saying with a grain of salt but you never know when something might shift your perspective:)

### Tip 1: Ablations Test Your Story, Not Just Your Model

Every architecture comes with a narrative — "this part does X, that part does Y." An ablation doesn't just test performance, it tests whether that story was ever true. Pulling the recurrent layer out of a snore-classifier cost almost nothing — 75% fewer params, barely any accuracy drop. The architecture wasn't wrong. My story about *why* it worked was overstated.

> Report the smaller, less flattering finding. It's more defensible than the polished narrative — because you can actually back it up.

---

### Tip 2: Retrieval Might Not Be the Breaking Point

It's tempting to think a RAG system's biggest lever is the retriever — better chunking, a fancier reranker. But once retrieval's *good enough*, failures usually move elsewhere: bad query routing, verification loops that don't verify, context assembly dropping the one chunk that mattered.

**Before optimizing retrieval again** — trace one failed query end-to-end. It's rarely the stage you assumed.

---

### Tip 3: Responsible AI Isn't a Bolt-On

Explainability, validation, error-handling — easy to treat as things you add once the "real" work is done. A medical diagnostic system taught me otherwise: a prediction with no explanation is useless to a clinician, and unvalidated input silently defaulting to zero isn't a minor gap — it's a wrong diagnosis waiting to happen.

> For anything touching a real decision, responsible AI *is* the interesting work — not the compliance tax on top of it.

---

### Tip 4: A STAR Story Lives in the Detail You Didn't Plan

The best interview stories aren't the cleanest ones — they're the ones with a specific detail that only exists because you lived it: the metric that dropped, the moment you knew you were wrong.

**Don't over-polish it into a success story.** Keep the part where it almost didn't work. Interviewers have heard a hundred "and it all worked out" — the honest complication is what they remember.