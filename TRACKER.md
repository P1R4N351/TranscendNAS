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
| Alpha 2 image | Built from source on 2026-12-25 to 27 with TranscendRAID 0.2.0 beta 3: 59 source packages, the update image and `TranscendNAS-26.1.7.1-TranscendNAS.iso` (2,298,806,272 bytes, SHA-256 `7b1a1ef6f8bc9b74d664a6b7e494684e9ed96137364dfe4f80ce72510a3f9ff1`). Three earlier images were tested and not released; the defects found in them are fixed in the released one. Installed in a VM, by script and through the installer's dialogs, it passed the checks listed in the build recipe's `TRANSCENDNAS.md`. |
| Release | [TranscendNAS 26.1.7.1 alpha 2](https://github.com/P1R4N351/TranscendNAS/releases/tag/26.1.7.1-alpha.2), a GitHub pre-release of that ISO and update image. |
| Release | [TranscendNAS 26.1.2 alpha 1](https://github.com/P1R4N351/TranscendNAS/releases/tag/26.1.2-alpha.1), a GitHub pre-release of that ISO and update image. |
| Appliance run | geNASis 26.1.2 installed in a VM with the TranscendNAS package, middleware and md modules: create, grow, automatic re-protection after a drive loss, replace, remove, alerts, SDR to DDR, an NFS share read back over NFSv4, and a reboot, with a file's SHA-256 unchanged throughout. Details in the build recipe's `TRANSCENDNAS.md`. |

## Since alpha 1

Merged on the `transcendnas` branches after the alpha 1 build, and in the alpha 2 image: GPCS's three pull requests, then geNASis 26.1.7.1.

| Area | State |
| --- | --- |
| Middleware | transcendnas-middleware#1 (TranscendRAID 0.2.0 state: relayout, destroy, assembly without a missing drive, scrub-due zones, operations that survive a middleware restart) and a fix that keeps a failed operation's exit status: 81 unit tests pass; 8 of 8 seeded faults were caught. Then geNASis 26.1.7.1 (supporter issuer key trust, webshell PTY recovery, offline update feed status, ProFTPD and logrotate fixes), with TranscendNAS as the product name on the lines geNASis renamed and in the fresh-install defaults (host name `transcendnas`). After the merge the TranscendRAID tests and geNASis's certificate identity and supporter tests pass, except one supporter test that fails the same way on geNASis's own tree. Lines mentioning TrueNAS: 480 before the merge, 282 after. |
| Web interface | transcendnas-webui#1 (the 0.2.0 actions and notices) and a fix to its two new tests. The Destroy Pool button was hidden while no TranscendRAID release had destroy, and is back now that the pinned TranscendRAID (0.2.0 beta 3) has it. Then geNASis 26.1.7.1 (TrueCommand, KMIP and vendor cloud and support removed, neutral Cloud Backup labels, manual updates without an online feed), with TranscendNAS as the product name and favicon. The 36 test suites the merge touches pass: 29 as merged, 6 of geNASis's own specs once they were aligned with its components, and the feedback review page after the link changes. The production web build passes. |
| Installer | geNASis 26.1.7.1, with TranscendNAS as the product name in the package and unit descriptions and the vendor fallback. The interactive administrator stays `truenas_admin` (see Open). |
| Build recipe | transcendnas-build#1 (the package keeps its TranscendRAID commit suffix) and a fix to its own consistency check. Then geNASis 26.1.7.1: version `26.1.7.1-TranscendNAS`, geNASis's midcli and zettarepl forks, the source lock pinning the merged middleware, web UI and installer, and TranscendRAID 0.2.0 beta 3 (`0.2.0~beta3+49b98ac1`, tag `v0.2.0-beta.3`), whose `destroy` command the middleware already calls as the engine parses it; beta 3 also starts and stops the pool's timers itself. The recipe's fork, contract, notice-boundary and 25.04 surface checks pass against the pinned sources; the fork check fails when a path is dropped from the lock. `make checkout` and `make verify` pass. |

## Open

- Remaining TrueNAS wording in middleware messages: 282 lines after geNASis 26.1.7.1, down from 480.
- Pool export: no released TranscendRAID engine has an export command yet. Destroy arrived with 0.2.0 beta 2
  and is in alpha 2.
- Rebuilding pool records after a reinstall that lost `/data`.
- Physical multi-disk hardware qualification.
- An update from an installed alpha 1 is untested. The updater accepted the alpha 2 image on a system that had been given alpha 1's version number, and no database migration lies between the two.
- A second release of the same geNASis version needs a counter in its version: a system refuses an update to the version it already runs.
- SMB on TranscendRAID pools: a named stream ends at 15,000 bytes, so a Mac file with a larger resource fork fails on a default share. It works on a share with alternate data streams switched off.
- Active Directory, apps, containers and the system dataset need a ZFS pool.
- While a TranscendRAID pool is missing, its empty mount folder stays, so a share of the pool's top shows an empty folder.
- The configuration backup does not hold the records of TranscendRAID pools (`/data/subsystems/transcendraid`). Copied back by hand, they bring a pool back after a new installation.
- The installer's warning before it erases a disk is longer than its box, as in geNASis: the last lines, with the question itself, show when scrolled with the arrow keys.
- With the serial console switched on (System > Advanced Settings), an installed system in a UEFI VM with QEMU's standard graphics card shows noise for the first 25 seconds after its boot menu, until the kernel's graphics driver takes over. Without the serial console, which is off after a normal installation, it does not.
- Two start messages without effect, left by plugins geNASis removed: `Failed to render mako:pykmip/pykmip.conf` and `Invalid alert source: 'JBOFTearDownFailure'`.
- Alpha 1 and alpha 2 can take a disk with files on it for an empty one when a TranscendRAID pool is created, a disk added or a drive replaced, and overwrite it, although "Erase existing partition tables and signatures" is not selected. Make sure that a new disk holds nothing you need. TranscendRAID refuses a disk only if Linux recognizes a file system or a RAID on it. In a virtual machine, alpha 2 overwrote all files on a disk that had belonged to a ZFS pool before it was formatted with ext4; on an encrypted disk, and on an encrypted partition, without a mark that Linux knows (VeraCrypt leaves none); on a disk that was partitioned with sectors of 4096 bytes, as in some USB cases, and attached with sectors of 512; on a disk whose first sector had been overwritten; and on a disk about which the system had noted nothing, as when it does not answer at first. Alpha 1 was not tested; its source code checks a new disk in the same way. The next image looks at the disk itself and takes only an empty one. It then asks for that choice also when a disk was removed from a pool or replaced, because the old partition table is still on it. `transcendraid init`, `add` and `replace`, started by hand in a shell, do not look at the disk in this way.
- A full wipe (Storage > Disks) leaves the end of a disk that is not a whole number of MiB long, where the copy of the partition table is: 856 KiB on a 4 TB disk of the usual size. This comes from geNASis. The next image wipes the end as well.
- If more disks of a TranscendRAID pool drop out at once than the pool can do without, and they are attached again while the system runs, alpha 2 can make the pool impossible to start. A loose cable, a controller or an enclosure can cause this. The limit is one disk, or two with double redundancy. Switch the system off before you attach the disks, and do not erase or replace any of them, even if an alert says so. Judging by its source code, alpha 1 does not have this fault.
  - What happens: a zone to which data was being written at that moment cannot take the disks back before it is started anew. Alpha 2 hands them to it all the same, and they lose their places in the zone. In a virtual machine, three of three pools that were being written to did not start after that ("zone N has no usable array"), neither with alpha 2 nor with TranscendRAID 0.2.0 beta 4. The files were still on the disks: all three pools could be put together by hand, and every file was whole. No version does that by itself yet, so leave the disks as they are.
  - If the system is switched off first, the disks keep their places. Alpha 2 does not start such a pool either, because it contains TranscendRAID 0.2.0 beta 3. [Beta 4](https://github.com/P1R4N351/transcend-raid/releases/tag/v0.2.0-beta.4) started seven of seven in a virtual machine. No TranscendNAS image contains it yet.
  - If the pool had already been running without a disk when the next one dropped out, single files can be damaged: some that were written last, or older ones beside them. Every RAID 5 or 6 without a journal has this gap. In these tests, two of five such pools had one damaged file each. Run a scrub once the pool is back. If it finds damage, the kernel log names the files (`dmesg`, lines with "checksum error").
  - The next image gives a stopped zone only those disks back that have missed nothing in it, says that the pool has stopped, and starts no repair until the restart. A pool to which nothing was being written then starts again. Another one needs TranscendRAID 0.2.0 beta 4.
- Alpha 1 and alpha 2 take a name of up to 32 characters for a new TranscendRAID pool, which is too long for the names of its arrays. Use at most 24. In a virtual machine, alpha 2 did not create a pool with a name of 32 or 30 characters, and had written the partition tables of its disks before it stopped. A pool with a name of 29 characters was created and took another disk, but did not start again once it had been stopped. The same happened with 28 characters and 16 zones; the limit there is ten. Alpha 1 was not tested; its source code allows the same names. The next image takes at most 24 for a new pool. Pools with longer names can still be managed. If one does not start, leave its disks as they are: TranscendRAID 0.2.0 beta 4 can start it. In a virtual machine with Debian 13, a test build of it started five of five pools that beta 3 had made, two with 28 characters and 16 zones and three with 29 characters, and every file was there after each of two restarts. One thing it cannot do: a pool with 29 characters has room for ten zones, and when an added disk needs more, beta 3 stops in the middle of adding it. Beta 4 cannot finish that either. The pool starts with every file, but its health check goes on reporting the unfinished change.
- On ZFS pools, a clone of a file can hold data that the file no longer has, and it can damage the pool for good. This happens when a part of the file was freed, by truncating it or punching a hole, and the file is cloned before that has reached the pool. `cp` and other programs clone files where they can.
  - Old data: in a virtual machine with alpha 2, 8 of 8 clones made at once held old data, and 2 of 2 made 15 seconds later did not.
  - Damage: not tried with alpha 2. In a virtual machine with OpenZFS 2.4.4, which has the same fault, it came in both of two tries. Files were cloned beside heavy writing, other files took the freed places, and when those files and then the clone were deleted, ZFS stopped ("adding segment ... overlapping with existing one"). The space map, the pool's record of its free space, stayed damaged. A scrub of a pool with such a clone stopped ZFS, too. About 1 in 1,000 of the clones with old data was of this kind (3 of 3,049). `zdb -b POOL`, which only reads, showed the damage: it printed lines with "block claim error" or broke off. Like geNASis, TranscendNAS is set to restart the computer when ZFS stops.
  - What helps: `zfs_bclone_enabled` set to `0` (System > Advanced Settings > Sysctl, type ZFS). With it there were no wrong copies with alpha 2, and no wrong copies and no damage with OpenZFS 2.4.4 (17,534 clones refused). The setting prevents new damage but repairs none.
  - The fault is in OpenZFS 2.3.9, which geNASis 26.1 and both alphas are built with; alpha 1 was not tested. It is fixed in 2.3.10 ([openzfs/zfs#18853](https://github.com/openzfs/zfs/pull/18853)). The next image has that setting until its ZFS source contains the fix.
- If another drive is lost while a disk is being added or replaced, the pool stays up, degraded, but TranscendRAID 0.2.0 beta 3 can finish neither that operation nor the repair until the lost drive is back. Then "Re-protect" finishes both. Until then an alert may say that data on a missing zone is unavailable; that zone has been emptied for the operation.
- After a power failure, a pool with parity that is started without one of its drives ("Assemble Without Missing Drive") can have damaged blocks in old files that lie beside the ones being written at that moment. Every RAID 5 or 6 without a journal has this gap. Run a scrub afterwards. If it finds damage, the kernel log names the files (`dmesg`, lines with "checksum error").
- If a pool cannot start after a power failure because disks are missing, attach them and use "Assemble and Mount" while the system still runs. If the system is restarted with all disks back instead, the two copies in a mirrored zone may differ where data was being written when the power failed, and nothing reports it. Only files without checksums (`chattr +C`) can then read differently from one time to the next. If "Assemble Without Missing Drive" had been tried and failed before that restart, the parity of a zone may be wrong in such places too, and old files beside them can come out damaged when another disk is lost later. After such a restart, have all zones of the pool made consistent. It runs in the background and reads all disks in full. In a root shell, with the name of the pool for `POOL`:

  ```bash
  for zone in /dev/md/POOL_z*; do
    echo repair > /sys/block/$(basename $(readlink -e $zone))/md/sync_action
  done
  ```
- TranscendRAID 0.2.0 beta 3 has faults that its own tests have found since, in virtual machines and in a simulator, and that 0.2.0 beta 4 repairs. No file was lost through any of these:
  - An add, a replacement or a removal can stop for good when another drive or the new one fails while it runs, or when it is cut off more than once. The files stay readable; the way out is to copy them to another pool.
  - A pool with double redundancy that is nearly full can refuse a further drive of the same size, or a larger one in place of another ("Can only convert a 2-device array to RAID5"). With more space free than one zone holds this does not happen.
  - The removal of a large drive gets stuck in a pool with one small drive and two about eight times as large.
  - A removal that a power failure cut off can be given up without a message. The drive is still listed then: remove it again.
  - A drive that was replaced or lost and is attached again can block an operation that was cut off, or keep the pool from starting. Detach it and restart.
- What TranscendRAID 0.2.0 beta 3 does not notice: an old copy of a drive in place of the drive itself (a clone, or a virtual disk put back to a snapshot), with which the pool starts, is called protected, and has unreadable files; and a start with other disks than before while a replacement is unfinished, which can bring back the replaced drive's old state. 0.2.0 beta 4 refuses the second. It refuses an old copy if that is more than five minutes behind the pool's last write and the computer's clock was right; a newer one can still be taken for the drive. So never put a copy in place of its drive if the pool was started again since the copy was made, and let a replacement finish first. In a simulation, beta 3 also started a zone from an outdated drive without a message. Three things had to come together: a drive had dropped out of the pool, the power failed while files were being written without it, and while the pool was started again, that drive and another one exchanged their names (such as `sdb` and `sdc`) at one certain moment. This happened in 6 of 237 simulated starts with exchanged names and was not tried on a machine. Beta 4 looks at the drives once more right before that moment.
- While `transcendraid`, started by hand in a shell, changes a pool, do not plug in or unplug a disk: if a drive of the pool drops out then, another disk can get its name and be overwritten. Operations started in the web interface or through the API are protected. The check that TranscendRAID runs by itself every five minutes, and that repairs a pool after the loss of a drive, looks at the identity of each drive and keeps it open until it has written to it, so it cannot write to another disk either. Only moments are left open there: when it takes a partition back into a zone, and when it finishes an interrupted removal in a pool that has also lost a drive. Yet another drive would have to drop out at that very moment, and a disk from outside the pool get its name.
- A disk that is unplugged and plugged in again while the system runs is taken back within a minute. If TranscendRAID's five-minute check comes first, the pool protects itself on the other disks instead. Then remove the drive on the TranscendRAID page if it is listed as failed, and add its disk again. If more disks are gone than the pool can do without, switch the system off before you plug them in (see the entry on disks that drop out at once).
- A disk that was in use without the other disks of its pool is not taken back, because each side then holds writes that the other lacks. The pool goes on with the side that has seen more changes, and its alert names the disk that is left out. This was tested with pools of two disks; for larger pools only the choice of the side is tested, without real disks. A disk that turns up in the few seconds in which its pool is being mounted is not checked. Replace the drive with another disk. Without another disk, clear the refused disk and have it copied anew from the others; what was written on that disk alone is lost. In a root shell, with the name of the pool for `POOL` and that of the disk for `sdX` (`lsblk -o NAME,SERIAL`; for an NVMe disk with a `p` behind it, as in `nvme0n1p`). The last but one line waits until everything is copied:

  ```bash
  systemctl stop transcendraid-monitor@POOL.timer
  for part in /dev/sdX[0-9]*; do
    uuid=$(mdadm --examine --export $part | sed -n 's/^MD_UUID=//p')
    array=$(readlink -e /dev/disk/by-id/md-uuid-$uuid) &&
      mdadm --zero-superblock $part && mdadm $array --add $part
  done
  mdadm --wait /dev/md/POOL_z*
  systemctl start transcendraid-monitor@POOL.timer
  ```
- An old ZFS pool with the name of a TranscendRAID pool can only be imported under another name, and the web interface has no field for that: `midclt call -j pool.import_pool '{"guid": "GUID", "name": "NEW-NAME"}'` in a shell.
- A ZFS pool that was created seconds before can refuse to be deleted as busy, because the system has just put its own data on it. The second try works.
- When a whole TranscendRAID pool is shared, the web interface shows the advice to create a dataset, which needs ZFS. "Create Dataset" in the forms for shares answers "Parent dataset POOL not found" there: make a folder in the pool instead.
- The drive table of a pool keeps a row for every drive ever removed.
- Two units still name TrueNAS in their descriptions: `tnaudit.service`, shown while the system starts, and `ix-boot-core.service`.
- The TranscendRAID pages are in English only; their texts are not in the web interface's language files.
- TranscendRAID pools are on a page of their own; the Storage and Datasets pages list ZFS only. After saving the permissions of a TranscendRAID pool the web interface still goes to the Datasets page.
- The permissions of a TranscendRAID pool have no button of their own. The web interface offers them when an SMB share is saved whose folder has no ACL yet, and behind the shield button of a share of a folder in the pool; for a share of the pool's top that button stays grey, as for a ZFS pool. The address `/ui/datasets/acl/edit?path=/mnt/POOL` opens the editor in every case.
- Signing in to Gmail or Outlook for e-mail, and to a provider for Cloud Sync, goes through iXsystems's server at www.truenas.com, as in geNASis.
- No alert says that a TranscendRAID pool is nearly full; the alerts at 85, 90 and 95 % cover ZFS pools only.
- A pool with dual redundancy that loses two disks one after the other takes back the second one only if it returns first or together with the other.
- The interactive administrator account is `truenas_admin`. geNASis 26.1.7.1 offers `genasis_admin`, but its
  middleware still pre-creates only `/home/truenas_admin`, accepts only `root` or `truenas_admin` when the web UI
  sets up the administrator, and its administrator account alert covers only `root`, `admin` and
  `truenas_admin`. A `transcendnas_admin` needs those changes too.
- geNASis's branding preflight and ISO branding audit do not gate TranscendNAS builds: their rules match
  geNASis's exact source and image bytes. TranscendNAS needs rules of its own first.
- Incus is Debian's package, whose OS detection names the host "TrueNAS Scale". geNASis builds its own with
  that name changed to "geNASis" (`scripts/incus/170-genasis-os-identity.patch`).
- TranscendRAID strings are not in the web UI's locale files, as in alpha 1, so they show in English.
- One of geNASis's own tests, `test_revocation_survives_clock_rollback_restart_and_restore`, fails on geNASis's
  26.1.7.1 tree: it asserts an attribute the supporter service class does not expose.
