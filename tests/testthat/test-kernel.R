test_that("is_xeusr() is FALSE outside a kernel", {
  expect_false(is_xeusr())
})

test_that("is_xeusr() is TRUE in a kernel that provides the API", {
  local_kernel()
  expect_true(is_xeusr())
})

test_that("is_xeusr() is FALSE with an API older than hera supports", {
  local_kernel(version = 0L)
  expect_false(is_xeusr())
})

test_that("kernel API functions are found by name", {
  local_kernel(echo = function(x) x)

  expect_identical(kernel_api("echo")("hi"), "hi")
  expect_true(kernel_has("echo"))
  expect_false(kernel_has("comm"))
})

test_that("calling the kernel outside a kernel is an error naming the caller", {
  f <- function() kernel_api("echo")

  expect_error(f(), class = "hera_kernel_unavailable")
  expect_snapshot(f(), error = TRUE)
})

test_that("an old kernel API is an error suggesting to update xeus-r", {
  local_kernel(echo = function(x) x, version = 0L)
  f <- function() kernel_api("echo")

  expect_error(f(), class = "hera_kernel_unsupported")
  expect_snapshot(f(), error = TRUE)
})

test_that("a missing capability is an error", {
  local_kernel(echo = function(x) x, capabilities = character())
  f <- function() kernel_api("echo")

  expect_error(f(), class = "hera_kernel_unsupported")
  expect_snapshot(f(), error = TRUE)
})

test_that("a capability without its function is an error", {
  local_kernel(capabilities = "echo")

  expect_error(kernel_api("echo"), class = "hera_kernel_unsupported")
})

test_that("kernel API functions are looked up when called", {
  expect_null(kernel_api_fn("echo"))

  local_kernel(echo = function(x) x)
  expect_true(is.function(kernel_api_fn("echo")))
})
