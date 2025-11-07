# Use lightweight Python image
FROM python:3.11-slim

# Set working directory
WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y \
    ffmpeg \
    git \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# Copy and install dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
RUN pip install python-dotenv streamlit

# Copy the rest of your project
COPY . .

# Expose port used by Streamlit
EXPOSE 8501

# Make start script executable
RUN chmod +x start.sh

# Run Streamlit app
CMD ["./start.sh"]
