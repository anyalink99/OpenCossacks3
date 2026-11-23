unit GB00866E6C;
interface
type
TW00866E6C_0 = class;
TV00866E6C = class;
TW00866E6C_0 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
end;
TV00866E6C = class(TObject)
  function dep_00866D3C: TW00866E6C_0;
  function sub_00866E6C: Integer;
end;
function dep_00705944: Integer;
function dep_007071F0(P0: Integer; P1: Integer; P2: Integer): Integer;
implementation
function TV00866E6C.dep_00866D3C: TW00866E6C_0;
begin Result := nil; end;
function dep_00705944: Integer;
begin Result := 0; end;
function dep_007071F0(P0: Integer; P1: Integer; P2: Integer): Integer;
begin Result := 0; end;
function TV00866E6C.sub_00866E6C: Integer;
var L0: TW00866E6C_0;
begin
  L0 := dep_00866D3C;
  if L0 <> nil then begin
Result := dep_007071F0(dep_00705944, L0.F10, 0);
Exit;
end;
  Result := 0;
end;
end.
