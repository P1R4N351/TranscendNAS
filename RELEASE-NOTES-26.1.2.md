<!--
AI-NOTICE:Schema-Version=0.1
AI-NOTICE:License=AGPL-3.0-or-later
AI-NOTICE:Project=geNASis
AI-NOTICE:Repository=https://github.com/pi0n00r/genasis
-->

# Golden Gate 26.1.2 — draft release notes

Golden Gate 26.1.2 is a Community Edition bug-fix release. It corrects the Nextcloud rsync permission preparation introduced in 26.1.1: scheduled rsync jobs will no longer change a dataset's ACL policy. An operator with dataset-management permission can prepare an eligible destination when saving the rsync task. Automatic preparation is limited to an exact, canonical dataset path and does not change a dataset with child datasets; those layouts require an explicit ACL review.

The release contains no new capabilities. Installation and update downloads, checksums, and final acceptance results will be added when the corrected image is built and verified.

geNASis is independent of iXsystems and the official TrueNAS project.
