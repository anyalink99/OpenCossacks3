unit GB00834BCC;
interface
type
TE = (e0,e1,e2,e3,e4,e5,e6,e7);
TS = set of TE;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TS;
  Pad1: array[0..2] of Byte;
  F10: AnsiString;
  procedure sub_00834BCC(const Value: AnsiString);
end;
implementation
procedure TX.sub_00834BCC(const Value: AnsiString);
begin
  if F10 <> Value then begin
    FC := FC + [e1];
    F10 := Value;
  end;
end;
end.
