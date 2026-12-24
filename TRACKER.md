<!--
AI-NOTICE:Schema-Version=0.1
AI-NOTICE:License=CC-BY-4.0
AI-NOTICE:Project=TranscendNAS
AI-NOTICE:Repository=https://github.com/P1R4N351/TranscendNAS
-->

# TranscendNAS tracker

## First integration

| Area | State |
| --- | --- |
| `transcend-raid` package | Built with `dpkg-buildpackage -b` on Debian 13; its 400-test suite runs in the build. |
| Middleware `transcendraid.pool` API | 55 unit tests pass in a Debian 13 container and 66 (with the API models) on the appliance; a mutation run caught 16 of 16 seeded faults. |
| Kernel | Built by the recipe in both flavours. On the installed ISO, md RAID1 and RAID456 load as in-tree modules, md records holder links in sysfs, and device-mapper is off. |
| Source lock | Middleware, web UI and installer `modified_paths` match their baseline diffs. |
| Web interface | Storage > TranscendRAID in the web UI fork, driven in a browser on a geNASis 26.1.2 VM: plan, create, add, SDR to DDR, scrub, health check, re-protect, remove, a refused and a successful replace, and the pool assembled after a reboot. TranscendRAID disks are marked in the disk lists. |
| Branding | The web UI and installer name TranscendNAS; geNASis and TrueNAS remain where they state provenance or name upstream services. |
| Full image build | Built from source on Debian 13 with TranscendRAID 0.2.0 beta 1: 59 source packages, the update image and `TranscendNAS-26.1.2-TranscendNAS.iso` (2,308,296,704 bytes, SHA-256 `814f03d8f5c142703bbc0886d9d7445619faa05b6a1c595059b3058440ee7cf7`). The first build, with 0.1.1, found and fixed a missing source lock entry and a doubled vendor in the ISO name. |
| Built ISO | Installed in a VM on the recipe's kernel, with `transcend-raid` 0.2.0 beta 1 and `btrfs-progs`. An SDR pool was created, grown by a disk, started with a disk missing (DEGRADED), re-protected on the remaining disks, shared over NFS and read back, and remounted by the `pool.post_import` hook after each reboot. Storage > TranscendRAID showed it in a browser. Details in the build recipe's `TRANSCENDNAS.md`. |
| Release | [TranscendNAS 26.1.2 alpha 1](https://github.com/P1R4N351/TranscendNAS/releases/tag/26.1.2-alpha.1), a GitHub pre-release of that ISO and update image. |
| Appliance run | geNASis 26.1.2 installed in a VM with the TranscendNAS package, middleware and md modules: create, grow, automatic re-protection after a drive loss, replace, remove, alerts, SDR to DDR, an NFS share read back over NFSv4, and a reboot, with a file's SHA-256 unchanged throughout. Details in the build recipe's `TRANSCENDNAS.md`. |

## Since alpha 1

Merged on the `transcendnas` branches after the alpha 1 build: GPCS's three pull requests, then geNASis 26.1.7.1. No image has been built from them yet.

| Area | State |
| --- | --- |
| Middleware | transcendnas-middleware#1 (TranscendRAID 0.2.0 state: relayout, destroy, assembly without a missing drive, scrub-due zones, operations that survive a middleware restart) and a fix that keeps a failed operation's exit status: 81 unit tests pass; 8 of 8 seeded faults were caught. Then geNASis 26.1.7.1 (supporter issuer key trust, webshell PTY recovery, offline update feed status, ProFTPD and logrotate fixes), with TranscendNAS as the product name on the lines geNASis renamed and in the fresh-install defaults (host name `transcendnas`). After the merge the TranscendRAID tests and geNASis's certificate identity and supporter tests pass, except one supporter test that fails the same way on geNASis's own tree. Lines mentioning TrueNAS: 480 before the merge, 282 after. |
| Web interface | transcendnas-webui#1 (the 0.2.0 actions and notices) and a fix to its two new tests. The Destroy Pool button is hidden until a TranscendRAID release has destroy; its test fails with the button present. Then geNASis 26.1.7.1 (TrueCommand, KMIP and vendor cloud and support removed, neutral Cloud Backup labels, manual updates without an online feed), with TranscendNAS as the product name and favicon. The 36 test suites the merge touches pass: 29 as merged, 6 of geNASis's own specs once they were aligned with its components, and the feedback review page after the link changes. The production web build has not been run on it. |
| Installer | geNASis 26.1.7.1, with TranscendNAS as the product name in the package and unit descriptions and the vendor fallback. The interactive administrator stays `truenas_admin` (see Open). |
| Build recipe | transcendnas-build#1 (the package keeps its TranscendRAID commit suffix) and a fix to its own consistency check. Then geNASis 26.1.7.1: version `26.1.7.1-TranscendNAS`, geNASis's midcli and zettarepl forks, and the source lock pinning the merged middleware, web UI and installer. The recipe's fork, contract, notice-boundary and 25.04 surface checks pass against the pinned sources; the fork check fails when a path is dropped from the lock. A full `make checkout` and `make verify` were not run. |

## Open

- Remaining TrueNAS wording in middleware messages: 282 lines after geNASis 26.1.7.1, down from 480.
- Pool export and destroy: no released TranscendRAID engine has either command yet. The middleware's destroy
  endpoint fails safely (it restarts the pool's health check and scrub timers), and the web UI's Destroy button
  is hidden until a pinned engine has the command.
- Rebuilding pool records after a reinstall that lost `/data`.
- Physical multi-disk hardware qualification.
- The `transcend-raid` package version: alpha 1 installs `0.2.0~beta1+1be51a35`, because scale-build's `dch -b` bump changed the last digit of the TranscendRAID commit `1be51a34`. The recipe now runs `dch -M -l +transcendnas`, which keeps the commit (`0.2.0~beta1+1be51a34+transcendnas1`); no image has been built with it yet.
- The interactive administrator account is `truenas_admin`. geNASis 26.1.7.1 offers `genasis_admin`, but its
  middleware still pre-creates only `/home/truenas_admin`, accepts only `root` or `truenas_admin` when the web UI
  sets up the administrator, and its administrator account alert covers only `root`, `admin` and
  `truenas_admin`. A `transcendnas_admin` needs those changes too.
- geNASis's branding preflight and ISO branding audit do not gate TranscendNAS builds: their rules match
  geNASis's exact source and image bytes. TranscendNAS needs rules of its own first.
- Incus is Debian's package, whose OS detection names the host "TrueNAS Scale". geNASis builds its own with
  that name changed to "geNASis" (`scripts/incus/170-genasis-os-identity.patch`).
- midcli and zettarepl come from geNASis's forks; their wording has not been reviewed for TranscendNAS.
- TranscendRAID strings are not in the web UI's locale files, as in alpha 1, so they show in English.
- GitHub issues are disabled on the TranscendNAS repositories, so the web UI's "Report an issue" and support
  links, the help widget's Forums entry and the middleware's core-file alert point at this tracker.
- One of geNASis's own tests, `test_revocation_survives_clock_rollback_restart_and_restore`, fails on geNASis's
  26.1.7.1 tree: it asserts an attribute the supporter service class does not expose.
