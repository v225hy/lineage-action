# LineageOS Action builds

## S100 / Android 9

The S100 workflow uses Ubuntu 22.04 and LineageOS lineage-16.0. Pushes affecting the S100 workflow or script run validation and attempt the build job. Manual runs are also available through Actions → S100 LineageOS 16.0 → Run workflow. Push runs default to the main device tree and vendor-lineage-16.0 vendor branch in v225hy/xintaiqi_s100_aosp_devicetree.

Manual compilation requires a public HTTPS vendor repository URL and its branch/tag, plus a device tree branch/tag adapted for LineageOS 16.0. The currently generated device tree on main is a starting point, not a validated Android 9 build configuration. The vendor repository must contain BoardConfigVendor.mk and uws6152_1h10_go-vendor.mk plus the necessary proprietary files.

The build checks for at least 150 GiB free before downloading sources. This is a preliminary guard, not a guarantee of sufficient space. Standard GitHub hosted runners will generally fail this check; select a larger runner or supply runner_labels when manually dispatching for a suitably provisioned self-hosted Ubuntu 22.04 x86_64 runner. For example, use ["self-hosted","Linux","X64","s100"] after registering a runner with those labels. Runner diagnostics (OS, architecture, disk and memory) are uploaded even when the disk check fails. No automatic deletion of runner software or user data is performed.

Java 8 is installed with setup-java. Python 2 is used for legacy Android build scripts, while the current repo launcher uses Python 3. The old Android source may still require compatibility patches on Ubuntu 22.04. Build logs are uploaded on failure when available; successful images and packages are uploaded as artifacts. Compiler cache is restored and saved with actions/cache@v4, with a configured maximum of 10 GiB.

No private key, personal token or firmware archive is required in workflow inputs. Do not place credentials in repository URLs. No Release is created by the S100 workflow.

## Legacy NX508J workflows

The original NX508J workflows are retained as manual-only historical configurations. The hosted runner is pinned to Ubuntu 22.04, but their old dependency lists and shell-step handling have not been migrated or validated. Use the S100 workflow for this project; do not launch the NX508J workflows for S100.
