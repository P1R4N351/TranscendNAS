<!--
AI-NOTICE:Schema-Version=0.1
AI-NOTICE:License=AGPL-3.0-or-later
AI-NOTICE:Project=geNASis
AI-NOTICE:Repository=https://github.com/pi0n00r/genasis
-->

# Golden Gate 26.1.2

Golden Gate 26.1.2 is a Community Edition bug-fix release. It corrects the Nextcloud rsync ACL handling introduced in 26.1.1. Scheduled rsync jobs no longer change a dataset's ACL policy. An operator with dataset-management permission can prepare an eligible destination when saving the task. Preparation is limited to the exact dataset path; child datasets require an explicit ACL review.

Download both ISO parts to the same directory, then join and verify them:

```sh
cat genasis-goldengate-26.1.2.iso.part00 genasis-goldengate-26.1.2.iso.part01 > genasis-goldengate-26.1.2.iso
grep "  genasis-goldengate-26.1.2.iso$" genasis-goldengate-26.1.2-SHA256SUMS.txt | sha256sum -c -
```

The assembled ISO is 2,302,744,576 bytes with SHA-256 `00eddfa7f5a74cb94235be82e839efd167e07ff32e72dbfe7240585db821e5b8`. Existing installations can use `genasis-goldengate-26.1.2.update`; its SHA-256 is `4e4e61b3eab69a0672405e5a62641f85bc9c58f89f8edbee8a543cd8052c80fa`. Checksums for all download assets are in `genasis-goldengate-26.1.2-SHA256SUMS.txt`.

geNASis is independent of iXsystems and the official TrueNAS project.
