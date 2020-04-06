# Setting up a Gitlab runner

We use [Gitlab CI](https://about.gitlab.com/stages-devops-lifecycle/continuous-integration/) with the Github repository mirrored on Gitlab.com.

To setup a new runner, follow the official instructions: https://docs.gitlab.com/runner/install/linux-repository.html .

## Special requirements

The job running `test_flows.py` (`run-tests`) currently requires 3 things:
- running privileged containers, because we use Docker-in-Docker (although going away from it is planned).

  Add the following line under the `[runners.docker]` section in the runner configuration: `privileged = true`.
- adding a special capability for `ebtables`.
  
  Add the following line under the `[runners.docker]` section in the runner configuration: `cap_add = ["NET_ADMIN"]`.
- the runner needs to have the following 2 tags: ` docker` and `docker-build`.