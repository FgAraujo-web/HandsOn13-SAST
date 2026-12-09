
# HANDS-ON #13 — SAST | SecureCode Lab

**Ponto de Conhecimento Tecnológico**  
Série 03 — Segurança Aplicacional  
Tecnologia na prática

![.NET](https://img.shields.io/badge/.NET-10-512BD4)
![CSharp](https://img.shields.io/badge/C%23-Programming-239120)
![Visual Studio](https://img.shields.io/badge/Visual%20Studio-2026-5C2D91)
![Tests](https://img.shields.io/badge/Tests-20%2F20-success)
![Quality Gate](https://img.shields.io/badge/Quality%20Gate-Passed-success)
![CodeQL](https://img.shields.io/badge/CodeQL-0%20Open%20Alerts-success)
![SonarQube](https://img.shields.io/badge/SonarQube-0%20Open%20Issues-success)

---

## 1. Apresentação

O presente HANDS-ON integra a Série 03 — Segurança Aplicacional, uma iniciativa do Ponto de Conhecimento Tecnológico dedicada à exploração prática de mecanismos de segurança ao longo do ciclo de vida de desenvolvimento de software.

Neste laboratório, denominado **SecureCode Lab**, é explorada a análise estática de código-fonte — Static Application Security Testing (SAST) — através da utilização complementar de três ferramentas:

- Roslyn Analyzers;
- GitHub CodeQL;
- SonarQube Cloud.

O projeto demonstra um ciclo completo de identificação, análise, correção e validação de problemas de segurança e qualidade de código, integrado num processo automatizado de integração contínua.

## 2. Objetivos

- Compreender o papel do SAST no Secure Software Development Life Cycle (SSDLC).
- Identificar padrões de código potencialmente inseguros.
- Explorar os analisadores estáticos do ecossistema .NET.
- Integrar o CodeQL no GitHub Actions.
- Integrar o SonarQube Cloud numa pipeline de integração contínua.
- Analisar e corrigir problemas de segurança, fiabilidade e manutenibilidade.
- Implementar testes unitários e de integração.
- Gerar relatórios de cobertura de código com OpenCover.
- Validar as condições de um Quality Gate.
- Documentar a evolução do código através de evidências BEFORE e AFTER.

## 3. O que é SAST?

Static Application Security Testing (SAST) é uma abordagem de análise de segurança que permite identificar problemas no código-fonte sem necessitar de executar a aplicação.

A sua integração nas fases iniciais do desenvolvimento contribui para uma abordagem Shift Left Security, permitindo identificar e corrigir problemas antes da disponibilização da aplicação em ambientes produtivos.

O SAST complementa outras práticas de segurança, nomeadamente:

- Software Composition Analysis (SCA);
- Dynamic Application Security Testing (DAST);
- Threat Modeling;
- Code Review;
- Testes de segurança;
- Gestão de vulnerabilidades.

A ausência de alertas numa ferramenta SAST não garante a inexistência de vulnerabilidades.

## 4. Tecnologias utilizadas

| Tecnologia | Finalidade |
|---|---|
| Visual Studio 2026 | Ambiente de desenvolvimento |
| C# | Linguagem de programação |
| .NET 10 | Plataforma de desenvolvimento |
| ASP.NET Core | Desenvolvimento da API |
| Roslyn Analyzers | Análise estática durante a compilação |
| GitHub CodeQL | Análise estática de segurança |
| SonarQube Cloud | Análise de segurança e qualidade |
| GitHub Actions | Automatização da integração contínua |
| xUnit | Testes automatizados |
| Coverlet | Recolha de cobertura de código |
| OpenCover | Formato do relatório de cobertura |
| SQLite | Base de dados em memória para testes |
| WebApplicationFactory | Testes de integração da API |
| PowerShell | Execução de comandos e validações |

## 5. Arquitetura da solução

A solução é constituída por dois projetos principais:

- **HandsOn13.Api** — aplicação ASP.NET Core que contém os exemplos de código analisados.
- **HandsOn13.Tests** — projeto de testes unitários e de integração.

### Estrutura simplificada

```text
HandsOn13.SAST/
│
├── HandsOn13.SAST.slnx
│
├── HandsOn13.Api/
│   ├── Properties/
│   │   └── AssemblyInfo.cs
│   ├── Services/
│   │   └── Vulnerable/
│   │       ├── CryptographyService.cs
│   │       ├── TokenService.cs
│   │       ├── SqlInjectionService.cs
│   │       └── CommandService.cs
│   └── Program.cs
│
├── HandsOn13.Tests/
│   ├── Unit/
│   │   ├── EnvironmentTests.cs
│   │   ├── CryptographyServiceTests.cs
│   │   ├── TokenServiceTests.cs
│   │   ├── SqlInjectionServiceTests.cs
│   │   └── CommandServiceTests.cs
│   └── Integration/
│       └── HealthEndpointTests.cs
│
├── .github/
│   └── workflows/
│       ├── codeql.yml
│       └── build.yml
│
├── docs/
│   └── analysis/
│       ├── roslyn/
│       ├── codeql/
│       └── sonarqube/
│
└── README.md
```

A designação `Vulnerable` foi mantida na estrutura dos serviços para preservar a rastreabilidade dos exemplos pedagógicos inicialmente desenvolvidos.

Os exemplos corrigidos não devem ser considerados implementações completas de mecanismos de segurança para ambientes produtivos.

### Fluxo de integração contínua

```mermaid
flowchart TD
    A[Desenvolvimento C# e .NET 10] --> B[Roslyn Analyzers]
    B --> C[Commit e Push]
    C --> D[GitHub Actions]
    D --> E[CodeQL]
    D --> F[SonarScanner]
    F --> G[Build e testes xUnit]
    G --> H[Coverlet e OpenCover]
    H --> I[SonarQube Cloud]
    I --> J[Quality Gate]
    E --> K[Code Scanning]
    J --> L[Análise dos resultados]
    K --> L
    L --> M[Correção do código]
    M --> A
```

## 6. Configuração e execução local

### 6.1. Pré-requisitos

- Windows;
- Visual Studio 2026 ou .NET 10 SDK;
- Git;
- PowerShell;
- Conta GitHub, para reprodução das pipelines;
- Conta SonarQube Cloud, para reprodução da análise integrada.

O laboratório foi desenvolvido e validado em Windows.

### 6.2. Clonar o repositório

```powershell
git clone https://github.com/FgAraujo-web/HandsOn13-SAST.git
```

```powershell
cd HandsOn13-SAST
```

### 6.3. Restaurar dependências

```powershell
dotnet restore HandsOn13.SAST.slnx
```

### 6.4. Compilar a solução

```powershell
dotnet build HandsOn13.SAST.slnx --no-incremental
```

Resultado observado na validação final:

- Compilação concluída com sucesso;
- Zero erros;
- Zero avisos de compilação.

### 6.5. Executar a aplicação

```powershell
dotnet run --project HandsOn13.Api
```

Consultar o endereço apresentado na consola e aceder ao endpoint:

```http
GET /api/health
```

Resposta esperada:

```json
{
  "status": "OK",
  "application": "SecureCode Lab",
  "handsOn": 13,
  "topic": "SAST"
}
```

## 7. Ferramentas de análise estática

### 7.1. Roslyn Analyzers

Os analisadores Roslyn permitem identificar problemas durante o desenvolvimento e a compilação da aplicação.

Foram analisadas, entre outras, as seguintes regras:

| Regra | Descrição |
|---|---|
| CA5351 | Utilização de algoritmos criptográficos considerados inseguros |
| CA5394 | Utilização de mecanismos de geração aleatória não criptográficos |
| CA2100 | Análise de consultas SQL com risco de injeção |
| CA1515 | Visibilidade de tipos em aplicações |
| CA2007 | Configuração de operações assíncronas |
| ASP0027 | Declaração explícita desnecessária da classe Program |

### 7.2. GitHub CodeQL

O CodeQL foi integrado através de um workflow dedicado:

```text
.github/workflows/codeql.yml
```

A configuração contempla a análise de:

- Código C#;
- GitHub Actions.

Os resultados são disponibilizados na área:

**GitHub → Security and quality → Code scanning**

Durante o laboratório foi identificado um alerta de severidade Medium associado à utilização de uma referência não imutável numa GitHub Action.

O alerta foi corrigido através da substituição da referência por tag por um identificador SHA completo do commit correspondente.

### 7.3. SonarQube Cloud

O SonarQube Cloud foi integrado através do workflow:

```text
.github/workflows/build.yml
```

A pipeline contempla:

1. Checkout do código-fonte;
2. Configuração do .NET 10;
3. Configuração do JDK 21;
4. Cache dos componentes SonarQube;
5. Instalação do SonarScanner for .NET;
6. Autenticação SonarQube Cloud;
7. Inicialização da análise;
8. Restauro das dependências;
9. Compilação;
10. Execução dos testes automatizados;
11. Geração do relatório OpenCover;
12. Finalização da análise e envio dos resultados.

Foi utilizada autenticação sem um token SonarQube permanente configurado manualmente no repositório, através da ação de autenticação do SonarQube e de permissões OIDC.

A reprodução da integração noutro repositório requer a configuração do projeto e da autenticação correspondentes no SonarQube Cloud.

## 8. Problemas identificados e correções

### 8.1. Utilização de MD5

**BEFORE**

```csharp
MD5.HashData(Encoding.UTF8.GetBytes(value));
```

**AFTER**

```csharp
SHA256.HashData(Encoding.UTF8.GetBytes(value));
```

Foi substituído o algoritmo MD5 por SHA-256 para o cálculo de hashes demonstrativos.

SHA-256 não constitui, por si só, uma solução adequada para armazenamento de palavras-passe.

### 8.2. Geração de valores aleatórios

**BEFORE**

```csharp
Random.Shared.Next();
```

**AFTER**

```csharp
RandomNumberGenerator.GetInt32(int.MaxValue);
```

Foi utilizado um gerador de números aleatórios criptograficamente seguro.

O valor inteiro produzido destina-se exclusivamente à demonstração pedagógica e não deve ser utilizado como token de autenticação em produção.

### 8.3. SQL Injection

**BEFORE**

```csharp
command.CommandText =
    "SELECT * FROM Demo WHERE Name = '" + name + "'";
```

**AFTER**

```csharp
command.CommandText =
    "SELECT * FROM Demo WHERE Name = @name";

var parameter = command.CreateParameter();

parameter.ParameterName = "@name";
parameter.DbType = DbType.String;
parameter.Value = name;

command.Parameters.Add(parameter);
```

A concatenação de valores na instrução SQL foi substituída pela utilização de parâmetros.

Os testes com SQLite em memória permitiram validar que os valores recebidos são tratados como dados e não como instruções SQL.

### 8.4. Construção insegura de comandos externos

**BEFORE**

```csharp
new ProcessStartInfo(
    "cmd.exe",
    "/c echo " + value);
```

**AFTER**

```csharp
var executable = Path.Combine(
    Environment.SystemDirectory,
    "whoami.exe");

var startInfo = new ProcessStartInfo
{
    FileName = executable,
    UseShellExecute = false,
    RedirectStandardOutput = true,
    RedirectStandardError = true
};

if (string.Equals(
    value,
    "/user",
    StringComparison.Ordinal))
{
    startInfo.ArgumentList.Add("/user");
}

return startInfo;
```

Foram introduzidos os seguintes controlos:

- Utilização de um caminho absoluto;
- Eliminação do interpretador de comandos;
- Utilização de ArgumentList;
- Restrição dos argumentos permitidos;
- Configuração explícita de UseShellExecute.

A operação demonstrativa foi alterada de `echo` para `whoami.exe`.

O serviço apenas constrói um objeto ProcessStartInfo. Não executa processos externos.

### 8.5. Execução assíncrona da aplicação

**BEFORE**

```csharp
app.Run();
```

**AFTER**

```csharp
await app.RunAsync().ConfigureAwait(false);
```

Foi adotada a execução assíncrona da aplicação, tendo também sido considerada a regra CA2007.

### 8.6. Declaração desnecessária da classe Program

**BEFORE**

```csharp
#pragma warning disable CA1515
public partial class Program { }
#pragma warning restore CA1515
```

**AFTER**

Remoção da declaração explícita e das diretivas de supressão.

Foi mantida a configuração de acesso aos tipos internos através de:

```csharp
[assembly: InternalsVisibleTo("HandsOn13.Tests")]
```

A compilação e os testes de integração confirmaram a compatibilidade da alteração com a solução desenvolvida.

### 8.7. Segurança das GitHub Actions

**BEFORE**

```yaml
uses: SonarSource/sonarqube-auth-action@v1.2
```

**AFTER**

```yaml
uses: SonarSource/sonarqube-auth-action@b372e2c2930aadfcc4f4399446da1e12772709ad
```

A referência por tag foi substituída por uma referência SHA completa, reduzindo o risco associado à alteração da referência utilizada pela pipeline.

O CodeQL confirmou o encerramento do alerta como Fixed.

## 9. Testes automatizados

Foram implementados 20 testes automatizados.

| Componente | Testes |
|---|---:|
| Ambiente de execução | 1 |
| CryptographyService | 4 |
| TokenService | 3 |
| SqlInjectionService | 6 |
| CommandService | 3 |
| Health Endpoint | 3 |
| **Total** | **20** |

Os testes contemplam:

- Validação do ambiente .NET;
- Validação de resultados SHA-256;
- Validação do intervalo dos valores aleatórios;
- Parametrização de consultas SQL;
- Tratamento de valores com apóstrofos;
- Tratamento de tentativas de SQL Injection como dados;
- Configuração segura de processos externos;
- Validação de argumentos permitidos;
- Validação do endpoint de saúde da aplicação.

Os testes SQL utilizam SQLite em memória e incluem características de testes de integração com a camada de dados, apesar da sua localização na pasta Unit.

### Executar os testes

```powershell
dotnet test HandsOn13.SAST.slnx
```

### Resultado final

| Indicador | Resultado |
|---|---:|
| Testes executados | 20 |
| Testes aprovados | 20 |
| Testes com falha | 0 |
| Testes ignorados | 0 |

## 10. Cobertura de código

A cobertura foi recolhida através do Coverlet, utilizando o formato OpenCover.

### Gerar relatório

```powershell
dotnet test --collect:"XPlat Code Coverage" -- DataCollectionRunSettings.DataCollectors.DataCollector.Configuration.Format=opencover "DataCollectionRunSettings.DataCollectors.DataCollector.Configuration.ExcludeByFile=**/*OpenApiXmlCommentSupport.generated.cs"
```

O filtro exclui especificamente o ficheiro de suporte OpenAPI gerado automaticamente, mantendo os serviços escritos manualmente no âmbito da medição.

### Consultar o relatório

```powershell
$report = Get-ChildItem -Recurse -Filter coverage.opencover.xml |
    Sort-Object LastWriteTime -Descending |
    Select-Object -First 1
```

```powershell
[xml]$coverage = Get-Content -Raw $report.FullName
```

```powershell
$coverage.CoverageSession.Summary
```

### Resultados OpenCover

| Indicador | Resultado |
|---|---:|
| Pontos de execução | 49 |
| Pontos de execução cobertos | 45 |
| Pontos de execução não cobertos | 4 |
| Cobertura de pontos de execução | 91,83% |
| Ramos identificados | 2 |
| Ramos cobertos | 2 |
| Cobertura de ramos | 100% |
| Classes abrangidas | 5/9 |
| Métodos abrangidos | 5/9 |

### Evolução da cobertura local

| Fase | Cobertura |
|---|---:|
| Teste inicial de ambiente | 0% |
| 17 testes, incluindo código gerado | 6,82% |
| 17 testes, excluindo o ficheiro gerado | 84,84% |
| 20 testes, mantendo a mesma exclusão | 91,83% |

Os resultados locais OpenCover e os resultados apresentados pelo SonarQube não são diretamente equivalentes, uma vez que utilizam âmbitos e critérios de cálculo distintos.

## 11. Quality Gate

O Quality Gate permite avaliar o cumprimento de condições de qualidade definidas para o projeto.

Foi utilizado o Quality Gate Sonar way.

| Condição observada | Requisito | Resultado final |
|---|---:|---:|
| Cobertura do código novo | >= 80% | 100% |
| Duplicação do código novo | <= 3% | 0% |

**Estado final: Passed**

A análise final apresenta 27 novas linhas a cobrir e 461 novas linhas consideradas na métrica de duplicação.

A pipeline envia os resultados para o SonarQube Cloud. A aprovação do Quality Gate foi confirmada na plataforma, não estando configurada nesta versão a espera explícita pelo seu resultado como condição de sucesso da pipeline.

## 12. Resultados finais

Resultados observados em 9 de dezembro de 2026, associados ao commit técnico `66e0932`.

### Compilação e testes

| Indicador | Resultado |
|---|---:|
| Erros de compilação | 0 |
| Avisos de compilação | 0 |
| Testes aprovados | 20/20 |
| Cobertura local OpenCover | 91,83% |
| Cobertura local de ramos | 100% (2/2) |

### SonarQube Cloud

| Indicador | Resultado |
|---|---:|
| Quality Gate | Passed |
| Problemas abertos | 0 |
| Problemas de segurança abertos | 0 |
| Classificação de segurança | A |
| Novos problemas | 0 |
| Problemas aceites no código novo | 0 |
| Security Hotspots no código novo | 0 |
| Cobertura global | 43,5% |
| Cobertura do código novo | 100% |
| Duplicação global | 0% |
| Linhas de código | 299 |

### CodeQL

| Indicador | Resultado |
|---|---:|
| Alertas abertos | 0 |
| Alertas encerrados como Fixed | 1 |
| Severidade do alerta corrigido | Medium |

### GitHub Actions

| Workflow | Execução | Estado | Duração |
|---|---:|---|---|
| SonarQube - SAST | #10 | Success | 2m 18s |
| CodeQL - SAST | #8 | Success | 1m 46s |

### Evolução dos indicadores SonarQube

| Indicador | Antes das correções residuais | Resultado final |
|---|---:|---:|
| Problemas abertos | 2 | 0 |
| Problemas de segurança | 1 | 0 |
| Classificação de segurança | B | A |
| Cobertura global | 31,1% | 43,5% |
| Cobertura do código novo | 100% | 100% |
| Duplicação | 0% | 0% |

## 13. Evidências técnicas

As evidências encontram-se organizadas na pasta `docs/analysis`, por ferramenta e fase de análise.

- [Evidências Roslyn](docs/analysis/roslyn/)
- [Evidências CodeQL](docs/analysis/codeql/)
- [Evidências SonarQube](docs/analysis/sonarqube/)

### 13.1. Execução final das pipelines

![Pipelines finais](docs/analysis/sonarqube/after/08_SAST_AFTER_Final_Pipelines.png)

### 13.2. SonarQube — Overview

![SonarQube Overview](docs/analysis/sonarqube/after/10_SonarQube_AFTER_Final_Overview.png)

### 13.3. SonarQube — New Code

![SonarQube New Code](docs/analysis/sonarqube/after/11_SonarQube_AFTER_Final_NewCode.png)

### 13.4. SonarQube — Histórico de evolução

![SonarQube Activity](docs/analysis/sonarqube/after/12_SonarQube_AFTER_Activity_History.png)

### 13.5. CodeQL — Alertas finais

![CodeQL Final Alerts](docs/analysis/codeql/after/05_CodeQL_AFTER_Final_Alerts.png)

### 13.6. Cobertura local OpenCover

![OpenCover Final Coverage](docs/analysis/sonarqube/after/07_OpenCover_AFTER_Final_Coverage.png)

### Evidências complementares

- [Workflow final SonarQube](docs/analysis/sonarqube/after/09_SonarQube_AFTER_Final_Workflow.png)
- [Workflow final CodeQL](docs/analysis/codeql/after/04_CodeQL_AFTER_Final_Workflow.png)
- [Problema residual ASP0027](docs/analysis/sonarqube/after/05_SonarQube_Residual_Issue_ASP0027.png)

## 14. Limitações e oportunidades de melhoria

O presente laboratório tem uma finalidade exclusivamente pedagógica.

Foram identificadas as seguintes limitações e oportunidades de evolução:

- A cobertura global SonarQube é de 43,5%, não abrangendo integralmente o código.
- A cobertura local de ramos de 100% corresponde a dois ramos identificados.
- Os testes do CommandService validam a configuração do processo, sem executar comandos externos.
- A implementação demonstrativa do CommandService é específica para Windows.
- Os exemplos criptográficos não constituem mecanismos completos de autenticação ou armazenamento de palavras-passe.
- Foi registada uma alteração inicial do Quality Profile para Sonar way core, sem confirmação da origem dessa alteração.
- Não foi preservada uma captura individual do alerta original relativo ao caminho do executável no CommandService.
- Foi observado um aviso de descontinuação do Node.js 20 associado a algumas GitHub Actions.
- A aprovação do Quality Gate não constitui atualmente uma condição explícita de bloqueio da pipeline.
- As ferramentas SAST podem apresentar falsos positivos e falsos negativos.

Como evolução futura, poderá ser considerada a integração de mecanismos adicionais de segurança, nomeadamente DAST, SCA e políticas de bloqueio de integração de código.


## 15. Documentação técnica

O laboratório é complementado por um manual técnico completo, em português de Portugal, que documenta a implementação, configuração, análise estática, correções, testes automatizados e resultados obtidos.

### Manual técnico — PDF

[Consultar ou descarregar o Manual Técnico HANDS-ON #13 — SAST | SecureCode Lab](docs/HANDS-ON_13_Manual_Tecnico_SAST_PontoTec.pdf)

O manual inclui 17 capítulos, exemplos de código BEFORE/AFTER, diagramas e evidências reais das análises realizadas com Roslyn, CodeQL e SonarQube Cloud.


## 16. Referências

- [Microsoft — .NET](https://learn.microsoft.com/dotnet/)
- [Microsoft — Code Analysis](https://learn.microsoft.com/dotnet/fundamentals/code-analysis/overview)
- [Microsoft — ASP.NET Core](https://learn.microsoft.com/aspnet/core/)
- [GitHub — CodeQL](https://codeql.github.com/docs/)
- [GitHub — Code Scanning](https://docs.github.com/en/code-security/code-scanning)
- [GitHub — Actions](https://docs.github.com/en/actions)
- [SonarQube Cloud](https://docs.sonarsource.com/sonarqube-cloud/)
- [xUnit](https://xunit.net/)
- [Coverlet](https://github.com/coverlet-coverage/coverlet)
- [OWASP](https://owasp.org/)
- [CWE — Common Weakness Enumeration](https://cwe.mitre.org/)

## 17. Conclusão

O SecureCode Lab demonstra a importância da integração da análise estática de segurança no ciclo de vida de desenvolvimento de software.

A utilização complementar de Roslyn, CodeQL e SonarQube Cloud permitiu explorar diferentes perspetivas de análise, identificar problemas, implementar correções e validar os resultados através de testes automatizados e pipelines de integração contínua.

O objetivo não consiste apenas em obter um Quality Gate aprovado, mas em promover práticas de desenvolvimento orientadas para a segurança, qualidade, rastreabilidade e melhoria contínua.

---

**Ponto de Conhecimento Tecnológico**

Tecnologia na prática.

**HANDS-ON #13 — SAST | SecureCode Lab**

Série 03 — Segurança Aplicacional

Desenvolvido por Flórida Araújo.
