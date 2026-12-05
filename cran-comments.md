## Submission

This is a new submission.

## Test environments

* local macOS (aarch64), R 4.5.2
* GitHub Actions: ubuntu-latest (R release, R devel), macos-latest (R release),
  windows-latest (R release, with both the Schannel and OpenSSL curl backends)
* PDF manual built with R-devel (2026-11-28 r91005) on Debian

## R CMD check results

0 errors | 0 warnings | 1 note

* checking CRAN incoming feasibility ... NOTE
  New submission

## Notes for the reviewer

* Examples run as far as they can without a cluster, using a sample
  kubeconfig in inst/extdata. Only the calls that send a request are
  wrapped in `\dontrun{}`: they need a running 'Kubernetes' cluster and
  credentials, which are not available on the check machines. The vignettes
  are not evaluated for the same reason.
  The test suite runs against a local fake API server ('webfakes'), so it
  needs neither a cluster nor internet access.
* Most of the help pages document R6 classes generated from the 'Kubernetes'
  'OpenAPI' specification (Apache License 2.0), which is where their
  descriptions come from.
* Tests that start several R processes or open WebSocket connections are
  skipped on CRAN.
