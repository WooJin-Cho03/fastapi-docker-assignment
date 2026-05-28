from fastapi import FastAPI
import json
import os

app = FastAPI()
DB_FILE = "courses.json"

# 파일이 없으면 빈 리스트로 만드는 초기화 코드
if not os.path.exists(DB_FILE):
    with open(DB_FILE, "w", encoding="utf-8") as f:
        json.dump([], f)

# 1. 조회 기능 (GET)
@app.get("/courses")
def get_courses():
    with open(DB_FILE, "r", encoding="utf-8") as f:
        data = json.load(f)
    return data

# 2. 추가 기능 (POST)
@app.post("/courses")
def add_course(new_course: dict):
    with open(DB_FILE, "r", encoding="utf-8") as f:
        data = json.load(f)
    
    data.append(new_course) # 새 데이터를 리스트에 추가
    
    with open(DB_FILE, "w", encoding="utf-8") as f:
        json.dump(data, f, ensure_ascii=False, indent=2)
    
    return {"message": "추가 성공", "course": new_course}