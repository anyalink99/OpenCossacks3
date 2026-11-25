unit Scalar0080428C;

interface

uses SysUtils;

type
  TView_14 = class
    Reserved4: array[0..191] of Byte;
    FieldTimeLimit: Single;
    FieldMinDistance: Single;
    FieldAlpha: Single;
    ReservedD0: array[0..3] of Byte;
    FieldUVScale: Single;
    ReservedD8: array[0..56095] of Byte;
    FieldMarkWidth: Single;
  end;

  TOSWBTrailFXView = class
    Reserved4: array[0..15] of Byte;
    View14: TView_14;
    function ReadScalar(const Name: AnsiString): Single;
  end;

implementation

function TOSWBTrailFXView.ReadScalar(const Name: AnsiString): Single;
begin
  if SameText(Name, 'TimeLimit') then
    Result := View14.FieldTimeLimit
  else if SameText(Name, 'MinDistance') then
    Result := View14.FieldMinDistance
  else if SameText(Name, 'Alpha') then
    Result := View14.FieldAlpha
  else if SameText(Name, 'UVScale') then
    Result := View14.FieldUVScale
  else if SameText(Name, 'MarkWidth') then
    Result := View14.FieldMarkWidth
  else
    Result := 0;
end;

end.
