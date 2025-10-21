# Use official Python image matching the project's requires-python (>=3.12)
FROM python:3.12-slim

# Set working directory
WORKDIR /app

# Install system deps needed for typical packages and chrome usage
RUN apt-get update \
     && apt-get install -y --no-install-recommends \
         curl ca-certificates build-essential nodejs npm \
     && rm -rf /var/lib/apt/lists/*

# Copy project files
COPY pyproject.toml README.md main.py /app/

# Install pip-tools and install dependencies from pyproject
RUN python -m pip install --upgrade pip setuptools wheel
RUN pip install 'dspy>=3.0.3' 'mcp2py>=0.4.0'

# Ensure non-root user (optional safety measure)
RUN useradd --create-home appuser || true
USER appuser

# Default command: run the script then exit the container
CMD ["python", "main.py"]
