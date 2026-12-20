FROM python:3.12-trixie
WORKDIR /app
COPY requirements.txt .
RUN pip install -r requirements.txt
COPY . .
RUN mkdir -p build && make
CMD ["python", "run_PSO.py"]