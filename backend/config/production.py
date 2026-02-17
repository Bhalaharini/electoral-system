"""
Production Configuration for Election System Backend
"""
import os
from dotenv import load_dotenv

load_dotenv()

class Config:
    # Server
    HOST = os.getenv("HOST", "0.0.0.0")
    PORT = int(os.getenv("PORT", 5000))
    DEBUG = os.getenv("DEBUG", "False").lower() == "true"
    
    # Database
    SUPABASE_URL = os.getenv("SUPABASE_URL", "")
    SUPABASE_KEY = os.getenv("SUPABASE_KEY", "")
    MONGO_URI = os.getenv("MONGO_URI", "mongodb://localhost:27017")
    DB_NAME = os.getenv("DB_NAME", "election_db")
    
    # Security
    SECRET_KEY = os.getenv("SECRET_KEY", "change-this-in-production")
    API_KEY = os.getenv("API_KEY", "admin-api-key")
    
    # CORS
    ALLOWED_ORIGINS = os.getenv("ALLOWED_ORIGINS", "*").split(",")
    
    # File Paths
    YOLO_MODEL_PATH = os.getenv("YOLO_MODEL_PATH", "yolov8n.pt")
    
    # Thresholds
    FACE_MATCH_THRESHOLD = float(os.getenv("FACE_MATCH_THRESHOLD", "0.22"))
    EAR_BLINK_THRESHOLD = float(os.getenv("EAR_BLINK_THRESHOLD", "0.22"))
    
    @classmethod
    def validate(cls):
        """Validate critical configuration"""
        if not cls.SUPABASE_URL or not cls.SUPABASE_KEY:
            print("[WARNING] Supabase credentials not configured")
        if cls.SECRET_KEY == "change-this-in-production":
            print("[WARNING] Using default SECRET_KEY - change in production!")
        return True

config = Config()
