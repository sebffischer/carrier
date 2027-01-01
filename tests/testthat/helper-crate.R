expect_data <- function(crate, ...) {
  nms <- env_names(fn_env(crate))
  expect_true(all(nms %in% c(...)))
}

is_compiled <- function(x) {
  tryCatch(
    {
      # `disassemble()` calls `dput()`, which prints to stdout
      utils::capture.output(compiler::disassemble(x))
      TRUE
    },
    error = function(e) FALSE
  )
}
