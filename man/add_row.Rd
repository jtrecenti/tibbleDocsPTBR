\title{Adicionar linhas a um data frame}\name{add_row}\alias{add_row}\alias{add_case}\concept{addition}\description{Esta é uma maneira conveniente de adicionar uma ou mais linhas de dados a um data frame existente. Veja \code{tribble()} para uma forma fácil de criar um dataframe completo linha por linha. Use \code{tibble_row()} para garantir que os novos dados tenham apenas uma linha.

\code{add_case()} é um alias de \code{add_row()}.}\usage{
add_row(.data, ..., .before = NULL, .after = NULL)
}\arguments{
\item{.data}{Data frame para anexar.}

\item{...}{Pares nome-valor, passados para \code{tibble()}. Os valores podem ser definidos apenas para colunas que já existem em \code{.data} e colunas não definidas receberão o valor \code{NA}.}

\item{.before, .after}{Índice da linha baseado em um, onde adicionar as novas linhas, padrão: após a última linha.}
}\seealso{Outra adição: \code{add_column()}}\examples{
# adicionar_linha
df <- tibble(x = 1:3, y = 3:1)

df \%>\% add_row(x = 4, y = 0)

# Você pode especificar onde adicionar as novas linhas.
df \%>\% add_row(x = 4, y = 0, .before = 2)

# Você pode fornecer vetores, para adicionar múltiplas linhas (isto não é
# recomendado porque é um pouco difícil de ler)
df \%>\% add_row(x = 4:5, y = 0:-1)

# Use tibble_row() para adicionar apenas uma linha.
df \%>\% add_row(tibble_row(x = 4, y = 0))
try(df \%>\% add_row(tibble_row(x = 4:5, y = 0:-1)))

# Variáveis ausentes recebem valores faltantes
df \%>\% add_row(x = 4)

# Você não pode criar novas variáveis.
try(df \%>\% add_row(z = 10))
}
