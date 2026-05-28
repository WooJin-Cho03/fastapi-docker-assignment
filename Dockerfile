# 파이썬 3.10 slim을 기본 이미지로 사용
FROM python:3.10-slim

# 컨테이너 안의 작업 공간을 /app 으로 설정
WORKDIR /app

# requirements.txt 미리 복사
COPY requirements.txt .

# 필요한 파이썬 라이브러리 설치
RUN pip install --no-cache-dir -r requirements.txt

# 나머지 소스 코드 컨테이너 내부로 다 가져오기
COPY . .

# 8000번 포트에서 uvicorn 서버를 통해 FastAPI를 구동
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]