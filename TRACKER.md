<!--
AI-NOTICE:Schema-Version=0.1
AI-NOTICE:License=AGPL-3.0-or-later
AI-NOTICE:Project=geNASis
AI-NOTICE:Repository=https://github.com/pi0n00r/genasis
-->

# geNASis release tracker

This is the public qualification record for Golden Gate. A checkmark records a
completed source or disposable-system test; it does not claim that every device
model or application has been tested.

| Release | Scope | Status |
| --- | --- | --- |
| [`26.0.0`](https://github.com/pi0n00r/genasis/releases/tag/26.0.0) | 25.04.2.6 source without the legacy NVIDIA extension | Experimental source release |
| [`26.0.1`](https://github.com/pi0n00r/genasis/releases/tag/26.0.1) | NVIDIA 580.173.02 open module build path | Experimental source release |
| [`26.0.2`](https://github.com/pi0n00r/genasis/releases/tag/26.0.2) | First installer; Linux 6.12.113, OpenZFS 2.3.9, Kubernetes migration cleanup | Source release; installer asset withdrawn |
| [`26.1.0`](https://github.com/pi0n00r/genasis/releases/tag/26.1.0) | Debian 13 operating-system base, NFS over RDMA | Golden Gate ISO installer and source release |
| [`26.2.0`](https://github.com/pi0n00r/genasis/releases/tag/26.2.0) | <em>Planet Forbidden</em> Edition | Golden Gate ISO installer (TBA) |

`26.0.3` is reserved for a necessary fix to the 26.0 line.

## 26.0.2 qualification

- [x] Pin and verify all 40 source revisions and the forked middleware, WebUI,
  and installer commits.
- [x] Build the production and debug kernel variants, OpenZFS, SCST, NVIDIA
  extension, update image, and installer ISO.
- [x] Install the ISO on a fresh disposable system and boot Linux 6.12.113 with
  matching OpenZFS 2.3.9 userspace and module versions.
- [x] Confirm the default install retains `StrictModes yes` and the explicit
  Optimize for Nextcloud selection sets `StrictModes no`. NFS defaults remain
  independent of that selection.
- [x] Create and read a dataset through the authenticated management API.
- [x] Import a disposable test pool into the official 25.04.2.6 system in
  read-only mode, with no unsupported active feature flags.
- [x] Perform an in-place upgrade from 25.04.2.6 on an isolated system.
  Confirm its configuration records, shares, tasks, and pool survive; the pool
  remains healthy and applications retain their stopped state.
- [x] Compare 44 pool feature GUIDs and states after the upgrade with a
  25.04.2.6 reference. No pool feature upgrade was invoked. The manual Upgrade
  Pool control remains in the source and management API.
- [x] Synchronize the Apps catalog, install a community application, and verify
  its running service responds.
- [x] Create, start, power off, and delete a disposable virtual machine.
- [x] Create, read, and delete a disposable certificate authority.
- [x] Create and remove an NFS export with snapshot exposure; toggle and
  restore directory-service authentication.
- [x] Verify the Certificate Authority and SED management controls remain
  visible in the WebUI.
- [ ] Qualify physical SED, GPU, IPMI, enclosure, and model-specific hardware
  behavior on supported appliances. These require hardware tests and are a
  `26.1.0` gate, not an ISO publication gate for `26.0.2`.

The installer image SHA-256 is
`9163befa06618fb3c5a9b53f7d11dad144cd40fe4c3e22f4eed55552603dbeba`.
The corresponding update image SHA-256 is
`8ca75071aa6b4cd9d8cb96cbc7f1a65d278a163e1109e0daa56e74bd4c8552ae`.
Published assets have their own `SHA256SUMS` file.

## 26.1.0 qualification

- [x] Rebase the operating-system packages and build dependencies on Debian 13
  without enabling pool feature flags beyond the 25.04.2.6 compatibility set.
- [x] Build the kernel, OpenZFS, SCST, and NVIDIA extension together; install
  and boot the ISO on a disposable system with OpenZFS 2.3.9.
- [x] Confirm the management UI responds, the certificate-authority API is
  present, and the Apps catalog lists available applications.
- [ ] Complete in-place upgrade and physical hardware qualification before
  claiming support for those paths.

The Netdata collector and role-gated reporting API remain available. The old
standalone Netdata portal is not restored because its former login method put
credentials in a URL.
