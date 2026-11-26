unit GB008646D8;
//META {"keep_classes": ["TC008625E4"]}
interface
type
TS = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  function V1C: AnsiString; virtual;
end;
TC008625E4 = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: TS;
end;
TV = class(TObject)
  function dep_00863B54: Integer;
  function dep_00863AA0(I: Integer): TObject;
  function sub_008646D8: AnsiString;
end;
function dep_006BE484(const S: AnsiString): AnsiString;
implementation
procedure TS.V0; begin end;
procedure TS.V1; begin end;
procedure TS.V2; begin end;
procedure TS.V3; begin end;
procedure TS.V4; begin end;
procedure TS.V5; begin end;
procedure TS.V6; begin end;
function TS.V1C: AnsiString; begin end;
function TV.dep_00863B54: Integer; begin Result := 0; end;
function TV.dep_00863AA0(I: Integer): TObject; begin Result := nil; end;
function dep_006BE484(const S: AnsiString): AnsiString; begin end;
function TV.sub_008646D8: AnsiString;
var I: Integer;
begin
  Result := '';
  for I := 0 to dep_00863B54 - 1 do
    if dep_00863AA0(I) is TC008625E4 then
      Result := Result + dep_006BE484(TC008625E4(dep_00863AA0(I)).F20.V1C);
  Result := dep_006BE484(Result);
end;
end.
