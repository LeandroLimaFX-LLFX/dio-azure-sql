# Como publicar este projeto no GitHub

Pré-requisitos

- Git instalado
- GitHub CLI (`gh`) opcional (facilita a criação)

Passos (PowerShell):

```powershell
# inicializar e commitar
git init
git add .
git commit -m "Initial commit - Azure SQL lab"

# criar repositório remoto (substitua nome-do-repo)
gh repo create nome-do-repo --public --source=. --remote=origin --push

# alternativa sem gh:
# git remote add origin https://github.com/<seu-usuario>/nome-do-repo.git
# git branch -M main
# git push -u origin main
```

Boas práticas: não commite segredos; use `.gitignore` e Key Vault.
