unit Scalar0080094C;

interface

uses SysUtils;

type
  TView_14 = class
    Reserved4: array[0..179] of Byte;
    FieldPlanetRadius: Single;
    FieldAtmosphereRadius: Single;
    FieldOpacity: Single;
  end;

  TOSWBAtmosphereFXView = class
    Reserved4: array[0..15] of Byte;
    View14: TView_14;
    function ReadScalar(const Name: AnsiString): Single;
  end;

implementation

function TOSWBAtmosphereFXView.ReadScalar(const Name: AnsiString): Single;
begin
  if SameText(Name, 'Opacity') then
    Result := View14.FieldOpacity
  else if SameText(Name, 'AtmosphereRadius') then
    Result := View14.FieldAtmosphereRadius
  else if SameText(Name, 'PlanetRadius') then
    Result := View14.FieldPlanetRadius
  else
    Result := 0;
end;

end.
