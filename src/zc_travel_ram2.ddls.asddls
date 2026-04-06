@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Travel data'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZC_Travel_Ram2  as select from /dmo/booking as b
{
    key b.booking_id as BookingId,
        b.travel_id  as TravelId,

    //--- QUANTITY field ---
    @Semantics.quantity.unitOfMeasure: 'SeatUnit'
        cast( 1 as abap.quan(15,2) ) as NumberOfSeats,

    //--- UNIT OF MEASURE companion field ---
   
        cast( 'EA' as abap.unit(3) ) as SeatUnit,

    //--- Another quantity example ---
    @Semantics.quantity.unitOfMeasure: 'WeightUnit'
        cast( 20 as abap.quan(15,2) ) as BaggageWeight,

 
        cast( 'KG' as abap.unit(3) ) as WeightUnit
}
