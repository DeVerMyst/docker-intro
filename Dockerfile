# 1. Utilisation d'une image stable et plus récente (Debian Bookworm)
FROM python:3.11-slim-bookworm

# 2. Installation de l'exécutable uv (méthode ultra-rapide)
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

# 3. On force uv à installer les paquets directement dans le Python système
ENV UV_SYSTEM_PYTHON=1

WORKDIR /app

# 4. On copie les fichiers de configuration modernes (plus besoin de requirements.txt)
# uv utilisera uv.lock pour garantir des versions identiques à ton dev
COPY pyproject.toml uv.lock ./

# 5. Installation des dépendances (ultra-rapide grâce au cache de uv)
# --frozen : assure que l'on installe exactement ce qui est dans le lockfile
RUN uv pip install --system --no-cache -r pyproject.toml

# 6. Copie du reste du code
COPY . .

# 7. Commande de lancement (pense à adapter main:app à ton nom de fichier)
CMD ["python", "app.py"]