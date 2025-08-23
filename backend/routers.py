from fastapi import APIRouter, Depends, HTTPException, status, UploadFile, File
from sqlalchemy.orm import Session
from . import schemas, crud, database, auth
from fastapi.security import OAuth2PasswordRequestForm
from typing import List
from datetime import timedelta
import shutil
import os

router = APIRouter()

@router.post("/register", response_model=schemas.User)
def register(user: schemas.UserCreate, db: Session = Depends(database.SessionLocal)):
    db_user = crud.get_user_by_username(db, user.username)
    if db_user:
        raise HTTPException(status_code=400, detail="Username already registered")
    return crud.create_user(db, user)

@router.post("/token")
def login(form_data: OAuth2PasswordRequestForm = Depends(), db: Session = Depends(database.SessionLocal)):
    user = auth.authenticate_user(db, form_data.username, form_data.password)
    if not user:
        raise HTTPException(status_code=400, detail="Incorrect username or password")
    access_token = auth.create_access_token(
        data={"sub": user.username},
        expires_delta=timedelta(minutes=auth.ACCESS_TOKEN_EXPIRE_MINUTES)
    )
    return {"access_token": access_token, "token_type": "bearer"}

@router.get("/users/me", response_model=schemas.User)
def read_users_me(current_user: schemas.User = Depends(auth.get_current_user)):
    return current_user

@router.post("/issues/", response_model=schemas.Issue)
def create_issue(
    title: str,
    description: str,
    file: UploadFile = File(None),
    db: Session = Depends(database.SessionLocal),
    current_user: schemas.User = Depends(auth.get_current_user)
):
    image_url = None
    if file:
        upload_dir = "uploads"
        os.makedirs(upload_dir, exist_ok=True)
        file_path = os.path.join(upload_dir, file.filename)
        with open(file_path, "wb") as buffer:
            shutil.copyfileobj(file.file, buffer)
        image_url = file_path
    issue = schemas.IssueCreate(title=title, description=description, image_url=image_url)
    return crud.create_issue(db, issue, current_user.id)

@router.get("/issues/", response_model=List[schemas.Issue])
def read_issues(skip: int = 0, limit: int = 10, db: Session = Depends(database.SessionLocal)):
    return crud.get_issues(db, skip=skip, limit=limit)
