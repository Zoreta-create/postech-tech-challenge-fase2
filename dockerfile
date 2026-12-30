FROM python:3.12-slim

WORKDIR /app

# Instala as dependências do projeto
COPY interface/RotaMed/requirements.txt .

RUN python -m pip install --no-cache-dir -r requirements.txt

# Copia o backend e os dados
COPY src/ src/
COPY data/ data/

# Copia a aplicação e a interface React compilada
COPY interface/RotaMed/app.py interface/RotaMed/
COPY interface/RotaMed/frontend/dist/ interface/RotaMed/frontend/dist/

# Garante permissão de leitura
RUN chmod -R a+rX /app/src /app/data /app/interface

# Executa sem privilégios de administrador
USER 10001

EXPOSE 3000

# Inicializa a aplicação
CMD ["python", "-m", "uvicorn", "app:app", "--app-dir", "interface/RotaMed", "--host", "0.0.0.0", "--port", "3000"]