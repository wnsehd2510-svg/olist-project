# Olist E-Commerce SQL Analysis

Kaggle Olist 이커머스 데이터를 로컬 SQLite에 적재하고 SQL(CTE, 윈도우 함수)로 월별 매출 및 전월 대비 증감률을 분석한 프로젝트입니다.

## 구조
- `scripts/load_to_db.py`: CSV 데이터를 SQLite DB로 적재
- `sql/01_monthly_sales.sql`: `WITH`절과 `LAG` 윈도우 함수 기반 월별 매출·증감률 쿼리

## 실행
python scripts/load_to_db.py