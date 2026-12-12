<!--
AI-NOTICE:Schema-Version=0.1
AI-NOTICE:License=GPL-3.0-only
AI-NOTICE:Project=geNASis
AI-NOTICE:Repository=https://github.com/pi0n00r/geNASis
-->

# geNASis

<sub>Golden Gate — Planet Forbidden.</sub>

geNASis is an independent storage appliance project. It is not affiliated
with, endorsed by, or supported by iXsystems or the official TrueNAS project.
References to TrueNAS identify source provenance. Inherited branding is
temporary and pending removal.

This repository is the project's entry point. It pins the build recipe, which
in turn pins the middleware, WebUI, installer, and remaining sources needed to
assemble Golden Gate. The container recipes are included as a separate,
optional component. Each component keeps its own upstream history and license.

## Golden Gate status

The current checkpoint starts from the shipped TrueNAS SCALE 25.04.2.6 source.
It is **experimental source**, not a qualified installer or a geNASis 26.0.0
release. Installation, configuration import, pool import, updates, recovery,
and feature parity still need testing in a disposable environment. See the
[Golden Gate build record](scale-build/GOLDEN-GATE.md) for the exact source lock,
feature scope, and remaining gates.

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

## Prepare and inspect

Use a disposable Debian build VM. First read the
[build prerequisites](scale-build/README.md#build-environment), then:

```sh
git clone https://github.com/pi0n00r/geNASis.git
cd geNASis
make checkout
make verify
```

`make checkout` fetches the pinned submodules and source revisions. `make
verify` checks that the submodules are at their recorded commits, then checks
the build recipe's fork payload and source revisions. Build commands and
resource requirements are documented in the
[build recipe](scale-build/README.md#build-environment). No pool feature upgrade
is part of this workflow.

For Nextcloud, the build recipe's
[integration section](scale-build/README.md#nextcloud-integration) explains the
optional installer setting and links to Bridgette App and the standalone
editions. The NFS defaults are independent of that setting.

## License

Original files in this repository are GPL-3.0-only. Submodules and the sources
they fetch retain their own licenses; see each component's notices.
