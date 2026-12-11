Instance: DGUV-DGUVRechnung-Bsp-RechnungArbeitsunfallPauschale
InstanceOf: DGUV_DGUVRechnung_PR_Rechnung
Usage: #example
Title: "Beispielrechnung Arbeitsunfall Pauschale"
Description: "Beispiel einer UV-Rechnung für einen Arbeitsunfall mit pauschaler Abrechnung."

* status = #issued
* identifier.system = "https://example.org/dguv-rechnung"
* identifier.value = "UV-2026-0001"

* issuer.reference = "Organization/example-organisation"
* subject.reference = "Patient/example-versicherte-person"
* date = 2026-12-11

* type.coding.system = "http://fhir.dguv.de/DGUVRechnung/CodeSystem/DGUV-DGUVRechnung-CS-Rechnungsart"
* type.coding.code = #pauschale

* extension[versicherungsfall].valueCodeableConcept = DGUV_DGUVRechnung_CS_Versicherungsfall#arbeitsunfall

* lineItem.chargeItemReference.reference = "ChargeItem/DGUV-DGUVRechnung-Bsp-AbrechnungspositionPauschale"
* lineItem.priceComponent.type = #base-price
* lineItem.priceComponent.code = DGUV_DGUVRechnung_CS_Rechnungskostenart#allgemeine-heilbehandlungskosten
* lineItem.priceComponent.amount.value = 100.00
* lineItem.priceComponent.amount.currency = #EUR
* lineItem.priceComponent[1].type = #base-price
* lineItem.priceComponent[1].code = DGUV_DGUVRechnung_CS_Rechnungskostenart#besondere-kosten
* lineItem.priceComponent[1].amount.value = 25.00
* lineItem.priceComponent[1].amount.currency = #EUR

* lineItem[1].chargeItemReference.reference = "ChargeItem/DGUV-DGUVRechnung-Bsp-AbrechnungspositionPauschale"
* lineItem[1].priceComponent.type = #base-price
* lineItem[1].priceComponent.code = DGUV_DGUVRechnung_CS_Rechnungskostenart#allgemeine-heilbehandlungskosten
* lineItem[1].priceComponent.amount.value = 100.00
* lineItem[1].priceComponent.amount.currency = #EUR
* lineItem[1].priceComponent[1].type = #base-price
* lineItem[1].priceComponent[1].code = DGUV_DGUVRechnung_CS_Rechnungskostenart#besondere-kosten
* lineItem[1].priceComponent[1].amount.value = 25.00
* lineItem[1].priceComponent[1].amount.currency = #EUR

* lineItem[2].chargeItemReference.reference = "ChargeItem/DGUV-DGUVRechnung-Bsp-AbrechnungspositionPauschale"
* lineItem[2].priceComponent.type = #base-price
* lineItem[2].priceComponent.code = DGUV_DGUVRechnung_CS_Rechnungskostenart#allgemeine-heilbehandlungskosten
* lineItem[2].priceComponent.amount.value = 100.00
* lineItem[2].priceComponent.amount.currency = #EUR

* lineItem[3].chargeItemReference.reference = "ChargeItem/DGUV-DGUVRechnung-Bsp-AbrechnungspositionPauschale"
* lineItem[3].priceComponent.type = #base-price
* lineItem[3].priceComponent.code = DGUV_DGUVRechnung_CS_Rechnungskostenart#allgemeine-heilbehandlungskosten
* lineItem[3].priceComponent.amount.value = 100.00
* lineItem[3].priceComponent.amount.currency = #EUR

* lineItem[4].chargeItemReference.reference = "ChargeItem/DGUV-DGUVRechnung-Bsp-AbrechnungspositionPauschale"
* lineItem[4].priceComponent.type = #base-price
* lineItem[4].priceComponent.code = DGUV_DGUVRechnung_CS_Rechnungskostenart#allgemeine-heilbehandlungskosten
* lineItem[4].priceComponent.amount.value = 100.00
* lineItem[4].priceComponent.amount.currency = #EUR

* totalNet.value = 550.00
* totalNet.currency = #EUR

Instance: DGUV-DGUVRechnung-Bsp-AbrechnungspositionPauschale
InstanceOf: DGUV_DGUVRechnung_PR_AbrechnungspositionPauschale
Usage: #example
Title: "Beispiel Abrechnungsposition Pauschale"
Description: "Pauschale Abrechnungsposition für das Beispiel einer UV-Rechnung."

* status = #billable
* subject.reference = "Patient/example-versicherte-person"
* code.coding[Pauschale] = DGUV_DGUVRechnung_CS_Abrechnungspositionstyp#pauschale
