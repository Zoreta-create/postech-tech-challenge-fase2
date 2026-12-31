# Changelog

Este arquivo registra as alterações relevantes do projeto. As mudanças são
agrupadas por versão; enquanto não houver uma versão publicada, ficam na seção
**Não lançado**.

## Não lançado

### 2026-12-30

#### Adicionado

- Suporte à execução integrada da aplicação RotaMed por meio do Docker
  e Docker Compose.
- Criação do `Dockerfile` na raiz do projeto, utilizando a imagem
  `python:3.12-slim`.
- Criação do `compose.yaml` para inicialização da aplicação por meio
  de um único comando (`docker compose up --build`).
- Criação do `.dockerignore` para excluir arquivos desnecessários,
  dependências locais, caches e configurações privadas do contexto
  de construção da imagem.
- Execução do contêiner com usuário sem privilégios administrativos.
- Disponibilização da interface React previamente compilada no
  contêiner, dispensando a instalação do Node.js pelo usuário final.
- Controle das perguntas sugeridas no chat do RotaMed AI, permitindo
  identificar quais perguntas já foram respondidas durante a abertura
  atual do painel.

#### Alterado

- Restrição do servidor local ao endereço `127.0.0.1`, reduzindo a
  exposição da aplicação em interfaces externas de rede.
- Configuração da publicação da porta 3000 do Docker exclusivamente
  no endereço local `127.0.0.1`.
- Reorganização da exibição das perguntas sugeridas no chat, mantendo
  as opções disponíveis abaixo das respostas anteriores.
- Ocultação das perguntas sugeridas já respondidas durante a abertura
  atual do painel.
- Restauração das perguntas sugeridas ao fechar e reabrir o painel,
  preservando o histórico da conversa.
- Atualização dos arquivos compilados do frontend em `frontend/dist/`.
- Padronização da nomenclatura do `Dockerfile` conforme as convenções
  do Docker.
- Preservação da identidade visual e da formatação Markdown das
  respostas do assistente durante as alterações de comportamento
  do chat.

#### Corrigido

- Remoção da requisição HTTP `HEAD` ao arquivo inexistente
  `RotaMed.zip`, eliminando o erro HTTP 404 correspondente.
- Remoção do botão de download do projeto em ZIP e dos estados,
  importações e verificações associados.
- Correção do comportamento que ocultava todas as perguntas sugeridas
  após a primeira resposta do chat.
- Ajuste da exibição das perguntas sugeridas para permitir sua
  utilização em qualquer ordem, sem necessidade de recarregar a página.
- Correção de referências inconsistentes aos caminhos dos arquivos
  e diretórios do projeto na documentação.
- Atualização das instruções de execução para considerar a estrutura
  completa do repositório.

#### Documentação atualizada

- Consolidação da documentação do frontend e do backend em um único
  `README.md` na raiz do repositório.
- Remoção do README redundante da pasta `interface/RotaMed/`.
- Inclusão das instruções de instalação e execução pelo Docker Compose.
- Atualização das instruções de execução local utilizando Python.
- Documentação das funcionalidades da interface RotaMed.
- Documentação do fluxo de otimização, edição do planejamento,
  consulta de veículos e visualização das entregas.
- Documentação das funcionalidades do RotaMed AI e do comportamento
  do histórico durante a sessão.
- Inclusão das instruções de desenvolvimento e compilação do frontend
  utilizando React, Node.js, npm e Vite.
- Atualização da estrutura de diretórios do projeto.
- Inclusão das tecnologias utilizadas e suas respectivas finalidades.
- Documentação dos procedimentos de segurança e proteção das
  configurações privadas.
- Inclusão de orientações para solução de problemas comuns.
- Documentação das limitações da aplicação e das estimativas de
  distâncias geográficas.
- Inclusão dos créditos e das licenças referentes aos recursos
  cartográficos utilizados pela interface.

### 2026-12-29

#### Corrigido

- Correção da perda do histórico do RotaMed AI ao fechar e reabrir
  o painel do assistente.
- Preservação das perguntas e respostas do chat durante a sessão
  atual da aplicação.
- Preservação das instruções dos motoristas, relatórios e sugestões
  ao alternar entre as abas do assistente.
- Manutenção dos resultados anteriores enquanto o planejamento
  permanecer inalterado.
- Limpeza do histórico após uma nova otimização concluída ou
  recarregamento da página, evitando a exibição de informações
  relacionadas a planejamentos anteriores.

### 2026-12-24

#### Adicionado

- Desenvolvimento da interface web RotaMed utilizando ReactJS e Vite.
- Integração do frontend com os endpoints REST disponibilizados pelo
  backend FastAPI.
- Criação do arquivo `interface/RotaMed/app.py` para inicialização
  integrada do backend e disponibilização da interface React compilada.
- Criação do `requirements.txt` com as dependências necessárias para
  execução da aplicação integrada.
- Implementação de painel principal para acompanhamento dos resultados
  da otimização de rotas médicas.
- Integração da interface com o algoritmo genético para execução de
  novas otimizações.
- Disponibilização de um cenário inicial de demonstração com o
  Hospital das Clínicas como depósito, nove destinos e três veículos.
- Implementação de mapa interativo utilizando Leaflet e dados
  cartográficos do OpenStreetMap.
- Visualização das rotas utilizando coordenadas geográficas reais.
- Identificação visual das rotas por veículo.
- Implementação de marcadores numerados conforme a sequência das
  entregas de cada veículo.
- Destaque visual para entregas com prioridade crítica.
- Exibição de informações detalhadas das entregas por meio de
  marcadores interativos no mapa.
- Visualização das rotas de retorno ao depósito.
- Inclusão de traçados viários obtidos por meio do OSRM para o
  cenário de demonstração.
- Representação das rotas alternativas por linhas tracejadas entre
  as coordenadas das paradas.
- Inclusão de recursos cartográficos locais para visualização inicial
  da região de São Paulo.
- Implementação de filtros por veículo, sincronizando a visualização
  do mapa e da tabela de entregas.
- Implementação de busca de entregas por destino, descrição da carga,
  identificador, veículo e prioridade.
- Suporte à pesquisa de entregas ignorando diferenças entre letras
  maiúsculas, minúsculas e acentuação.
- Exibição das informações de capacidade máxima, carga utilizada,
  autonomia e distância percorrida por veículo.
- Implementação de indicadores visuais de utilização da capacidade
  de carga e autonomia.
- Exibição de alertas referentes às violações das restrições
  operacionais do planejamento.
- Exibição da distância total, quantidade de entregas, veículos
  utilizados, gerações executadas e tempo de processamento do
  algoritmo genético.
- Implementação da funcionalidade de edição do planejamento,
  permitindo alterar veículos, entregas, cargas, prioridades,
  coordenadas e parâmetros de otimização.
- Implementação da funcionalidade de salvar e executar uma nova
  otimização após a edição do planejamento.
- Integração da interface com o serviço de LLM existente no backend.
- Implementação do painel RotaMed AI com as funcionalidades de
  chat, instruções para motoristas, relatórios e sugestões de melhoria.
- Inclusão de perguntas sugeridas para facilitar a interpretação dos
  resultados da otimização.
- Renderização das respostas do assistente utilizando Markdown,
  preservando títulos, listas, tabelas e destaques textuais.
- Implementação de indicadores de carregamento e mensagens de erro
  durante o processamento das requisições.
- Verificação periódica da disponibilidade do backend pelo endpoint
  `/health`.
- Configuração do proxy de desenvolvimento do Vite para encaminhamento
  das requisições `/api` e `/health` ao FastAPI.
- Disponibilização da versão compilada da interface na pasta
  `interface/RotaMed/frontend/dist/`.
- Inclusão dos arquivos de licenciamento e atribuição dos recursos
  cartográficos utilizados.

### 2026-12-09

#### Corrigido

- Resultados enviados aos endpoints de LLM agora respeitam os limites da
  otimização (10 veículos, 30 paradas, histórico de até 201 valores) antes de
  calcular métricas.
- Baseline passa para o próximo veículo quando uma entrega não cabe no veículo
  vazio atual, em vez de marcá-la como não alocada.
- Instruções para um veículo só aceitam IDs da rota desse veículo.
- Validação de números preserva o sinal negativo (ex.: economia negativa).
- Validação detecta IDs inventados em qualquer formato quando citados após
  "entrega", "veículo", "parada" ou "depósito".
- `CORS_ALLOW_ORIGINS` definido apenas no `.env` passa a ser respeitado.

### 2026-12-08

#### Adicionado

- Pacote `llm_service` com interface `LLMProvider`, cliente Google Gemini
  (`google-genai`), prompts estruturados em pt-BR, métricas determinísticas,
  baseline do vizinho mais próximo e validação de IDs citados.
- Endpoints `POST /api/v1/llm/driver-instructions`, `/efficiency-report`
  (diário e semanal), `/improvement-suggestions` e `/ask`, com erros 502/503
  para falhas do provedor e 413 para contexto acima do limite.
- `GET /health` e CORS configurável por `CORS_ALLOW_ORIGINS`.
- `.env.example`, cenário `data/cenario_sp_hospitais.json`, script
  `scripts/demo_llm.py` e saídas reais em `docs/exemplos_llm/`.
- Testes com provedor fake e teste de integração real, executado só com
  `GEMINI_API_KEY`.

#### Alterado

- Resposta de `/api/v1/routes/optimize` inclui `deposito`,
  `fator_distancia_viaria` e `demanda_kg`/`descricao_carga` em cada parada; o
  `resumo` passou a ser um schema Pydantic tipado.

#### Corrigido

- O objetivo do VRP deixou de penalizar a chegada de entregas regulares, que
  podia incentivar o uso de veículos adicionais e aumentar a distância total
  apenas para antecipá-las. Em empate de custo para uma mesma ordem, a partição
  agora prefere usar menos veículos; entregas críticas mantêm o peso de urgência.
- README e guia de arquitetura atualizados para descrever o objetivo e sua
  preferência suave pelas entregas críticas.

#### Documentação atualizada

- README, guia de arquitetura (seções 2, 3.2, 3.3, 4 e 5) e coleção Postman
  cobrem a configuração da chave, os endpoints de LLM e o novo contrato.

### 2026-12-07

#### Adicionado

- Solver VRP com frota multi-veículo, prioridade ponderada, limites de carga e
  autonomia, matriz Haversine com fator viário e resposta diagnóstica para
  candidatas sem factibilidade.
- API FastAPI com `POST /api/v1/routes/optimize` e schemas Pydantic para cenários
  e planos de rota.
- Aplicação HTTP separada no pacote `medical_routes_api`; dependências FastAPI,
  Pydantic e Uvicorn isoladas no extra opcional `api`.
- Testes para o solver VRP, geografia e contrato HTTP.
- Coleção Postman importável em `docs/postman_collection.json`, incluindo casos
  factíveis, não factíveis, validação e cenário de limite 30x10.
- Demonstração de VRP no notebook `notebooks/01_algoritmo_genetico.ipynb`.

#### Documentação atualizada

- README, cronograma e guia de arquitetura atualizados para descrever a API,
  responsabilidades, contratos e comparativos offline.

#### Corrigido

- Solver agora prioriza partições factíveis, otimiza a mesma soma de custos
  usada pelo fitness e reutiliza cálculos de partições; testes de regressão
  cobrem factibilidade, objetivo composto e cache.
- README e guia de arquitetura esclarecem o critério de partição e que os limites
  da API síncrona controlam o tamanho da entrada, mas não garantem latência fixa.
- Cenários cuja soma total das demandas transborda o limite de ponto flutuante
  são rejeitados antes da otimização com soma exata independente da ordem; as
  cargas das rotas usam soma compensada. Testes cobrem o caso de reordenação no
  domínio e na API.

### 2026-12-05

#### Adicionado

- `docs/cronograma.md`: cronograma com etapas, prazos, responsabilidades e
  entregas do projeto.
- `docs/guia_de_arquitetura.md`: guia da arquitetura proposta, incluindo
  componentes, contratos de dados e práticas de engenharia.
