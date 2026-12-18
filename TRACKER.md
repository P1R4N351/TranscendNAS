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
| Full image build | Built from source on Debian 13: 59 source packages, the update image and `TranscendNAS-26.1.2-TranscendNAS.iso` (2,306,592,768 bytes, SHA-256 `be1e4e738d4c0131b631a383e3ce6a80977839c33e55804c3d76f169609f7029`). It found and fixed a missing source lock entry and a doubled vendor in the ISO name. |
| Built ISO | Installed in a VM: the recipe's kernel, `transcend-raid` and `btrfs-progs` installed, an SDR pool created with `transcendraid.pool.create`, an NFS share read back over NFSv4.2, and the pool remounted by the `pool.post_import` hook after a reboot. Details in the build recipe's `TRANSCENDNAS.md`. |
| Appliance run | geNASis 26.1.2 installed in a VM with the TranscendNAS package, middleware and md modules: create, grow, automatic re-protection after a drive loss, replace, remove, alerts, SDR to DDR, an NFS share read back over NFSv4, and a reboot, with a file's SHA-256 unchanged throughout. Details in the build recipe's `TRANSCENDNAS.md`. |

## Open

- Remaining TrueNAS wording in middleware messages.
- Pool export and destroy; TranscendRAID has no command for either yet.
- Rebuilding pool records after a reinstall that lost `/data`.
- Physical multi-disk hardware qualification.
- The `transcend-raid` package version: scale-build's `dch -b` bump turns `0.1.1+230bc3c` into `0.1.1+230bc3d`, which no longer names the TranscendRAID commit.
