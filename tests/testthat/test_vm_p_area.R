testthat::test_that("check vm_p_area value", {
  expect_equal(vm_p_area(square, "class")$value * 10000, 1)
  expect_equal(vm_p_area(diamond, "class")$value * 10000, 16)
  expect_equal(vm_p_area(circle, "class")$value * 10000, 3.14, tolerance = 0.001)
})

testthat::test_that("check vm_p_area result assertions", {
  expect_error(vm_p_area(vector_patches |> sf::st_centroid(), "class"))
})

testthat::test_that("check vm_p_area result structure", {
  expect_s3_class(vm_p_area(square, "class"), "tbl_df")
  expect_equal(ncol(vm_p_area(square, "class")), 5)
  expect_equal(nrow(vm_p_area(vector_patches, "class")), nrow(vector_patches))
  expect_true(!is.na(vm_p_area(squaretxt, "class")$class))
  expect_equal(
    nrow(vector_patches |> dplyr::inner_join(vm_p_area(vector_patches, "class", "patch"), by = c("patch" = "id"))),
    nrow(vector_patches)
  )
  expect_true(all(
    vector_patches |> dplyr::inner_join(vm_p_area(vector_patches, "class", "patch"), by = c("patch" = "id")) |> 
      dplyr::mutate(same_class = class.x == class.y) |> dplyr::pull(same_class)
  ))
  expect_type(vm_p_area(square, "class")$class, "character")
  expect_type(vm_p_area(square, "class")$id, "character")
  expect_type(vm_p_area(square, "class")$value, "double")
})

testthat::test_that("generated columns preserve the selected classes and patch IDs", {
  patches <- vector_patches
  patches$id <- patches$class
  patches$class <- patches$patch

  by_class <- vm_c_ca(patches, class_col = "id")
  expected <- vm_c_ca(vector_patches, class_col = "class")
  expect_equal(by_class$class, expected$class)
  expect_equal(by_class$value, expected$value)

  areas <- vm_p_area(patches, patch_col = "class")
  expect_equal(areas$id, as.character(patches$patch))
  expect_equal(areas$class, rep("1", nrow(patches)))
})
