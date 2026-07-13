---
layout: page
title: Selective Snore Noise Reduction
description: Detection-triggered pipeline for selective snoring suppression
img: assets/img/5.jpg
importance: 2
category: work
---

**Stack:** TensorFlow, Deep Learning

An AI-driven snoring noise-reduction system that only suppresses sound when it is confident snoring is actually present, rather than attenuating audio indiscriminately.

- **Two-stage pipeline:** a CRNN-based classification model detects snore activity, then a U-Net + Bidirectional GRU model selectively suppresses snoring while preserving essential ambient audio.
- Trained on ~250,000 labeled audio segments (33+ hours) using MFCC/STFT feature engineering and GPU-accelerated training, reaching **93.47% accuracy** (F1 = 0.93) to handle highly non-stationary snore patterns.
- Recognized at the capstone presentation as a notably innovative direction; the work is currently under review as a research paper.

*Co-first-author with Khushi Arora.*
