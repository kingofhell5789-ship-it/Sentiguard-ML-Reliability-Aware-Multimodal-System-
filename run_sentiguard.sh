#!/bin/bash

# Create a virtual environment
python3 -m venv venv

# Activate the virtual environment
source venv/bin/activate

# Install dependencies
pip install -r requirements.txt

# Start FastAPI server in the background
nohup uvicorn main:app --host 0.0.0.0 --port 8000 &

# Launch Streamlit app
streamlit run app.py