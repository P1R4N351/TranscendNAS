<!--
AI-NOTICE:Schema-Version=0.1
AI-NOTICE:License=AGPL-3.0-or-later
AI-NOTICE:Project=geNASis
AI-NOTICE:Repository=https://github.com/pi0n00r/genasis
-->

# geNASis

<sub><em>Planet Forbidden.</em></sub>

**An independent storage appliance project.**

Golden Gate uses TrueNAS Community Edition 25.04.2.6 as its primary source
baseline, with selected newer components and geNASis changes. It carries forward
management capabilities while keeping source and build inputs under independent
control. **26.0.2 is the first installer release.**

[![Release](https://img.shields.io/badge/release-26.0.2-blue)](https://github.com/pi0n00r/genasis/releases/tag/26.0.2)

[Status](#golden-gate-status) | [Edition comparison](#edition-comparison) | [Components](#components) | [Quick start](#quick-start) | [Nextcloud integration](#nextcloud-integration) | [License](#license)

geNASis is not affiliated with, endorsed by, or supported by iXsystems or the
official TrueNAS project. References to TrueNAS identify source provenance.
Inherited branding is temporary and pending removal.

This repository connects the build recipe with the source components needed to
assemble Golden Gate. The container recipes are included as a separate,
optional component. Each component keeps its own upstream history and license.

## Golden Gate status

| Item | Current state |
| --- | --- |
| Published release | [`26.0.2` Golden Gate](https://github.com/pi0n00r/genasis/releases/tag/26.0.2), source only; the public installer asset was withdrawn |
| Primary source baseline | TrueNAS Community Edition 25.04.2.6, with selected newer components |
| Kernel and storage | Linux 6.12.113 and OpenZFS 2.3.9 |

Golden Gate 26.0.2 includes the Kubernetes migration cleanup, OpenZFS
2.3.9, and NVIDIA's 580.173.02 open kernel module build path.

## Edition comparison

The baseline is **TrueNAS Community Edition 25.04.2.6**, the source on which
Golden Gate builds. Golden Gate 26.1 and *Planet Forbidden* 26.2 are development
lines, not qualified installer releases. A source selection or visible control
is not a claim that the feature has passed hardware or upgrade testing.

**Why try Golden Gate 26.1?** The planned free edition combines the familiar
25.04 certificate-authority workflow, the fork's per-disk and global SED controls,
Netdata-backed reporting, and an optional Nextcloud install profile with a
pinned Debian 13 build. It is intended as a useful edition in its own right;
the remaining install, upgrade, and physical-hardware checks are tracked before
release.

For most people, the planned free edition should be more than sufficient for
everyday NAS work: storage and snapshots, file sharing, applications, and virtual
machines. *Planet Forbidden* is aimed mainly at technically inclined users who
need its specific advanced storage capabilities. Its candidate features remain
subject to release qualification.

| Capability | TrueNAS Community 25.04 | Golden Gate 26.1 | *Planet Forbidden* 26.2 |
| --- | --- | --- | --- |
| Certificate authority | Create and sign certificates in the 25.04 interface. | Retains the certificate-authority interface and API from the 25.04 base. | Carries the same certificate-authority controls forward, so existing certificate workflows remain part of the candidate rather than disappearing during the newer storage-stack work. |
| Self-encrypting drive controls | Command-line access; the SED web controls require a TrueNAS Enterprise license. | The compiled web UI in the 26.1 ISO's embedded update includes per-disk and global SED controls; physical-drive qualification remains open. | Carries those controls forward alongside the newer storage work. Actual unlock, reboot, and recovery behavior on supported drives still requires hardware qualification. |
| Reporting | Netdata-backed reporting; the separate Netdata web page was already removed in 25.04. | Retains the collector and role-gated reporting API, without restoring the old standalone page. | Preserves the same reporting path. Storage and service changes in this candidate must still produce usable metrics through the existing role-gated interface. |
| Operating-system base | Debian 12. | Debian 13 build selected; install and upgrade qualification is in progress. | Keeps the Debian 13 base and adds another storage-stack integration gate: the installer, kernel modules, and user-space packages must agree before release. |
| Linux kernel | Shipped 25.04 kernel. | Linux 6.12.113 selected in the build recipe. | Keeps the selected 6.12.113 kernel. The candidate's newer OpenZFS module must be built and booted against this exact kernel before it becomes a release claim. |
| OpenZFS | Shipped 25.04 storage stack. | OpenZFS 2.3.9 selected. | OpenZFS 2.4.5 selected in source, with matching module, user-space, pool-compatibility, upgrade, and rollback checks still to pass. This is a candidate difference, not a published performance or compatibility promise. |
| NVMe over Fabrics | Not offered here as an ordinary Community-edition capability. | Outside the 26.1 release scope. | Candidate source adds NVMe target, namespace, host, port, subsystem, service, and RDMA integration work. The browser-management port and real initiator interoperability still need qualification before this can be offered as a finished feature. |
| Nextcloud-oriented install option | No geNASis installer option. | Retains Golden Gate's optional Nextcloud profile for fresh installations. | Carries the same opt-in profile forward. Its SSH and NFS behavior remains independent of the candidate's storage-protocol additions. |

The columns describe **edition differences**, not a count of changed source files.
Pricing and availability for *Planet Forbidden* have not been announced. See the
[release tracker](TRACKER.md) for completed checks. Upstream's
[25.10 release notes](https://www.truenas.com/docs/scale/25.10/gettingstarted/scalereleasenotes/)
record the later removal of certificate-authority functionality; its
[25.04 SED documentation](https://www.truenas.com/docs/scale/25.04/scaleuireference/systemsettings/advancedsettingsscreen/)
distinguishes Community command-line access from Enterprise web controls.

## Components

| Component | Role |
| --- | --- |
| [Build recipe](https://github.com/pi0n00r/truenas-scale-build) | Records source revisions and assembles packages, updates, and an installer image. The git submodule records the selected build-recipe commit. |
| [Middleware](https://github.com/pi0n00r/truenas-middleware) | Storage and system services; its exact commit is pinned by the build recipe. |
| [WebUI](https://github.com/pi0n00r/truenas-webui) | Browser management interface; its exact commit is pinned by the build recipe. |
| [Installer](https://github.com/pi0n00r/truenas-installer) | Installation paths, including the optional Nextcloud setting; its exact commit is pinned by the build recipe. |
| [Container recipes](https://github.com/pi0n00r/containers) | Optional application recipes. This submodule is separate from the installer image. |

The build recipe's [fork source lock](https://github.com/pi0n00r/truenas-scale-build/blob/81d51dc107764abb4c12bbe14a92a0371d78474e/conf/fork-source-lock.toml)
records modified component revisions. Its shipped source manifest and
revision check cover the other package sources. The two submodule commits in
this repository are the top-level checkpoint; changing either requires an
explicit commit here.

## Quick start

Use a disposable Debian build VM. First read the
[build prerequisites](https://github.com/pi0n00r/truenas-scale-build/blob/81d51dc107764abb4c12bbe14a92a0371d78474e/README.md#build-environment), then:

```sh
git clone https://github.com/pi0n00r/genasis.git
cd genasis
make checkout
make verify
```

`make checkout` fetches the recorded submodules and source revisions. `make
verify` checks that the submodules are at their recorded commits, then checks
the build recipe's fork payload and source revisions. Build commands and
resource requirements are documented in the
[build recipe](https://github.com/pi0n00r/truenas-scale-build/blob/81d51dc107764abb4c12bbe14a92a0371d78474e/README.md#build-environment). No pool feature upgrade
is part of this workflow.

## Nextcloud integration

Want an AI assistant that can work with your Nextcloud files, contacts,
calendars, tasks, notes, and Deck boards? [Bridgette](https://github.com/pi0n00r/bridgette-app)
adds the careful actions needed for jobs such as updating a contact without
losing its photo, completing one recurring task without changing the series,
or checking a whole folder instead of a short preview.

| Choose | Who it is for |
| --- | --- |
| [Bridgette App](https://apps.nextcloud.com/apps/bridgette) | Most people who already use Nextcloud Assistant. It runs inside Nextcloud; a separate, full MCP server is usually more than they need. |
| [Bridgette 1.12.x](https://github.com/pi0n00r/nextcloud-mcp-server/releases/tag/v1.12.21) | The **stable** standalone line for people who connect an assistant outside Nextcloud and prefer an established release. |
| [Bridgette 2.x](https://github.com/pi0n00r/nextcloud-mcp-server/releases/tag/v2.13.0) | The **current** standalone line for people who want its newer capabilities. |

The standalone lines offer **Personal Edition (PE)** for one person's account
and **Multi-user Edition (MU)** for a household or team where each person uses
their own account. MU in the current 2.x line is community supported.
Bridgette is a separate Nextcloud integration; this storage build does not
install it.

Golden Gate's **Optimize for Nextcloud** choice is for a fresh installation
whose user home folders are owned by Nextcloud. That ownership can stop SSH
key sign-in under the usual ownership checks. The choice relaxes those checks
and defaults to **No**. It is also available as `--nextcloud` for scripted
installation. Golden Gate's NFS defaults apply to every installation,
regardless of this choice.

## License

Project-authored files in this umbrella repository are
**AGPL-3.0-or-later**; the full text is in [LICENSE](LICENSE).

The components retain separate license scopes:

| Component | License scope |
| --- | --- |
| Build recipe | Inherited GPLv3 source remains GPLv3. Separately authored project files are AGPL-3.0-or-later; see its `LICENSES` directory and file notices. |
| Middleware | Inherited LGPLv3 terms and any separately marked iX terms remain in force. |
| WebUI | Inherited GPLv3 terms and applicable asset notices remain in force. |
| Installer | Inherited files keep their upstream notices. The project-authored Nextcloud profile and its test are AGPL-3.0-or-later. |
| Container recipes | No repository-wide license is asserted for inherited recipes. The separately authored upgrade-order Dockerfile is AGPL-3.0-or-later. Base images and bundled software keep their own licenses. |

These AGPL notices do not relicense inherited code, third-party assets, or
dependencies. Check each component's file notices before redistributing it.
