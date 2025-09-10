\title{Adicionar colunas a um data frame}\name{add_column}\alias{add_column}\concept{addition}\description{Esta é uma maneira conveniente de adicionar uma ou mais colunas a um dataframe existente.}\usage{
add_column(
  .data,
  ...,
  .before = NULL,
  .after = NULL,
  .name_repair = c("check_unique", "unique", "universal", "minimal")
)
}\arguments{
\item{.data}{Data frame para anexar.}

\item{...}{Pares nome-valor, passados para \code{tibble()}. Todos os valores devem ter o mesmo tamanho de \code{.data} ou tamanho 1.}

\item{.before, .after}{Índice da coluna baseado em um ou nome da coluna onde adicionar as novas colunas, padrão: após a última coluna.}

\item{.name_repair}{Tratamento de nomes problemáticos de colunas:

        * \code{"minimal"}: Nenhum reparo ou verificação de nome, além da existência básica,

        * \code{"unique"}: Garantir que os nomes sejam únicos e não vazios,

        * \code{"check_unique"}: (valor padrão), nenhum reparo de nome, mas verifica se são \code{únicos},

        * \code{"universal"}: Torna os nomes \code{únicos} e sintáticos

        * uma função: aplicar reparo de nome personalizado (por exemplo, \code{.name_repair = make.names} para nomes no estilo do R base).

        * Uma função anônima no estilo purrr, veja \code{rlang::as_function()}

Este argumento é passado como \code{repair} para \code{vctrs::vec_as_names()}. Veja there para mais detalhes sobre esses termos e as estratégias usadas para aplicá-los.}
}\seealso{Outra adição: \code{add_row()}}\examples{
# adicionar_coluna
df <- tibble(x = 1:3, y = 3:1)

df \%>\% add_column(z = -1:1, w = 0)
df \%>\% add_column(z = -1:1, .before = "y")

# Você não pode sobrescrever colunas existentes
try(df \%>\% add_column(x = 4:6))

# Você não pode criar novas observações
try(df \%>\% add_column(z = 1:5))

}
