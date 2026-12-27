FROM python:3.15-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
    snmp \
    openssh-client \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY requirements.txt requirements-dev.txt ./
RUN pip install --no-cache-dir -r requirements.txt -r requirements-dev.txt
COPY . .
RUN black --check . && pylint bespokeprompusher tests && pysayme check --behaviour && pytest --cov=bespokeprompusher --cov-fail-under=85 -v tests/

CMD ["python", "-m", "bespokeprompusher.main"]
