unit GB006264A4;
interface
type
TV006264A4 = class;
TV006264A4 = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: Byte;
  function sub_006264A4(A: Integer): Byte;
end;
function dep_0040BE30(const P0: AnsiString; P1: Integer): Boolean;
implementation
function dep_0040BE30(const P0: AnsiString; P1: Integer): Boolean;
begin Result := False; end;
function TV006264A4.sub_006264A4(A: Integer): Byte;
begin
  if dep_0040BE30('OverrideTLFAnimation', A) then begin
Result := F34;
Exit;
end;
  Result := 0;
end;
end.
