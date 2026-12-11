Profile: DGUV_DGUVRechnung_PR_AbrechnungspositionPauschale
Parent: ChargeItem
Id: DGUV-DGUVRechnung-PR-AbrechnungspositionPauschale
Title: "Abrechnungsposition Pauschale"
Description: "ChargeItem-Profil für eine pauschale UV-Rechnungsposition."

* ^url = "http://fhir.dguv.de/DGUVRechnung/ChargeItem/DGUV-DGUVRechnung-PR-AbrechnungspositionPauschale"

* code 1..1
* code.coding 1..1
// Slices werden über CodeSystem und Code unterschieden, da Pauschale und Sonstiges dasselbe CodeSystem verwenden.
* code.coding ^slicing.discriminator[0].type = #value
* code.coding ^slicing.discriminator[0].path = "system"
* code.coding ^slicing.discriminator[1].type = #value
* code.coding ^slicing.discriminator[1].path = "code"
* code.coding ^slicing.rules = #closed
* code.coding contains
    UVGOAE 0..1 and
    Pauschale 0..1 and
    Sonstiges 0..1

* code.coding[UVGOAE].system 1..1
* code.coding[UVGOAE].system = "https://fhir.dguv.de/CodeSystem/uv-goae" (exactly)
* code.coding[UVGOAE].code 1..1

* code.coding[Pauschale].system 1..1
* code.coding[Pauschale].system = "http://fhir.dguv.de/DGUVRechnung/CodeSystem/DGUV-DGUVRechnung-CS-Abrechnungspositionstyp" (exactly)
* code.coding[Pauschale].code 1..1
* code.coding[Pauschale].code = #pauschale

* code.coding[Sonstiges].system 1..1
* code.coding[Sonstiges].system = "http://fhir.dguv.de/DGUVRechnung/CodeSystem/DGUV-DGUVRechnung-CS-Abrechnungspositionstyp" (exactly)
* code.coding[Sonstiges].code 1..1
* code.coding[Sonstiges].code = #sonstiges

* note 0..1 MS