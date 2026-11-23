unit GB00625E4C;
interface
type
TV00625E4C = class;
TW00625E4C_1 = class;
TV00625E4C = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Single;
  F10: Integer;
  Pad1: array[0..7] of Byte;
  F1C: Integer;
  Pad2: array[0..19] of Byte;
  F34: Byte;
  Pad3: array[0..2] of Byte;
  F38: Single;
  procedure dep_004CC5B4(P0: TObject);
  procedure sub_00625E4C(A: TW00625E4C_1);
end;
TW00625E4C_1 = class(TObject)
  procedure dep_0042A020;
  function dep_00429E48: Single;
  procedure dep_004294D4(var P0; P1: Integer);
  function dep_0042955C: Integer;
end;
implementation
procedure TV00625E4C.dep_004CC5B4(P0: TObject);
begin end;
procedure TW00625E4C_1.dep_0042A020;
begin end;
function TW00625E4C_1.dep_00429E48: Single;
begin Result := 0; end;
procedure TW00625E4C_1.dep_004294D4(var P0; P1: Integer);
begin end;
function TW00625E4C_1.dep_0042955C: Integer;
begin Result := 0; end;
procedure TV00625E4C.sub_00625E4C(A: TW00625E4C_1);
begin
  dep_004CC5B4(A);
  A.dep_0042A020;
  FC := A.dep_00429E48;
  A.dep_004294D4(F10, 12);
  A.dep_004294D4(F1C, 12);
  F34 := A.dep_0042955C;
  F38 := A.dep_00429E48;
end;
end.
