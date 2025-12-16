@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'item data'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZR_GOODS_ITEM as select from zkmd_item
association to parent ZR_GOODS_HEADER as _HEADER    
    on $projection.Mblnr = _HEADER.Mblnr and $projection.Mjahr = _HEADER.Mjahr
{
    key zkmd_item.mblnr as Mblnr,
    key zkmd_item.mjahr as Mjahr,
    key zkmd_item.zeile as Zeile,
    zkmd_item.matnr as Matnr,
    zkmd_item.splant as Splant,
    zkmd_item.lgort as Lgort,
    zkmd_item.bwart as Bwart,
    zkmd_item.ebeln as Ebeln,
    zkmd_item.ebelp as Ebelp,
    zkmd_item.gmrdt as Gmrdt,
    zkmd_item.grund as Grund,
    @Semantics.quantity.unitOfMeasure: 'Meins'
    zkmd_item.fkimg as Fkimg,
    zkmd_item.meins as Meins,
    zkmd_item.delv_inc as DelvInc,
    zkmd_item.lastchangedat as Lastchangedat,
    zkmd_item.totallastchangedat as Totallastchangedat,
    _HEADER // Make association public
}
