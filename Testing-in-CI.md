# Testing - CI

## What kind of tests do I need to run?

The following types of tests are currently run in CI:
- `run-tests`, which runs the `tests/tests_flows.py` script.
- `test-on-<target>`, which currently only checks that prplMesh can run as a single controller + agent on each target.
- `clang-format` (although it's done in the build stage), to make sure that the formatting of the C/C++ files is correct.
- `cppcheck`, also done in the build stage, checks the code for any C/C++ related issue.
- `tlvf_test`, tlvf-related tests.
- certification tests.

 If you want to make a pull request, you have to make sure all CI tests pass.

## Running the tests locally

If you want to test your changes without waiting for the CI to test them for your, you can run them locally.

### run-tests

Running `tests/test_flows.py -v` is currently all you need to do to replicate what the CI does for this job.

When developing a feature, or when fixing a bug, `test_flows.py` should be extended to cover this feature/bug.

For more information about the architecture of the tests, look at https://docs.google.com/presentation/d/1F8TLcvl_mHGKWm-gqeGGB0qblWLSgzG97RpX8C3SSYM

### test-on-\<target\>

You cannot really run those tests locally, unless you have the required target devices. 


### clang-format

To make sure the clang-format version you use is compatible, run it inside docker:
```
tools/docker/clang-format.sh
```

### cpp-check

You can also run this job inside docker.

To run on your current working tree, you can use the following command:
```
rootdir="$(git rev-parse --show-toplevel)" ; docker run --rm -it -w "$rootdir" -v "$rootdir:$rootdir"  prplfoundationinc/prplmesh-builder:alpine-3.11.3 "$rootdir"/tools/docker/static-analysis/cppcheck.sh -j$(nproc) .
```

The last argument (`.` in this example) specify which folder you want to run on (relative to the top-level directory).

If you want to run on the common folder only for example, you can replace `.` with `common`.

### tlvf-test

After building, run `build/install/bin/tests/tlvf_test`.

### certification tests

To run the certification tests, you have to provide the tests you want to run through the TESTS_TO_RUN variable.

Go to Gitlab to [create a new pipeline](https://gitlab.com/prpl-foundation/prplMesh/pipelines/new).

From there, you can specify the TESTS_TO_RUN variable:
![Run a new pipeline with variables on Gitlab](https://raw.githubusercontent.com/wiki/prplfoundation/prplMesh/images/gitlab_pipeline_variables.png)

Then click on "Run pipeline".

- `TESTS_TO_RUN`

  As its name suggests, this variable specifies which tests to run.

  It can either be a list of space-separated test names, or a path (relative to the top-level directory) containing a list of newline-separated test names.

  For example if you want to run all the controller/agent tests, you can set `TESTS_TO_RUN` to `tests/certification/all_controller_tests.txt`, which contains a list with all the controller tests.

  A complete list with all the test names is also available here: https://github.com/prplfoundation/prplMesh/wiki/List-of-certification-tests .

- `DEVICE_UNDER_TEST`

  By default, the tests are run using the dummy BWL on a Linux x86_64 device.
  If you want to run the tests on another device, you have to specify it using an additional variable: `DEVICE_UNDER_TEST`.

  The currently supported values for `DEVICE_UNDER_TEST` are:
  - `prplmesh` (prplMesh with dummy BWL)
  - `netgear-rax40` (prplmesh with DWPAL BWL on rax40)

## Running tests in CI

## How to run a CI pipeline

### Web UI

A pipeline is already triggered for every push. You can also trigger one manually by going to [the new pipeline page](https://gitlab.com/prpl-foundation/prplMesh/pipelines/new).
You only have to choose the branch to run for.

### Command line

To trigger pipelines from the command line, you need a trigger token.
To create one, go to the [Pipeline triggers settings](https://gitlab.com/prpl-foundation/prplMesh/-/settings/ci_cd#js-pipeline-triggers), enter a description then click on "Add trigger".

Next, you can run a new pipeline for any branch or tag using curl for example:
```
curl --request POST --form token="$GITLAB_TRIGGER_TOKEN" --form ref="master" "https://gitlab.com/api/v4/projects/15674807/trigger/pipeline"
```

Notes: 
- don't forget to set $GITLAB_TRIGGER_TOKEN to your token value.
- you can replace "master" with the branch or tag you want to run for (commit hashes are not supported).
- `15674807` is prplMesh's project ID on Gitlab.com. 

You can also specify variables.
The following example will additionally run the `MAP-4.4.1_ETH` certification test with the device `netgear-rax40` as the device under test: 
```
curl --request POST --form token="$GITLAB_TRIGGER_TOKEN" --form ref="master" --form "variables[DEVICE_UNDER_TEST]=netgear-rax40" --form "variables[TESTS_TO_RUN]=MAP-4.4.1_ETH" "https://gitlab.com/api/v4/projects/15674807/trigger/pipeline"
``` 

The curl command will return some information about the new pipeline.
If you have `jq` installed, you can for example trigger a new pipeline and open the corresponding pipeline page with a single command:
```
curl --request POST --form token="$GITLAB_TRIGGER_TOKEN" --form ref="dev/slave-reset-broadcom-controller" --form "variables[DEVICE_UNDER_TEST]=netgear-rax40" --form "variables[TESTS_TO_RUN]=MAP-4.4.1_ETH" "https://gitlab.com/api/v4/projects/15674807/trigger/pipeline" | jq .web_url | xargs -r xdg-open
```

## How to get the results of a pipeline

Go to the [pipelines page](https://gitlab.com/prpl-foundation/prplMesh/pipelines/), find your branch, then click on the status button.

If a particular test is failing, you can click on it to get more details about the failure.

Usually, the tests run in CI also save some logs as downloadable artifacts. When a job is done and it has artifacts, you can find a "browse" and "download" button on the right. 

Keep in mind that test jobs usually have dependencies. You won't get tests results for the Turris Omnia if building for the Turris Omnia failed for example.