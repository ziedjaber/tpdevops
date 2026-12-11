# TP3 — Intégration Continue (FastAPI)

API **FastAPI** développée dans le cadre du module *Plateforme collaborative et intégration continue (DevOps)*.

## Tests de charge Locust

Demarrer l'infrastructure :

```powershell
docker compose up -d --build
docker compose ps
```

- Interface Locust : `http://localhost:8089`
- FastAPI app1 : `http://localhost:8001/health`
- FastAPI app2 : `http://localhost:8002/health`
- Nginx : `http://localhost:8888/health`

Verifier la repartition de charge :

```powershell
.\scripts\verify_nginx.ps1
```

Executer un test reproductible en mode headless :

```powershell
.\scripts\run_load_tests.ps1 -Scenario C -Users 50 -SpawnRate 5 -Duration "2m"
```

| Scenario | Cible |
|---|---|
| A | Une seule instance: app1 |
| B | Une seule instance: app2 |
| C | Deux instances via Nginx |
| D | Nginx avec app1 arrete |

Les fichiers CSV Locust sont enregistres dans `locust/results/`.

## 1. Lancer l'application en local

Activez votre environnement virtuel et installez les dépendances :

```bash
python -m venv .venv
.\.venv\Scripts\Activate.ps1
pip install -r requirements.txt
pip install fastapi uvicorn pytest pytest-cov httpx pylint