FROM ghcr.io/astral-sh/uv:python3.14-bookworm-slim

WORKDIR /app
COPY . .
RUN uv sync --locked

EXPOSE 8501
CMD ["uv", "run", "streamlit", "run", "main.py", "--server.address=0.0.0.0"]