@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Goods Header Projection'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZP_GOODS_ITEM 
as projection on ZR_GOODS_ITEM
{
    key Mblnr,
    key Mjahr,
    key Zeile,
    Matnr,
    Splant,
    Lgort,
    Bwart,
    Ebeln,
    Ebelp,
    Gmrdt,
    Grund,
    @Semantics.quantity.unitOfMeasure: 'Meins'
    Fkimg,
    Meins,
    DelvInc,
    Lastchangedat,
    Totallastchangedat,
    /* Associations */
    _HEADER : redirected to parent ZP_GOODS_HEADER
}
