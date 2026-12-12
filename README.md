<!--
AI-NOTICE:Schema-Version=0.1
AI-NOTICE:License=AGPL-3.0-or-later
AI-NOTICE:Project=geNASis
AI-NOTICE:Repository=https://github.com/pi0n00r/genasis
-->

# geNASis

<sub><em>Planet Forbidden.</em></sub>

**An independent, source-pinned storage appliance project.**

Build Golden Gate from the shipped TrueNAS SCALE 25.04.2.6 source, carry forward
management capabilities, and keep the source and build inputs under independent
control. **26.0.2 is the first installer release.**

[![Release](https://img.shields.io/badge/release-26.0.2-blue)](https://github.com/pi0n00r/genasis/releases/tag/26.0.2)
[![Installer](https://img.shields.io/badge/installer-ISO-blue)](https://github.com/pi0n00r/genasis/releases/tag/26.0.2)

[Status](#golden-gate-status) | [Components](#components) | [Quick start](#quick-start) | [Nextcloud integration](#nextcloud-integration) | [License](#license)

geNASis is not affiliated with, endorsed by, or supported by iXsystems or the
official TrueNAS project. References to TrueNAS identify source provenance.
Inherited branding is temporary and pending removal.

This repository is the project's entry point. It pins the build recipe, which
in turn pins the middleware, WebUI, installer, and remaining sources needed to
assemble Golden Gate. The container recipes are included as a separate,
optional component. Each component keeps its own upstream history and license.

## Golden Gate status

| Item | Current state |
| --- | --- |
| Published release | [`26.0.2` Golden Gate](https://github.com/pi0n00r/genasis/releases/tag/26.0.2), installer ISO and source |
| Build base | Shipped TrueNAS SCALE 25.04.2.6 source |
| Kernel and storage | Linux 6.12.113 and OpenZFS 2.3.9 |

Golden Gate 26.0.2 includes the separate Kubernetes migration cleanup,
OpenZFS 2.3.9, and NVIDIA's 580.173.02 open kernel module build path. A fresh
installation and an in-place upgrade from 25.04.2.6 passed isolated-system
checks for boot, configuration retention, pool access without a feature upgrade,
Apps, virtual machines, certificate authorities, and management APIs. Physical
SED, GPU, IPMI, enclosure, and appliance-specific hardware operation require
hardware validation. See the [build record](scale-build/GOLDEN-GATE.md) and
[tracker](TRACKER.md).

geNASis 27, codenamed **Happy Harp**, is a conditional plan. It proceeds only
if TrueNAS 27 source is available and its features are compatible with this
independent fork. Otherwise Golden Gate remains the maintained line, with
relevant fixes backported to it.

## Components

| Component | Role |
| --- | --- |
| [Build recipe](scale-build) | Pins the exact source revisions and assembles packages, updates, and an installer image. The git submodule records the selected build-recipe commit. |
| [Middleware](https://github.com/pi0n00r/truenas-middleware) | Storage and system services; its exact commit is pinned by the build recipe. |
| [WebUI](https://github.com/pi0n00r/truenas-webui) | Browser management interface; its exact commit is pinned by the build recipe. |
| [Installer](https://github.com/pi0n00r/truenas-installer) | Installation paths, including the optional Nextcloud setting; its exact commit is pinned by the build recipe. |
| [Container recipes](containers) | Optional application recipes. This submodule is separate from the installer image. |

The build recipe's [fork source lock](scale-build/conf/fork-source-lock.toml)
records the three modified component commits. Its shipped source manifest and
revision check pin the other package sources. The two submodule commits in
this repository are the top-level checkpoint; changing either requires an
explicit commit here.

## Quick start

For a fresh installation, download the [Golden Gate 26.0.2 ISO](https://github.com/pi0n00r/genasis/releases/download/26.0.2/genasis-26.0.2-golden-gate-amd64.iso) and its [SHA-256 checksums](https://github.com/pi0n00r/genasis/releases/download/26.0.2/SHA256SUMS). From the download directory, verify the ISO with:

```sh
sha256sum -c SHA256SUMS --ignore-missing
```

The 26.0.2 release publishes an installer ISO and pinned source archive. It does
not publish an update image; the ISO is for fresh installation. Pool feature
upgrades remain an explicit choice in the management interface.

To build from source, use a disposable Debian build VM. First read the
[build prerequisites](scale-build/README.md#build-environment), then:

```sh
git clone https://github.com/pi0n00r/genasis.git
cd genasis
make checkout
make verify
```

`make checkout` fetches the pinned submodules and source revisions. `make
verify` checks that the submodules are at their recorded commits, then checks
the build recipe's fork payload and source revisions. Build commands and
resource requirements are documented in the
[build recipe](scale-build/README.md#build-environment). No pool feature upgrade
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
installation. The [build recipe's integration notes](scale-build/README.md#nextcloud-integration)
explain the setting. Golden Gate's NFS defaults apply to every installation,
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
