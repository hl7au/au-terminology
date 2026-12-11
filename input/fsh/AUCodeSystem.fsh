// =============================================================================
// AU CodeSystem — FIRST CUT for Terminology Work Group discussion
//
// Scope: the "common ground" floor only — Option 1, "bless current practice".
// The evidence and options are in the Terminology WG's analysis (Confluence).
// Every constraint below was measured against all 17 AU-authored CodeSystems in
// AU Base 6.0.0 / AU Core 2.0.0 / AU eRequesting 1.0.0 on 2026-07-27 and holds
// 17/17. Exception since the OID slice was added: AU Base resource-tag has the
// invalid OID urn:oid:22.16.840..., so 16/17 conform. Fixed (2.16...) from
// AU Base 7.0.0-ballot1.
//
// Parent is base R4, NOT the NCTS Complete Code System profile — same reasoning
// as AUValueSet.fsh.
//
// IMPORTANT: this profile covers AU-AUTHORED code systems only. It fixes
// content = #complete, so it deliberately cannot apply to the two external
// system stubs in AU Base (mims-external, pbs-item-external), which are
// content = #not-present and today claim no profile at all. Covering those
// needs a SECOND, SIBLING profile — see the note at the foot of this file.
// This is the one place the "single profile per resource" recommendation does
// not stretch — see the WG analysis.
// =============================================================================

Profile:     AUCodeSystem
Parent:      CodeSystem
Id:          au-codesystem
Title:       "AU CodeSystem"
Description: """
Constraints common to all code systems authored by HL7 Australia. Captures the
metadata floor and the complete, fully-enumerated content that current AU
practice already follows universally. Does not cover external-system stubs
(content = not-present). FIRST CUT — for Work Group discussion.
"""

* ^status = #draft
* ^experimental = false
* ^extension[http://hl7.org/fhir/StructureDefinition/structuredefinition-wg].valueCode = #au-tx
* obeys au-codesystem-1 and au-codesystem-2 and au-codesystem-3 and au-codesystem-4

// -----------------------------------------------------------------------------
// Ownership — the lead owning HL7 (or HL7 affiliate) work group, e.g. #au-tx.
// The extension is 0..1 by definition, so co-owners go in the artefact registry.
// Bound (required) to http://hl7.org/fhir/ValueSet/hl7-work-group in the FHIR
// extensions pack, which includes THO's hl7-affiliate code system (au-*).
// -----------------------------------------------------------------------------
* extension contains http://hl7.org/fhir/StructureDefinition/structuredefinition-wg named workgroup 1..1
* extension[workgroup] ^short = "Lead owning work group"
* extension[workgroup] ^comment = "The lead HL7 work group or HL7 affiliate work group responsible for this artefact (e.g. au-tx, au-core, au-ereq). The extension allows only one value; where an artefact has more than one owning work group, the others are recorded in the HL7 Australia terminology artefact registry."

// -----------------------------------------------------------------------------
// Resource-level restrictions — WG decisions 8 Dec 2026 (aligned with NCTS)
// -----------------------------------------------------------------------------
  // Contained resources are forbidden on code systems (still permitted on
  // AU ValueSet). Modifier extensions are forbidden at every level; nested
  // concepts are covered by au-codesystem-4.
* contained 0..0
* modifierExtension 0..0
* filter.modifierExtension 0..0
* property.modifierExtension 0..0
* concept.modifierExtension 0..0
* concept.designation.modifierExtension 0..0
* concept.property.modifierExtension 0..0
  // implicitRules: permitted (left at base cardinality). The WG discussed
  // limiting it to cross-version use, but no testable rule was identified.

// -----------------------------------------------------------------------------
// Identity
// -----------------------------------------------------------------------------
* url 1..1
  // Business identifiers: an open slice, by profile, requires the OID (see
  // AUOIDIdentifier.fsh). Other identifiers are permitted, including other
  // urn:ietf:rfc:3986 URIs, which do not match the OID profile.
  // Measured: all 47 existing AU resources carry exactly one identifier, a urn:oid;
  // 46/47 are valid OIDs (AU Base 6.0.0 resource-tag has urn:oid:22.16...; fixed
  // from AU Base 7.0.0-ballot1).
* identifier 1..*
* identifier ^slicing.discriminator.type = #profile
* identifier ^slicing.discriminator.path = "$this"
* identifier ^slicing.rules = #open
* identifier ^slicing.description = "Slice for the code system's OID. Other identifiers are permitted."
* identifier contains oid 1..1
* identifier[oid] only AUOIDIdentifier
* identifier[oid] ^short = "The code system's OID"
* version 1..1
* name 1..1
* title 1..1
  // All 17 are #active today; not pinned, to match AUValueSet and leave
  // retirement available without a profile change.
* status 1..1
* status ^comment = "Not fixed. A code system that is no longer recommended for use may be published as retired."

// -----------------------------------------------------------------------------
// Publication metadata
// -----------------------------------------------------------------------------
* experimental 1..1
* experimental = false (exactly)
* publisher 1..1
* publisher = "HL7 Australia" (exactly)
* description 1..1
* date 1..1
* contact 1..*
* contact ^comment = "At least one contact is required; more than one is permitted."
  // WG outcome 17 Nov 2026: Australia SHALL be one of the jurisdictions;
  // additional jurisdictions (e.g. a state or territory) are permitted. An open
  // slice, by pattern, requires the AU jurisdiction and allows others.
* jurisdiction 1..*
* jurisdiction ^slicing.discriminator.type = #pattern
* jurisdiction ^slicing.discriminator.path = "$this"
* jurisdiction ^slicing.rules = #open
* jurisdiction ^slicing.description = "Slice for the Australian jurisdiction. Other jurisdictions are permitted."
* jurisdiction ^comment = "Must include Australia (urn:iso:std:iso:3166#AU). Additional jurisdictions, such as an Australian state or territory, are permitted."
* jurisdiction contains australia 1..1
* jurisdiction[australia] = urn:iso:std:iso:3166#AU
* jurisdiction[australia] ^short = "Australia"
* copyright 1..1

// -----------------------------------------------------------------------------
// Content — complete and fully enumerated
// -----------------------------------------------------------------------------
* caseSensitive 1..1
* content 1..1
* content = #complete (exactly)
  // count is the TOTAL number of concepts, including nested ones.
* count 1..1
* count ^comment = "The total number of concepts in the code system, including nested concepts."
* concept 1..*
  // WG decision 8 Dec 2026: every concept, including nested ones, has a display
  // and a definition (au-codesystem-1), and every designation has a use
  // (au-codesystem-3). The cardinalities below document the rule at the top
  // level; the invariants enforce it for nested concepts too.
* concept.display 1..1
* concept.definition 1..1
* concept.designation.use 1..1

// -----------------------------------------------------------------------------
// Deliberately left OPEN — Work Group decisions
// -----------------------------------------------------------------------------
  // OPEN (WG open question): mandate the "all codes" value set pointer?
  // Measured today: populated 15/17, but only 3/17 point at a ValueSet that is
  // actually published. Mandating 1..1 would be satisfied by 15/17 as-is, but
  // would NOT fix the 12 dangling URLs — no profile can require that a
  // canonical URL resolves. That is an IG QA rule, not a profile constraint.
  // Left at base cardinality pending the WG decision.
* valueSet 0..1
* valueSet ^comment = "Whether this element should be mandatory, and whether it should be required to refer to a published value set, are open Work Group questions."

  // WG decision 8 Dec 2026: REQUIRED when the code system expresses a hierarchy,
  // by nesting concepts or by parent/child property values (au-codesystem-2).
  // Otherwise SHOULD be populated: declaring is-a without nesting is legitimate,
  // since absence of nesting does not mean absence of hierarchy.
  // Measured before this rule: 3/17 populated, all #is-a.
* hierarchyMeaning 0..1
* hierarchyMeaning ^comment = "Required when concepts are nested or carry parent or child properties. Otherwise should be populated, including for code systems with no nested concepts. Declaring is-a makes is-a and descendent-of filters well-defined."

// -----------------------------------------------------------------------------
// NOT constrained here, and why
// -----------------------------------------------------------------------------
// supplements
//   — out of scope for this version: this profile covers complete code
//     systems only (content = #complete). Supplements were discussed on
//     8 Dec 2026; no supplement profile is planned at this point.
// useContext, purpose, filter, property
//   — available in R4, unused across all 17 AU code systems today.
// versionNeeded, compositional
//   — false on all 17, but that is the meaningful default; not worth pinning.
//
// -----------------------------------------------------------------------------
// The sibling profile this one cannot absorb:
//
//   Profile: AUExternalCodeSystem
//   Parent:  CodeSystem
//   * content = #not-present (exactly)
//   * concept 0..0
//   * count   0..0
//   ... same publication floor, but url is the EXTERNAL system's namespace
//       (e.g. http://www.mims.com.au/codes), not terminology.hl7.org.au
//
// Not drafted here: whether to profile the stub pattern at all — and who
// should declare these resources (HL7 AU, ADHA, or THO) — is an open question.
//
// Option 2 / Option 3 governance extensions: see the foot of AUValueSet.fsh.
// -----------------------------------------------------------------------------


// -----------------------------------------------------------------------------
// Invariants
// -----------------------------------------------------------------------------

Invariant:   au-codesystem-1
Description: "Every concept, including nested concepts, SHALL have a display and a definition"
Expression:  "concept.repeat(concept).all(display.exists() and definition.exists())"
Severity:    #error

Invariant:   au-codesystem-2
Description: "hierarchyMeaning SHALL be present if any concept is nested, or any concept has a parent or child property"
Expression:  "(concept.concept.exists() or concept.repeat(concept).property.where(code = 'parent' or code = 'child').exists()) implies hierarchyMeaning.exists()"
Severity:    #error

Invariant:   au-codesystem-3
Description: "Every designation, including on nested concepts, SHALL have a use"
Expression:  "concept.repeat(concept).designation.all(use.exists())"
Severity:    #error

Invariant:   au-codesystem-4
Description: "No concept, including nested concepts, nor any of their designations or properties, SHALL have a modifier extension"
Expression:  "concept.repeat(concept).select(modifierExtension | designation.modifierExtension | property.modifierExtension).empty()"
Severity:    #error
