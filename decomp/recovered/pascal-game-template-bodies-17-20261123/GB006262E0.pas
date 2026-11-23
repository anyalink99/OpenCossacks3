unit GB006262E0;
interface
type
TV006262E0 = class;
TV006262E0 = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: Byte;
  procedure sub_006262E0(A: Integer; B: Byte);
end;
function dep_0040BE30(const P0: AnsiString; P1: Integer): Boolean;
implementation
function dep_0040BE30(const P0: AnsiString; P1: Integer): Boolean;
begin Result := False; end;
procedure TV006262E0.sub_006262E0(A: Integer; B: Byte);
begin
  if not dep_0040BE30('OverrideTLFAnimation', A) then Exit;
  F34 := B;
end;
end.
