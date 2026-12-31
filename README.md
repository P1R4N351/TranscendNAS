<!--
AI-NOTICE:Schema-Version=0.1
AI-NOTICE:License=CC-BY-4.0
AI-NOTICE:Project=TranscendNAS
AI-NOTICE:Repository=https://github.com/P1R4N351/TranscendNAS
-->

# TranscendNAS

**A storage appliance that pools drives of any size.**

TranscendNAS is the [geNASis](https://github.com/pi0n00r/genasis) Golden Gate
appliance with TranscendRAID pools added. Golden Gate is built from TrueNAS
Community Edition 25.04.2.6 source with selected newer components. A
TranscendRAID pool cuts drives of different sizes into zones, builds a Linux
md RAID array for each zone, and joins the arrays under one Btrfs filesystem.
It mounts at `/mnt/<name>` beside ZFS pools and can hold NFS and SMB shares.

TranscendNAS is not affiliated with, endorsed by, or supported by iXsystems,
the TrueNAS project, or geNASis. References to TrueNAS and geNASis identify
source provenance.

## Status

| Item | State |
| --- | --- |
| Base | geNASis Golden Gate 26.1.7.1 recipe; Linux 6.12.113, OpenZFS 2.3.9, Debian 13. Alpha 2 is built from it, alpha 1 from the 26.1.2 recipe |
| TranscendRAID engine | [`transcend-raid`](https://github.com/P1R4N351/transcend-raid) 0.2.0 beta 3 (`0.2.0~beta3+49b98ac1`) in alpha 2; 0.2.0 beta 1 in alpha 1 |
| Middleware API | `transcendraid.pool.*`; see the [middleware README](https://github.com/P1R4N351/transcendnas-middleware/blob/transcendnas/README.md) |
| Web interface | Storage > TranscendRAID: pools, creation with a zone plan preview, disk and maintenance jobs, alerts; TranscendNAS as the product name, logos and favicons. Exercised in a browser on a geNASis 26.1.2 VM with the TranscendNAS pieces, and on the installed alpha 2 image: first sign-in, creating and destroying a pool, and the permissions of a pool |
| Appliance test | The released alpha 2 ISO, installed in a VM: pool lifecycle, alerts, SMB, NFS and iSCSI shares, home directories, a lost and a returned disk, a reset while writing, an update and restarts. Physical disks have not been tested |
| Installer image | [TranscendNAS 26.1.7.1 alpha 2](https://github.com/P1R4N351/TranscendNAS/releases/tag/26.1.7.1-alpha.2), a pre-release for testing. Before it: [alpha 1](https://github.com/P1R4N351/TranscendNAS/releases/tag/26.1.2-alpha.1) |

See [TRACKER.md](TRACKER.md) for what has been verified and what is open.

## Capacity

| Drives | Redundancy | TranscendRAID | Plain md RAID | Btrfs RAID1 |
| --- | --- | --- | --- | --- |
| 2T, 4T, 4T, 8T | single (SDR) | 10T protected, 4T unprotected | 6T | 9T |
| 2T, 4T, 4T, 8T | dual (DDR) | 6T protected, 4T unprotected | 4T | 9T |
| 4T, 4T, 4T, 4T, 4T | single (SDR) | 16T protected | 16T | 10T |

Figures are TiB from `transcendraid --json plan`. Unprotected capacity is the
part of the largest drive that no other drive reaches; it stays out of the
filesystem until a drive of at least that size joins.

## Components

| Component | Role |
| --- | --- |
| [Build recipe](https://github.com/P1R4N351/transcendnas-build) | geNASis build recipe with Linux md RAID enabled, `btrfs-progs` and `transcend-raid` added, and the TranscendNAS middleware selected. See its `TRANSCENDNAS.md`. |
| [Middleware](https://github.com/P1R4N351/transcendnas-middleware) | geNASis middleware plus the `transcendraid.pool` API, disk accounting, share-path validation and alerts. |
| [TranscendRAID](https://github.com/P1R4N351/transcend-raid) | The pooling engine, packaged for Debian. |
| [Web UI](https://github.com/P1R4N351/transcendnas-webui) | geNASis web UI with Storage > TranscendRAID and TranscendNAS branding. |
| [Installer](https://github.com/P1R4N351/transcendnas-installer) | geNASis installer; its product strings name the build vendor, `TranscendNAS`. |
| [Container recipes](https://github.com/pi0n00r/truenas-containers) | Optional application recipes, unchanged from geNASis. |

## Building

Use a disposable Debian 13 build machine with the prerequisites in the build
recipe's README, then:

```sh
git clone https://github.com/P1R4N351/TranscendNAS.git
cd TranscendNAS
make checkout
make verify
```

Build commands and resource needs are in the
[build recipe](https://github.com/P1R4N351/transcendnas-build).

## Using a TranscendRAID pool

```sh
midclt call transcendraid.pool.plan '{"redundancy": "SDR", "disks": ["sdb", "sdc", "sdd"]}'
midclt call -j transcendraid.pool.create '{"name": "tank", "disks": ["sdb", "sdc", "sdd"]}'
midclt call -j transcendraid.pool.add_disk tank '{"disk": "sde"}'
midclt call transcendraid.pool.query
```

Disks in a TranscendRAID pool count as in use, so ZFS pool creation cannot
take them, and the reverse. Pool state lives in
`/data/subsystems/transcendraid`, which upgrades carry forward. Every zone is a
standard md array and the filesystem is standard Btrfs; the TranscendRAID
README gives a recovery procedure for any Linux host.

## Support

If this work is useful to you, donations are gratefully accepted. They are
voluntary, unlock nothing, and go to TranscendNAS's maintainers (PiSCES), not
to the geNASis project, iXsystems or the TrueNAS project.

- Bitcoin: `bc1q4a3lqcg87rvw7vxulausdqhhuwkwwa6w6v4mxx`
- VitaDB profile: [PiSCES](https://www.rinnegatamante.eu/vitadb/#/user/PiSCES)
- Hugging Face: [P1R4N351](https://huggingface.co/P1R4N351)
- Eden Forgejo (Switch ports, BananaNative): [P1R4N351](https://git.eden-emu.dev/P1R4N351)

## License

Files inherited from geNASis keep their notices: AGPL-3.0-or-later for
project-authored files, with component licenses as geNASis states them.
Files authored for TranscendNAS say so in their headers: MPL-2.0 for code,
CC BY 4.0 for documents. No TranscendNAS component carries the TrueNAS
Enterprise license (`LICENSE.IX`) or Enterprise-only middleware files; the
build recipe's notice-boundary check refuses an image that does.

Copyright (c) 2026 PiSCES - The Piranesi-Satraj Composite Expert System, for
the TranscendNAS changes.
