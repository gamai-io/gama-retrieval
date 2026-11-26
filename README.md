> **Archived (2026-11-26).** Kept for reference. The cache/CBR/skill-router work moved to
> [gamai-io/gama-offline](https://github.com/gamai-io/gama-offline) and the deterministic
> normalization to [gamai-io/dsc](https://github.com/gamai-io/dsc). The numbers below are from
> 2026-11-04 and were not re-measured.

# gama-retrieval

<p align="center"><img src="assets/logo.svg" width="96" alt="GAMA logo"></p>

[![CI](https://github.com/gamai-io/gama-retrieval/actions/workflows/ci.yml/badge.svg)](https://github.com/gamai-io/gama-retrieval/actions/workflows/ci.yml)

[![Version](https://img.shields.io/badge/version-v0.1.0-22d3ee)](https://github.com/gamai-io/gama-retrieval/releases)


Portable retrieval benches (stdlib; optional HTTP embeddings). No private data.

| file | measures |
|---|---|
| `embed_qdrant_bench.py` | embed throughput, Qdrant build/search latency, recall@1/@5 |
| `retrieval_eval.py` | BM25 vs dense vs RRF fusion: recall@1/@5, nDCG@5 |
| `rerank_chunk_bench.py` | whole-doc vs chunk-max vs chunk+lexical rerank |
| `cbr_skill_bench.py` | skill matcher (500 skills) + CBR store (1000 cases): acc@1, hit@3 |

Every script has offline `--selftest` (deterministic, no network).

## Measured (Contabo, bge-m3 CPU, 2026-11-04)
- embed: **5.0 docs/s**, Qdrant search p50 **2.98 ms**, recall@5 **1.0**.
- retrieval: BM25 1.0 / dense 1.0@5 (0.8@1) / **RRF 1.0@1** — fusion fixes dense.
- rerank: doc 0.875@1, chunk-max 1.0, **chunk+rerank 1.0**; search 27.7 / 144.8 / 150.9 ms.
- skill matcher **1.0 acc@1** 0.77 ms/q; CBR **1.0 hit@3** 3.08 ms/q.

## Run
```bash
python3 embed_qdrant_bench.py --selftest
EMBED_URL=http://127.0.0.1:8064/v1/embeddings QDRANT_URL=http://127.0.0.1:6333 \
  python3 embed_qdrant_bench.py --docs 200 --queries 40
python3 retrieval_eval.py --selftest
EMBED_URL=... python3 retrieval_eval.py --docs 200 --queries 40
python3 rerank_chunk_bench.py --selftest
python3 cbr_skill_bench.py --selftest
```
Related: https://github.com/gamai-io/crossnode-bench (DOI 10.5281/zenodo.23933835). Apache-2.0.
## Tests
```bash
make test
```
