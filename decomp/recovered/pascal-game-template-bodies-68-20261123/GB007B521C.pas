unit GB007B521C;
{$G+}
interface
uses GC007B521C;
type
TW007B521C_0 = class;
TW007B521C_1 = class;
TV007B521C = class;
TW007B521C_3 = class;
TW007B521C_0 = class(TObject)
  Pad0: array[0..103] of Byte;
  F6C: TW007B521C_1;
end;
TW007B521C_1 = class(TObject)
  function dep_00732850(P0: TObject): Boolean;
end;
TV007B521C = class(TObject)
  Pad0: array[0..223] of Byte;
  FE4: Integer;
  FE8: Integer;
  Pad1: array[0..3] of Byte;
  FF0: Integer;
  FF4: Integer;
  Pad2: array[0..131] of Byte;
  F17C: TW007B521C_3;
  procedure sub_007B521C;
end;
TW007B521C_3 = class(TObject)
  procedure dep_004AA168(var P0);
end;
implementation
var
  dep_008FA508: TW007B521C_0 absolute GC007B521C.dep_008FA508;
function TW007B521C_1.dep_00732850(P0: TObject): Boolean;
begin Result := False; end;
procedure TW007B521C_3.dep_004AA168(var P0);
begin end;
procedure TV007B521C.sub_007B521C;
var L0: TW007B521C_0; S0: array[0..0] of Integer; S4: array[0..0] of Integer; S8: array[0..0] of Integer; SC: array[0..0] of Single;
begin
  L0 := dep_008FA508;
  if not L0.F6C.dep_00732850(Self) then Exit;
  S0[0] := FE8;
  S4[0] := FF0;
  S8[0] := FF4;
  SC[0] := FE4;
  F17C.dep_004AA168(S0[0]);
end;
end.
