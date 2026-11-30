# PRD — Spatial Capture

**Status:** Draft
**Platform:** Native iOS
**Target device:** iPhone 18 Pro
**Deployment:** Personal device
**Operating cost:** $0
**Primary capability:** Continuous LiDAR-based spatial reconstruction

## Problem Statement

I want to create accurate, measurable digital representations of physical environments without manually measuring every surface, taking individual photographs or drawing floor plans.

I want to walk through an environment with my iPhone, continuously capturing its geometry, dimensions, elevations, colours and spatial relationships.

My initial use case is landscaping my backyard. I want to provide the captured environment to an AI agent that can understand the available space and collaborate with me on designing improvements based on actual physical constraints.

This capability should eventually extend to interior design, furniture placement, renovations and whole-house planning.

Existing scanning applications may restrict exports, require subscriptions or produce proprietary representations that are difficult to integrate into custom agent workflows.

I want full ownership of the application, captured data and processing pipeline.

## Solution

Build a native iOS application that uses LiDAR and SLAM-based world tracking to continuously reconstruct physical environments as the user walks through them.

The application will provide a complete capture workflow:

1. Create or select a project.
2. Start a spatial recording.
3. Walk around the environment.
4. Observe the reconstructed geometry in real time.
5. Identify areas requiring additional scanning.
6. Finish and review the recording.
7. Inspect the environment in 3D.
8. Measure distances, dimensions and elevations.
9. Export a self-contained spatial dataset.

The application will preserve both the reconstructed geometry and the underlying captured observations, allowing external applications and agents to reprocess the environment without requiring another physical scan.

The application must operate offline, without accounts, subscriptions, external APIs or cloud infrastructure.

## User Stories

### Project Management

1. As a user, I want to create named projects so that I can organise scans of different environments.
2. As a user, I want to associate multiple scans with a project so that I can capture different areas of my property.
3. As a user, I want to rename projects and scans so that I can identify them easily.
4. As a user, I want to reopen previous scans so that I can inspect environments without scanning them again.
5. As a user, I want to duplicate a scan so that I can preserve the original capture.
6. As a user, I want to delete scans and projects so that I can manage device storage.
7. As a user, I want to see capture dates, durations and storage requirements so that I can manage my recordings.

### Spatial Capture

8. As a user, I want to start scanning with a single action so that capturing an environment is as simple as recording a video.
9. As a user, I want continuous LiDAR capture while walking so that I do not need to take individual photographs.
10. As a user, I want camera images and depth observations captured together so that reconstructed geometry can be associated with visual information.
11. As a user, I want camera positions and orientations recorded so that observations can be reconstructed in a shared coordinate system.
12. As a user, I want to capture indoor and outdoor environments so that the application is not restricted to rooms.
13. As a user, I want to capture terrain and elevation changes so that the resulting model represents uneven ground.
14. As a user, I want to walk around objects and capture multiple sides so that their geometry is reconstructed more completely.
15. As a user, I want previously captured areas to remain visible as I move so that I can understand scanning progress.
16. As a user, I want to revisit areas during a recording so that additional observations can improve coverage.
17. As a user, I want to pause and resume recording so that I can temporarily stop capturing data.
18. As a user, I want interrupted sessions to preserve recoverable observations so that I do not lose an entire recording.
19. As a user, I want to finish recording explicitly so that the application can finalise and persist the reconstructed environment.

### Live Scanning Experience

20. As a user, I want to see the live camera feed so that I can navigate the physical environment.
21. As a user, I want reconstructed geometry overlaid on the camera feed so that I can see what has been captured.
22. As a user, I want to switch between camera, mesh and point-cloud views so that I can inspect different representations.
23. As a user, I want visual indicators of observed areas so that I can identify gaps.
24. As a user, I want warnings when tracking quality deteriorates so that I can correct my scanning technique.
25. As a user, I want warnings when moving too quickly so that I can improve reconstruction quality.
26. As a user, I want guidance when surfaces are outside useful scanning range so that I can move closer.
27. As a user, I want to distinguish low-confidence geometry from reliable observations so that I understand the limitations of the scan.
28. As a user, I want to see elapsed time and storage consumption during recording.
29. As a user, I want warnings when device temperature, battery or storage threatens the recording.

### Spatial Reconstruction

30. As a user, I want a continuous three-dimensional representation of the scanned environment.
31. As a user, I want a point cloud representing observed surfaces.
32. As a user, I want a triangle mesh representing reconstructed physical geometry.
33. As a user, I want reconstructed points associated with observed colours so that surfaces are recognisable.
34. As a user, I want all geometry expressed in metres so that measurements have real-world meaning.
35. As a user, I want gravity-aligned geometry so that vertical dimensions and elevation changes are meaningful.
36. As a user, I want unknown or unobserved surfaces distinguished from measured surfaces so that the application does not invent geometry.
37. As a user, I want repeated observations consolidated so that the reconstructed environment remains manageable.
38. As a user, I want to preserve the original observations so that future processing improvements can be applied without rescanning.

### Scan Inspection and Measurements

39. As a user, I want to rotate, pan and zoom around the completed 3D model.
40. As a user, I want to inspect the environment from a top-down perspective.
41. As a user, I want to switch between point-cloud and mesh representations.
42. As a user, I want to select two points and measure the distance between them.
43. As a user, I want to measure horizontal distances independently of elevation.
44. As a user, I want to measure vertical distances so that I can understand object heights and terrain differences.
45. As a user, I want to select a polygon and calculate its projected area so that I can estimate landscaping materials.
46. As a user, I want to measure terrain slopes so that I can identify elevation constraints.
47. As a user, I want to enter independently verified reference measurements so that I can evaluate scan accuracy.
48. As a user, I want to save measurements with meaningful names so that they can be included in exported data.

### Spatial Annotations

49. As a user, I want to mark objects and locations within the reconstructed environment.
50. As a user, I want to assign labels such as tree, fence, wall, door, patio and garden bed.
51. As a user, I want to define spatial boundaries using polygons so that external agents can understand usable areas.
52. As a user, I want to associate notes with spatial entities.
53. As a user, I want to mark objects that must be preserved so that future design agents respect existing constraints.
54. As a user, I want to specify a north direction so that downstream applications can reason about orientation.

### Export and Interoperability

55. As a user, I want to export point clouds using an open format.
56. As a user, I want to export reconstructed meshes using an interoperable format.
57. As a user, I want to export camera observations, depth maps and camera poses so that external tools can reprocess recordings.
58. As a user, I want spatial annotations and measurements exported as structured JSON so that agents can interpret them.
59. As a user, I want a scaled top-down representation so that agents can inspect the environment without loading the entire 3D model.
60. As a user, I want all exported representations to share a documented coordinate system.
61. As a user, I want exports to include capture quality and tracking limitations.
62. As a user, I want a self-contained export package so that I can transfer the complete environment to my Mac.
63. As a user, I want to transfer exports through AirDrop or the iOS Files application without an external server.
64. As a user, I want to choose between a lightweight geometry export and a complete recording export so that I can manage file sizes.

### Privacy, Reliability and Cost

65. As a user, I want all capture and reconstruction to operate offline.
66. As a user, I want all recorded environments stored locally.
67. As a user, I want no mandatory account registration.
68. As a user, I want unrestricted access to every application capability without subscriptions.
69. As a user, I want no proprietary export restrictions.
70. As a user, I want the application to recover gracefully from tracking failures, interruptions and storage errors.
71. As a developer, I want to build and deploy the application from my Mac without mandatory paid development services.
72. As a developer, I want captured datasets to remain accessible independently of the application's lifecycle.

## Implementation Decisions

### Technology

| Component | Technology |
|---|---|
| Application | Native Swift |
| User interface | SwiftUI |
| Spatial tracking | ARKit world tracking |
| Depth capture | ARKit scene depth |
| Scene reconstruction | ARKit mesh reconstruction |
| AR visualisation | RealityKit |
| Geometry processing | Swift, SIMD, Accelerate |
| GPU processing | Metal, where necessary |
| Image processing | Core Image |
| Persistence | Local filesystem |
| Metadata | Codable / JSON |
| Testing | Swift Testing / XCTest |
| Development | Xcode |
| Deployment | Apple Personal Team |

Prefer native Apple frameworks and avoid third-party dependencies unless they provide substantial value and have compatible licences.

Do not implement a custom SLAM engine. Use ARKit's world tracking and scene reconstruction capabilities.

### Architecture

The application should be divided into modules with small, stable interfaces that encapsulate their internal complexity.

#### 1. Spatial Capture Engine

Responsible for:

- ARKit session lifecycle.
- Camera observations.
- Depth maps and confidence maps.
- Camera intrinsics and transforms.
- Mesh anchor updates.
- Tracking state.
- Timestamp synchronisation.

Expose a consistent stream of spatial observations independently of the user interface.

#### 2. Recording Engine

Responsible for:

- Recording lifecycle.
- Observation selection and sampling.
- Incremental persistence.
- Bounded memory consumption.
- Storage management.
- Interruption recovery.
- Recording finalisation.

Recording observations must not block the live capture experience.

#### 3. Reconstruction Engine

Responsible for:

- Consolidating mesh anchor updates.
- Transforming geometry into a common coordinate system.
- Generating point clouds from depth observations.
- Associating colours with spatial points.
- Consolidating redundant observations.
- Preserving measured geometry.
- Producing exportable meshes.

ARKit reconstruction is the initial geometric foundation. Additional processing must be replaceable without changing the capture interface.

#### 4. Scan Quality Engine

Responsible for:

- Tracking quality evaluation.
- Depth confidence evaluation.
- Approximate coverage estimation.
- Motion warnings.
- Identification of poorly observed regions.
- Recording quality summaries.

Coverage is an estimate of observed surfaces, not a guarantee that the entire physical environment has been captured.

#### 5. Spatial Geometry Engine

Responsible for:

- Distance calculations.
- Horizontal and vertical measurements.
- Area calculations.
- Elevation calculations.
- Terrain slope calculations.
- Coordinate transformations.
- Bounding geometry.
- Reference measurement comparisons.

Geometry calculations must be deterministic and independent of ARKit and the user interface.

#### 6. Spatial Annotation Engine

Responsible for:

- Named points.
- Object annotations.
- Spatial boundaries.
- User-defined constraints.
- Saved measurements.
- Spatial relationships.

Annotations must remain associated with the captured coordinate system.

#### 7. Spatial Viewer

Responsible for:

- Live reconstruction visualisation.
- Completed scan inspection.
- Point-cloud rendering.
- Mesh rendering.
- Camera navigation.
- Top-down views.
- Measurement interactions.
- Annotation interactions.

#### 8. Project Repository

Responsible for:

- Project management.
- Scan management.
- Metadata persistence.
- Recording recovery.
- Schema versioning.
- Data integrity.

The storage format must be independent of proprietary application databases.

#### 9. Export Engine

Responsible for producing portable spatial datasets that external applications can interpret without requiring the iOS application.

The export engine must not depend on the user interface.

### Domain Model

| Entity | Responsibility |
|---|---|
| Project | Collection of related scans |
| Scan | Captured representation of an environment |
| Recording | Time-ordered spatial observations |
| Observation | Synchronised camera, depth and pose data |
| Camera Pose | Position and orientation |
| Depth Map | Per-pixel depth information |
| Point Cloud | Collection of spatial points |
| Mesh | Reconstructed surface geometry |
| Spatial Entity | Identified physical object or region |
| Measurement | Calculated or manually verified dimension |
| Annotation | User-provided spatial information |
| Quality Report | Capture confidence and limitations |
| Export Package | Portable representation of a scan |

### Spatial Data Contract

All spatial outputs must use:

- Metres as the unit of measurement.
- A documented right-handed coordinate system.
- Gravity-aligned vertical coordinates.
- A consistent origin within each scan.
- Explicit transformations between coordinate systems.
- Stable entity identifiers.
- Versioned metadata schemas.
- Explicit representation of unknown values.

Individual scans have independent coordinate systems unless explicitly registered together.

Measured, estimated and manually supplied information must be distinguishable.

### Export Contract

| Output | Format | Purpose |
|---|---|---|
| Manifest | JSON | Dataset metadata and coordinate conventions |
| Point cloud | Binary PLY | Coloured spatial observations |
| Mesh | OBJ | Reconstructed surface geometry |
| Camera observations | JPEG | Visual information |
| Depth observations | Lossless binary | Depth reconstruction |
| Confidence maps | Binary or PNG | Depth confidence |
| Camera poses | JSONL | Time-ordered camera transforms |
| Calibration | JSON | Camera intrinsics and image dimensions |
| Spatial entities | JSON | Identified objects and regions |
| Measurements | JSON | Dimensions and verified references |
| Top-down plan | SVG / PNG | Scaled spatial representation |
| Quality report | JSON | Tracking and capture limitations |

The complete export must preserve sufficient metadata to interpret depth observations, camera calibration and coordinate transformations.

The application should also provide a lightweight export containing only the processed geometry, measurements, annotations and metadata.

No proprietary formats may be required to consume exported data.

### Example Export Structure

    backyard-scan/
    ├── manifest.json
    ├── geometry/
    │   ├── point-cloud.ply
    │   └── mesh.obj
    ├── observations/
    │   ├── rgb/
    │   ├── depth/
    │   ├── confidence/
    │   ├── poses.jsonl
    │   └── calibration.json
    ├── spatial/
    │   ├── entities.json
    │   ├── measurements.json
    │   └── annotations.json
    ├── views/
    │   ├── top-down.svg
    │   └── top-down.png
    └── quality/
        └── report.json

### Performance and Quality Requirements

Initial engineering targets, subject to validation on the target device:

- Live scanning should remain responsive, targeting at least 30 FPS for the preview.
- Support continuous recordings of at least 15 minutes under suitable device conditions.
- Recordings must be persisted incrementally.
- Memory consumption must not grow without bounds during recording.
- Recording frequency must be adjustable to balance quality and storage.
- Processing must not require dedicated desktop GPUs.
- Capture quality must not be silently reduced.
- The application should target measurement errors within 3 cm over a 2-metre reference distance under favourable conditions.
- Larger outdoor scans must be evaluated separately for accumulated tracking drift.
- Measurement uncertainty and incomplete coverage must be communicated.

Accuracy targets are acceptance goals, not guaranteed hardware specifications.

### Privacy

- No external network communication is required during normal operation.
- No remote analytics or telemetry.
- No external AI services.
- No mandatory application backend.
- No mandatory cloud storage.
- Physical environment data remains under the user's control.

### Observability

Observability must be incorporated into the application from the beginning.

Use Apple's unified logging facilities and locally exportable diagnostic information.

Capture diagnostics for:

- Session lifecycle.
- Tracking state transitions.
- Observation frequency.
- Dropped observations.
- Mesh reconstruction updates.
- Processing duration.
- Memory pressure.
- Storage consumption.
- Thermal state.
- Export failures.

Diagnostics must not include captured camera images or private spatial data by default.

## Testing Decisions

Tests should verify observable behaviour and public module contracts rather than private implementation details.

Prefer testing through the highest practical architectural boundary. Avoid excessive mocking of internal components.

### Recording Replay

The primary testing seam will be a replayable stream of recorded spatial observations.

The same processing interfaces should accept live ARKit observations and previously recorded datasets.

This allows reconstruction, measurements, annotations and exports to be tested on the Mac without requiring a new physical scan for every test.

### Modules to Test

| Module | Testing approach |
|---|---|
| Spatial Capture Engine | Physical-device integration tests |
| Recording Engine | Recording lifecycle and replay tests |
| Reconstruction Engine | Known geometry and recorded datasets |
| Scan Quality Engine | Known confidence and tracking scenarios |
| Spatial Geometry Engine | Deterministic geometry tests |
| Spatial Annotation Engine | Spatial consistency tests |
| Project Repository | Persistence and recovery tests |
| Export Engine | Schema, round-trip and interoperability tests |
| Spatial Viewer | UI and physical-device acceptance tests |

### Acceptance Scenarios

The application must be validated against:

1. A rectangular room with independently measured dimensions.
2. A room containing furniture and partially occluded surfaces.
3. An outdoor patio with known dimensions.
4. A backyard containing trees, fences and uneven terrain.
5. A closed walking loop to evaluate accumulated tracking drift.
6. A recording interrupted by application backgrounding.
7. A recording experiencing degraded tracking.
8. A recording encountering insufficient storage.
9. An extended recording to evaluate memory and thermal behaviour.
10. An exported dataset loaded by an independent spatial processing tool.

### Definition of Success

The first usable release is complete when the user can:

- Install the application on the target iPhone.
- Create a backyard project.
- Walk continuously around the backyard while recording.
- Observe live reconstructed geometry.
- Finish and save the scan.
- Reopen and inspect the environment.
- Measure distances and elevations.
- Annotate existing physical objects.
- Export a complete spatial dataset.
- Open and process the exported dataset independently on a Mac.
- Complete the entire workflow without paid services or internet connectivity during normal application use.

## Out of Scope

- Custom SLAM implementation.
- Gaussian Splatting.
- NeRF reconstruction.
- Photogrammetry-only capture.
- Photorealistic texture reconstruction.
- AI-powered automatic object recognition.
- Landscape design generation.
- Interior design generation.
- MCP server implementation.
- LLM integration within the iOS application.
- Cloud synchronisation.
- Multi-user collaboration.
- Automatic registration of independent scans.
- Survey-grade measurement guarantees.
- Automatic legal property boundary detection.
- Detection of underground infrastructure.
- App Store distribution.
- Android support.
- Paid services and subscriptions.

These capabilities may be introduced through subsequent PRDs without changing the application's fundamental role as a spatial capture system.

## Further Notes

### Delivery Strategy

Follow a tracer-bullet approach using incremental vertical slices.

Do not implement all architectural modules independently before integrating them.

Each slice should produce a working, demonstrable application.

#### Slice 0 — Technical Feasibility

- Verify Mac hardware and macOS compatibility.
- Verify Xcode compatibility with the target iPhone and iOS version.
- Verify free Apple Personal Team provisioning.
- Deploy a minimal native iOS application.
- Verify ARKit world tracking support.
- Verify LiDAR scene depth support.
- Verify scene reconstruction support.

Exit criteria:

A minimal application runs on the target iPhone and successfully receives LiDAR depth observations and camera poses.

#### Slice 1 — First Scan

- Start and stop an ARKit session.
- Display the live camera feed.
- Enable world tracking.
- Enable LiDAR scene reconstruction.
- Display the reconstructed mesh in real time.

Exit criteria:

The user can walk around the backyard and observe its geometry being reconstructed continuously.

#### Slice 2 — Persistent Scan

- Create projects.
- Save reconstructed geometry.
- Persist scan metadata.
- Reopen previous scans.
- Inspect saved geometry in 3D.

Exit criteria:

A completed scan remains accessible after closing and reopening the application.

#### Slice 3 — Portable Scan

- Export point clouds as PLY.
- Export meshes as OBJ.
- Export coordinate system metadata.
- Transfer files through AirDrop or Files.
- Validate exports using independent software.

Exit criteria:

The user can open the reconstructed environment on the Mac without using the iOS application.

#### Slice 4 — Complete Spatial Recording

- Capture RGB observations.
- Capture depth maps.
- Capture confidence maps.
- Capture camera poses.
- Capture camera intrinsics.
- Synchronise observations.
- Persist observations incrementally.
- Implement recording replay.

Exit criteria:

The exported dataset contains sufficient information to independently reprocess captured spatial observations.

#### Slice 5 — Reliable Scanning

- Tracking quality indicators.
- Coverage estimation.
- Low-confidence surface indicators.
- Motion warnings.
- Storage warnings.
- Thermal monitoring.
- Interruption recovery.
- Capture quality reports.

Exit criteria:

The application communicates capture limitations and preserves recoverable data when interruptions occur.

#### Slice 6 — Measurable Space

- Point-to-point measurements.
- Horizontal distances.
- Vertical distances.
- Polygon areas.
- Elevation differences.
- Terrain slopes.
- Reference measurement validation.

Exit criteria:

The user can measure the captured environment and compare results against independently verified physical dimensions.

#### Slice 7 — Agent-Ready Dataset

- Spatial annotations.
- Named entities.
- Spatial boundaries.
- User-defined constraints.
- Top-down representations.
- Complete export packages.
- Lightweight export packages.
- Versioned spatial data contracts.

Exit criteria:

An external application or agent can consume the exported spatial dataset, understand its coordinate conventions and perform deterministic spatial calculations.

### Constraints and Risks

#### Development Hardware

The application will be developed on an existing older Mac.

The exact Mac model, supported macOS version and compatible Xcode version must be established before implementation.

Compatibility with the target iPhone and its installed iOS version is a potential blocker.

#### Free Deployment

The application must not require a paid Apple Developer Program membership.

Use free Apple Personal Team provisioning for installation on the user's personal device.

Free provisioning profiles generally expire after seven days and require the application to be re-signed.

The application must not rely on paid signing services or unsupported installation workarounds.

#### Hardware Limitations

Smartphone LiDAR has limitations involving:

- Effective sensing range.
- Reflective surfaces.
- Transparent surfaces.
- Moving vegetation.
- Direct sunlight.
- Occluded geometry.
- Accumulated tracking drift.
- Device temperature.
- Battery consumption.

The application must communicate these limitations rather than presenting reconstructed geometry as perfectly accurate.

#### Data Preservation

The original spatial observations are valuable assets.

Processed geometry must not be treated as a replacement for the original observations.

Application updates, reconstruction improvements and schema changes should preserve access to previously captured datasets.

#### Decisions Requiring Validation

The following are initial implementation decisions rather than confirmed user requirements:

- Native Swift instead of a cross-platform framework.
- On-device processing instead of desktop or cloud processing.
- Manual spatial annotations in the initial release.
- Binary PLY and OBJ as the initial geometry export formats.
- A 3 cm measurement accuracy target over a 2-metre reference distance.
- A minimum continuous recording target of 15 minutes.
- A modular architecture with independently testable interfaces.

These decisions should be validated through the initial vertical slices and revised when empirical evidence justifies a change.

This is a greenfield PRD. It has not been validated against an existing repository or tested on the target hardware.

### Long-Term Vision

The application represents the ingestion layer of a larger spatial intelligence ecosystem.

Its responsibility is to capture, preserve, inspect and export physical environments accurately enough for downstream design and analysis.

The exported spatial dataset is the contract between the capture application and future systems.

Potential downstream applications include:

- AI-powered landscape planning.
- Interior design.
- Furniture placement.
- Property digital twins.
- Renovation planning.
- Material estimation.
- Spatial MCP tools.
- Web-based 3D visualisation.
- Physical environment change detection.
- Multi-room reconstruction.
- Whole-property spatial modelling.

The capture application must remain useful independently of these future capabilities.

The long-term objective is to transform physical environments into portable, measurable and machine-readable spatial context that humans and agents can collaboratively explore, analyse and modify.