unit OSWImposter;

{ Source revision of TCoronaLookupView.PrepareCoronaTangentLookup (glscene-corona-tangent-20261122, the stock
  GLImposter body on a borrowed view of the collection): the corona tangent lookup 0x55E79C (IDR
  OSWImposter.sub_0055E79C) in the real unit OSWImposter, the OSW fork of GLScene's GLImposter. The unit's
  declarations in their native order up to the coronas: the enumeration TImposterOption and its set (TypeInfo
  0x55BA18, 0x55BA88), the imposter TImposter (VMT 0x55BAEC, parent TObject), the imposter builder TOSWImposterBuilder
  (VMT 0x55BD70, parent TOSWUpdateAbleComponent), the corona TOSWStaticImposterBuilderCorona (VMT 0x55C0E4, size 0x18,
  parent TCollectionItem), GLScene's TCoronaTangentLookup record and the coronas TOSWStaticImposterBuilderCoronas (VMT
  0x55C218, size 0x20, parent TOwnedCollection; InitTable 0x55C244: the dynamic array at 0x1C). Delphi 7 numbers a
  unit's anonymous types in declaration order; named types (the enumerations, the set, the record) take none, every
  class declaration takes one before its fields: TImposter `.1`, TOSWImposterBuilder `.2`, the corona `.3`, the
  coronas `.4`, then the coronas' `array of TCoronaTangentLookup` `.5` (0x55C1AC, element size 12, no element
  TypeInfo). The rest of the unit (TStaticImposter, TOSWStaticImposterBuilder, ...) follows natively and is outside
  this description.

  TImposter and TOSWImposterBuilder are declared as type stubs (no members; owner decision Q-META6-1 A). Layout of the
  corona: GLScene's FSamples 0x0C, FElevation 0x10 (the Single the native Elevation property reads, PropInfo of
  TypeInfo 0x55C128) and FSampleBaseIndex 0x14 (InstanceSize 0x18); its published properties and methods are outside
  this description. Layout of the coronas: TOwnedCollection's owner ends at 0x1C, GLScene's FCoronaTangentLookup at
  0x1C (InstanceSize 0x20). TCoronaTangentLookup is GLScene's record (minTan 0, maxTan 4, corona 8: the accepted proof
  of glscene-corona-tangent-20261122 checks the 12-byte element and the native lookup's offsets 4 and 8). As in that
  accepted proof, the last upper bound gets 1e30 (the native instruction; GLScene's source writes minTan).

  Boundaries: the item reader 0x55E6AC (GLScene's GetItems) as a placeholder bound to the native body (owner decision
  V1; targets.json) and OSWGeometry's Tan 0x4A6914 and cPIdiv180 (companion). TCollection.GetCount is the stock
  method. }

interface

uses
  Classes, OSWMisc;

type
  TImposterOption = (impoBlended, impoAlphaTest, impoPerspectiveCorrection, impoRotated);
  TImposterOptions = set of TImposterOption;

  TImposter = class(TObject);

  TOSWImposterBuilder = class(TOSWUpdateAbleComponent);

  TOSWStaticImposterBuilderCorona = class(TCollectionItem)
  private
    FSamples: Integer;                       { 0C }
    FElevation: Single;                      { 10 }
    FSampleBaseIndex: Integer;               { 14 }
  end;

  TCoronaTangentLookup = record
    minTan, maxTan: Single;                  { 0, 4 }
    corona: TOSWStaticImposterBuilderCorona; { 8 }
  end;

  TOSWStaticImposterBuilderCoronas = class(TOwnedCollection)
  private
    FCoronaTangentLookup: array of TCoronaTangentLookup;   { 1C }
  protected
    function dep_0055E6AC(index: Integer): TOSWStaticImposterBuilderCorona;   { GetItems }
    procedure PrepareCoronaTangentLookup;
  end;

implementation

uses
  OSWGeometry;

function TOSWStaticImposterBuilderCoronas.dep_0055E6AC(index: Integer): TOSWStaticImposterBuilderCorona;
begin
  Result := nil;
end;

{ GLScene's PrepareCoronaTangentLookup: places the coronas in the lookup array, sorts them by ascending elevation,
  then sets the tangent boundaries between neighbouring coronas. }
procedure TOSWStaticImposterBuilderCoronas.PrepareCoronaTangentLookup;
var
  i, j: Integer;
  boundary: Single;
  corona: TOSWStaticImposterBuilderCorona;
begin
  SetLength(FCoronaTangentLookup, Count);
  // place them in the array and sort by ascending elevation
  for i := 0 to Count - 1 do
    FCoronaTangentLookup[i].corona := dep_0055E6AC(i);
  for i := 0 to Count - 2 do for j := i + 1 to Count - 1 do
    if FCoronaTangentLookup[j].corona.FElevation < FCoronaTangentLookup[i].corona.FElevation then begin
      corona := FCoronaTangentLookup[j].corona;
      FCoronaTangentLookup[j].corona := FCoronaTangentLookup[i].corona;
      FCoronaTangentLookup[i].corona := corona;
    end;
  // adjust min max then intermediate boundaries
  FCoronaTangentLookup[0].minTan := -1e30;
  FCoronaTangentLookup[Count - 1].maxTan := 1e30;
  for i := 0 to Count - 2 do begin
    boundary := dep_004A6914((0.5 * cPIdiv180) * (FCoronaTangentLookup[i].corona.FElevation
                                                 + FCoronaTangentLookup[i + 1].corona.FElevation));
    FCoronaTangentLookup[i].maxTan := boundary;
    FCoronaTangentLookup[i + 1].minTan := boundary;
  end;
end;

end.
