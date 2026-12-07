# 수업 전 준비

강사가 안내한 Git 저장소 링크에서 코드를 받습니다. 학생용 에디터는 저장소 최상위에서 엽니다. Python 3.12와 uv를 사용합니다.

| 작업 | macOS | Windows PowerShell |
|---|---|---|
| 가상환경 만들기 | `uv venv --python 3.12 .venv` | `uv venv --python 3.12 .venv` |
| 패키지 설치 | `uv pip install --python .venv/bin/python -r requirements.txt` | `uv pip install --python .venv\Scripts\python.exe -r requirements.txt` |
| 테스트 | `make test` | `.\.venv\Scripts\python.exe -m pytest -q` |

세 입력인 `results/baseline.json`, `hybrid.json`, `agentic.json`과 보관 평가 예시가 동봉됩니다. 수업용 명령과 노트북에는 `.env` 또는 외부 모델이 필요하지 않습니다.

이전 수업에서 이미 만든 자료가 있다면 **시작 테스트 전에** 아래 세 자료를 같은 위치로 복사합니다. 전체 테스트는 이전 회차 PDF와 청크를 읽는 검사까지 포함합니다. 레포만 받은 시작 상태에서는 97개 통과·11개 실패·8개 건너뜀입니다. 복사할 자료가 없으면 해당 과거 검사만 skipped로 표시되며, 두 평가 실습과 수업 명령은 그대로 가능합니다.

macOS (두 레포가 나란히 있는 경우)

```sh
cp -R ../finance-agentic-rag-s05_/data/raw data/
cp -R ../finance-agentic-rag-s05_/data/chunks data/
cp ../finance-agentic-rag-s05_/data/ingest_report.json data/
```

Windows PowerShell

```powershell
Copy-Item -Recurse ..\finance-agentic-rag-s05_\data\raw data\
Copy-Item -Recurse ..\finance-agentic-rag-s05_\data\chunks data\
Copy-Item ..\finance-agentic-rag-s05_\data\ingest_report.json data\
```

과거 데이터까지 준비한 환경에서 시작하면 105개 통과·11개 실패입니다. 첫 실습을 마치면 113개 통과·3개 실패, 두 실습을 마치면 116개 통과입니다. 실패 이름이 일치하는지 확인하세요. 실습 명령과 운영체제별 대체 명령은 [실습 안내](session6/lab.md)에 있습니다.
