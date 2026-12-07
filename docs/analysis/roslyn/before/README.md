

\# Análise SAST — Roslyn | Baseline



\## Identificação



\- Projeto: HANDS-ON #13 — SecureCode Lab

\- Data: 07/12/2026

\- Ferramenta: Microsoft Visual C# Compiler / Roslyn

\- Versão: 5.9.0

\- Plataforma: .NET 10

\- Fase: Antes da correção



\## Resultados



| Indicador | Resultado |

|---|---:|

| Cenários didáticos | 8 |

| Diagnósticos SARIF | 5 |

| Avisos de segurança | 3 |

| Outros diagnósticos | 2 |

| Erros de compilação | 0 |

| Cenários sinalizados | 3 |

| Cenários não sinalizados | 5 |

| Percentagem de cenários sinalizados | 37,5% |

| Tempo de compilação | 5 segundos |



\## Diagnósticos identificados



| Regra | Categoria | Descrição |

|---|---|---|

| CA1515 | Design | Visibilidade pública da classe |

| ASP0027 | Informação | Declaração pública de Program desnecessária |

| CA5394 | Segurança | Gerador de números aleatórios inseguro |

| CA2100 | Segurança | Potencial SQL Injection |

| CA5351 | Segurança | Utilização do algoritmo MD5 |



\## Evidências



\- \[Relatório SARIF](roslyn-results.sarif)

\- \[Registo de compilação](roslyn-build.log)



\## Conclusão



A análise estática identificou três potenciais problemas

de segurança nos oito cenários didáticos implementados.



O relatório SARIF contém também dois diagnósticos

não relacionados diretamente com segurança.



A ausência de diagnósticos nos restantes cenários

não permite concluir que o código seja seguro.



A percentagem de cenários sinalizados é específica

deste laboratório e não constitui uma avaliação

da eficácia global da ferramenta.



Os resultados serão posteriormente comparados

com SonarQube e CodeQL, antes e após a correção.



