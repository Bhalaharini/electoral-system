"""
Logging Configuration for Election System
"""
import logging
import os
from datetime import datetime

# Create logs directory if it doesn't exist
LOGS_DIR = os.path.join(os.path.dirname(os.path.dirname(__file__)), 'logs')
os.makedirs(LOGS_DIR, exist_ok=True)

# Log file path with date
LOG_FILE = os.path.join(LOGS_DIR, f'election_{datetime.now().strftime("%Y%m%d")}.log')

# Configure logging
logging.basicConfig(
    level=logging.INFO,
    format='%(asctime)s - %(name)s - %(levelname)s - %(message)s',
    handlers=[
        logging.FileHandler(LOG_FILE),
        logging.StreamHandler()
    ]
)

logger = logging.getLogger('election_system')

def log_vote(user_id: str, party_name: str, tx_hash: str):
    """Log vote casting (without revealing the vote)"""
    logger.info(f"Vote cast - User: {user_id[:4]}***, Hash: {tx_hash[:10]}...")

def log_verification(user_id: str, status: str):
    """Log verification attempts"""
    logger.info(f"Verification - User: {user_id[:4]}***, Status: {status}")

def log_error(error: Exception, context: str = ""):
    """Log errors with context"""
    logger.error(f"Error in {context}: {str(error)}", exc_info=True)
