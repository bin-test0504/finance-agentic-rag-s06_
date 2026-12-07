.PHONY: help setup download models models-rerank embeddings notebook test compare judge judge-calibrate calc-e2e filter-accuracy roi gate-off compare-gate agentic-sample agentic adversarial graph ask ingest-sample ingest index baseline bm25-compare hybrid-norerank hybrid rerank-sweep chunk chunk-sample profile
PY := .venv/bin/python
DAILY ?= 500
export HF_HOME := ./models
EMB_URL := https://github.com/hyeonsikseo/finance-agentic-rag-s03/releases/download/s03/BAAI_bge-m3.npz
SAMPLE := --only hana_credit_terms_2009 --only fss_deposit_terms_2024_pdf --only knia_3500_scan --only kakao_deposit_terms_2024 --only hanacard_std_2017 --only law_silson_std_hwp

help:
	@echo "make test             두 실습 함수 확인"
	@echo "make compare          저장된 40문항씩 세 결과를 같은 기준으로 비교"
	@echo "make filter-accuracy  저장된 추출 조건 비교"
	@echo "make review-s06       보관한 모델 채점·계산 사례와 검증 결과 읽기"
	@echo "make roi-example      보관한 토큰 사용량으로 월 비용 계산"
	@echo "make check-s06        비교표, 채점·계산 검토와 ROI 문서 확인"
	@echo "make roi              자기 agentic.json에 실제 토큰 기록이 있을 때 사용"
	@echo "make judge / make judge-calibrate / make calc-e2e   선택: 새 모델 평가 실행"

.PHONY: review-s06 roi-example review-retries review-full retry-compare

setup:
	uv venv --python 3.12 .venv
	uv pip install --python $(PY) -r requirements.txt

download:
	$(PY) data/download_corpus.py

models:
	$(PY) scripts/pull_models.py --only embed

models-rerank:
	$(PY) scripts/pull_models.py --only rerank

embeddings:
	mkdir -p data/embeddings
	curl -L --fail -o data/embeddings/BAAI_bge-m3.npz $(EMB_URL)
	@ls -la data/embeddings/BAAI_bge-m3.npz

notebook:
	$(PY) -m jupyter lab notebooks/s06_eval.ipynb

test:
	$(PY) -m pytest -q

# ── 6회차 명령 ──

compare:
	$(PY) -c "import sys;sys.path.insert(0,'src');from finrag.eval import report;sys.exit(report.main())"

judge:
	$(PY) scripts/judge_run.py

judge-calibrate:
	$(PY) scripts/judge_run.py --calibrate

calc-e2e:
	$(PY) scripts/calc_e2e.py

filter-accuracy:
	$(PY) scripts/filter_accuracy.py

roi:
	$(PY) scripts/roi.py

gate-off:
	$(PY) -c "import sys;sys.path.insert(0,'scripts');sys.path.insert(0,'src');import make_snapshot as m;m.build_gate_off_chunks()"
	$(PY) scripts/build_index.py --chunks data/chunks/chunks_gate_off.jsonl --collection finrag_gate_off

compare-gate:
	$(PY) scripts/compare_gate.py

check-s%:
	$(PY) scripts/check_session.py $*

# ── 5회차 명령. 그대로 남겨 둡니다 ──

ask:
	$(PY) scripts/ask.py "$(Q)"

graph:
	$(PY) scripts/agent_graph.py

agentic-sample:
	$(PY) pipelines/agentic.py --limit 10 --verbose

agentic:
	$(PY) pipelines/agentic.py --verbose

adversarial:
	$(PY) scripts/adversarial_run.py

# ── 4회차 명령 ──

bm25-compare:
	$(PY) scripts/bm25_compare.py

hybrid-norerank:
	$(PY) pipelines/hybrid.py --no-rerank

hybrid:
	$(PY) pipelines/hybrid.py

rerank-sweep:
	$(PY) scripts/rerank_sweep.py

# ── 3회차 명령 ──
ingest-sample:
	$(PY) pipelines/ingest.py --no-checkpoint $(SAMPLE)

ingest:
	$(PY) pipelines/ingest.py

index:
	$(PY) scripts/build_index.py

baseline:
	$(PY) pipelines/baseline.py

# ── 2회차 명령 ──
chunk-sample:
	$(PY) pipelines/chunk_only.py --verbose $(SAMPLE)

chunk:
	$(PY) pipelines/chunk_only.py --verbose

profile:
	$(PY) scripts/profile_docs.py


review-s06:
	$(PY) scripts/review_s06.py

roi-example:
	$(PY) scripts/roi.py --example --daily $(DAILY)

retry-compare:
	$(PY) scripts/compare_retries.py

review-retries:
	$(PY) scripts/review_s05.py results/cap0.json results/cap2.json

review-full:
	$(PY) scripts/review_s05.py results/agentic.json
