# Dados

Esta pasta organiza os dados utilizados na pesquisa:

- `raw/`: arquivos originais, preservados sem alterações.
- `interim/`: dados intermediários produzidos durante a preparação e a associação das fontes.
- `processed/`: dados preparados para os experimentos, incluindo as unidades e os atributos definidos no protocolo.

O experimento principal utiliza registros de autenticação, fluxos de rede e eventos conhecidos de red team do dataset LANL Comprehensive, Multi-Source Cyber-Security Events. As regras de obtenção, preparação, associação e rotulagem devem ser documentadas para permitir a reprodução do processo.

Os arquivos de dados permanecem locais e são ignorados pelo Git. Os arquivos `.gitkeep` apenas mantêm a estrutura das pastas no repositório. Antes de utilizar ou redistribuir qualquer dataset, devem ser verificadas suas condições de acesso e uso.

**Sumário**

---

## Sobre o dataset Comprehensive, Multi-Source Cyber-Security Events

Este conjunto de dados representa **58 dias consecutivos de dados de eventos anonimizados**, coletados de cinco fontes dentro da rede interna de computadores do Los Alamos National Laboratory’s. No total, o conjunto de dados tem aproximadamente 12 gigabytes compactados nos cinco elementos de dados e apresenta **1.648.275.307 eventos** no total para **12.425 usuários**, **17.684 computadores** e **62.974 processos**.

### Descrições de Arquivos Individuais

#### `auth.txt.gz`

Esses dados representam eventos de autenticação coletados de computadores desktop individuais com Windows, servidores e servidores Active Directory. Cada evento está em uma linha separada no formato:
> hora,usuário@domínio de origem,usuário@domínio de destino,computador de origem,computador de destino,tipo de autenticação,tipo de logon,orientação de autenticação,sucesso/falha
e representa um evento de autenticação no momento especificado. Os valores são separados por vírgulas e quaisquer campos que não possuam um valor válido são representados por um ponto de interrogação ('?').

Aqui estão três linhas dos dados como exemplo:

```plaintext
1,C625$@DOM1,U147@DOM1,C625,C625,Negotiate,Batch,LogOn,Success
1,C653$@DOM1,SYSTEM@C653,C653,C653,Negotiate,Service,LogOn,Success
1,C660$@DOM1,SYSTEM@C660,C660,C660,Negotiate,Service,LogOn,Success
```

#### `flows.txt.gz`

Esses dados apresentam eventos de fluxo de rede coletados de roteadores centrais dentro da rede. Cada evento é apresentado em uma linha separada no formato:
> “hora, duração, computador de origem, porta de origem, computador de destino, porta de destino, protocolo, contagem de pacotes, contagem de bytes”
e representa um evento de fluxo de rede no instante e duração especificados, em segundos. Os valores são separados por vírgulas e quaisquer campos que não possuam um valor válido são apresentados com um ponto de interrogação ('?').

Aqui estão três linhas dos dados como exemplo:

```plaintext
1,9,C3090,N10471,C3420,N46,6,3,144
1,9,C3538,N2600,C3371,N46,6,3,144
2,0,C4316,N10199,C5030,443,6,2,92
```

#### `redteam.txt.gz`

Esses dados apresentam eventos específicos extraídos dos dados de autenticação que representam eventos conhecidos de comprometimento por equipes vermelhas (red team). Eles podem ser usados ​​como referência para comportamentos maliciosos que diferem da atividade normal de usuários e computadores. Cada evento é apresentado em uma linha separada no formato
> "hora,usuário@domínio,computador de origem,computador de destino"
e representa um evento de comprometimento no momento especificado. Os valores são separados por vírgula.

Aqui estão três linhas dos dados como exemplo:

```plaintext
151648,U748@DOM1,C17693,C728
151993,U6115@DOM1,C17693,C1173
153792,U636@DOM1,C17693,C294
```

Licença

Na medida do permitido por lei, Los Alamos National Laboratory renunciou a todos os direitos autorais e direitos conexos ou afins relativos a Eventos Abrangentes de Segurança Cibernética de Múltiplas Fontes. Esta obra é publicada nos Estados Unidos.

---

## Sobre o dataset CERT Insider Threat Test Dataset (Release 4.2)

O CERT Insider Threat Test Dataset (Release 4.2) é um conjunto de dados sintético que simula atividades de usuários em uma rede corporativa, incluindo eventos de autenticação, acesso a arquivos, e-mails, navegação na web e uso de dispositivos. Ele é projetado para apoiar pesquisas em detecção de ameaças internas e análise de comportamento de usuários.

---

## Referencias

[J. Glasser and B. Lindauer, "Bridging the Gap: A Pragmatic Approach to Generating Insider Threat Data," 2013 IEEE Security and Privacy Workshops, San Francisco, CA, USA, 2013, pp. 98-104, doi: 10.1109/SPW.2013.37.](https://kilthub.cmu.edu/articles/dataset/Insider_Threat_Test_Dataset/12841247)

A. D. Kent, "Cybersecurity Data Sources for Dynamic Network Research,"
in Dynamic Networks in Cybersecurity, 2015.

[A. D. Kent, “Comprehensive, Multi-Source Cybersecurity Events,” Los Alamos National Laboratory, http://dx.doi.org/10.17021/1179829, 2015.](https://csr.lanl.gov/data/cyber1/)




