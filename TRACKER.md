<!--
AI-NOTICE:Schema-Version=0.1
AI-NOTICE:License=AGPL-3.0-or-later
AI-NOTICE:Project=geNASis
AI-NOTICE:Repository=https://github.com/pi0n00r/genasis
-->

# geNASis release tracker

Updated 2026-12-12 UTC. NC owns the release source and build readback. A checked
item requires a source revision and a recorded result; a plan is not a pass.

| Release | Deliverable | State | Release gate |
| --- | --- | --- | --- |
| `26.0.0` | Source tarballs only; no NVIDIA extension or ISO | [Published Experimental prerelease](https://github.com/pi0n00r/genasis/releases/tag/26.0.0) | Pinned source, archive contents, and published SHA-256 checksum checked. |
| `26.0.1` | Source tarball only, with NVIDIA 580.173.02 open kernel modules and Linux 6.12.33 | [Published Experimental prerelease](https://github.com/pi0n00r/genasis/releases/tag/26.0.1) | Pinned sources, extension contents, archive, and published checksum checked. |
| `26.0.2` | First ISO, including Kubernetes cleanup and OpenZFS 2.3.9 | [Integration candidate](https://github.com/pi0n00r/truenas-scale-build/tree/nc/26-0-2-integration-20261212); `.3` installed, `.4` backend fix build running | Qualify the kernel, its modules, installation, and pool replica; publish without the Experimental label only after the listed functions pass. |
| After `26.0.2` | Installable package releases | Planned | Publish only after package and upgrade validation. |
| `26.1.0` | Debian 13 (Trixie) base | Planned | Build and boot a Trixie-based installer, then pass configuration restore, storage, sharing, Apps, VM, update, and recovery checks on a disposable system. |
| `27` — Happy Harp | Possible successor to Golden Gate | Conditional plan only | Proceed only if TrueNAS 27 source is available and its features are compatible with an independently maintained geNASis fork. |

`26.0.3` is reserved for a necessary fix to the 26.0 line; it is not a planned
feature or release gate.

Happy Harp has no committed release or build schedule. If either the TrueNAS 27
source is unavailable or its features are incompatible with the fork, there
will be no Happy Harp; maintain Golden Gate and backport relevant fixes to it.

## 26.0.0 source checkpoint

- [x] Pin the shipped 25.04.2.6 package sources and the forked middleware,
  WebUI, and installer revisions in the build recipe.
- [x] Remove the legacy 550.142 NVIDIA extension on the separate
  [`custom/25.04-retire-legacy-nvidia`](https://github.com/pi0n00r/truenas-scale-build/tree/custom/25.04-retire-legacy-nvidia)
  branch. The 25.10 NVIDIA implementation is reserved for `26.0.1`.
- [x] Build all 40 pinned packages in a disposable VM; source revision checks
  passed. The internal update-image build exited successfully and its checksum
  matched. ISO generation stayed disabled.
- [x] Pin this source checkpoint in the geNASis umbrella repository and verify
  that its submodules and fork lock resolve to the recorded commits.
- [x] Create the source archive, inspect all 210 entries, and publish its
  SHA-256 checksum (`cc1d281a21cecbfaf1dfb9a064f4e9918ce4e8d7be985647ab9c46ecb460523d`).
  It contains no built package, update image, or ISO.
- [x] Publish the [`26.0.0` GitHub release](https://github.com/pi0n00r/genasis/releases/tag/26.0.0)
  as Experimental/prerelease. The remote tag resolves to umbrella commit
  `4937e1f9a3b33ea32ad853f4b5d7bb358a5e039a`, with build recipe
  `390a708091b34607a7d3b0b1d1be1fb3c5c98ed8`. Both uploaded assets were
  downloaded; `SHA256SUMS` verified the published tarball.

This source is not an installer qualification. The Kubernetes-to-Docker
migration code remains in the `26.0.0` source lock, so the release sequence can
apply its cleanup after the NVIDIA catch-up.

## 26.0.1 NVIDIA catch-up

- [x] Stage the 25.10 open module build path and pin the `release/25.10.0`
  kernel source at commit `9d42ce647ccf2b27baa8c76f7f9465814a8cd7d4`
  (Linux 6.12.33). This is the kernel shipped with 25.10.0, not a claimed
  NVIDIA minimum; NVIDIA documents support for older kernels.
- [x] Port the 25.10 open kernel module NVIDIA approach onto the selected
  geNASis kernel and package set. Pin the kernel source, headers, and ABI used
  for that check. The source targets Turing and newer GPUs; the extension
  contains NVIDIA's container runtime, but GPU operation is not yet qualified.
- [x] Build and inspect the driver extension in disposable VM 1900. The package
  stage verified 40 pinned source revisions and rebuilt 16 packages; it exited
  0. The internal update-image build exited 0 with SHA-256
  `9d75cfb0e1dd0a74562070345e8f45cb7c01eb84c9cb8f1f2816aa9d865744f8`.
  Its embedded `nvidia.raw` has SHA-256
  `7f96618b1fee2a8af7f17ef47109b91587111c0acc8ae73569623e705a90347a`.
  All five NVIDIA modules report version 580.173.02 and
  `6.12.33-production+truenas` vermagic. No ISO was built.
- [x] Verify the final release recipe `e8ed90d408926962c25aba8b61d9003ab3643070`
  against the VM's source checkouts: 40 revisions and the fork payload pass.
  Its only executable change after the built recipe is the exact-lock checkout
  check; the package manifest and extension builder are unchanged.
- [x] Publish the 210-entry source tarball and checksum as the
  [`26.0.1` Experimental prerelease](https://github.com/pi0n00r/genasis/releases/tag/26.0.1).
  Its SHA-256 is
  `95662adca61f73e98ebd7f989fdece829e1a647133188c7d295afbaaf666d5bb`.
  The remote tag resolves to umbrella commit
  `af0ef88e9a21a503fb093072b3c3aad5d00a5a73`, with build recipe
  `e8ed90d408926962c25aba8b61d9003ab3643070`.
  Both uploaded assets were downloaded; `SHA256SUMS` verified the published
  tarball. The archive contains no ISO, update image, installable package, or
  private key.

The open NVIDIA kernel modules target Turing and newer GPUs, per
[NVIDIA's driver guide](https://docs.nvidia.com/datacenter/tesla/driver-installation-guide/610/kernel-modules.html).
Older NVIDIA architectures are outside this source checkpoint's support claim.
No GPU runtime qualification is implied by a successful build in a VM.

## 26.0.2 first installer

- [x] Keep Kubernetes migration cleanup on its own
  [`custom/25.04-remove-k8s-migration`](https://github.com/pi0n00r/truenas-middleware/tree/custom/25.04-remove-k8s-migration)
  branch. The integration branch includes it; neither source-only tag does.
- [x] Integrate the cleanup after `26.0.1` in the candidate source lock,
  preserving database upgrade history needed to import the deployed
  configuration. Runtime configuration restore remains an acceptance gate.
- [x] Compare the pinned 25.04.2.6 kernel with the 25.10.x kernel candidate;
  select and lock the 25.10.8 Linux 6.12.113 source alongside OpenZFS 2.3.9.
  This keeps the matching shipped kernel/ZFS pair and advances the 26.0.1
  6.12.33 source within the same kernel line. The candidate lock is
  `131252759a6e38b68bcb5e32d31afb682b1274ee`.
- [ ] Build production and debug kernels and dependent out-of-tree modules,
  including ZFS, SCST, and the selected NVIDIA driver. Verify package
  dependencies, module ABI, initramfs, bootloader, and a clean boot before
  promoting the source lock.
- [x] Integrate OpenZFS **2.3.9** from the separate
  [`custom/25.04-openzfs-2.3.9`](https://github.com/pi0n00r/truenas-scale-build/tree/custom/25.04-openzfs-2.3.9)
  branch into the exact `26.0.2` source lock.
- [x] Archive and read back the exact candidate kernel, OpenZFS, middleware,
  build-recipe, and umbrella source trees independently. The five bare repositories
  passed `git fsck`; all archived files passed SHA-256 readback. This
  supplements the earlier source and build-input archives; an offline installer
  build is still unproven.
- [x] Verify production and debug ZFS modules against the selected kernel and
  the installed ZFS version.
- [x] Prepare a stopped disposable install VM and verify the official
  25.04.2.6 ISO checksum for baseline pool and configuration tests.
- [x] Build the first geNASis ISO in a disposable VM from the exact release
  source lock; record its hash and boot result.
- [ ] Test configuration restore, pool replica import, CA and SED management,
  Apps, VM operation, SSH keys, SMB and NFS settings, and the management API
  against the currently deployed 25.04.2.6 behavior.
- [ ] Preserve the TrueNAS Mini R hardware path through rebranding: chassis
  detection, `ixhardware`, IPMI LAN and sensor management, BMC/chassis status,
  enclosure and drive identification, hardware alerts, and their WebUI controls.
  Verify that the selected kernel and installed packages provide the required
  IPMI, SES, and storage drivers. A VM-only pass cannot close this gate;
  compare the candidate with the physical appliance before claiming support.
- [x] Compare a newly created test pool with the deployed 25.04.2.6 pool
  feature set; do not run a pool feature upgrade.
- [ ] Import a deployed-pool replica without upgrading its features and
  confirm the manual upgrade control remains available.
- [ ] Publish `26.0.2` without the Experimental label only after the ISO and
  feature checks pass. Follow with package releases after validation.

### Disposable validation readback, 2026-12-12

- The `.1` candidate at build lock `131252759a6e38b68bcb5e32d31afb682b1274ee`
  built 16 packages, an update image, and an ISO with exit status 0. The ISO
  SHA-256 was `5162caa0ea070372e401462be70d5d2461740720f1778f744fef1d8ebbf03db4`.
  Its copy on the VM host passed a second checksum readback.
- The `.1` ISO booted and installed on a disposable VM. The installed kernel
  booted as `6.12.113-production+truenas`; ZFS userspace and loaded module both
  reported `2.3.9-1`. Production and debug ZFS package modules reported the
  matching kernel variants in their module metadata. A default install rendered
  `StrictModes yes`; the explicit Nextcloud selection rendered `StrictModes no`.
  The factory NFS settings showed non-root mounts, NFSv3/v4, and fixed
  mountd/statd/lockd ports `892/662/4045`.
- A new disposable pool was online. The supported WebSocket management API
  authenticated, read version and pools, created a dataset, and read it back.
  The official 25.04.2.6 installer reported ZFS `2.3.0-1` and its 44 supported
  pool features included every feature enabled on the new `.1` pool. An official
  25.04.2.6 disposable installation imported a PVE snapshot clone of that pool
  **read-only**, reported it online without errors, read the dataset, and
  exported it. This checks the test pool only; it does not qualify a replica of
  the deployed pool or authorize a feature upgrade.
- Browser login and the Certificate Authority page worked on `.1`. Its
  Self-Encrypting Drive card was hidden in Community Edition by a WebUI gate.
  The `.2` WebUI release branch at `771b3fdd3b96b3ec2e264570d3c23dcb84411a09`
  exposes the global SED card and the staged directory service authentication
  and NFS snapshot controls. Build lock
  `288a7bd7e47ed24ac5781eace7abd5101d5138c5` identifies that rebuild.
  Inspection also found two Community Edition gates hiding per-disk SED
  settings. The dedicated SED branch now includes those fixes; WebUI release
  commit `53ed1018350ffccd65e67a12f6918245dbd2e4ae` and build lock
  `939418884f121c2804d8c1c287a49f2032b6a710` identify the `.3` candidate.
  The `.3` image build, runtime UI, and installer passed the checks below.
- The `.2` checkpoint at build lock `288a7bd7e47ed24ac5781eace7abd5101d5138c5`
  built its packages, update image, and ISO with exit status 0. SHA-256
  readback passed for the ISO
  `42d9ce56976fe8585e95c833dd6e6de300497004ca9d30b2a4e32bc8619ab53e`
  and update image
  `df58ea9f419f6a85fdb47b605081cb09d89c0e22dea4f2eb69f42bef1ed4c9f0`.
  It is a build checkpoint, not the final SED UI candidate.
- The `.3` checkpoint at build lock `939418884f121c2804d8c1c287a49f2032b6a710`
  completed package, update-image, and ISO builds with exit status 0. ISO
  SHA-256 `d2e7746a407fff004c8b6de52b6cd75e2f9ac635e360895bf726ba260b2d3a46`
  and update SHA-256
  `f9dd0f46ee6f260f0df9aa491910bfcd2a0d562976c8680485bcc2ec3c08e413`
  passed a second readback after transfer to PVE. The fresh disposable VM 1903
  installed and booted `.3`; it reports kernel `6.12.113-production+truenas`
  and ZFS userspace/module `2.3.9-1`. A default install rendered `StrictModes yes`
  and the factory NFS defaults remained independent of the Nextcloud choice.
  Browser login worked. Community UI showed the SED advanced card and CA add
  wizard; a disposable pool and dataset were created through middleware.
  The installed state has a PVE `candidate-installed` snapshot.
- Feature probes on `.3` found two backend edition gates behind the exposed UI:
  creating an NFS export with `expose_snapshots=true` failed with the enterprise
  license error, as did enabling `system.general.ds_auth`. The isolated
  [`custom/25.04-open-nfs-ds-auth`](https://github.com/pi0n00r/truenas-middleware/tree/custom/25.04-open-nfs-ds-auth)
  branch removes those gates while retaining NFS dataset-root validation.
  Middleware integration commit `85eb2e89280df89d3138506a7e281394b3865e0e`
  and build lock `82ab8a3c74f8df30c1f11335c81edc4120427d71` identify
  `.4`. Its source preflight verified all 40 package revisions and the fork
  payload. The package, update-image, and ISO stages completed. The ISO
  SHA-256 is `9163befa06618fb3c5a9b53f7d11dad144cd40fe4c3e22f4eed55552603dbeba`;
  its transferred copy passed checksum readback. A fresh disposable VM installed
  and booted `.4` with kernel `6.12.113-production+truenas` and matching ZFS
  userspace/module `2.3.9-1`.
- The `.4` Apps catalog synchronized and exposed the expected trains. A
  disposable community app installed, reached RUNNING, and served HTTP 200
  through its published port. The authenticated WebUI listed 576 available
  apps and showed the installed app as running and up to date. This exercises
  catalog lookup, image pull, deployment, application response, and the Apps
  pages; broader Apps compatibility remains part of the release gate.
- On `.4`, an NFS share with snapshot exposure enabled was accepted and read
  back on a dataset root. Directory-service sign-in changed from false to true
  and read back true, then was restored and read back false. The temporary
  NFS share and dataset were deleted and their absence verified. These checks
  close the two backend edition gates found on `.3` without changing the live
  appliance.
- A read-only feature comparison against the live 25.04.2.6 appliance found
  exactly the same 44 feature names and GUIDs on every tested pool. The new
  `.4` data pool had the same enabled/active state for all 44 as one deployed
  data pool. The other deployed data pool differed only in whether block cloning
  was already active. Both boot pools use `compatibility=grub2`; their feature
  states differ, but the `.4` boot pool contains no feature outside the live
  appliance's supported 44. No pool upgrade was run.
- The production kernel package contains IPMI handler, system interface,
  device interface, SSIF, watchdog, and poweroff modules; the selected kernel
  enables enclosure services and SCSI SES. The package set builds
  `python3-ixhardware`. This is source/package evidence only; BMC, chassis,
  sensor, and drive-bay behavior on the physical Mini R remains untested.

Configuration restore, a deployed-pool replica, VM, sharing, CA and SED
operations, broader Apps compatibility, and the physical Mini R path remain
release gates.
No production appliance configuration or pool feature flags were changed.
Only the requested source archive under `/mnt/radish/backup/genasis` was updated.

## 26.1.0 Debian 13 base

- [ ] Rebase the operating-system packages and build dependencies on Debian 13
  (Trixie) on a separate source branch. Keep the validated `26.0.x` source
  checkpoints available during qualification.
- [ ] Rebuild the kernel, production and debug headers, ZFS, SCST, and NVIDIA
  modules against the selected Trixie package set; verify their installed ABI
  and boot behavior together.
- [ ] Build and boot an installer in a disposable VM. Test configuration restore,
  pool replica import without a feature upgrade, SMB and NFS shares, Apps, VMs,
  management, updates, and recovery before making Trixie the release base.
- [ ] Repeat the TrueNAS Mini R hardware and IPMI compatibility checks after
  the Trixie rebase; keep model identifiers and appliance controls functional.

### Reference appliance baseline

The currently deployed 25.04.2.6 appliance reports `TRUENAS-MINI-R`, identifies
as vendor hardware, and reports manual rather than dual-controller failover.
Authenticated read-only management checks returned one IPMI LAN channel, BMC
firmware and chassis status, and 28 temperature, fan, voltage, and physical
security sensors. The pinned 26.0.0 middleware and WebUI revisions retain their
IPMI and hardware-detection code; the 26.0.1 kernel and a future installer have
not been exercised on the physical appliance.

### Netdata portal disposition

The Netdata collector and role-gated `reporting.graphs` / `reporting.get_data`
management methods remain in the 25.04.2.6 source and power the built-in
Reporting screen. TrueNAS removed only the separate Netdata web portal in
25.04; its former login path placed credentials in a URL. The portal adds no
agent reporting capability, so geNASis will preserve the collector and
management API and will not restore that portal for this release line. Revisit
only if a specific agent use case cannot be met through the Reporting API.

Debian 13 is the `26.1.0` milestone and is not a `26.0.2` gate.
OpenZFS 2.3.9 is a required `26.0.2` gate; adopting its code does not authorize
an automatic pool feature upgrade.
