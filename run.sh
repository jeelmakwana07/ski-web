#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
if [ ! -d .venv ]; then python3 -m venv .venv; fi
. .venv/bin/activate
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
if [ ! -f .env ]; then cp .env.example .env; echo "Created .env. Edit it with your MySQL password, then run ./run.sh again."; exit 0; fi
set -a; source .env; set +a
python app.py
