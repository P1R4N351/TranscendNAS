<!--
AI-NOTICE:Schema-Version=0.1
AI-NOTICE:License=AGPL-3.0-or-later
AI-NOTICE:Project=geNASis
AI-NOTICE:Repository=https://github.com/pi0n00r/genasis
-->

# geNASis

**An independent storage appliance project.**

Golden Gate uses TrueNAS Community Edition 25.04.2.6 as its primary source
baseline, with selected newer components and geNASis changes. It carries forward
management capabilities while keeping source and build inputs under independent
control. **Golden Gate 26.1.2 is the current Community release.**

[![Release](https://img.shields.io/badge/release-26.1.2-blue)](https://github.com/pi0n00r/genasis/releases/tag/26.1.2)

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
| Published release | [`26.1.2` Golden Gate](https://github.com/pi0n00r/genasis/releases/tag/26.1.2), installer and source |
| Primary source baseline | TrueNAS Community Edition 25.04.2.6, with selected newer components |
| Kernel and storage | Linux 6.12.113 and OpenZFS 2.3.9 |

Golden Gate 26.1.2 includes the Kubernetes migration cleanup, OpenZFS
2.3.9, NVIDIA's 580.173.02 open kernel module build path, and a Debian 13
base. *Planet Forbidden* is a production-stable, in-development edition.

## Edition comparison

The baseline is **TrueNAS Community Edition 25.04.2.6**, the source on which
Golden Gate builds.

For a like-for-like comparison, the Community + HexOS column uses [HexOS
installed on TrueNAS Community 25.04.2.6](https://docs.hexos.com/blog/2026-11-24-truenas-app-catalog/).

For remote access to Golden Gate, choose a third-party option:

- [Tailscale](https://www.truenas.com/docs/solutions/remoteaccess/) has a
  TrueNAS catalog app and a [free Personal plan](https://tailscale.com/pricing/).
- [Headscale](https://headscale.net/stable/usage/getting-started/) lets you run
  your own control server for the Tailscale client. It requires a separate
  server and client configuration.
- [NetBird](https://docs.netbird.io/get-started/install/truenas) has a TrueNAS
  catalog app and a choice of managed or self-hosted control server. Follow
  its network-routing instructions to reach the NAS host from the app.
- [Pangolin](https://docs.pangolin.net/about/how-pangolin-works) provides
  browser access to selected services through a site connector, with managed
  or [self-hosted](https://docs.pangolin.net/about/pangolin-cloud-vs-self-hosted)
  control.

**Why try Golden Gate 26.1?** The free edition combines the familiar
25.04 certificate-authority workflow, Netdata-backed reporting, and an optional
Nextcloud install profile with a Debian 13 base.

For most people, the free edition should be more than sufficient for
everyday NAS work: storage and snapshots, file sharing, applications, and virtual
machines.

Please consider being a supporter for CAD 139 (~USD 99).

The *Planet Forbidden* column describes an in-development edition, not a
published installer.

| Capability | TrueNAS Community 25.04 | Community<br>+ HexOS | Golden Gate | Golden Gate<br>*Planet Forbidden* |
| --- | --- | --- | --- | --- |
| Operating-system base | Debian 12 | Debian 12 | Debian 13 | Debian 13 |
| OpenZFS | ✓ | ✓ | 2.3.9 | 2.4.5 |
| Linux kernel | ✓ | ✓ | 6.12.113 | 6.12.113 |
| Certificate authority | ✓ | ✓ | ✓ | Source present |
| Netdata-backed reporting | ✓ | ✓ | ✓ | Source present |
| SED command-line management | ✓ | ✓ | ✓ | Carried forward from 26.1 |
| SED web controls | ✗ | ✗ | ✗ | Not offered |
| Nextcloud-oriented install option | ✗ | ✗ | ✓ | Source present |
| NFS over RDMA[^rdma-cards] | ✗ | ✗ | ✓ | Carried forward from 26.1 |
| Fibre Channel | ✗ | ✗ | ✗ | Not offered |
| KMIP key management | ✗ | ✗ | ✗ | Absent |
| JBOF shelf management | ✗ | ✗ | ✗ | Not offered |
| Model-specific enclosure and drive-bay controls | ✗ | ✗ | ✗ | Absent |
| HA failover and peer sync | ✗ | ✗ | ✗ | Absent |
| HA fencing and virtual IPs | ✗ | ✗ | ✗ | Absent |
| HA enclosure and drive-bay mapping | ✗ | ✗ | ✗ | Absent |
| HA peer alerts | ✗ | ✗ | ✗ | Absent |
| NVMe over Fabrics (TCP/RDMA) | ✗ | ✗ | ✗ | Not offered |
| Remote access | Third-party [^truenas-connect] | US$29/year[^hexos-anywhere] | Free third-party<sup>*</sup> | Free third-party<sup>*</sup> |
| Price | Free | US$299 | Free | US$249 planned |

[^rdma-cards]: Requires RDMA-capable adapters at both the NAS and client. Examples are NVIDIA [ConnectX-4 Lx EN](https://network.nvidia.com/sites/default/files/doc-2020/pb-connectx-4-lx-en-card.pdf) and [ConnectX-5 EN](https://network.nvidia.com/sites/default/files/doc-2020/pb-connectx-5-en-card.pdf) (RoCE). Match port type, speed, and cabling at both ends.

[^truenas-connect]: [TrueNAS Connect requires TrueNAS 25.10.1 or later](https://connect.truenas.com/docs/tutorial/getting-started/) and is unavailable on the 25.04 baseline shown here.

[^hexos-anywhere]: [HexOS Anywhere](https://docs.hexos.com/features/remote-access) is an optional US$29/year per-server add-on for Lifetime. It is included with HexOS annual plans.

\* Free third-party remote-access options include [NetBird](https://docs.netbird.io/get-started/install/truenas), [Tailscale](https://tailscale.com/pricing/), [Headscale](https://headscale.net/stable/usage/getting-started/), and [Pangolin](https://docs.pangolin.net/about/pangolin-cloud-vs-self-hosted). Free plans or self-hosted software are available; hosting and network costs may apply.

The Planet Forbidden edition is unpublished. In its column, **Absent** means the selected source has no implementation; **Not offered** means the capability is outside the 26.2 offering, even if source exists; **Carried forward from 26.1** identifies an existing feature with the same hardware requirements; **Source present** means the selected source contains the implementation; it does not define the edition offering. Elsewhere, ✓ means included and ✗ means absent. Upstream's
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

The build recipe's [fork source lock](https://github.com/pi0n00r/truenas-scale-build/blob/73ab80c14615d5064495fcb0a179dcfd1c9e76f0/conf/fork-source-lock.toml)
records modified component revisions. Its shipped source manifest and
revision check cover the other package sources. The two submodule commits in
this repository are the top-level checkpoint; changing either requires an
explicit commit here.

## Quick start

Download both ISO parts from the [26.1.2 release](https://github.com/pi0n00r/genasis/releases/tag/26.1.2), then join and verify them:

```sh
cat genasis-goldengate-26.1.2.iso.part00 genasis-goldengate-26.1.2.iso.part01 > genasis-goldengate-26.1.2.iso
printf "%s  %s\n" 00eddfa7f5a74cb94235be82e839efd167e07ff32e72dbfe7240585db821e5b8 genasis-goldengate-26.1.2.iso | sha256sum -c -
```

The source build instructions follow.

The public ISO is the standard build. Supporters may request a CPU-optimized
build from a limited selection, subject to hardware compatibility.

Use a disposable Debian build VM. First read the
[build prerequisites](https://github.com/pi0n00r/truenas-scale-build/blob/73ab80c14615d5064495fcb0a179dcfd1c9e76f0/README.md#build-environment), then:

```sh
git clone https://github.com/pi0n00r/genasis.git
cd genasis
git checkout 26.1.2
make checkout
make verify
```

`make checkout` fetches the recorded submodules and source revisions. `make
verify` checks that the submodules are at their recorded commits, then checks
the build recipe's fork payload and source revisions. Build commands and
resource requirements are documented in the
[build recipe](https://github.com/pi0n00r/truenas-scale-build/blob/73ab80c14615d5064495fcb0a179dcfd1c9e76f0/README.md#build-environment). No pool feature upgrade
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
