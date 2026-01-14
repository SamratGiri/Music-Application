
import uuid,bcrypt
from database import get_db
from models.user import Users
from pydantic_schema.user_create import UserData
from fastapi import  Depends, HTTPException 
from fastapi import APIRouter
from sqlalchemy.orm import Session

from pydantic_schema.user_login import LoginUser

router = APIRouter()

@router.post('/register')
def signupUser(user: UserData, db:Session = Depends(get_db) ):
        user_db = db.query(Users).filter(Users.email==user.email).first()
        if user_db:
            raise HTTPException(400, 'User with the same email exists')
        hashed_pw= bcrypt.hashpw(user.password.encode(), bcrypt.gensalt())
        user_db = Users(id= str(uuid.uuid4()), username =user.username,email = user.email, password= hashed_pw)
        db.add(user_db)
        db.commit()
        db.refresh(user_db)
        return user_db


@router.post('/login')
def login(user:LoginUser, db: Session = Depends(get_db)):
      
      pass
