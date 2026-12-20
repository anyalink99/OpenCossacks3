unit XDateTimeManager;
{$I oc3.inc}

{ Classes of the native unit XDateTimeManager declared by the twenty-first class witness route (class-metadata-witness-21, META15).
  Manager classes whose detached TypeInfo record names every field: field accessors of the record, or the published
  property whose installed accessor or the class's installed code reads the field (declarations.json: name_evidence).
  Only the layout is described: the methods stay native. }

interface

type
  TXDateTimeManager = class(TObject)
  private
    FCurrentDateTime: TDateTime;                 { 08 }
    FDeltaTime: Single;                          { 10 }
    FSpeedFactor: Single;                        { 14 }
    FNormalSpeedFactor: Single;                  { 18 }
    FEnabled: Boolean;                           { 1C }
    FFileName: String;                           { 20 }
  end;

implementation

end.
