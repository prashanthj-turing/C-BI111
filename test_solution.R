# Test suite for Protein-Protein Interaction Energy Analysis using testthat
library(testthat)

# Source the solution file
source("//solution/solution.R", local = TRUE)

run_tests <- function(func_to_test) {
  tests <- list(
    # Case 1
    function() {
      result <- func_to_test(input_file = "//.test_data/testcase1_missing.csv")
      expect_equal(result, "Error: File not found - //.test_data/testcase1_missing.csv")
    },

    # Case 2
    function() {
      result <- func_to_test(input_file = "//.test_data/testcase2_missing_column.csv")
      expect_equal(result, "Error: Could not load ORFs from the input file.")
    },

    # Case 3
    function() {
      result <- func_to_test(input_file = "//.test_data/testcase3_invalid_orfs.csv")
      expect_equal(result, "KEGG enrichment returned no results. No tables generated.")
    },

    # Case 4
    function() {
      result <- func_to_test(input_file = "//.test_data/testcase4_few_valid.csv")
      expect_equal(result, "KEGG enrichment returned no results. No tables generated.")
    },

    # Case 5
    function() {
      pdf(NULL)
      on.exit(dev.off(), add = TRUE)

      result <- func_to_test(input_file = "//.test_data/testcase5_normal.csv")
      expect_type(result, "list")
      expect_true("Recognized_Genes" %in% names(result))
      expect_true("Enriched_Pathways" %in% names(result))
    }
  )

  passed <- 0
  total <- length(tests)

  for (i in seq_along(tests)) {
    result <- tryCatch({
      suppressMessages(suppressWarnings(capture.output(tests[[i]](), file = NULL)))
      cat(sprintf("Test %d:  Passed\n", i))
      TRUE
    }, error = function(e) {
      cat(sprintf("Test %d:  Failed - %s\n", i, e$message))
      FALSE
    })
    if (result) passed <- passed + 1
  }

  cat(sprintf("\n Summary: %d/%d tests passed.\n", passed, total))
}
