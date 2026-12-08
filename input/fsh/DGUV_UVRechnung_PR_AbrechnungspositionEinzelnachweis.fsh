Invariant: einzelfall-note-required-without-goae
Description: "Bei einer Codierung ohne GOÄ ist eine Bemerkung erforderlich."
Severity: #error
Expression: "code.coding.where(system = 'https://fhir.dguv.de/CodeSystem/uv-goae').empty() implies note.exists()"

Profile: DGUV_UVRechnung_PR_AbrechnungspositionEinzelnachweis
Parent: ChargeItem
Id: dguv-uvrechnung-pr-abrechnungsposition-einzelnachweis
Title: "Abrechnungsposition Einzelnachweis"
Description: "ChargeItem-Profil für eine UV-Rechnungsposition mit Einzelnachweis."

* code 1..1
* code.coding 1..1
* code.coding ^slicing.discriminator.type = #value
* code.coding ^slicing.discriminator.path = "system"
* code.coding ^slicing.rules = #closed
* code.coding contains
    UVGOAE 0..1 and
    Einzelnachweis 0..1 and
    Sonstiges 0..1

* code.coding[UVGOAE].system 1..1
* code.coding[UVGOAE].system = "https://fhir.dguv.de/CodeSystem/uv-goae" (exactly)
* code.coding[UVGOAE].code 1..1

* code.coding[Einzelnachweis].system 1..1
* code.coding[Einzelnachweis].system = "https://fhir.dguv.de/CodeSystem/uv-cost-line-type" (exactly)
* code.coding[Einzelnachweis].code 1..1
* code.coding[Einzelnachweis].code = #individual-proof

* code.coding[Sonstiges].system 1..1
* code.coding[Sonstiges].system = "https://fhir.dguv.de/CodeSystem/uv-cost-line-type" (exactly)
* code.coding[Sonstiges].code 1..1
* code.coding[Sonstiges].code = #other-cost

* note 0..1 MS
* obeys einzelfall-note-required-without-goae
