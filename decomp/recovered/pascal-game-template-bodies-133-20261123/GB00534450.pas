unit GB00534450;
interface
type
TP = class(TObject)
  Pad: array[0..$13-4] of Byte;
  F14: TObject;
  F18: TP;
  procedure V0; virtual;
  procedure V1; virtual;
  function V2: TP; virtual;
  function dep_0051F28C: Boolean;
  function dep_0051F270: Boolean;
  function dep_0051F3AC: Boolean;
end;
TX = class(TObject)
  Pad: array[0..$27-4] of Byte;
  F28: TObject;
  function dep_0052F5A8: Boolean;
  function dep_00530E14(const V: Variant; N: Integer): TObject;
  function sub_00534450(P: TP): Boolean;
end;
function dep_0051F560: Integer;
implementation
procedure TP.V0; begin end; procedure TP.V1; begin end;
function TP.V2: TP; begin Result := nil; end;
function TP.dep_0051F28C: Boolean; begin Result := False; end;
function TP.dep_0051F270: Boolean; begin Result := False; end;
function TP.dep_0051F3AC: Boolean; begin Result := False; end;
function TX.dep_0052F5A8: Boolean; begin Result := False; end;
function TX.dep_00530E14(const V: Variant; N: Integer): TObject; begin Result := nil; end;
function dep_0051F560: Integer; begin Result := 0; end;
function TX.sub_00534450(P: TP): Boolean;
var O: TObject;
begin
  Result := False;
  if dep_0052F5A8 and (P.dep_0051F28C or P.dep_0051F270 or P.dep_0051F3AC) then
    begin
      if P.dep_0051F270 then
        O := P.F18
      else if P.dep_0051F28C then
        O := P
      else
        O := P.F14;
      F28 := dep_00530E14(Integer(O), dep_0051F560);
      Result := F28 <> nil;
    end;
end;
end.
