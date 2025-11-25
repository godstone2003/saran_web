# Use Python 3.10 (compatible with your model)
FROM python:3.10-slim

# Set working directory
WORKDIR /app

# Install dependencies for LightGBM + scikit-learn
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    cmake \
    libgomp1 \
    && rm -rf /var/lib/apt/lists/*

# Copy project files
COPY . .

# Upgrade pip
RUN pip install --upgrade pip

# Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Expose Streamlit default port
EXPOSE 8501

# Run the app
CMD ["streamlit", "run", "electronics_dashboard.py", "--server.address=0.0.0.0", "--server.port=8501"]
