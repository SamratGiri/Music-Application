import os
from dotenv import load_dotenv
from sqlalchemy import create_engine

from sqlalchemy.orm import sessionmaker


load_dotenv()

DATABASE_URI = os.getenv("DATABASE_URI")

engine= create_engine(DATABASE_URI)
SessionLocal = sessionmaker(autocommit= False, autoflush= False, bind = engine)

db= SessionLocal()
