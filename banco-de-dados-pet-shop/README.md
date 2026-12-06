# Banco de Dados para Pet Shop (Banho e Tosa)

Trabalho Integrado de Banco de Dados, desenvolvido na graduação em Ciência da Computação da PUCPR. O projeto cobre todo o ciclo de um banco relacional: modelagem, implementação, população, consultas, controle de acesso, transações e otimização.

O banco representa um pet shop de pequeno porte com duas frentes de receita: venda de produtos e prestação de serviços de higiene e estética animal (banho, tosa, hidratação, corte de unhas e outros).

## Tecnologias

- MySQL 8
- SQL (DDL, DML, DCL e controle de transações)
- MySQL Workbench

## Estrutura do repositório

```text
.
├── README.md
├── docs/
│   └── diagrama_conceitual.png
└── sql/
    ├── 01_criacao.sql
    ├── 02_populacao.sql
    ├── 03_consultas.sql
    ├── 04_views.sql
    ├── 05_atualizacoes.sql
    ├── 06_seguranca.sql
    ├── 07_revogacao.sql
    ├── 08_transacao_commit.sql
    ├── 09_transacao_rollback.sql
    └── 10_indices.sql
```

## Modelo de dados

O banco `pet_shop` tem 16 tabelas.

| Tabela | Papel |
| --- | --- |
| `pessoa` | Dados de cadastro (nome, CPF/CNPJ, telefone, e-mail) compartilhados por clientes, funcionários e fornecedores |
| `cliente`, `funcionario`, `fornecedor` | Papéis de uma pessoa no negócio |
| `cargo`, `funcionario_cargo` | Cargos e relação N:N, permitindo acumular funções |
| `pet`, `cliente_pet` | Animais e relação N:N com os tutores |
| `produto`, `fornecedor_produto` | Catálogo, estoque e quais fornecedores abastecem cada produto |
| `servico` | Catálogo de serviços com preço de tabela |
| `agendamento`, `agendamento_servico` | Agenda por pet e execução de cada serviço (executor, status, preço praticado, avaliação) |
| `compra`, `compra_produto`, `compra_servico` | Notas de venda e seus itens, misturando produtos e serviços na mesma nota |

### Principais decisões de modelagem

- Generalização de pessoas: nome, CPF/CNPJ, telefone e e-mail ficam apenas em `pessoa`, e uma mesma pessoa pode ter mais de um papel.
- Chaves primárias numéricas, com CPF/CNPJ, telefone, e-mail e código de barras definidos como `UNIQUE`.
- Preço unitário e preço praticado gravados nos itens, para que o histórico não mude quando a tabela de preços for reajustada.
- Chave estrangeira composta de `compra_produto` para `fornecedor_produto`, que só permite vender um produto de um fornecedor que realmente o fornece.
- Status de agendamentos e pagamentos definidos com `ENUM`.
- Estoque e estoque mínimo dentro de `produto`, o que simplifica a consulta de itens a repor.

O diagrama em `docs/diagrama_conceitual.png` é o modelo conceitual da primeira etapa do trabalho. O esquema lógico e físico final está em `sql/01_criacao.sql`.

## Conteúdo dos scripts

| Script | Conteúdo |
| --- | --- |
| `01_criacao.sql` | Criação do schema e das 16 tabelas |
| `02_populacao.sql` | Carga de dados fictícios: 60 pessoas, 20 produtos, 20 serviços, 20 pets, 40 agendamentos e 30 compras |
| `03_consultas.sql` | 10 consultas com JOIN, 5 com GROUP BY e HAVING e 5 com subqueries |
| `04_views.sql` | 5 views: valorização do estoque, resumo de compras, desempenho de funcionários, recorrência de clientes e comparação de preços de serviços |
| `05_atualizacoes.sql` | 3 UPDATE e 1 DELETE |
| `06_seguranca.sql` | Perfis `gerente_loja`, `caixa` e `estoquista`, com usuários e privilégios mínimos, inclusive por coluna |
| `07_revogacao.sql` | Revogação do privilégio de atualizar o status de pagamento do perfil `caixa` |
| `08_transacao_commit.sql` | Venda completa (compra, item e baixa de estoque) confirmada com `COMMIT` |
| `09_transacao_rollback.sql` | Transação com falha intencional por violação de chave estrangeira composta e `ROLLBACK` |
| `10_indices.sql` | Análise de plano com `EXPLAIN` e criação de índice composto em `compra` |

## Como executar

Os scripts devem ser executados na ordem numérica, em um servidor MySQL 8.

```bash
mysql -u root -p < sql/01_criacao.sql
mysql -u root -p < sql/02_populacao.sql
mysql -u root -p < sql/03_consultas.sql
mysql -u root -p < sql/04_views.sql
mysql -u root -p < sql/05_atualizacoes.sql
mysql -u root -p < sql/06_seguranca.sql
mysql -u root -p < sql/07_revogacao.sql
mysql -u root -p < sql/08_transacao_commit.sql
mysql -u root -p < sql/09_transacao_rollback.sql
mysql -u root -p < sql/10_indices.sql
```

Observações:

- O script `09_transacao_rollback.sql` gera um erro de chave estrangeira de propósito. Ao rodar no MySQL Workbench, execute o `ROLLBACK` manualmente, na mesma conexão, logo após a mensagem de erro.
- Os scripts `08` e `09` usam a nota fiscal e o estoque da carga inicial, por isso devem ser executados uma vez após a população.
- As senhas dos usuários criados em `06_seguranca.sql` são exemplos e devem ser trocadas fora de um ambiente de estudo.
- Todos os dados de `02_populacao.sql` são fictícios.

## Backup e recuperação

Plano proposto para o pet shop: backup lógico completo diário com `mysqldump`, cópias diárias mantidas por 30 dias, cópia semanal em outro local e teste mensal de restauração.

```bash
mysqldump --single-transaction --routines --triggers --events --databases pet_shop > backup_pet_shop.sql
```

Para recuperação até um instante específico, o log binário é ativado em formato ROW e mantido por 30 dias:

```ini
[mysqld]
server_id = 1
log_bin = mysql-bin
binlog_format = ROW
binlog_expire_logs_seconds = 2592000
```

A restauração aplica o backup completo e depois os eventos do log binário até o momento anterior à falha:

```bash
mysql -u root -p < backup_pet_shop.sql
mysqlbinlog --stop-datetime="AAAA-MM-DD HH:MM:SS" ARQUIVO_BINLOG | mysql -u root -p
```

## Autores

Projeto desenvolvido em conjunto por:

- Gabriel Sandrini
- João Pedro Lima
- Mateus Picinin
- Vitor Donini
