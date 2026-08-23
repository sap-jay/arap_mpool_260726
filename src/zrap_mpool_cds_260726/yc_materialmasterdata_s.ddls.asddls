@EndUserText.label: 'Maintain Material Master Data Singleton'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@UI: {
  headerInfo: {
    typeName: 'MaterialMasterDaAll'
  }
}
@ObjectModel.semanticKey: [ 'SingletonID' ]
define root view entity YC_MaterialMasterData_S
  provider contract TRANSACTIONAL_QUERY
  as projection on YI_MaterialMasterData_S
{
  @UI.facet: [ {
    id: 'MaterialMasterData', 
    purpose: #STANDARD, 
    type: #LINEITEM_REFERENCE, 
    label: 'Material Master Data', 
    position: 1 , 
    targetElement: '_MaterialMasterData'
  } ]
  @UI.lineItem: [ {
    position: 1 
  } ]
  key SingletonID,
  @UI.hidden: true
  LastChangedAtMax,
  @ObjectModel.text.element: [ 'TransportRequestDescription' ]
  @UI.identification: [ {
    position: 1 , 
    type: #WITH_INTENT_BASED_NAVIGATION, 
    semanticObjectAction: 'manage'
  } ]
  @Consumption.semanticObject: 'CustomizingTransport'
  TransportRequestID,
  @UI.hidden: true
  _ABAPTransportRequestText.TransportRequestDescription : localized,
  _MaterialMasterData : redirected to composition child YC_MaterialMasterData
}
