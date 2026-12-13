# MARTCOM OBSERVA

Projeto acadêmico UniFECAF — Observabilidade Inteligente com RAG, MCP e Agentes de IA.

## Objetivo
Investigar incidentes simulados da Atlas Equipamentos Industriais com evidências documentais e consultas operacionais. Nenhum sistema comercial real é acessado.

## Instalação
1. Crie um projeto Supabase exclusivo e execute `sql/01_instalacao.sql` e `sql/02_incidentes.sql`.
2. Importe os três JSONs de `workflows/` em uma instância n8n compatível com as versões dos nós. Substitua os endereços de exemplo e selecione credenciais próprias de OpenAI, Supabase e MCP OAuth2. Nunca publique segredos.
3. Execute WF01 uma única vez após confirmar que o corpus está vazio. Verifique cinco documentos com embeddings de 1536 dimensões.
4. Configure o OAuth do WF02, publique exclusivamente o servidor MCP em ambiente controlado e teste suas duas ferramentas de leitura. Configure o endpoint correspondente no WF03.
5. Execute WF03 manualmente pelo chat privado, sem publicação. O modelo observado foi gpt-6.1-terra; se indisponível, selecione modelo compatível com ferramentas e repita os testes.

## Arquitetura
WF01: ingestão → embeddings text-embedding-3-small → pgvector. WF02: servidor MCP OAuth → consultas de incidentes e execuções. WF03: chat → telemetria → embedding → busca vetorial (top 3, limiar experimental 0,35, corpus Atlas V2) → agente com MCP → registro Supabase → resposta. Erros controlados convergem para registro.

## Homologação
Dez testes funcionais anteriores aprovados. Execuções 137 e 138 comprovam persistência; 140 e 141 comprovam correção da duração (10.062 ms e 28 ms, respectivamente, até consolidação anterior à persistência). A falha controlada tem status operacional falha, embora o motor n8n conclua com sucesso técnico. Consulte `evidencias/testes.csv`.

## Segurança e limites
Dados empresariais sintéticos, RLS, credenciais privadas, MCP somente leitura. O agente recomenda revisão humana para alta criticidade; aprovação/rejeição formal permanece pendente. Não executa correções externas. Cancelamentos abruptos e falha do próprio banco não estão cobertos pelo registro final. Tarifas de API são estimativas, não fatura. Importação em segunda instância ainda não homologada.
