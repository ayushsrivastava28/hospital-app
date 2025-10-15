FROM python:3.11-slim

WORKDIR /app

RUN apt-get update && apt-get install -y build-essential libmariadb3 default-libmysqlclient-dev --no-install-recommends && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .
RUN pip install --upgrade pip && pip install -r requirements.txt

COPY . .

EXPOSE 8501

CMD ["streamlit", "run", "main.py", "--server.port=8501", "--server.headless=true"]
