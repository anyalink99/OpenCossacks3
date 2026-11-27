unit GB0056A49C;
interface
type
TX = class(TObject)
  Pad: array[0..$98-5] of Byte;
  F98: TX;
  Pad2: array[0..$A0-$9C-1] of Byte;
  FA0: TX;
  Pad3: array[0..$BC-$A4-1] of Byte;
  FBC: Integer;
  Pad4: array[0..$C8-$C0-1] of Byte;
  FC8: Integer;
  FCC: Integer;
  Pad5: array[0..$124-$D0-1] of Byte;
  F124: Integer;
  F128: Integer;
  F12C: Integer;
  procedure sub_0056A49C(var A, B: Integer; C: PInteger);
end;
implementation
procedure TX.sub_0056A49C(var A, B: Integer; C: PInteger);
var T: TX;
begin
  T := FA0;
  C := C;
  if T.F98 = Self then begin
    Self := T;
    A := F124;
    B := F128;
    C^ := F12C;
  end else begin
    A := FBC;
    B := FC8;
    C^ := FCC;
  end;
end;
end.
