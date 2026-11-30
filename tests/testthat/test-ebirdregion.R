skip_if_not_installed("vcr")

vcr::use_cassette("ebirdregion", {
  test_that("ebirdregion works correctly", {
    out <- ebirdregion(loc = 'US', species = 'btbwar', back = 14.75, max = 2)
    expect_is(out, "data.frame")
    expect_equal(ncol(out), 13)
    expect_is(out$comName, "character")
    expect_is(out$howMany, "integer")

    expect_equal(dim(ebirdregion('US-OH', max=3, provisional=TRUE, hotspot=TRUE)), c(3,13))

    res <- ebirdregion(loc = 'US-OR-029', max = 3)
    expect_gte(ncol(res), 13) # can have 13 columns or sometimes 
    expect_lte(ncol(res), 14) # 14 if exoticCategory is returned due to an exotic species
    expect_gte(ncol(ebirdregion(loc = 'L109339', species = 'amecro', simple = FALSE)), 26)
  })
})

test_that("ebirdregion URL has no trailing slash when species is NULL", {
  urls <- character()
  local_mocked_bindings(ebird_GET = function(url, ...) {
    urls <<- c(urls, url)
    NULL
  })
  ebirdregion(loc = 'US-ME', back = 7)
  ebirdregion(loc = 'US-ME', species = 'btbwar')
  expect_equal(urls, c(
    paste0(ebase(), "data/obs/US-ME/recent"),
    paste0(ebase(), "data/obs/US-ME/recent/btbwar")
  ))
})
