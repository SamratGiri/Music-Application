from unittest.mock import Base
from sqlalchemy import TEXT, VARCHAR, Column, LargeBinary


class Users(Base):
    __tablename__ = 'users'

    id = Column(TEXT, primary_key=True)
    username= Column( VARCHAR(100))
    email= Column( VARCHAR(100))
    password= Column(LargeBinary)




