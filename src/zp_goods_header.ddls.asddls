@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Goods Header Projection'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZP_GOODS_HEADER 
provider contract transactional_query
as projection on ZR_GOODS_HEADER

{
    key Mblnr,
    key Mjahr,
    Xblnr,
    Lifnr,
    Gmcode,
    Rplant,
    Bktxt,
    Lastchangedat,
    Totallastchangedat,
    /* Associations */
    _item : redirected to composition child ZP_GOODS_ITEM
}
