
# 2020-01-09 CI testing meeting

Participants: FVB, AV, RM, TE

Arnout:
We currently have 3 tests in CI

build for 3 platforms + docker + clang-format
then:
unit test: tlvf test
run_tests: tests on docker
    * controller cert tests in emulation
    * client steering testing
    Arnout: should be split up into 3:
    *
    *
    * certification lite tests for agent
    Tomer: Platform tests: update FW, start tests: test operational, do onboarding with random agent, autoconfig tests
3 tests on platform: bringup only
run-certification-tests: manual test
    * should be split in agent and controller certification tests?
    * Job template for certification tests: specifies which test to run
    * Commit in template
    * Change trigger
    * Change controller file based on test name (to distinguish between agent and controller tests)
    * Manually provide test names in gitlab UI


Dummy mode: test against ourselves
vs platform: test with "golden units"
    * connect our test setup with certification test setup
    * Conflict with gitlab runnersw certification -> gitlab mutex? Disable runner
    * can't parallelize tests, because the devices need to be on the same network

certification tests take way longer than our own, for various reasons

Nightly certification tests only for controller for now
    * Make sure we're not breaking anything for controller
Pull request tests:
    * Make sure we're not breaking anything for agent

Arnout: single run_test agent script that would be used for the dummy, but also on the target
run_tests: test_flows

Test on target using laptop with wpa_supplicant
   * laptop support 11k, 11v?
   * We can easily find a linux laptop that supports it (or a USB dongle)

# 2020-01-09 Daily meeting

## Arnout
Arch meeting: nothing useful, sniffer is a problem

## Denis
RX-40 up and running
Wireless config generated on the device
Disabled setting of the radio is missing

## Frederik

## Tomer
Wiki of the forks - rax40 makefile change that's important for all (change in prplWrt), upgraded on latest master
git clone prplmesh fork of prplwrt -> latest and greatest
Turis Omnia: to check if it breaks, there was an issue there
    -> John to fix?
    -> Can only build for intel platform

## Mario
discovery response?
???
move to installing RAX40 in MaxLinear

## Moran
Run prplmesh on rdkb -> works very good, incl syslog
Pushing some changes to prplmesh

## Raphael
Run certification tests again with dummy
Almost all tests failed -> hangs at channel selection request
Compile latest master since issue fixed in meantime -> most things succeed, some tests fail
5.4.2 -> channel selection request?
Action point: add timeout to tests

## Tomer
Reviewing the DCS review requests -> everything can be put under review?
    Dynamic Channel Selection done? No, but maybe split it can be split up
Finished upgrading RAX40
IWL wait should be updated -> later
441 fails in M2 -> debugging

## Yuriy
investigate Platform manager

