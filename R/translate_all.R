generate_translated_man <- function() {
  package <- "tibble"
  db <- tools::Rd_db(package)
  topics <- gsub("\\.Rd$", "", names(db)) |>
    head(4)
  translated <- purrr::map_chr(
    topics,
    \(x) {
      lang:::rd_translate(x, package, "portuguese")
    },
    .progress = TRUE
  )
  fs::dir_create("man")
  fs::file_copy(translated, "man")
}


rd_translate <- function(topic, package, lang) {
  db <- tools::Rd_db(package)
  rd_content <- db[[path(topic, ext = "Rd")]]
  tag_text <- NULL
  tag_name <- NULL
  tag_label <- NULL
  cli::cli_progress_message("Translating: {.emph {tag_label}}")
  rs <- callr::r_session$new()
  lang_args <- lang:::lang_use_impl(.is_internal = TRUE)
  use_args <- list(
    backend = lang_args[["backend"]],
    model = lang_args[["model"]],
    .cache = lang_args[[".cache"]]
  )
  args <- lang_args[["args"]]
  if (length(args) > 0) {
    use_args <- c(use_args, args)
  }
  use_lang <- rs$run(
    function(x) {
      rlang::exec(mall::llm_use, !!!x)
    },
    args = list(x = use_args)
  )
  for (i in seq_along(rd_content)) {
    rd_i <- rd_content[[i]]
    tag_name <- attr(rd_i, "Rd_tag")
    standard_tags <- c(
      "\\title",
      "\\description",
      "\\value",
      "\\details",
      "\\seealso",
      "\\section"
    )
    if (tag_name == "\\section") {
      tag_label <- paste0("Section: '", as.character(rd_i[[1]]), "'")
    }
    if (is.null(tag_label)) {
      tag_label <- lang:::tag_to_label(tag_name)
    }
    tag_label <- lang:::to_title(tag_label)
    cli::cli_progress_update()
    if (tag_name %in% standard_tags) {
      rd_content[[i]] <- rd_prep_translate(rd_i, lang, rs)
    }
    if (tag_name == "\\section") {
      rd_content[[i]][[1]] <- rd_prep_translate(rd_i[[1]], lang, rs)
      rd_content[[i]][[2]] <- rd_prep_translate(rd_i[[2]], lang, rs)
    }
    if (tag_name == "\\arguments") {
      for (k in seq_along(rd_i)) {
        rd_k <- rd_i[[k]]
        if (length(rd_k) > 1) {
          rd_i[[k]][[2]] <- rd_prep_translate(rd_k[[2]], lang, rs)
        }
      }
      rd_content[[i]] <- rd_i
    }
    if (tag_name == "\\name") {
      topic_name <- rd_i
    }
    if (tag_name == "\\examples") {
      for (k in seq_along(rd_i)) {
        rd_k <- rd_i[[k]]
        k_attrs <- attributes(rd_k)
        rd_char <- as.character(rd_k)
        if (inherits(rd_k, "list")) {
          rd_k <- lapply(rd_char, rd_comment_translate, lang, rs)
        }
        if (inherits(rd_k, "character")) {
          rd_k <- rd_comment_translate(rd_char, lang, rs)
        }
        attributes(rd_k) <- k_attrs
        rd_i[[k]] <- rd_k
      }
      rd_content[[i]] <- rd_i
    }
  }
  tag_name <- NULL
  rs$close()
  cli::cli_progress_update()
  rd_text <- paste0(as.character(rd_content), collapse = "")
  topic_path <- fs::path(tempdir(), topic_name, ext = "Rd")
  writeLines(rd_text, topic_path)
  topic_path
}

rd_comment_translate <- function(x, lang, rs) {
  rd_char <- as.character(x)
  if (length(rd_char) == 1) {
    if (substr(rd_char, 1, 2) == "# ") {
      last_char <- substr(rd_char, nchar(rd_char), nchar(rd_char))
      n_char <- ifelse(last_char == "\n", 1, 0)
      rd_char <- substr(rd_char, 3, nchar(rd_char) - n_char)
      rd_char <- mall::llm_vec_translate(x = rd_char, language = lang)
      rd_char <- paste0("# ", rd_char, "\n")
    } else {}
    rd_char <- gsub("%", "\\\\%", rd_char)
    attributes(rd_char) <- attributes(x)
    x <- rd_char
  }
  x
}

rd_prep_translate <- function(x, lang, rs) {
  rd_text <- lang:::rd_extract_text(x)
  tag_text <- mall::llm_vec_translate(
    x = rd_text,
    language = lang,
    additional_prompt = paste(
      "Do not translate anything between single",
      "quotes. Do not translate the words: NULL,",
      "TRUE and FALSE"
    )
  )
  tag_text <- rd_code_markers(tag_text)
  tag_text <- gsub("`", "", tag_text)
  obj <- list(tag_text)
  attrs <- attributes(x[[1]])
  if (!is.null(attrs)) {
    attr(attrs, "Rd_tag") <- "TEXT"
    attributes(tag_text) <- attrs
  }
  attributes(obj) <- attributes(x)
  obj
}
