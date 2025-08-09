main:
	@call .venv/Scripts/activate && python app/main.py

window:
	@call .venv/Scripts/activate && python app/window.py

source:
	@call .venv/Scripts/activate && python app/source.py