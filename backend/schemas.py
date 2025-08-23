from pydantic import BaseModel
from typing import Optional

class UserBase(BaseModel):
    username: str
    email: str
    full_name: Optional[str] = None

class UserCreate(UserBase):
    password: str

class User(UserBase):
    id: int
    class Config:
        orm_mode = True

class IssueBase(BaseModel):
    title: str
    description: str
    image_url: Optional[str] = None

class IssueCreate(IssueBase):
    pass

class Issue(IssueBase):
    id: int
    owner_id: int
    class Config:
        orm_mode = True
