@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Header data'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZR_GOODS_HEADER as select from zkmd_header
composition[1..*] of ZR_GOODS_ITEM as _item  
{
    key mblnr as Mblnr,
    key mjahr as Mjahr,
    xblnr as Xblnr,
    lifnr as Lifnr,
    gmcode as Gmcode,
    rplant as Rplant,
    bktxt as Bktxt,
    lastchangedat as Lastchangedat,
    totallastchangedat as Totallastchangedat,
    _item
    
}
