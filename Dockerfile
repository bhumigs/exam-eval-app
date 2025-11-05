# Use Python base image
FROM python:3.10

# Set working directory inside container
WORKDIR /app

# Copy everything into container
COPY . .

# Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Expose Streamlit Port
EXPOSE 8501

# Run Streamlit app from the correct path
CMD ["streamlit", "run", "exam-eval-project/app/app.py", "--server.address=0.0.0.0"]
