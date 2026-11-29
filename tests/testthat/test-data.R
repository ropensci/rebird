test_that("tax dataset version is latest version", {
  # Live check that reminds maintainers to refresh data/tax.rda after each
  # annual eBird taxonomy update; shouldn't break CRAN/r-universe checks.
  skip_on_cran()
  skip_if_offline("api.ebird.org")
  latest_version <- subset(ebirdtaxonomyversion(), latest == TRUE)$authorityVer
  tax <- rebird::tax
  dataset_tax_version <- attr(tax, "version")
  expect_equal(latest_version, dataset_tax_version)
})
