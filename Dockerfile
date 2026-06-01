FROM python:3.12-slim
RUN pip install "edgartools[ai]"
ENV EDGAR_IDENTITY="Mohammad Shahnawaj malkaz@averonne.com"
# shell-form CMD so ${PORT} is expanded at runtime.
# Exec-form (JSON array) does NOT expand env vars - do not use it here.
CMD edgartools-mcp --transport streamable-http --host 0.0.0.0 --port ${PORT:-8000}
EXPOSE 8000
