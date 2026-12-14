# 01 - Fundamentação científica

## Problema de pesquisa
A identificação de ameaças cibernéticas por meio da análise comportamental envolve desafios relacionados à variabilidade dos comportamentos legítimos, à escassez de dados rotulados, à evolução temporal das atividades potencialmente maliciosas e à necessidade de interpretar e priorizar alertas.

Embora técnicas de aprendizado de máquina permitam identificar padrões e desvios comportamentais, permanece relevante investigar em que medida a integração dessas técnicas com perfis comportamentais, trajetórias temporais de risco e mecanismos de explicabilidade pode contribuir para a identificação precoce de comportamentos potencialmente associados a ameaças, considerando restrições operacionais e computacionais.

## Pergunta de pesquisa

Em que medida a aplicação de técnicas de aprendizado de máquina à modelagem comportamental de usuários e entidades, combinada à agregação temporal de anomalias em escores de risco, permite identificar precocemente comportamentos potencialmente associados a ameaças cibernéticas, oferecendo explicações interpretáveis e priorização de alertas compatível com a capacidade operacional simulada de equipes de segurança enxutas?

### Perguntas secundárias

1. **PS1**: Qual é o desempenho dos modelos de aprendizado de máquina selecionados na identificação de comportamentos potencialmente associados a ameaças cibernéticas?
2. **PS2**: Em que medida a incorporação de perfis comportamentais individuais e coletivos, fundamentados em UEBA, contribui para o desempenho da detecção de anomalias?
3. **PS3**: Qual é a contribuição da combinação dos detectores e da agregação temporal dos escores de anomalia para a identificação de comportamentos potencialmente suspeitos?
4. **PS4**: Em que medida a utilização de trajetórias de risco e mecanismos de detecção instantânea e temporal permite antecipar a sinalização de comportamentos associados a eventos de ameaça conhecidos?
5. **PS5**: Em que medida a priorização multicritério e o agrupamento de alertas permitem selecionar eventos relevantes sob diferentes restrições simuladas de capacidade operacional?
6. **PS6**: Em que medida os mecanismos de inteligência artificial explicável permitem produzir explicações consistentes, estáveis e rastreáveis, considerando seu custo computacional?

## HIPÓTESES DO PROJETO

###	Hipótese principal

A integração de técnicas de aprendizado de máquina com modelagem comportamental UEBA e agregação temporal de escores de anomalia apresenta potencial para melhorar a identificação e a antecipação de comportamentos associados a ameaças cibernéticas conhecidas, em comparação com abordagens baseadas exclusivamente em detecção instantânea, possibilitando a geração de alertas interpretáveis e priorizados sob restrições operacionais simuladas.

###	Hipóteses secundárias

**H1 — Desempenho dos modelos**: os modelos Isolation Forest e LSTM Autoencoder apresentam desempenho competitivo na identificação de comportamentos associados a ameaças conhecidas em relação aos modelos de referência selecionados, considerando as particularidades dos cenários experimentais.
**H2 — Modelagem comportamental UEBA**: a incorporação de características de desvio comportamental individual e coletivo melhora o desempenho da detecção em relação à utilização exclusiva de características observacionais.
**H3 — Fusão e agregação temporal**: a combinação dos escores produzidos pelo Isolation Forest e pelo LSTM Autoencoder, associada à agregação temporal do risco, melhora o desempenho da detecção em relação à utilização isolada dos detectores e de seus escores instantâneos.
**H4 — Detecção precoce**: a combinação de mecanismos de detecção instantânea e temporal amplia a proporção de eventos conhecidos sinalizados antecipadamente, quando comparada à utilização isolada desses mecanismos sob volumes de alertas comparáveis.
**H5 — Priorização operacional**: a priorização multicritério aumenta a cobertura ou a relevância dos alertas selecionados em relação à ordenação baseada exclusivamente na anomalia instantânea ou no risco temporal, considerando o mesmo orçamento operacional. Adicionalmente, o agrupamento por episódio reduz a redundância dos alertas encaminhados.
**H6 — Explicabilidade**: a utilização de uma estratégia híbrida de inteligência artificial explicável permite produzir explicações consistentes com as saídas dos modelos e rastreáveis às características comportamentais e temporais, apresentando estabilidade e custo computacional mensuráveis.

As hipóteses serão avaliadas mediante comparações experimentais controladas, métricas quantitativas e análise das limitações observadas, sem pressupor previamente a superioridade da arquitetura proposta.

## Objetivos da pesquisa

### Objetivo geral

Desenvolver e avaliar experimentalmente uma arquitetura de detecção comportamental de ameaças cibernéticas baseada em aprendizado de máquina, integrando modelagem UEBA, agregação temporal de escores de risco, priorização de alertas e inteligência artificial explicável, visando investigar sua capacidade de identificação precoce de comportamentos potencialmente associados a ameaças e sua aplicabilidade em contextos com recursos operacionais e computacionais limitados.

### Objetivos específicos

1. Implementar e comparar técnicas de aprendizado de máquina aplicadas à detecção de anomalias comportamentais de usuários e entidades, considerando diferentes cenários e fontes de dados de segurança cibernética.
2. Desenvolver e avaliar uma estratégia de modelagem comportamental fundamentada em UEBA, incorporando características observacionais e desvios em relação aos perfis individuais e coletivos.
3. Desenvolver e avaliar um mecanismo de integração dos escores de anomalia e agregação temporal do risco, investigando a contribuição da fusão dos detectores e da construção de trajetórias comportamentais de risco.
4. Avaliar a capacidade de detecção precoce da arquitetura proposta, considerando a antecedência da sinalização e a cobertura dos eventos de ameaça conhecidos.
5. Implementar e avaliar mecanismos de priorização multicritério e agrupamento de alertas, considerando diferentes restrições simuladas de capacidade operacional.
6. Incorporar e avaliar mecanismos de inteligência artificial explicável, com destaque para SHAP, decomposição do erro de reconstrução e contextualização comportamental e temporal, considerando a consistência, a estabilidade, a rastreabilidade e o custo computacional das explicações.

## Matriz de rastreabilidade científica

Esta matriz resume como todas as definições estarão conectadas.

| Pergunta | Hipótese | Objetivo | Experimento |
|---|---|---|---|
| PS1 | H1 | OE1 | E1 — Modelos |
| PS2 | H2 | OE2 | E2 — UEBA |
| PS3 | H3 | OE3 | E3 — Motor de risco |
| PS4 | H4 | OE4 | E4 — Detecção precoce |
| PS5 | H5 | OE5 | E5 — Priorização |
| PS6 | H6 | OE6 | E6 — XAI |


## Cinco pilares

| Pilar | Descrição | Operacionalização |
|-------|-----------|-------------------|
| **UEBA**  | Construção de perfis comportamentais de usuários e entidades, identificando padrões habituais e desvios. | Perfis híbridos e desvios históricos |
| **Anomalias e reconstrução** | Utilização de modelos que aprendem padrões normais e identificam comportamentos que não conseguem prever ou reconstruir adequadamente. | Isolation Forest e LSTM Autoencoder |
| **Trajetórias e antecipação** | Agregação temporal dos desvios para identificar padrões progressivos de comportamento suspeito. | EWMA, limiares e lead time |
| **XAI**   | Identificação dos fatores comportamentais que contribuíram para o erro, a anomalia e o risco acumulado. | SHAP e explicabilidade complementar |
| **Ablação** | Remoção controlada de componentes do modelo para avaliar sua contribuição individual. | Comparações controladas |

## Natureza e limites

Pesquisa aplicada, quantitativa e experimental, acompanhada de revisão bibliográfica. A antecipação refere-se a sinais anteriores a eventos de referência conhecidos, não à previsão comprovada do início de ataques. O LSTM reconstrói sequências disponíveis, não prevê necessariamente observações futuras. A arquitetura é um protótipo offline, não um SOC em produção.

**Serão utilizados dois conjuntos de dados disponibilizados para pesquisa:**
- o LANL Comprehensive Multi-Source Cyber-Security Events, como base principal, e
- o CERT Insider Threat Test Dataset r4.2, como base complementar.

**A investigação contemplará três cenários comportamentais:**
- Cenário A: análise do comportamento de usuários.
- Cenário B: análise do comportamento de computadores e suas comunicações.
- Cenário C: análise integrada das relações entre usuários e computadores.

**Não fazem parte do escopo da pesquisa:**
- Desenvolvimento de algoritmos inéditos de aprendizado de máquina.
- Implantação em ambientes corporativos reais.
- Monitoramento e resposta automatizada a incidentes em tempo real.
- Desenvolvimento de plataformas comerciais, interfaces de SOC ou integrações com SIEM.
- Identificação exaustiva de todas as categorias de ameaças cibernéticas.
- Atribuição de causalidade entre características comportamentais e ataques.
- Avaliação da produtividade de analistas por meio de estudos com participantes humanos.
- Avaliação de desempenho em cenários de ataque desconhecidos, zero-day ou adversários avançados.

As conclusões estarão delimitadas às características dos conjuntos de dados, aos cenários experimentais, aos protocolos de avaliação e aos recursos computacionais empregados na pesquisa.

## Modelo conceitual da pesquisa
 
```mermaid
flowchart TB
    direction TB
    B1["<b>Eventos de usuários e entidades</b><br/><small>Autenticações, arquivos, dispositivos, acessos e atividades</small>"]:::data

    B2["<b>UEBA — Modelagem comportamental</b><br/><small>Perfis, características e padrões habituais</small>"]:::ueba
  
    B3["<table style='border:none; margin: 0 auto; text-align:center;'><tr><td><b>Erro de reconstrução</b><br/><small>Autoencoder</small></td><td>&nbsp;&nbsp;&nbsp;&nbsp;<b>Erro de predição</b><br/><small>Modelo temporal</small></td></tr></table>"]:::modelo
        
    B4["<b>Agregação temporal de anomalias</b><br/><small>Evolução, persistência, frequência e intensidade dos desvios</small>"]:::risco
        
    B5["<b>Trajetória de risco</b><br/><small>Escore de risco ao longo do tempo e identificação de tendências</small>"]:::deteccao

    B6["<table style='border:none; margin: 0 auto; text-align:center;'><tr><td><b>XAI</b></b><br/><small>Explicações dos desvios e do risco</small></td><td>&nbsp;&nbsp;&nbsp;&nbsp;<b>Ablação</b><br/><small>Avaliação da contribuição dos componentes</small></td></tr></table>"]:::inteligencia

    B7["<b>Detecção precoce e alertas explicáveis</b><br><small></small>Identificação, priorização e justificativa dos comportamentos suspeitos"]:::saida

    B1 --> B2 --> B3 --> B4
    B4 --> B5 --> B6
    B6 --> B7

    classDef anterior fill:#F1F5F9,stroke:#94A3B8,color:#334155;
    classDef data fill:#F1F5F9,stroke:#64748B,color:#1E293B;
    classDef ueba fill:#E0F2FE,stroke:#0284C7,color:#0C4A6E;
    classDef modelo fill:#DBEAFE,stroke:#2563EB,color:#1E3A8A;
    classDef risco fill:#EDE9FE,stroke:#7C3AED,color:#4C1D95;
    classDef deteccao fill:#FEF3C7,stroke:#D97706,color:#78350F;
    classDef inteligencia fill:#CCFBF1,stroke:#0D9488,color:#134E4A;
    classDef saida fill:#DCFCE7,stroke:#16A34A,color:#14532D;
    classDef validacao fill:#FCE7F3,stroke:#DB2777,color:#831843;
```