// =============================================================================
// AU ValueSet — FIRST CUT for Terminology Work Group discussion
//
// Scope: the "common ground" floor only — Option 1, "bless current practice".
// The evidence and options are in the Terminology WG's analysis (Confluence).
// Every constraint below was measured against all 30 AU-authored ValueSets in
// AU Base 6.0.0 / AU Core 2.0.0 / AU eRequesting 1.0.0 on 2026-07-27 and holds
// 30/30 — so this profile breaks no existing AU resource.
//
// Parent is base R4, NOT the NCTS Composed Value Set profile. Alignment is an
// open WG decision (see the WG analysis, cross-cutting decisions), so the first
// cut stays neutral and
// restates the constraints rather than inheriting them. Switching to
// NCTS-derived is a one-line Parent: change plus dropping the restatements.
//
// Governance metadata (Options 2 and 3) is deliberately absent — see the
// commented block at the foot of this file for the shape it would take.
// =============================================================================

Profile:     AUValueSet
Parent:      ValueSet
Id:          au-valueset
Title:       "AU ValueSet"
Description: """
Constraints common to all value sets authored by HL7 Australia. Captures the
metadata floor and the definition-only structure that current AU practice
already follows universally. FIRST CUT — for Work Group discussion.
"""

* ^status = #draft
* ^experimental = false
* ^extension[http://hl7.org/fhir/StructureDefinition/structuredefinition-wg].valueCode = #au-tx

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
* identifier ^slicing.description = "Slice for the value set's OID. Other identifiers are permitted."
* identifier contains oid 1..1
* identifier[oid] only AUOIDIdentifier
* identifier[oid] ^short = "The value set's OID"
* version 1..1
* name 1..1
* title 1..1
  // status is mandatory in base R4 and is NOT pinned here: AU Base already
  // publishes one retired value set, so fixing #active would break it.
* status 1..1
* status ^comment = "Not fixed. A value set that is no longer recommended for use may be published as retired."

// -----------------------------------------------------------------------------
// Publication metadata
// -----------------------------------------------------------------------------
* experimental 1..1
* experimental = false (exactly)
* publisher 1..1
* publisher = "HL7 Australia" (exactly)
* description 1..1
  // WG decision 8 Dec 2026: purpose mandated alongside description.
  // Measured: unused across all 30 AU value sets today, so each one needs a
  // purpose written when it moves into this IG.
* purpose 1..1
* purpose ^comment = "Why this value set is needed. Mandated by the Terminology Work Group (8 December 2026)."
* date 1..1
  // 23 of 30 carry one contact, 7 carry two — so 1..*, not 1..1.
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
// Structure — definition-only
// -----------------------------------------------------------------------------
  // AU value sets are a definition; the terminology server expands at use time.
  // Verified: compose present 30/30, expansion present 0/30.
* compose 1..1
  // WG decision 8 Dec 2026: lockedDate forbidden (not used in practice).
  // Unused across all 30 AU value sets today.
* compose.lockedDate 0..0
* expansion 0..0
* expansion ^comment = "HL7 Australia value sets are definition-only. Obtain an expansion at the time of use from a terminology server, e.g. using $expand."

// -----------------------------------------------------------------------------
// NOT constrained here, and why
// -----------------------------------------------------------------------------
// immutable
//   — permitted (WG decision 8 Dec 2026): a commitment that the logical
//     definition will not change; changing it needs a new value set.
// contained
//   — permitted on value sets (unlike AU CodeSystem).
// useContext, compose.inactive
//   — available in R4, unused across all 30 AU value sets today.
//
// -----------------------------------------------------------------------------
// Option 2 (lightweight) would add:
//   * extension contains
//       http://hl7.org/fhir/StructureDefinition/artifact-versionAlgorithm named versionAlgorithm 0..1
//
// Option 3 (fuller governance) would add, on top of Option 2:
//   * extension contains
//       http://hl7.org/fhir/StructureDefinition/valueset-approvalDate    named approvalDate    0..1 and
//       http://hl7.org/fhir/StructureDefinition/valueset-lastReviewDate  named lastReviewDate  0..1 and
//       http://hl7.org/fhir/StructureDefinition/valueset-effectivePeriod named effectivePeriod 0..1
//   plus author / reviewer for provenance. Only meaningful once a WG review
//   process backs them — they stay optional until then.
//
// The AU stewardship extension (role x party) is NOT here: it does not exist
// yet, and depends on two new AU code systems (AU Work Group, stewardship-role).
// -----------------------------------------------------------------------------

