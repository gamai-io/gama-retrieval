.PHONY: test

test:
	python3 embed_qdrant_bench.py --selftest && python3 retrieval_eval.py --selftest && python3 rerank_chunk_bench.py --selftest && python3 cbr_skill_bench.py --selftest
