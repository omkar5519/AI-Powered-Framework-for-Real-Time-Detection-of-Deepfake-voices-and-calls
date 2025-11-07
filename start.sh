#!/bin/bash

# Use $PORT if set by Render, otherwise 8501 for local
PORT=${PORT:=8501}

echo "Starting Streamlit app on port $PORT..."

streamlit run app.py \
    --server.port=$PORT \
    --server.address=0.0.0.0 \
    --server.headless=true \
    --server.enableCORS=false \
    --server.enableXsrfProtection=false
