Profile: DGUV_DGUVRechnung_PR_Rechnung
Parent: Invoice
Id: DGUV-DGUVRechnung-PR-Rechnung
Title: "DGUV UV-Rechnung"
Description: "Profil einer Rechnung zur Abrechnung von UV-Leistungen."

* ^url = "http://fhir.dguv.de/DGUVRechnung/Invoice/DGUV-DGUVRechnung-PR-Rechnung"

* status 1..1 MS
//* status = #issued

//Rechnungsnummer? Muss geprüft werden wie hier Nummer vorgegeben werden. Gefahr, dass sich Rechnungsnummern überschneiden, wenn mehrere Rechnungen für eine UV erstellt werden
* identifier 1..* MS

//Reference auf die Organisation, die die Rechnung ausstellt. Todo: Entsprechendes Profil referenzieren
* issuer 1..1 MS

//* recipient 1..1 MS


* date 1..1 MS

//Art der UV-Rechnung
* type 1..1 MS
* type.coding 1..1
* type.coding.system 1..1
* type.coding.system = "http://fhir.dguv.de/DGUVRechnung/CodeSystem/DGUV-DGUVRechnung-CS-Rechnungsart" (exactly)
* type.coding.code 1..1
* type from DGUV_DGUVRechnung_VS_Rechnungsart (required)

//Versicherungsfall
* extension contains DGUV_DGUVRechnung_EX_Versicherungsfall named versicherungsfall 1..1 MS

* lineItem 1..* MS

//Reihenfolge der Rechnungsposition
//* lineItem.sequence 1..1 MS

//Reference auf die ChargeItem, das in der Rechnung abgerechnet wird. Todo: Entsprechendes Profil erstellen
* lineItem.chargeItemReference 1..1 MS
* lineItem.chargeItemReference only Reference(DGUV_DGUVRechnung_PR_AbrechnungspositionEinzelnachweis or DGUV_DGUVRechnung_PR_AbrechnungspositionPauschale or DGUV_DGUVRechnung_PR_AbrechnungspositionSonstige)

//Hier kommen die Preise der einzelnen Rechnungspositionen rein. Eventuell slicen für Gebühr, besondere Kosten, Summe etc. oder als code abbilden.
* lineItem.priceComponent 1..* MS
* lineItem.priceComponent.type = #base-price
* lineItem.priceComponent.code 1..1 MS
* lineItem.priceComponent.code.coding 1..2
* lineItem.priceComponent.code from DGUV_DGUVRechnung_VS_Rechnungskostenart (required)
* lineItem.priceComponent.code.coding.system 1..1
* lineItem.priceComponent.code.coding.system = "http://fhir.dguv.de/DGUVRechnung/CodeSystem/DGUV-DGUVRechnung-CS-Rechnungskostenart" (exactly)

* lineItem.priceComponent.amount



//Rechnungsbetrag (Netto)
* totalNet 1..1 MS