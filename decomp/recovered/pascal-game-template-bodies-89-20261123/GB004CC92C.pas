unit GB004CC92C;
//SYM TX.sub_004CC92C
interface
type
TF = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
end;
TX = class(TObject)
  F4: TF;
  F8: Integer;
  FC: Boolean;
  procedure sub_004CC92C(B: Boolean);
end;
implementation
procedure TX.sub_004CC92C(B: Boolean);
begin
  if (B <> FC) and (F4 <> nil) then begin
    if FC then Dec(F4.F10) else Inc(F4.F10);
    FC := B;
  end;
end;
end.
