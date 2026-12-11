Invariant: BemerkungOhneGOAEErforderlich
Description: "Bei einer Codierung ohne GOÄ ist eine Bemerkung erforderlich."
Severity: #error
Expression: "code.coding.where(system = 'https://fhir.dguv.de/CodeSystem/uv-goae').empty() implies note.exists()"

Profile: DGUV_DGUVRechnung_PR_AbrechnungspositionEinzelnachweis
Parent: ChargeItem
Id: DGUV-DGUVRechnung-PR-AbrechnungspositionEinzelnachweis
Title: "Abrechnungsposition Einzelnachweis"
Description: "ChargeItem-Profil für eine UV-Rechnungsposition mit Einzelnachweis."

* ^url = "http://fhir.dguv.de/DGUVRechnung/ChargeItem/DGUV-DGUVRechnung-PR-AbrechnungspositionEinzelnachweis"

* code 1..1
* code.coding 1..1
// Slices werden über CodeSystem und Code unterschieden, da Einzelnachweis und Sonstiges dasselbe CodeSystem verwenden.
* code.coding ^slicing.discriminator[0].type = #value
* code.coding ^slicing.discriminator[0].path = "system"
* code.coding ^slicing.discriminator[1].type = #value
* code.coding ^slicing.discriminator[1].path = "code"
* code.coding ^slicing.rules = #closed
* code.coding contains
    UVGOAE 0..1 and
    Einzelnachweis 0..1 and
    Sonstiges 0..1

* code.coding[UVGOAE].system 1..1
* code.coding[UVGOAE].system = "https://fhir.dguv.de/CodeSystem/uv-goae" (exactly)
* code.coding[UVGOAE].code 1..1

* code.coding[Einzelnachweis].system 1..1
* code.coding[Einzelnachweis].system = "http://fhir.dguv.de/DGUVRechnung/CodeSystem/DGUV-DGUVRechnung-CS-Abrechnungspositionstyp" (exactly)
* code.coding[Einzelnachweis].code 1..1
* code.coding[Einzelnachweis].code = #einzelnachweis

* code.coding[Sonstiges].system 1..1
* code.coding[Sonstiges].system = "http://fhir.dguv.de/DGUVRechnung/CodeSystem/DGUV-DGUVRechnung-CS-Abrechnungspositionstyp" (exactly)
* code.coding[Sonstiges].code 1..1
* code.coding[Sonstiges].code = #sonstiges

* note 0..1 MS
* obeys BemerkungOhneGOAEErforderlich
