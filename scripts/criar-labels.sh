#!/usr/bin/env bash
# Cria as labels usadas pelos templates de issue (exige o GitHub CLI autenticado).
# Uso: bash scripts/criar-labels.sh
set -euo pipefail

gh label create experimento --color 5319E7 --description "Experimento científico" --force
gh label create bug         --color D73A4A --description "Erro no código, métricas ou resultados" --force
gh label create feature     --color 0E8A16 --description "Nova funcionalidade" --force
gh label create refactor    --color C5DEF5 --description "Reorganização sem alterar comportamento" --force
gh label create dados       --color FBCA04 --description "Scripts, esquemas e documentação de dados" --force
gh label create docs        --color 0075CA --description "Documentação" --force
gh label create chore       --color BFD4F2 --description "CI, dependências, ambiente e configurações do repositório" --force
gh label create daily       --color E719CF --description "Diário de pesquisa" --force