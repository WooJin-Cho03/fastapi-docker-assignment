# 1. 파이썬 3.10 경량화 버전을 기본 이미지로 사용
FROM python:3.10-slim

# 2. 컨테이너 내부의 작업 디렉토리를 /app 으로 설정
WORKDIR /app

# 3. 라이브러리 설치를 위해 requirements.txt를 먼저 복사
COPY requirements.txt .

# 4. 필요한 파이썬 라이브러리 설치
RUN pip install --no-cache-dir -r requirements.txt

# 5. 현재 폴더의 모든 소스 코드(main.py 등)를 컨테이너 내부로 복사
COPY . .

# 6. 컨테이너가 실행될 때 uvicorn을 통해 FastAPI 앱 구동 (포트는 8000번)
CMD ["uvicorn", "main.app", "--host", "0.0.0.0", "--port", "8000"]