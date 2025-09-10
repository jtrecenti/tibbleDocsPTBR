\title{Coagir listas, matrizes e mais para data frames}\name{as_tibble}\alias{as_tibble}\alias{as_tibble.data.frame}\alias{as_tibble.list}\alias{as_tibble.matrix}\alias{as_tibble.table}\alias{as_tibble.NULL}\alias{as_tibble.default}\alias{as_tibble_row}\alias{as_tibble_col}\description{\code{as_tibble()} transforma um objeto existente, como um data frame ou matriz, em um chamado tibble, um data frame com a classe \code{tbl_df}. Isso contrasta com \code{tibble()}, que constrói um tibble a partir de colunas individuais. \code{as_tibble()} é para \code{tibble()} como \code{base::as.data.frame()} é para \code{base::data.frame()}.

\code{as_tibble()} é um genérico S3, com métodos para:

        * \code{data.frame}: Envoltório leve ao redor do método \code{list} que implementa o tratamento de nomes de linhas do tibble.

        * \code{matrix}, \code{poly}, \code{ts}, \code{table}

        * Default: Outras entradas são primeiro convertidas com \code{base::as.data.frame()}.

\code{as_tibble_row()} converte um vetor em um tibble com uma linha. Se a entrada for uma lista, todos os elementos devem ter tamanho um.

\code{as_tibble_col()} converte um vetor em um tibble com uma coluna.}\usage{
as_tibble(
  x,
  ...,
  .rows = NULL,
  .name_repair = c("check_unique", "unique", "universal", "minimal"),
  rownames = pkgconfig::get_config("tibble::rownames", NULL)
)

\method{as_tibble}{data.frame}(
  x,
  validate = NULL,
  ...,
  .rows = NULL,
  .name_repair = c("check_unique", "unique", "universal", "minimal"),
  rownames = pkgconfig::get_config("tibble::rownames", NULL)
)

\method{as_tibble}{list}(
  x,
  validate = NULL,
  ...,
  .rows = NULL,
  .name_repair = c("check_unique", "unique", "universal", "minimal")
)

\method{as_tibble}{matrix}(x, ..., validate = NULL, .name_repair = NULL)

\method{as_tibble}{table}(x, `_n` = "n", ..., n = `_n`, .name_repair = "check_unique")

\method{as_tibble}{NULL}(x, ...)

\method{as_tibble}{default}(x, ...)

as_tibble_row(
  x,
  .name_repair = c("check_unique", "unique", "universal", "minimal")
)

as_tibble_col(x, column_name = "value")
}\arguments{
\item{x}{Um data frame, lista, matriz ou outro objeto que poderia ser razoavelmente convertido em um tibble.}

\item{...}{Não utilizado, para extensibilidade.}

\item{.rows}{O número de linhas, útil para criar um tibble com 0 colunas ou apenas como uma verificação adicional.}

\item{.name_repair}{Tratamento de nomes problemáticos de colunas:

        * \code{"minimal"}: Nenhum reparo ou verificação de nome, além da existência básica,

        * \code{"unique"}: Garantir que os nomes sejam únicos e não vazios,

        * \code{"check_unique"}: (valor padrão), nenhum reparo de nome, mas verifica se são \code{únicos},

        * \code{"universal"}: Torna os nomes \code{únicos} e sintáticos

        * uma função: aplicar reparo de nome personalizado (por exemplo, \code{.name_repair = make.names} para nomes no estilo do R base).

        * Uma função anônima no estilo purrr, veja \code{rlang::as_function()}

Este argumento é passado como \code{repair} para \code{vctrs::vec_as_names()}. Veja there para mais detalhes sobre esses termos e as estratégias usadas para aplicá-los.}

\item{rownames}{Como tratar nomes de linhas existentes de um data frame ou matriz:

        * \code{NULL}: remove os nomes das linhas. Este é o padrão.

        * \code{NA}: mantém os nomes das linhas.

        * Uma string: o nome de uma nova coluna. Os nomes de linha existentes são transferidos para esta coluna e o atributo \code{row.names} é deletado. Nenhuma correção de nome é aplicada ao nome da nova coluna, mesmo que \code{x} já contenha uma coluna com esse nome. Use \code{as_tibble(rownames_to_column(...))} para se proteger contra este caso.

Leia mais em rownames.}

\item{_n, validate}{*[Suavemente obsoleto]*

Apenas para compatibilidade, não use em código novo.}

\item{n}{Nome para a coluna de contagem, padrão: \code{"n"}.}

\item{column_name}{Nome da coluna.}
}\section{Nomes das linhas}{O comportamento padrão é remover silenciosamente os nomes das linhas.

O novo código deve converter explicitamente os nomes das linhas para uma nova coluna usando o argumento \code{rownames}.

Para código existente que depende da retenção dos nomes das linhas, chame \code{pkgconfig::set_config("tibble::rownames" = NA)} em seu script ou na função \code{.onLoad()} do seu pacote.}\section{Ciclo de vida}{Usar \code{as_tibble()} para vetores está obsoleto a partir da versão 3.0.0, prefira as variantes mais expressivas \code{as_tibble_row()} e \code{as_tibble_col()} para código novo.}\seealso{\code{tibble()} constrói um tibble a partir de colunas individuais. \code{enframe()} converte um vetor nomeado em um tibble com uma coluna de nomes e uma coluna de valores. A reparação de nomes é implementada usando \code{vctrs::vec_as_names()}.}\examples{
m <- matrix(rnorm(50), ncol = 5)
colnames(m) <- c("a", "b", "c", "d", "e")
df <- as_tibble(m)

as_tibble_row(c(a = 1, b = 2))
as_tibble_row(list(c = "three", d = list(4:5)))
as_tibble_row(1:3, .name_repair = "unique")

as_tibble_col(1:3)
as_tibble_col(
  list(c = "three", d = list(4:5)),
  column_name = "data"
)
}
