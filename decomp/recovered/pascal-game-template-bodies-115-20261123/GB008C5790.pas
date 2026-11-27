unit GB008C5790;
interface
{$G+}
uses GC008C5790;
type
TShiftX = set of (s0, s1, s2, s3, s4, s5, s6);
TPoint = record X, Y: Integer; end;
TFnt = class(TObject)
  function dep_00431A2C: Integer;
end;
TEd = class(TObject)
  function dep_008B072C: TPoint;
  function dep_008AB54C(const P: TPoint): TPoint;
  function dep_0048B64C(const P: TPoint): TPoint;
  function dep_008AC1C8: TFnt;
end;
TNode = class(TObject)
  F4: Integer;
  F8: TEd;
end;
TEv = procedure of object;
THint = class(TObject)
  Pad0: array[0..$44-4-1] of Byte;
  F44: Integer;
  F48: Integer;
  F4C: Integer;
  Pad1: array[0..$308-$50-1] of Byte;
  F308: TEv;
  procedure dep_0048B27C(V: Integer);
  procedure dep_0048B2A0(V: Integer);
  procedure dep_008A02BC(const S: string);
end;
TX = class(TObject)
  Pad0: array[0..$520-4-1] of Byte;
  F520: string;
  function dep_008C5D3C(B: Boolean): string;
  function dep_008C70D8: TNode;
  procedure dep_008C5C1C;
  procedure sub_008C5790(Sender: TObject; var Key: Word; Shift: TShiftX);
end;
function dep_0089FA2C: THint;
implementation
function TFnt.dep_00431A2C: Integer; begin Result := 0; end;
function TEd.dep_008B072C: TPoint; begin end;
function TEd.dep_008AB54C(const P: TPoint): TPoint; begin end;
function TEd.dep_0048B64C(const P: TPoint): TPoint; begin end;
function TEd.dep_008AC1C8: TFnt; begin Result := nil; end;
procedure THint.dep_0048B27C(V: Integer); begin end;
procedure THint.dep_0048B2A0(V: Integer); begin end;
procedure THint.dep_008A02BC(const S: string); begin end;
function TX.dep_008C5D3C(B: Boolean): string; begin end;
function TX.dep_008C70D8: TNode; begin Result := nil; end;
procedure TX.dep_008C5C1C; begin end;
function dep_0089FA2C: THint; begin Result := nil; end;
procedure TX.sub_008C5790(Sender: TObject; var Key: Word; Shift: TShiftX);
var C: TPoint;
begin
  if (Key = 32) and (Shift = [s2]) then
  begin
    F520 := dep_008C5D3C(True);
    C := dep_008C70D8.F8.dep_0048B64C(dep_008C70D8.F8.dep_008AB54C(dep_008C70D8.F8.dep_008B072C));
    dep_0089FA2C.dep_0048B27C(C.X);
    dep_0089FA2C.dep_0048B2A0(Abs(dep_008C70D8.F8.dep_008AC1C8.dep_00431A2C) + C.Y + 2);
    if dep_0089FA2C.F44 + dep_0089FA2C.F4C > dep_00900038.dep_0047A1C4 then
      dep_0089FA2C.dep_0048B2A0(C.Y - 2 - dep_0089FA2C.F4C);
    dep_0089FA2C.F308 := dep_008C5C1C;
    dep_0089FA2C.dep_008A02BC(F520);
  end;
end;
end.
