We will have two test setups (with possibly several instances of each setup): certification setup and CI setup.

## Certification setup

Full test run for single device will take about 16 hours for all agent+controller tests (this is just an estimate, extrapolating from the 2.5h needed for the controller tests). This is way too long to use in CI. Therefore, the certification setup will be used in two ways:

- Weekly run triggered by CI
- Developer access

To mediate developer access and resolve conflicts with the weekly run, developer access will also be through CI, by pushing to a specific branch. This will trigger the pipeline, and upload the test results as artefacts to gitlab.

[[images/prplMesh-testing-certification.png]]

The certification setup will contain the following devices.

- prplMesh controller on Ubuntu
- Nighthawk RAX40
- Turris Omnia
- GL.inet BL1300


## CI setup

Because certification tests take too long, a separate CI setup will be built. It uses a pair of prplMesh devices for testing. Both of them are updated with the same version of prplMesh.

[[images/prplMesh-testing-CI.png]]

For the time being, the DUTs will be 

- Nighthawk RAX40
- Turris Omnia


## CI pipeline

Certification setup and CI setup will use the same pipeline, only the deploy and test stages will be different.

1. docker container with OpenWrt/RDK-B SDK.
2. build prplMesh in SDK container. Artefact: .ipk file
3. deploy .ipk to DUT by downloading from artefact server
4. run test script on master laptop, using shell runner, device config is on laptop itself

## Open questions

- UGW test? Build will be done for sure. TBD if we also include deployment and test.
- RDK-B test? Build test can be done by making RDK-B container. However, prplMesh is currently only integrated for CougarRun, but that’s not the approach we want to take. There's no value in this yet.
