from fastapi import FastAPI
from pydantic import BaseModel
from typing import List
from fastapi.middleware.cors import CORSMiddleware

app = FastAPI()

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials = True,
    allow_methods=["*"],
    allow_headers=["*"],
)

notes= [] #Act as a Fake Database

class Note(BaseModel):
    title: str
    content: str

@app.get("/notes")
def get_notes():
    return notes

@app.post("/notes")
def create_notes(note: Note):
    notes.append(note)
    return {"message": "Note added!!", "note": note}

@app.delete("/notes/{index}")
def delete_note(index: int):
    if index < len(notes):
        return {"deleted": notes.pop(index)}
    return {"error": "Notes not Found!!"}