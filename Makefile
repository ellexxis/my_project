# Makefile for Windows
.PHONY: venv freeze install test build clean

venv:
	if not exist .venv python -m venv .venv

freeze:
	.venv\Scripts\python.exe -m pip freeze > requirements.txt

install:
	.venv\Scripts\python.exe -m pip install -r requirements.txt

test:
	.venv\Scripts\python.exe -m pip install -e .
	.venv\Scripts\python.exe -m pytest -q

build:
	.venv\Scripts\python.exe -m build

clean:
	if exist build rmdir /S /Q build
	if exist dist rmdir /S /Q dist
	if exist src\math_utils.egg-info rmdir /S /Q src\math_utils.egg-info
	if exist .venv rmdir /S /Q .venv
