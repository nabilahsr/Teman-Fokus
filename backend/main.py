from fastapi import FastAPI, Depends, HTTPException
from sqlalchemy import create_engine, Column, Integer, String, DateTime, ForeignKey
from sqlalchemy.orm import declarative_base, sessionmaker, Session
from pydantic import BaseModel
from datetime import datetime
from typing import Optional
import bcrypt 

# ==========================================
# 1. SETUP DATABASE (Menggunakan SQLite)
# ==========================================
SQLALCHEMY_DATABASE_URL = "sqlite:///./tunagrahita_app.db"
engine = create_engine(SQLALCHEMY_DATABASE_URL, connect_args={"check_same_thread": False})
SessionLocal = sessionmaker(autocommit=False, autoflush=False, bind=engine)
Base = declarative_base()

# ==========================================
# 2. MODEL DATABASE (Tabel)
# ==========================================
class User(Base):
    __tablename__ = "users"
    id = Column(Integer, primary_key=True, index=True)
    full_name = Column(String)
    email = Column(String, unique=True, index=True)
    password_hash = Column(String)
    profile_picture_url = Column(String, nullable=True) 
    created_at = Column(DateTime, default=datetime.utcnow)

class Module(Base):
    __tablename__ = "modules"
    id = Column(Integer, primary_key=True, index=True)
    title = Column(String, index=True)
    category = Column(String)
    difficulty_level = Column(Integer)
    asset_url = Column(String)

class LearningLog(Base):
    __tablename__ = "learning_logs"
    id = Column(Integer, primary_key=True, index=True)
    user_id = Column(Integer, ForeignKey("users.id"))
    module_id = Column(Integer, ForeignKey("modules.id"))
    stars_earned = Column(Integer)
    mistakes_count = Column(Integer)
    duration_seconds = Column(Integer)
    completed_at = Column(DateTime, default=datetime.utcnow)

# Membuat tabel di database
Base.metadata.create_all(bind=engine)

# ==========================================
# 3. PENGATURAN KEAMANAN (Hashing Password dgn Bcrypt)
# ==========================================
def verify_password(plain_password: str, hashed_password: str) -> bool:
    # Cek apakah password yang diketik cocok dengan yang ada di database
    password_byte_enc = plain_password.encode('utf-8')
    hashed_password_byte_enc = hashed_password.encode('utf-8')
    return bcrypt.checkpw(password_byte_enc, hashed_password_byte_enc)

def get_password_hash(password: str) -> str:
    # Acak password sebelum disimpan
    pwd_bytes = password.encode('utf-8')
    salt = bcrypt.gensalt()
    hashed_password = bcrypt.hashpw(password=pwd_bytes, salt=salt)
    return hashed_password.decode('utf-8')

# ==========================================
# 4. PYDANTIC SCHEMAS (Validasi data API)
# ==========================================
class LogCreate(BaseModel):
    user_id: int
    module_id: int
    stars_earned: int
    mistakes_count: int
    duration_seconds: int

# Skema Register dengan Foto Profil Opsional
class UserCreate(BaseModel):
    full_name: str
    email: str
    password: str
    profile_picture_url: Optional[str] = None 

# Skema Login
class UserLogin(BaseModel):
    email: str
    password: str

# ==========================================
# 5. INISIASI APLIKASI FASTAPI
# ==========================================
app = FastAPI(title="Backend App Belajar Tunagrahita")

def get_db():
    db = SessionLocal()
    try:
        yield db
    finally:
        db.close()

# ==========================================
# 6. ENDPOINT API (ROUTES)
# ==========================================

@app.get("/")
def read_root():
    return {"message": "Selamat datang di Backend Aplikasi Belajar!"}

# --- A. ENDPOINT AUTENTIKASI ---

@app.post("/api/register/")
def register_user(user: UserCreate, db: Session = Depends(get_db)):
    db_user = db.query(User).filter(User.email == user.email).first()
    if db_user:
        raise HTTPException(status_code=400, detail="Email sudah terdaftar!")
    
    hashed_pwd = get_password_hash(user.password)
    
    # Simpan data icon dan foto
    new_user = User(
        full_name=user.full_name, 
        email=user.email, 
        password_hash=hashed_pwd,
        profile_picture_url=user.profile_picture_url
    )
    db.add(new_user)
    db.commit()
    db.refresh(new_user)
    
    return {
        "message": "Akun berhasil dibuat!", 
        "user_id": new_user.id,
        "nama": new_user.full_name
    }

@app.post("/api/login/")
def login_user(user: UserLogin, db: Session = Depends(get_db)):
    db_user = db.query(User).filter(User.email == user.email).first()
    
    if not db_user or not verify_password(user.password, db_user.password_hash):
        raise HTTPException(status_code=401, detail="Email atau password salah!")
    
    return {
        "message": "Login berhasil!", 
        "user_id": db_user.id, 
        "nama_lengkap": db_user.full_name,
        "email": db_user.email,
        "profile_picture": db_user.profile_picture_url
    }

# --- B. ENDPOINT AKTIVITAS BELAJAR ---

@app.post("/api/logs/")
def create_learning_log(log: LogCreate, db: Session = Depends(get_db)):
    db_log = LearningLog(
        user_id=log.user_id,
        module_id=log.module_id,
        stars_earned=log.stars_earned,
        mistakes_count=log.mistakes_count,
        duration_seconds=log.duration_seconds
    )
    db.add(db_log)
    db.commit()
    db.refresh(db_log)
    return {"message": "Data progres belajar berhasil disimpan!", "data": db_log}

# --- C. ENDPOINT GET (MENGAMBIL DATA) ---

@app.get("/api/users/{user_id}")
def get_user_profile(user_id: int, db: Session = Depends(get_db)):
    user = db.query(User).filter(User.id == user_id).first()
    if not user:
        raise HTTPException(status_code=404, detail="User tidak ditemukan")
    
    return {
        "id": user.id,
        "full_name": user.full_name,
        "email": user.email,
        "profile_picture": user.profile_picture_url,
        "created_at": user.created_at
    }

@app.get("/api/logs/{user_id}")
def get_user_learning_logs(user_id: int, db: Session = Depends(get_db)):
    logs = db.query(LearningLog).filter(LearningLog.user_id == user_id).all()
    
    if not logs:
        return {"message": "Belum ada riwayat belajar", "data": []}
        
    return {"total_aktivitas": len(logs), "data": logs}