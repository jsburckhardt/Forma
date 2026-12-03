# Use the iPhone 16 Pro as the development and acceptance device

- Status: accepted
- Date: 20261201
- Source: docs/work/20261130-first-scan.md D8

## Context
The PRD targets the iPhone 18 Pro. Xcode 26.6 on the Intel build Mac cannot mount a developer disk image on it (iPhone19,2, chipID 33120): `kAMDMobileImageMounterPersonalizedBundleMissingVariantError`. Build, install and device registration for the free Personal Team all need that image. Only Xcode 27 ships the variant, and Xcode 27 runs only on Apple silicon. The iPhone 16 Pro (iPhone17,1) on the same iOS 27.2.1 mounts the image and runs Forma with LiDAR depth and mesh reconstruction.

## Decision
Develop on, and accept every slice on, the iPhone 16 Pro until an Apple-silicon Mac with Xcode 27 is available. Track iPhone 18 Pro deployment in #3.

## Consequences
- Acceptance criteria that name a device use the iPhone 16 Pro.
- Forma cannot run on the owner's daily iPhone 18 Pro; outdoor scans use the 16 Pro.
- When #3 is done, supersede this ADR and the toolchain ADR, and repeat on-device acceptance on the 18 Pro.

## Alternatives considered
- Buy an Apple-silicon Mac now: conflicts with the zero-cost constraint for the first slices.
- Copy the Xcode 27 disk image into Xcode 26.6: unsupported workaround forbidden by the PRD and fragile.
