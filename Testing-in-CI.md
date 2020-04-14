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

If you're working on a pull request that you know potentially affects some certification tests, mention them in the last commit message of the last pull request.
This will cause the test to be run every time your development branch is updated (as long as the commit mentioning the test is still the last one).
The syntax for that is: the name of the test, followed by a colon, then the name of the target device to test on.

For example, to run the test 4.2.1 on the Netgear RAX40, add this somewhere in your last commit message:
```
MAP-4.2.1:netgear-rax40
```

Because we currently have a limitation on the number of jobs we can have in CI, there is only a subset of the certification tests available.
The following tests are currently enabled:
```
MAP-5.3.1:dummy
MAP-5.4.1_ETH_FH24G:dummy
MAP-5.4.1_ETH_FH5GL:dummy
MAP-5.4.1_ETH_FH5GH:dummy
MAP-5.4.2_ETH_FH24G:dummy
MAP-5.4.2_ETH_FH5GL:dummy
MAP-5.4.2_ETH_FH5GH:dummy
MAP-5.4.3_ETH_FH24G:dummy
MAP-5.4.3_ETH_FH5GL:dummy
MAP-5.4.3_ETH_FH5GH:dummy
MAP-5.5.1:dummy
MAP-5.6.1:dummy
MAP-5.6.2_ETH_FH24G:dummy
MAP-5.6.2_ETH_FH5GL:dummy
MAP-5.6.2_ETH_FH5GH:dummy
MAP-5.7.1:dummy
MAP-5.8.1_ETH_FH24G:dummy
MAP-5.8.2_ETH_FH24G:dummy
MAP-5.8.2_ETH_FH5GL:dummy
MAP-5.8.2_ETH_FH5GH:dummy
MAP-5.8.3_ETH_FH5GL:dummy
MAP-5.10.1:dummy
MAP-5.10.2:dummy
MAP-4.2.1:netgear-rax40
MAP-4.2.3_ETH_FH24G:netgear-rax40
MAP-4.4.2_ETH_FH24G:netgear-rax40
MAP-4.5.2_ETH_FH5GL:netgear-rax40
MAP-4.6.1_ETH:netgear-rax40
MAP-4.6.2_ETH_FH24G:netgear-rax40
MAP-4.7.3_ETH:netgear-rax40
MAP-4.7.4_ETH_FH24G:netgear-rax40
MAP-4.7.5_ETH_FH24G:netgear-rax40
MAP-4.7.6_ETH_FH24G:netgear-rax40
MAP-4.7.7_ETH_FH24G:netgear-rax40
MAP-4.7.9_ETH:netgear-rax40
MAP-4.8.1_ETH_FH24G:netgear-rax40
MAP-4.8.2_ETH_FH24G:netgear-rax40
MAP-4.8.3_ETH_FH5GL:netgear-rax40
MAP-4.8.5_ETH_FH24G:netgear-rax40
MAP-4.10.3_ETH_FH24G:netgear-rax40
MAP-4.10.4_ETH_FH24G:netgear-rax40
MAP-4.11.1_ETH:netgear-rax40
```

If the test you need is not in this list, feel free to add it yourself (see the `ci/certification` folder) or to request it to be added. 

Tests can also be manually triggered for any branch from the [Pipelines page](https://gitlab.com/prpl-foundation/prplMesh/pipelines).
However, tests triggered this way do not affect the result of a pipeline, so they cannot be used to block a pull request until the tests pass.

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