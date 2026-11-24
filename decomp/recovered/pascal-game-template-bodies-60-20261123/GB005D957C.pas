unit GB005D957C;
interface
type
TV005D957C = class;
TW005D957C_1 = class;
TW005D957C_2 = class;
TW005D957C_3 = class;
TW005D957C_4 = class;
TV005D957C = class(TObject)
  function dep_00425DDC: Integer;
  function dep_005D9008(P0: Integer): TW005D957C_1;
  procedure sub_005D957C;
end;
TW005D957C_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW005D957C_3;
  Pad1: array[0..31] of Byte;
  F30: TW005D957C_2;
end;
TW005D957C_2 = class(TObject)
  procedure dep_004A96C4;
  procedure dep_004A9C10(P0: Integer);
  procedure dep_004A9D04(P0: Single; P1: Single; P2: Single);
end;
TW005D957C_3 = class(TObject)
  Pad0: array[0..67] of Byte;
  F48: TW005D957C_4;
end;
TW005D957C_4 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Single;
  Pad1: array[0..3] of Byte;
  F20: Single;
  F24: Single;
  Pad2: array[0..3] of Byte;
  F2C: Single;
end;
implementation
function TV005D957C.dep_00425DDC: Integer;
begin Result := 0; end;
function TV005D957C.dep_005D9008(P0: Integer): TW005D957C_1;
begin Result := nil; end;
procedure TW005D957C_2.dep_004A96C4;
begin end;
procedure TW005D957C_2.dep_004A9C10(P0: Integer);
begin end;
procedure TW005D957C_2.dep_004A9D04(P0: Single; P1: Single; P2: Single);
begin end;
procedure TV005D957C.sub_005D957C;
var L0: Integer; I1: Integer;
begin
  L0 := dep_00425DDC;
  for I1 := (L0 - 1) downto 0 do begin
if dep_005D9008(I1).FC <> nil then begin
dep_005D9008(I1).F30.dep_004A96C4;
dep_005D9008(I1).F30.dep_004A9C10((Integer(dep_005D9008(I1).FC.F48) + 24));
dep_005D9008(I1).F30.dep_004A9D04(dep_005D9008(I1).FC.F48.F24, 0.0, dep_005D9008(I1).FC.F48.F20);
dep_005D9008(I1).F30.dep_004A9C10((Integer(dep_005D9008(I1).FC.F48) + 36));
dep_005D9008(I1).F30.dep_004A9D04(dep_005D9008(I1).FC.F48.F18, 0.0, dep_005D9008(I1).FC.F48.F2C);
dep_005D9008(I1).F30.dep_004A9C10((Integer(dep_005D9008(I1).FC.F48) + 24));
end;
end;
end;
end.
