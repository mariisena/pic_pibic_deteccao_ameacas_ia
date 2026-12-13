<div align="center">

# 🛡️ Detecção de Ameaças Cibernéticas Baseada em Inteligência Artificial

### Análise Comportamental e Preditiva

*UEBA-Based Predictive Threat Detection*

[![Status](https://img.shields.io/badge/Status-Em%20desenvolvimento-purple)](#-identificação-da-pesquisa)
[![Licença](https://img.shields.io/badge/Licença-MIT-blue)](#-licença)
[![Atualização](https://img.shields.io/badge/Última%20atualização-2026--12--13-orange)](diario-pesquisa/)
[![Modalidade](https://img.shields.io/badge/PIC%2FPIBIC-CEUB-0a5c99)](#-identificação-da-pesquisa)
[![Fomento](https://img.shields.io/badge/Fomento-FAPDF-2e8b57)](#-identificação-da-pesquisa)

</div>

---

## 📌 Sobre o projeto

Este repositório reúne o código, a documentação e os registros de uma pesquisa de Iniciação Científica que desenvolve uma **arquitetura de detecção comportamental de ameaças cibernéticas**. A ideia central é aprender o comportamento normal de usuários e entidades (UEBA), identificar desvios, acompanhar a evolução do risco ao longo do tempo e gerar **alertas antecipados, interpretáveis e priorizados**, pensados para equipes de segurança enxutas.

> **❓ Pergunta de pesquisa**
>
> Em que medida a aplicação de técnicas de aprendizado de máquina à modelagem comportamental de usuários e entidades, combinada à agregação temporal de anomalias em escores de risco, permite identificar precocemente comportamentos potencialmente associados a ameaças cibernéticas, oferecendo explicações interpretáveis e priorização de alertas compatível com a capacidade operacional de equipes de segurança enxutas?

---

## 🎓 Identificação da pesquisa

| Informação | Descrição |
|---|---|
| **Pesquisadora** | Mariana Rodrigues Sena |
| **Orientador** | Leonardo Rodrigo Ferreira |
| **Modalidade** | Projeto de Iniciação Científica (PIC/PIBIC) |
| **Instituição** | Centro Universitário de Brasília (CEUB) |
| **Financiamento** | FAPDF — Fundação de Apoio à Pesquisa do Distrito Federal |
| **Área de conhecimento** | Ciência da Computação |
| **Áreas temáticas** | Cibersegurança, Inteligência Artificial e Aprendizado de Máquina |
| **Início dos registros sistematizados** | 10 de dezembro de 2026 |
| **Previsão de conclusão** | Julho de 2027 |
| **Status** | 🟣 Em desenvolvimento |

---

## 🧱 Os cinco pilares

| Pilar | Como é operacionalizado |
|---|---|
| 👤 **UEBA** | Perfis híbridos (individuais e coletivos) e desvios em relação ao histórico |
| 🔍 **Anomalias e reconstrução** | Isolation Forest e LSTM Autoencoder |
| 📈 **Trajetórias e antecipação** | EWMA, limiares duplos e *lead time* de detecção |
| 💡 **Explicabilidade (XAI)** | SHAP e explicações complementares |
| 🧪 **Ablação** | Comparações controladas da contribuição de cada componente |

---

## 🔄 Visão geral da arquitetura

```mermaid
flowchart LR
    A[(Logs<br/>LANL · CERT)] --> B[Pré-processamento<br/>e separação temporal]
    B --> C[Features<br/>comportamentais UEBA]
    C --> D1[Isolation Forest]
    C --> D2[LSTM Autoencoder]
    D1 --> E[Normalização ECDF<br/>e fusão de escores]
    D2 --> E
    E --> F[Motor de risco<br/>EWMA + trajetórias]
    F --> G[Detecção por<br/>limiar duplo]
    G --> H[Priorização<br/>de alertas]
    H --> I[Explicações<br/>SHAP]
```

**Modelos de comparação:** LOF como *baseline* não supervisionado e XGBoost como trilha supervisionada independente (condicionada à disponibilidade de rótulos adequados).

---

## 🗂️ Dados

| Dataset | Papel na pesquisa |
|---|---|
| [LANL Comprehensive Multi-Source Cyber-Security Events](https://csr.lanl.gov/data/cyber1/) | **Principal** — primeiros 29 dias (autenticação, processos, fluxos, DNS e eventos do Red Team) |
| CERT Insider Threat Test Dataset r4.2 | **Complementar** — dados sintéticos de ameaças internas, com avaliação separada |

Três cenários de análise são considerados: **A — Usuário**, **B — Rede** (computador) e **C — Integrado** (usuário–computador).

> ⚠️ Os arquivos de dados **não são versionados** neste repositório. Consulte a [documentação de dados](data/README.md) para entender a organização das pastas.

---

## 📁 Organização do repositório

```text
📦 pic_pibic_deteccao_ameacas_ia
├── .claude/           # Configurações e comandos do Claude Code
├── configs/           # Parâmetros dos experimentos
├── data/              # Dados brutos, intermediários e processados (não versionados)
├── decisoes/          # Registro de decisões metodológicas, técnicas e de design
├── diario-pesquisa/   # Diário de pesquisa: anotações, reflexões e progresso
├── docs/              # Documentação, metodologia e Documento Mestre da IC
├── evaluation/        # Métricas e análises estatísticas dos modelos
├── experiments/       # Execução dos seis blocos experimentais
├── notebooks/         # Exploração e análise interativa
├── results/           # Métricas, gráficos e explicações geradas
├── scripts/           # Scripts auxiliares de automação
├── src/               # Pré-processamento, features, modelos, motor de risco, alertas e XAI
└── tests/             # Testes das funções essenciais
```

<sub>Algumas pastas serão criadas conforme o avanço das etapas de implementação.</sub>

---

## 📚 Documentação

O **[Documento Mestre da IC](docs/docs-mestre/README.md)** consolida o planejamento científico e técnico do projeto:

| | | |
|---|---|---|
| [01 · Fundamentação científica](docs/docs-mestre/01-fundamentacao-cientifica.md) | [05 · Pipeline e separação temporal](docs/docs-mestre/05-pipeline-e-separacao-temporal.md) | [09 · Explicabilidade](docs/docs-mestre/09-explicabilidade.md) |
| [02 · Datasets e cenários](docs/docs-mestre/02-datasets-e-cenarios.md) | [06 · Modelos e calibração](docs/docs-mestre/06-modelos-e-calibracao.md) | [10 · Protocolo experimental](docs/docs-mestre/10-protocolo-experimental.md) |
| [03 · Modelagem UEBA](docs/docs-mestre/03-modelagem-ueba.md) | [07 · Motor de risco](docs/docs-mestre/07-motor-de-risco.md) | [11 · Métricas e estatística](docs/docs-mestre/11-metricas-e-estatistica.md) |
| [04 · Engenharia de features](docs/docs-mestre/04-engenharia-de-features.md) | [08 · Detecção e priorização](docs/docs-mestre/08-deteccao-e-priorizacao.md) | [12 · Arquitetura de software](docs/docs-mestre/12-arquitetura-de-software.md) |

Também vale conferir o 📓 [diário de pesquisa](diario-pesquisa/README.md) e o 🧭 [registro de decisões](decisoes/).

---

## 🧰 Tecnologias

**Linguagem e dados**

![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Polars](https://img.shields.io/badge/Polars-2E3440?style=for-the-badge&logo=polars&logoColor=white)
![NumPy](https://img.shields.io/badge/NumPy-013243?style=for-the-badge&logo=numpy&logoColor=white)
![SciPy](https://img.shields.io/badge/SciPy-8CAAE6?style=for-the-badge&logo=scipy&logoColor=white)

**Aprendizado de máquina e visualização**

![PyTorch](https://img.shields.io/badge/PyTorch-EE4C2C?style=for-the-badge&logo=pytorch&logoColor=white)
![Scikit-learn](https://img.shields.io/badge/Scikit--learn-F7931E?style=for-the-badge&logo=scikit-learn&logoColor=white)
![Matplotlib](https://img.shields.io/badge/Matplotlib-11557C?style=for-the-badge&logo=python&logoColor=white)
![Jupyter](https://img.shields.io/badge/Jupyter-F37626?style=for-the-badge&logo=jupyter&logoColor=white)

**Pesquisa, escrita e ferramentas**

![Zotero](https://img.shields.io/badge/Zotero-CC2936?style=for-the-badge&logo=zotero&logoColor=white)
![LaTeX](https://img.shields.io/badge/LaTeX-008080?style=for-the-badge&logo=latex&logoColor=white)
![Markdown](https://img.shields.io/badge/Markdown-000000?style=for-the-badge&logo=markdown&logoColor=white)
![Git](https://img.shields.io/badge/Git-F05032?style=for-the-badge&logo=git&logoColor=white)
![GitHub](https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white)
![VS Code](https://img.shields.io/badge/VS%20Code-007ACC?style=for-the-badge&logo=visualstudiocode&logoColor=white)
![Claude Code](https://img.shields.io/badge/Claude%20Code-D97757?style=for-the-badge&logo=claude&logoColor=white)

---

## ⚖️ Natureza e limites

Pesquisa **aplicada, quantitativa e experimental**, acompanhada de revisão bibliográfica. A "antecipação" refere-se a sinais anteriores a eventos de referência conhecidos — não à previsão comprovada do início de ataques. A arquitetura é um **protótipo offline**, não um SOC em produção.

---

## 📄 Licença

Distribuído sob a licença MIT. Veja o arquivo [LICENSE](LICENSE) para mais detalhes.

<div align="center">

<sub>Feito com 💜 no Centro Universitário de Brasília · Apoio FAPDF</sub>

</div>
