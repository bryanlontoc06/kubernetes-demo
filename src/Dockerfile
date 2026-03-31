# Stage 1: Builder - Install all dependencies, including build tools if necessary
FROM python:3.11-slim AS builder
WORKDIR /app
COPY requirements.txt .
RUN pip install --user --no-cache-dir -r requirements.txt

# Stage 2: Final - Lightweight image containing only production essentials
FROM python:3.11-slim
WORKDIR /app

# Copy only the installed packages from the builder stage to keep the image small
COPY --from=builder /root/.local /root/.local
COPY . .

# Ensure the locally installed Python binaries are in the system PATH
ENV PATH=/root/.local/bin:$PATH
CMD ["python", "src/main.py"]