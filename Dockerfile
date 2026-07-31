# Usa uma imagem oficial do Python limpa
FROM python:3.11-slim

# Define a pasta de trabalho dentro do container
WORKDIR /app

# Instala o Poetry
RUN pip install --no-cache-dir poetry==1.8.3

# Copia os arquivos de configuração de dependências
COPY pyproject.toml poetry.lock ./

# Instala apenas as dependências de produção (sem criar ambiente virtual dentro do container)
RUN poetry config virtualenvs.create false \
    && poetry install --only main --no-root --no-directory

# Copia o restante do código da API para dentro do container
COPY . .

# Expõe a porta que a API vai rodar
EXPOSE 8000

# Comando para iniciar a aplicação via uvicorn
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]