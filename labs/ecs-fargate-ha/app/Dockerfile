FROM python:3.11-slim

# Cria usuário não-root para executar a aplicação (OWASP best practice)
RUN groupadd --system app && useradd --system --gid app app

WORKDIR /app
COPY app.py .

# Ajusta permissões antes de trocar o usuário
RUN chown -R app:app /app

USER app

EXPOSE 8080

# Health check no nível do Docker — complementa o ALB
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
  CMD python3 -c "import urllib.request; urllib.request.urlopen('http://localhost:8080/healthz')" || exit 1

CMD ["python3", "-u", "app.py"]
