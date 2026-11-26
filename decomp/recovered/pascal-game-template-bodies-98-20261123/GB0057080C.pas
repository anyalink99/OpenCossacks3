unit GB0057080C;
interface
type TV = class(TObject)
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  function V3(var A; N: Integer): Integer; virtual; abstract;
end;
PV = ^TV;
function sub_0057080C(var A; B, C: Integer; D: PV): Integer; cdecl;
implementation

function sub_0057080C(var A; B, C: Integer; D: PV): Integer; cdecl;
begin
  if (B = 0) or (C = 0) then
    Result := 0
  else
    try
      Result := D^.V3(A, B * C) div Cardinal(B);
    except
      Result := 0;
    end;
end;
end.
