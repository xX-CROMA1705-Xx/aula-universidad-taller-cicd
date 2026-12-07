FROM python:3.14-slim-bookworm
COPY --from=ghcr.io/astral-sh/uv:0.5.9 /uv /uvx /bin/

WORKDIR /simple-service
COPY ./pyproject.toml ./uv.lock ./
RUN uv sync --frozen --no-dev
COPY ./app ./app

ENV PYTHONPATH=app
ENV PATH="/simple-service/.venv/bin:$PATH"
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "10000"]
EXPOSE 10000
