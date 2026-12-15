This page describes how HL7 Australia governs terminology artefacts in the THO-AU implementation guide (IG).

### Terminology Artefact Registry

The [HL7 Australia Terminology Artefact Registry](https://confluence.hl7.org/spaces/HATXWG/pages/504660829/HL7+Australia+Terminology+Artefact+Registry) is maintained by the Terminology Work Group (TXWG) and provides a central register of terminology artefacts and their associated governance arrangements.

The registry supports the governance of terminology artefacts in THO-AU by recording information that identifies:

- The terminology artefact.
- A link to the terminology artefact published in THO-AU.
- Information describing changes between published versions of the artefact.
- The Work Group(s) that own the artefact.
- The Work Group responsible for stewardship of the artefact.
- Other Work Groups that are registered stakeholders.
- Dependencies on other terminology artefacts, where applicable.

The registry is used to identify the Work Groups that must be consulted when changes to a terminology artefact are requested and to determine the applicable consensus process, as described in [Requesting Changes](#requesting-changes).

The TXWG is responsible for maintaining the registry and ensuring that it reflects agreed governance arrangements, including the incorporation of new terminology artefacts, changes to ownership and stewardship, and the registration of stakeholders.

The registry is maintained independently of the THO-AU IG release cycle and may be updated between releases of THO-AU.

### Versioning

Terminology artefacts in THO-AU use artefact-level versioning. Each artefact is versioned independently of the THO-AU IG and other terminology artefacts.

Artefact versions follow an `x.y.z` version format. The manner in which the individual version components are incremented is determined by the versioning policy applicable to the artefact.

The versioning policy for a terminology artefact is agreed by its owning Work Group(s) when the artefact is first incorporated into THO-AU, taking into account its purpose, characteristics and intended use and the needs of implementers.

The applicable versioning policy is documented in the narrative of the terminology artefact published in THO-AU. The [HL7 Australia Terminology Artefact Registry](#terminology-artefact-registry) does not explicitly state the versioning policy for artefacts, but does provides a link to the published artefact.

THO-AU defines two default versioning approaches:

- [Simple incremental versioning](#simple-incremental-versioning).
- [Major, minor and patch versioning](#major-minor-and-patch-versioning).

Owning Work Groups may adopt either approach. Where a default approach is adopted, the artefact's narrative may reference that approach rather than reproduce its rules. Additionally, if adopting the [Major, minor and patch versioning](#major-minor-and-patch-versioning) approach, owning work groups must clarify the rules as part of the versioning policy to be documented in the artefact's narrative. 

Changes to the applicable versioning policy must remain backward compatible. For example, if work groups adopt one of the THO-provided approaches for an artefact's versioning policy, they cannot change that artefact's versioning policy later in the artefact's lifecycle. Changes to an artefact's versioning policy apply prospectively and do not result in the reassignment of previously published version numbers.

#### Version allocation

| Scenario | Versioning rule | Example |
| --- | --- | --- |
| New artefact | Assign an initial version of `1.0.0`. | `1.0.0` |
| Artefact migrating from another IG with an `x.y.z` version | Increment the `x` component by 1 and reset `y` and `z` to `0`. | `7.0.0` → `8.0.0` |
| Revision of an existing THO-AU artefact | Follow the applicable versioning policy. | Depends on the policy. |


#### Simple incremental versioning

Simple incremental versioning uses an `x.y.z` version format in which the `y` and `z` components are always set to `0`.

Each new version of the terminology artefact is assigned a version number by incrementing the `x` component by 1, irrespective of the nature or significance of the changes.

For example: `1.0.0` → `2.0.0` → `3.0.0`.

This approach does not attempt to communicate the nature, significance or compatibility implications of a change through the version number. This approach is consistent with established versioning practices in the terminology community, including the versioning of terminology artefacts in HL7 International Terminology (THO), which uses both x.y.z and YYYYMMDD version formats, and the date-based versioning of SNOMED CT releases. Despite differences in version formats, these approaches share the principle of identifying successive versions without attempting to convey the nature, significance or compatibility implications of changes through the version identifier itself.

Simple incremental versioning is particularly suitable where:

- The impact of changes on implementers is difficult to determine.
- The artefact supports diverse use cases with differing implementation requirements.
- Distinguishing between major, minor and patch changes would introduce disproportionate governance or maintenance overhead.
- More granular versioning would provide limited benefit to implementers.

Implementers assess the impact of changes by reviewing the documented changes between versions of the artefact.

#### Major, minor and patch versioning

Major, minor and patch versioning uses an `x.y.z` version format in which `x`, `y` and `z` represent the major, minor and patch version components respectively.

When incrementing the major version component, the minor and patch components are reset to `0`. When incrementing the minor version component, the patch component is reset to `0`.

The appropriate version increment is determined by the owning Work Group(s), taking into account the nature of the change, the purpose and intended use of the artefact, and the potential impact on implementers.

| Version increment | General principle | Example increment |
| --- | --- | --- |
| Major | A change that requires implementers to re-evaluate their existing use of the artefact. | `1.2.3` → `2.0.0` |
| Minor | A change that introduces additional content or capabilities that implementers may wish to consider adopting, without requiring them to re-evaluate their existing use of the artefact. | `1.2.3` → `1.3.0` |
| Patch | A change that does not require implementers to re-evaluate their use of the artefact. | `1.2.3` → `1.2.4` |

Where a new version incorporates multiple changes, the version increment reflects the most significant of those changes.

The following examples provide non-prescriptive guidance on version increments. The same type of change may warrant a different version increment depending on the characteristics and intended use of the artefact.

##### CodeSystem versioning guidance

Consider the impact of changes on the meaning, interpretation and use of concepts, properties and relationships.

| Version increment | Examples of changes |
| --- | --- |
| Major | Changes affecting the meaning of existing concepts; removal or inactivation of concepts where existing use needs to be reconsidered; changes to relationships, hierarchies or properties affecting the interpretation or processing of existing concepts. |
| Minor | Addition of concepts that do not affect the meaning or appropriate use of existing concepts; addition of optional properties or designations providing new capabilities without affecting existing use. |
| Patch | Correction of typographical errors in displays, definitions or designations without changing their meaning; editorial improvements to descriptive content; corrections to non-semantic metadata. |

Adding a concept to a code system representing a fixed set of mutually exclusive categories may require implementers to re-evaluate their existing use and may therefore warrant a major increment.

Changes to concept relationships, hierarchies and properties may have implications for subsumption testing, value set membership, classification and other terminology-dependent functionality. Classification of a change for versioning purposes does not imply that the change is permissible under applicable code system maintenance rules.

##### ValueSet versioning guidance

Consider the intended purpose of the value set, the expectations of implementers and the impact of changes to its definition or resulting membership.

| Version increment | Examples of changes |
| --- | --- |
| Major | Removal or replacement of concepts in a relatively static value set where implementers need to reconsider existing use; changes to inclusion or exclusion criteria that materially affect its intended scope; changes to its intended meaning or purpose. |
| Minor | Addition of concepts consistent with the existing purpose of the value set where existing use is not adversely affected; changes to the definition of a dynamic value set that accommodate expected terminology evolution without materially changing its intended scope. |
| Patch | Editorial corrections that do not affect intended meaning or membership; refactoring of the definition where its semantics and expected membership remain unchanged, including over time. |

For relatively small or static value sets, implementers may incorporate knowledge of individual concepts into application logic, user interfaces or validation rules. Changes to membership may therefore warrant a major version increment.

For larger or dynamic value sets, such as those representing clinical conditions, procedures or medications, changes to membership may be an expected consequence of the evolution of underlying code systems and do not necessarily warrant a major version increment.

Changes to an expansion resulting solely from changes to an underlying code system do not necessarily constitute a change to the ValueSet definition itself. Consider whether the definition or its intended semantics have changed when determining whether a new artefact version is required.

#### Communicating changes

Irrespective of the versioning approach adopted, the nature of changes between published versions is documented to assist implementers in understanding and assessing their impact.

The THO-AU IG change log and the [HL7 Australia Terminology Artefact Registry](#terminology-artefact-registry) provide information about changes to terminology artefacts.

Implementers should not rely solely on the version number to determine the nature or impact of a change. Consideration should also be given to the applicable versioning policy and the documented changes to the artefact.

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

- Terminology artefacts migrating from other IGs retain their existing OIDs.
- Terminology artefacts that do not already have an OID are assigned a unique OID when incorporated into THO-AU.
- OIDs are allocated and registered in accordance with the applicable HL7 Australia OID allocation arrangements.

<div class="stu-note" markdown="1">
**Note:** The OID allocation arrangements for THO-AU, including whether a dedicated OID arc is used, will be finalised prior to publication of version 1.0.0 of THO-AU.
</div>

### Incorporating Resources from Other Implementation Guides

HL7 Australia Work Groups may elect to transition terminology artefacts from their FHIR IGs into THO-AU. There is no requirement for terminology artefacts developed by HL7 Australia Work Groups to be incorporated into THO-AU.

Work Groups should consider the purpose, intended use and governance requirements of an artefact when determining whether incorporation is appropriate. Artefacts specific to a particular use case or IG may be more appropriately maintained within their existing IG.

Only terminology artefacts with an Australian FHIR Maturity Model (AFMM) level of 2 or higher are eligible for incorporation into THO-AU.

The process for transitioning an eligible artefact from another HL7 Australia FHIR IG to THO-AU is as follows:

1. Create a change request in JIRA against the source IG (T1), proposing the transition of the artefact to THO-AU, subject to approval by the TXWG. The change request must identify the HL7 Australia Work Group(s) that will own the artefact in THO-AU.
2. If the Work Group responsible for the source IG finds T1 persuasive, create a second change request in JIRA against THO-AU (T2), proposing the incorporation of the artefact. Link T2 to T1 and submit it for consideration by the TXWG.
3. The consensus process in the [Requesting Changes](#requesting-changes) section is followed to resolve T2.
4. Following approval of the transition, the Work Group responsible for the source IG and the TXWG make the necessary changes to their respective IGs and the TXWG updates the [HL7 Australia Terminology Artefact Registry](#terminology-artefact-registry) accordingly.
5. The Work Group responsible for the source IG and the TXWG coordinate publication of their respective IGs to ensure that dependencies on THO-AU are appropriately established and references to the transitioned artefact continue to resolve as intended.

### Creating New Resources

Requests to create new terminology artefacts in THO-AU are considered in accordance with the consensus process described in [Requesting Changes](#requesting-changes).

New terminology artefacts are versioned in accordance with [Versioning](#versioning).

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

Anyone may propose a change to a terminology artefact in THO-AU, including the incorporation of a terminology artefact into THO-AU.

The following process applies:

1. Create a change request in JIRA against THO-AU, providing details of the proposed change.
2. The TXWG uses the [Terminology Artefact Registry](#terminology-artefact-registry) to identify the owner and stakeholder WGs, notifies them of the proposed change and invites them to provide feedback directly in the JIRA tracker item. For artefacts not yet incorporated into THO-AU, the proposed ownership and stakeholder arrangements are used. Notifications must allow a minimum of two weeks for stakeholders to provide feedback.
3. Following the feedback period, consensus is sought using the decision-making process applicable to the artefact's ownership category, taking into account feedback received from stakeholders.

##### TXWG-owned artefacts

For TXWG-owned artefacts, consensus is determined at meetings of the TXWG in accordance with its Decision-Making Practices (DMP), taking into account feedback received from stakeholder WGs.

##### WG-owned artefacts

For WG-owned artefacts, approval of a proposed change requires the support of all owning WGs, including the TXWG.

Consensus may be achieved through either of the following mechanisms:

**Approval by individual Work Groups**

Each owning WG may consider the proposed change independently in accordance with its own Decision-Making Practices and record its decision in the JIRA tracker item.

Following the feedback period, where all owning WGs have indicated their support for the proposed change, the TXWG may determine that a THO-AU Consensus Meeting is not required and that the change may be approved.

**THO-AU Consensus Meetings**

Consensus may also be determined through joint meetings of the owning WGs, referred to as **THO-AU Consensus Meetings**.

THO-AU Consensus Meetings are open meetings. One Co-Chair from each owning WG, including the TXWG, is entitled to vote.

A proposed change may only be approved when all owning WGs support the change, as expressed through their voting Co-Chairs.

##### Recording consensus decisions

The outcome of the consensus process is recorded in the relevant JIRA tracker item.

<!-- TODO: Specify governance arrangements for balloted and unballoted releases. -->

### Deprecation and Retirement

<!-- TODO: Document the governance process for deprecating and retiring terminology artefacts. -->

### Stakeholder Engagement

Stakeholder engagement is an integral part of the consensus process for changes to terminology artefacts in THO-AU.

For WG-owned artefacts, WGs other than the owning WGs may nominate themselves as stakeholders. The TXWG records these stakeholder nominations in the [Terminology Artefact Registry](#terminology-artefact-registry). For TXWG-owned artefacts, all other WGs are implicitly stakeholders.

The TXWG is responsible for notifying owner and stakeholder WGs of proposed changes and providing a minimum of two weeks for feedback through the relevant JIRA tracker item.

Feedback received from stakeholder WGs is taken into account when consensus is sought, irrespective of the mechanism used to achieve consensus.

**THO-AU Consensus Meetings** for WG-owned artefacts are open meetings. Voting rights are reserved for one Co-Chair from each owning WG, including the TXWG.

See [Requesting Changes](#requesting-changes) for further details on ownership, stakeholder roles and the consensus process.
