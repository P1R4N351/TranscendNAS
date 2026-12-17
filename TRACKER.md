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
| Kernel | Recipe configuration verified on the pinned source for both kernel flavours: md RAID1 and RAID456 as modules, device-mapper off. |
| Source lock | Middleware `modified_paths` matches the baseline diff. |
| Full image build | Not run. |
| Appliance run | geNASis 26.1.2 installed in a VM with the TranscendNAS package, middleware and md modules: create, grow, automatic re-protection after a drive loss, replace, remove, alerts, SDR to DDR, an NFS share read back over NFSv4, and a reboot, with a file's SHA-256 unchanged throughout. Details in the build recipe's `TRANSCENDNAS.md`. |

## Open

- A TranscendRAID page in the web interface.
- Remaining TrueNAS wording in the web interface, the installer's boot-pool
  warning and middleware messages.
- Pool export and destroy; TranscendRAID has no command for either yet.
- Rebuilding pool records after a reinstall that lost `/data`.
- Physical multi-disk hardware qualification.
