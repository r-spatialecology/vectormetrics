testthat::test_that("a hole only adds cores when the edge separates the patch", {
  patch <- sf::st_as_sfc(
    "POLYGON ((0 0, 100 0, 100 60, 0 60, 0 0), (40 20, 40 40, 60 40, 60 20, 40 20))",
    crs = 2180
  ) |> sf::st_sf()

  # At 11 metres the two 20-metre corridors around the hole disappear.
  expect_equal(vm_p_ncore(patch, edge_depth = 5)$value, 1)
  expect_equal(vm_p_ncore(patch, edge_depth = 11)$value, 2)
  expect_equal(vm_p_ncore(patch, edge_depth = 25)$value, 0)
})
