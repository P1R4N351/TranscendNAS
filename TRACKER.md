<!--
AI-NOTICE:Schema-Version=0.1
AI-NOTICE:License=AGPL-3.0-or-later
AI-NOTICE:Project=geNASis
AI-NOTICE:Repository=https://github.com/pi0n00r/genasis
-->

# geNASis release tracker

This is the public qualification record for Golden Gate. A checkmark records a
completed source or disposable-system test; it does not claim that every device
model or application has been tested.

| Release | Scope | Status |
| --- | --- | --- |
| [`26.0.0`](https://github.com/pi0n00r/genasis/releases/tag/26.0.0) | Pinned 25.04.2.6 source without the legacy NVIDIA extension | Experimental source release |
| [`26.0.1`](https://github.com/pi0n00r/genasis/releases/tag/26.0.1) | NVIDIA 580.173.02 open module build path | Experimental source release |
| [`26.0.2`](https://github.com/pi0n00r/genasis/releases/tag/26.0.2) | First installer; Linux 6.12.113, OpenZFS 2.3.9, Kubernetes migration cleanup | Golden Gate ISO and source release |
| `26.1.0` | Debian 13 operating-system base | In development |
| `26.2.0` | TrueNAS 25.10.8 feature parity and OpenZFS 2.4.5 | Planned; parity is a release gate |
| `26.3.0` | Linux 6.18 longterm kernel | Planned; subject to module and system qualification |
| `27` — Happy Harp | Possible successor | Conditional on available, compatible source |

`26.0.3` is reserved for a necessary fix to the 26.0 line. If a suitable TrueNAS
27 source does not become available, Golden Gate remains the maintained line.

## 26.0.2 qualification

- [x] Pin and verify all 40 source revisions and the forked middleware, WebUI,
  and installer commits.
- [x] Build the production and debug kernel variants, OpenZFS, SCST, NVIDIA
  extension, update image, and installer ISO.
- [x] Install the ISO on a fresh disposable system and boot Linux 6.12.113 with
  matching OpenZFS 2.3.9 userspace and module versions.
- [x] Confirm the default install retains `StrictModes yes` and the explicit
  Optimize for Nextcloud selection sets `StrictModes no`. NFS defaults remain
  independent of that selection.
- [x] Create and read a dataset through the authenticated management API.
- [x] Import a disposable test pool into the official 25.04.2.6 system in
  read-only mode, with no unsupported active feature flags.
- [x] Perform an in-place upgrade from 25.04.2.6 on an isolated system.
  Confirm its configuration records, shares, tasks, and pool survive; the pool
  remains healthy and applications retain their stopped state.
- [x] Compare 44 pool feature GUIDs and states after the upgrade with a
  25.04.2.6 reference. No pool feature upgrade was invoked. The manual Upgrade
  Pool control remains in the source and management API.
- [x] Synchronize the Apps catalog, install a community application, and verify
  its running service responds.
- [x] Create, start, power off, and delete a disposable virtual machine.
- [x] Create, read, and delete a disposable certificate authority.
- [x] Create and remove an NFS export with snapshot exposure; toggle and
  restore directory-service authentication.
- [x] Verify the Certificate Authority and SED management controls remain
  visible in the WebUI.
- [ ] Qualify physical SED, GPU, IPMI, enclosure, and model-specific hardware
  behavior on supported appliances. These require hardware tests and are a
  `26.1.0` gate, not an ISO publication gate for `26.0.2`.

The installer image SHA-256 is
`9163befa06618fb3c5a9b53f7d11dad144cd40fe4c3e22f4eed55552603dbeba`.
The corresponding update image SHA-256 is
`8ca75071aa6b4cd9d8cb96cbc7f1a65d278a163e1109e0daa56e74bd4c8552ae`.
Published assets have their own `SHA256SUMS` file.

## 26.1.0 development

Debian 13 rebase ETA: **December 13, 2026** (estimate).

- [ ] Rebase the operating-system packages and build dependencies on Debian 13
  without enabling pool feature flags beyond the 25.04.2.6 compatibility set.
- [ ] Rebuild and boot the kernel, OpenZFS, SCST, and NVIDIA modules together.
- [ ] Repeat installation, upgrade, configuration retention, pool, sharing,
  Apps, VM, management, and recovery checks on disposable systems.
- [ ] Test IPMI, storage enclosure, SED, and other appliance-specific controls
  on physical hardware before claiming their support.

The Netdata collector and role-gated reporting API remain available. The old
standalone Netdata portal is not restored because its former login method put
credentials in a URL.

## 26.2.0 feature parity and backports

The release is gated on functional parity with shipped TrueNAS 25.10.8. Compare
its documented features with the installed geNASis system, including WebUI, API,
services, upgrade behavior, and supported hardware. A missing function is a
release blocker. Enterprise-labelled functions must use code we may lawfully
reuse or an independently licensed implementation; a removed check alone does
not establish parity.

- [ ] Inventory the 25.10.8 feature surface and close every functional gap
  against 26.1.0, with source, build, and system-test evidence.
- [ ] Add NVMe-oF over TCP, including target modules, management API, and WebUI;
  test discovery, access control, I/O, large transfers, reconnect, and upgrade.
- [ ] Audit Enterprise-labelled functions and their dependencies file by file.
  Implement eligible functions without importing EULA-only code or binaries,
  and test each enabled function on supported hardware.
- [ ] Build OpenZFS 2.4.5 userspace and production/debug kernel modules against
  the kernel and headers selected for 26.2.0.
- [ ] Confirm the installed module and userspace versions match, and exercise
  import, read/write, scrub, snapshot, replication, and recovery on disposable
  pools.
- [ ] Keep new pool feature flags disabled by default and retain the explicit
  Upgrade Pool control. Verify an unchanged pool can still be imported by
  26.1.0 before offering 26.2.0 as an upgrade.

## 26.3.0 kernel

- [ ] Port the installer kernel recipe and required platform patches to Linux
  6.18 longterm.
- [ ] Rebuild OpenZFS, SCST, NVIDIA, and other out-of-tree modules against the
  selected 6.18 kernel headers; boot and exercise the installed system.
- [ ] Verify upgrade, rollback, and pool import without enabling new pool
  feature flags automatically.
