# dbt_tutorial

Projet d'apprentissage dbt Core sur BigQuery. Modèles dans `models/`, analyses
dans `analyses/`, macros dans `macros/`. Voir `@README.md`.

## Exécution

Le venv du projet est dans `.venv/`.

```bash
source .venv/bin/activate
```

```bash
dbt deps
```

```bash
dbt run
```

```bash
dbt test
```

## Secrets

Les fichiers `dbt-*.json` à la racine sont des **clés de service account GCP**.
Elles sont ignorées par git (`.gitignore`) et ne doivent jamais être affichées,
copiées dans un message, ni committées. Ne pas les lire sauf nécessité explicite.
