# SonarQube Cloud — Before

HANDS-ON #13 — SAST | SecureCode Lab

Data: 09/12/2026. Branch: main. Commit do pipeline: e408ea3.

## Resultados

- 9 ocorrências abertas ou confirmadas; 4 prioritárias.
- Severidade máxima: 2 High, 6 Medium, 1 Low.
- Esforço estimado: 1h 40min.
- Quality Gate: Passed (não garante ausência de vulnerabilidades).
- GitHub Actions: execução bem-sucedida em 1min 55s.

| ID interno | Ficheiro | Problema | Severidade máxima |
|---|---|---|---|
| SQ-01 | build.yml | Dependência sem SHA completo | High |
| SQ-02 | CryptographyService.cs | Hashing inseguro | High |
| SQ-03 | SqlInjectionService.cs | SQL não parametrizado | Medium |
| SQ-04 | Program.cs | Utilizar await RunAsync() | Medium |
| SQ-05 | CommandService.cs | Comando sem caminho absoluto | Low |
| SQ-06 | Program.cs | Declaração parcial desnecessária | Medium |
| SQ-07 | CryptographyService.cs | MD5 (Roslyn CA5351) | Medium |
| SQ-08 | SqlInjectionService.cs | SQL (Roslyn CA2100) | Medium |
| SQ-09 | TokenService.cs | Random inseguro (Roslyn CA5394) | Medium |

As ocorrências SQ-02/SQ-07 e SQ-03/SQ-08 referem-se aos mesmos problemas de base. Os identificadores SQ são internos. Os códigos oficiais das regras nativas ainda não foram confirmados.

## Evidências

O resumo inicial antecede a confirmação dos resultados atualizados do pipeline e indica análise automática sem cobertura disponível. Não deve ser interpretado como resumo final da análise CI. A cobertura permanece por confirmar. O PDF Issues contém apenas seis ocorrências visíveis; a captura 03 complementa-o com as últimas três. As capturas 01 e 02 documentam os filtros e os totais.

Antes de publicar as evidências, rever a eventual presença de informação pessoal ou sensível. Não foram incluídas capturas de configuração de tokens.
