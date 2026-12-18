# 🚀 Como publicar este projeto no GitHub

## Opção A — Pela interface web (mais simples)

1. Acesse https://github.com/new
2. **Repository name:** `ataque-brute-force-medusa` (ou o nome que preferir)
3. **Description:** `Laboratório de força bruta com Medusa e Kali Linux (DIO)`
4. Marque **Public** e **NÃO** adicione README (este projeto já tem um).
5. Clique em **Create repository**.
6. Na página do repo, clique em **uploading an existing file** e arraste todas
   as pastas/arquivos deste projeto.
7. Escreva uma mensagem de commit e clique em **Commit changes**.

## Opção B — Pela linha de comando (git)

Dentro da pasta do projeto:

```bash
git init
git add .
git commit -m "Projeto: ataques de força bruta com Medusa e Kali Linux"
git branch -M main

# troque SEU-USUARIO pelo seu usuário do GitHub
git remote add origin https://github.com/SEU-USUARIO/ataque-brute-force-medusa.git
git push -u origin main
```

> Se o push pedir senha, use um **Personal Access Token** (Settings → Developer
> settings → Personal access tokens) no lugar da senha da conta.

## Dicas para um bom portfólio

- Confira se o `README.md` aparece renderizado na página inicial do repo.
- Adicione **tópicos** (tags) ao repo: `cybersecurity`, `kali-linux`, `medusa`,
  `pentest`, `brute-force`, `dio`.
- Se tirar prints do seu lab, coloque-os em `images/` e referencie no README.
- Mantenha o aviso legal/ético visível — demonstra maturidade profissional.

## Materiais de apoio da DIO

- https://github.com/digitalinnovationone/github-quickstart
- https://aline-antunes.gitbook.io/formacao-fundamentos-github
