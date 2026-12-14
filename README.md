# MARTCOM OBSERVA

Projeto acadêmico UniFECAF — Observabilidade Inteligente com RAG, MCP e Agentes de IA.

## Objetivo
Investigar incidentes simulados da Atlas Equipamentos Industriais com evidências documentais e consultas operacionais. Nenhum sistema comercial real é acessado.

## Instalação
1. Crie um projeto Supabase exclusivo e execute `sql/01_instalacao.sql`, `sql/02_incidentes.sql` e `sql/03_supervisao.sql`.
2. Importe os três JSONs de `workflows/` em uma instância n8n compatível com as versões dos nós. Substitua os endereços de exemplo e selecione credenciais próprias de OpenAI, Supabase e MCP OAuth2. Nunca publique segredos.
3. Execute WF01 uma única vez após confirmar que o corpus está vazio. Verifique cinco documentos com embeddings de 1536 dimensões.
4. Configure o OAuth do WF02, publique exclusivamente o servidor MCP em ambiente controlado e teste suas duas ferramentas de leitura. Configure o endpoint correspondente no WF03.
5. Execute WF03 manualmente pelo chat privado, sem publicação. O modelo observado foi gpt-6.1-terra; se indisponível, selecione modelo compatível com ferramentas e repita os testes.

## Arquitetura
WF01: ingestão → embeddings text-embedding-3-small → pgvector. WF02: servidor MCP OAuth → consultas de incidentes e execuções. WF03: chat → telemetria → embedding → busca vetorial (top 3, limiar experimental 0,35, corpus Atlas V2) → agente com MCP → registro Supabase → resposta. Erros controlados convergem para registro.

## Homologação
Dez testes funcionais anteriores aprovados. Execuções 137 e 138 comprovam persistência; 140 e 141 comprovam correção da duração (10.062 ms e 28 ms, respectivamente, até consolidação anterior à persistência). A falha controlada tem status operacional falha, embora o motor n8n conclua com sucesso técnico. Consulte `evidencias/testes.csv`.

## Segurança e limites
Dados empresariais sintéticos, RLS, credenciais privadas, MCP somente leitura. O agente recomenda revisão humana para alta criticidade; duas aprovações humanas foram registradas e conferidas; não houve rejeição real. Não executa correções externas. Cancelamentos abruptos e falha do próprio banco não estão cobertos pelo registro final. Tarifas de API são estimativas, não fatura. Importação em segunda instância ainda não homologada.

## Supervisão humana homologada
Execuções 143 e 145 encaminhadas automaticamente, 144 não encaminhada. Duas aprovações explícitas do avaliador registradas em 13/12/2026; fila vazia. Duplicidade idêntica e contraditória bloqueadas em teste transacional revertido. O agente não pode inserir avaliações. Regra específica do corpus Atlas: consulta MCP e referência a INC-SIM-002/004. Operador autorizado usa SQL Editor: `select * from public.fila_avaliacao;` e `select public.registrar_avaliacao('ID_DA_EXECUCAO', true, 'Justificativa humana');`. Use false somente para rejeição expressa. Não execute decisões fictícias. Evidências em `evidencias/supervisao.md` e `evidencias/testes.csv` (17 testes). Capturas históricas e relatório ilustrado acompanham a entrega; reproduzir em outra instância requer credenciais próprias. Vídeo e acesso Drive são itens de entrega separados.

## Entrega acadêmica
Relatório ilustrado com dez capturas reais, exemplos de entradas e saídas e indicadores: https://drive.google.com/file/d/1tJIwNmafIP0lkWUkx11aEcNfYxAqJbx8/view
Vídeo de apresentação (3 min 55 s): https://drive.google.com/file/d/1hPvCkxosqBQl9JdmeMlAS2hI0PlaK4IX/view
Os arquivos foram carregados no Drive; o acesso anônimo deve ser confirmado pelo aluno antes da submissão.
