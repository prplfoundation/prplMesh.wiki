# Testing - CI

## What kind of tests do I need to run?

There are currently 5 types of tests run in CI:
- `run-tests`, which runs the `tools/docker/tests_flows.sh` script.
- `test-on-<target>`, which currently only checks that prplMesh can run as a single controller + agent on each target.
- `clang-format` (although it's done in the build stage), to make sure that the formatting of the C/C++ files is correct.
- `tlvf_test`, tlvf-related tests.
- certification tests.

 If you want to make a pull request, you have to make sure all CI tests pass.

## Running the tests locally

If you want to test your changes without waiting for the CI to test them for your, you can run them locally.

### run-tests

Running `tools/docker/tests/test_flows.sh -v` is currently all you need to do to replicate what the CI does for this job.

### test-on-\<target\>

You cannot really run those tests locally, unless you have the required target devices. 


### clang-format

To make sure the clang-format version you use is compatible, run it inside docker:
```
tools/docker/clang-format.sh
```

### tlvf-test

After building, run `build/install/bin/tests/tlvf_test`.

### certification tests

To run the certification tests, you have to provide the tests you want to run through the TESTS_TO_RUN variable.

You can use Gitlab's web UI to set the variable value for running the tests once per pipeline (due to a Gitlab bug, retrying a manual test doesn't keep the variable values (see [this issue](https://gitlab.com/gitlab-org/gitlab/issues/31367)).

The easiest way to run tests a couple of time however is to edit `.gitlab-ci.yml` and to add the `TESTS_TO_RUN` variable.

You can also remove the `when: manual` line of the `manual-certification-tests` job if you want the test to be triggered automatically.

`TESTS_TO_RUN` can either be a space-separated list of tests to run, or a path to a file containing the (newline-separated) tests to run.

If you want to run all the controller/agent tests, a list with all the corresponding tests is in `tools/docker/tests/certification/`.

## CI

## How to run the a CI pipeline
A pipeline is already triggered for every push. You can also trigger one manually by going to the [pipelines page](https://gitlab.com/prpl-foundation/prplMesh/pipelines/), then clicking on "Run pipeline".
You only have to choose the branch to run for.

## How to get the results of a pipeline

Go to the [pipelines page](https://gitlab.com/prpl-foundation/prplMesh/pipelines/), find your branch, then click on the status button.

If a particular test is failing, you can click on it to get more details about the failure.

Usually, the tests run in CI also save some logs as downloadable artifacts. When a job is done and it has artifacts, you can find a "browse" and "download" button on the right. 

Keep in mind that test jobs usually have dependencies. You won't get tests results for the Turris Omnia if building for the Turris Omnia failed for example.