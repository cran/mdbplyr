# Extracted from test-tbl_mongo.R:45

# setup ------------------------------------------------------------------------
library(testthat)
test_env <- simulate_test_env(package = "mdbplyr", path = "..")
attach(test_env, warn.conflicts = FALSE)

# test -------------------------------------------------------------------------
tbl <- mock_tbl(tibble::tibble(x = c(1, 2, 4), y = c(4, 8, 16)))
mutated <- dplyr::mutate(tbl, x = y / (x ^ 2))
