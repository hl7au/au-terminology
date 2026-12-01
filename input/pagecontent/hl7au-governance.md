This page describes how HL7 Australia governs terminology artefacts in the THO-AU implementation guide (IG).

### Terminology Artefact Registry

The [HL7 Australia Terminology Artefact Registry](https://confluence.hl7.org/spaces/HATXWG/pages/504660829/HL7+Australia+Terminology+Artefact+Registry) is maintained by the Terminology Work Group (TXWG) and provides a central register of terminology artefacts and their associated governance arrangements.

The registry supports the governance of terminology artefacts in THO-AU by recording information that identifies:

- The terminology artefact.
- The Work Group(s) that own the artefact.
- The Work Group responsible for stewardship of the artefact.
- Other Work Groups that are registered stakeholders.
- Dependencies on other terminology artefacts, where applicable.

The registry is used to identify the Work Groups that must be consulted when changes to a terminology artefact are requested and to determine the applicable consensus process, as described in [Requesting Changes](#requesting-changes).

The TXWG is responsible for maintaining the registry and ensuring that it reflects agreed governance arrangements, including the incorporation of new terminology artefacts, changes to ownership and stewardship, and the registration of stakeholders.

The registry is maintained independently of the THO-AU IG release cycle and may be updated between releases of THO-AU.

### Versioning

Terminology artefacts in THO-AU use artefact-level versioning. Each artefact is versioned independently of the THO-AU IG and other terminology artefacts.

Artefact versions follow a Semantic Versioning (SemVer)-like format of `x.y.z`, where `y` and `z` are always set to `0`. Versions are assigned as follows:

| Scenario | Versioning rule | Example |
| --- | --- | --- |
| New artefact | Assign an initial version of `1.0.0`. | `1.0.0` |
| Artefact migrating from another IG | Increment the `x` component of the existing version by 1 and set `y` and `z` to `0`. | `7.0.0` → `8.0.0` |
| Revision of an existing THO-AU artefact | Increment the `x` component by 1. | `1.0.0` → `2.0.0` |

### Canonical URI and OID Allocation

Canonical URIs and Object Identifiers (OIDs) for THO-AU terminology artefacts are allocated in accordance with the following rules.

#### Canonical URI allocation

Canonical URIs follow the pattern:

`http://terminology.hl7.org.au/<resource type>/<id>`

where:

- `<resource type>` is `CodeSystem`, `ValueSet`, or `ConceptMap`.
- `<id>` is the value of the resource's `id` element.

For artefacts migrating from another IG, the existing identifier is retained. For new artefacts, the identifier is agreed by the responsible Work Group(s) and the Terminology Work Group (TXWG). Additional rules for assigning identifiers may be developed as required.

#### OID allocation

The following rules apply to OID allocation:

- Artefacts migrating from other IGs retain their existing OIDs.
- A dedicated OID arc (`TBD`) is allocated to THO-AU, with a separate sub-arc for each type of terminology artefact.
- New THO-AU terminology artefacts are assigned an OID under the appropriate THO-AU sub-arc.

The following sub-arcs are proposed:

| Terminology artefact type | OID sub-arc | OID allocation pattern |
| --- | --- | --- |
| CodeSystem | `TBD.1` | `TBD.1.<n>` |
| ValueSet | `TBD.2` | `TBD.2.<n>` |
| ConceptMap | `TBD.3` | `TBD.3.<n>` |

In these patterns, `TBD` represents the dedicated THO-AU OID arc and `<n>` represents a unique numeric identifier allocated within the relevant sub-arc.

<div class="stu-note" markdown="1">
**Note:** The dedicated THO-AU OID arc and its sub-arcs will be finalised prior to publication of version 1.0.0 of THO-AU. The OID patterns above are provisional and are not valid OIDs until the root arc has been assigned.
</div>

### Incorporating Resources from Other Implementation Guides

Only terminology artefacts with an Australian FHIR Maturity Model (AFMM) level of 2 or higher are eligible for incorporation into THO-AU.

The process for transitioning an eligible artefact from another HL7 Australia FHIR IG to THO-AU is as follows:

1. Create a change request in JIRA against the source IG (T1), proposing the transition of the artefact to THO-AU, subject to approval by the TXWG. The change request must identify the HL7 Australia Work Group(s) that will own the artefact in THO-AU.
2. If the Work Group responsible for the source IG finds T1 persuasive, create a second change request in JIRA against THO-AU (T2), proposing the incorporation of the artefact. Link T2 to T1 and submit it for consideration by the TXWG.
3. The consensus process in the [Requesting Changes](#requesting-changes) section is followed to resolve T2.
4. The Work Group responsible for the source IG and the TXWG make the necessary changes to their respective IGs and the TXWG updates the [HL7 Australia Terminology Artefact Registry](#terminology-artefact-registry) accordingly.

### Creating New Resources

New terminology artefacts created in THO-AU are assigned an initial version of `1.0.0`, as described in [Versioning](#versioning).

Canonical URIs and OIDs are assigned to new artefacts in accordance with [Canonical URI and OID Allocation](#canonical-uri-and-oid-allocation).

Each new artefact must have at least one owner and exactly one steward, in accordance with the governance principles described in [Requesting Changes](#requesting-changes).

When a new terminology artefact is incorporated into THO-AU, the TXWG updates the [Terminology Artefact Registry](#terminology-artefact-registry) accordingly.

<!-- TODO: Document the process for proposing, reviewing and approving the creation of new terminology artefacts. -->

### Requesting Changes

#### Governance principles

The following terms describe the roles and responsibilities associated with the governance of terminology artefacts in THO-AU.

| Term | Definition |
| --- | --- |
| Terminology artefact | An instance of a FHIR `CodeSystem`, `ValueSet`, or `ConceptMap` resource. |
| Artefact owner | A Work Group (WG) that is ultimately responsible for decisions relating to an artefact. Every terminology artefact in THO-AU must have at least one owner. |
| Artefact steward | A WG responsible for maintaining an artefact, including activities such as making editorial updates in a GitHub repository. Every terminology artefact in THO-AU must have exactly one steward. |
| Artefact publisher | A WG responsible for publishing the technical specification containing the artefact. The TXWG is the publisher of all terminology artefacts in THO-AU. |
| Artefact stakeholder | A WG that must be consulted about proposed changes to an artefact. |

#### THO-AU artefact categories

Terminology artefacts in THO-AU fall into one of two categories:

**WG-owned artefacts**

- Artefacts jointly owned by the TXWG and one or more other Work Groups.
- A WG that owns an artefact transitioning into THO-AU may elect to be its sole owner other than the TXWG.
- Other WGs may nominate themselves as stakeholders for these artefacts.

**TXWG-owned artefacts**

- Artefacts owned exclusively by the TXWG.
- All other WGs are implicitly stakeholders for these artefacts.

#### Consensus process

Anyone may propose a change to a terminology artefact in THO-AU. The following process applies:

1. Create a change request in JIRA against THO-AU.
2. The TXWG uses the [Terminology Artefact Registry](#terminology-artefact-registry) to identify the registered owner and stakeholder WGs, notifies them of the proposed change and invites them to provide feedback directly in the JIRA tracker item. Notifications will be sent allowing a minimum of two weeks for stakeholders to provide feedback.
3. Following the feedback period, consensus is sought using the decision-making process applicable to the artefact's ownership category.

For **TXWG-owned artefacts**, consensus is determined at meetings of the TXWG in accordance with its Decision-Making Practices (DMP).

For **WG-owned artefacts**, consensus is determined through joint meetings of the owning WGs, referred to as **THO-AU Consensus Meetings**. These meetings are open, and one Co-Chair from each owning WG, including the TXWG, is entitled to vote. A proposed change may only be approved when all voting Co-Chairs support it.

### Balloted and Unballoted Releases

#### Unballoted releases

A new version of THO-AU may be released without a ballot when the release consists solely of updates to terminology artefacts that have reached consensus through the [Consensus process](#consensus-process).

The TXWG may decide to publish a new release at regular intervals or on an ad hoc basis. The release includes all updates that have reached consensus.

#### Balloted releases

Releases of THO-AU may undergo a ballot in accordance with the HL7 Australia Governance and Operations Manual (AU-GOM) for content other than terminology artefacts.

### Deprecation and Retirement

<!-- TODO: Document the governance process for deprecating and retiring terminology artefacts. -->

### Stakeholder Engagement

Stakeholder engagement is an integral part of the consensus process for changes to terminology artefacts in THO-AU.

For WG-owned artefacts, WGs other than the owning WGs may nominate themselves as stakeholders. The TXWG records these stakeholder nominations in the [Terminology Artefact Registry](#terminology-artefact-registry). For TXWG-owned artefacts, all other WGs are implicitly stakeholders.

The TXWG is responsible for notifying registered owner and stakeholder WGs of proposed changes and providing an opportunity for feedback through the relevant JIRA tracker item before consensus is sought.

**THO-AU Consensus Meetings** for WG-owned artefacts are open meetings. Voting rights are reserved for one Co-Chair from each owning WG, including the TXWG.

See [Requesting Changes](#requesting-changes) for further details on ownership, stakeholder roles and the consensus process.
