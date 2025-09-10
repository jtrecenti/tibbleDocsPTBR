\title{Formatar um vetor de caracteres}\name{char}\alias{char}\alias{set_char_opts}\concept{vector classes}\description{*[Experimental]*

Constrói um vetor de caracteres que pode ser formatado com largura mínima predefinida ou sem restrições de largura, e onde o estilo de abreviação pode ser configurado.

A formatação é aplicada quando o vetor é impresso ou formatado, e também em uma coluna de tibble.

\code{set_char_opts()} adiciona opções de formatação a um vetor de caracteres arbitrário, útil para compor com outros tipos.}\usage{
char(
  x,
  ...,
  min_chars = NULL,
  shorten = c("back", "front", "mid", "abbreviate")
)

set_char_opts(
  x,
  ...,
  min_chars = NULL,
  shorten = c("back", "front", "mid", "abbreviate")
)
}\arguments{
\item{x}{Um vetor de caracteres.}

\item{...}{Esses pontos são para extensões futuras e devem estar vazios.}

\item{min_chars}{A largura mínima para alocar a esta coluna, padrão para 15. A opção \code{"pillar.min_chars"} não é considerada.}

\item{shorten}{Como abreviar os dados se necessário:

        * \code{"back"} (padrão): adicionar reticências no final

        * \code{"front"}: adicionar reticências no início

        * \code{"mid"}: adicionar reticências no meio

        * \code{"abbreviate"}: usar \code{abbreviate()}}
}\seealso{Outras classes de vetor: \code{num()}}\examples{
# Exibir como um vetor:
char(letters[1:3])
\dontshow{if ({ set.seed(20210331); rlang::is_installed("stringi") }) (if (getRversion() >= "3.4") withAutoprint else force)({ # examplesIf}
# Restrições de espaço:
rand_strings <- stringi::stri_rand_strings(10, seq(40, 22, by = -2))

# Vetores de caracteres simples são truncados se o espaço for limitado:
data_with_id <- function(id) {
  tibble(
    id,
    some_number_1 = 1, some_number_2 = 2, some_number_3 = 3,
    some_number_4 = 4, some_number_5 = 5, some_number_6 = 6,
    some_number_7 = 7, some_number_8 = 8, some_number_9 = 9
  )
}
data_with_id(rand_strings)

# Use char() para evitar ou controlar truncamento
data_with_id(char(rand_strings, min_chars = 24))
data_with_id(char(rand_strings, min_chars = Inf))
data_with_id(char(rand_strings, min_chars = 24, shorten = "mid"))

# Lorem Ipsum, uma frase por linha.
lipsum <- unlist(strsplit(stringi::stri_rand_lipsum(1), "(?<=[.]) +", perl = TRUE))
tibble(
  back = char(lipsum, shorten = "back"),
  front = char(lipsum, shorten = "front"),
  mid = char(lipsum, shorten = "mid")
)
tibble(abbr = char(lipsum, shorten = "abbreviate"))
\dontshow{}) # examplesIf}
}
