unit GB00764CC0;
interface
type
TA = class(TObject) end;
TDA = class(TA) constructor dep_0082AAB4; end;
TDAC = class of TDA;
TP = class(TObject)
  constructor Create;
end;
TX = class(TP)
  Pad0: array[0..$A8-5] of Byte;
  FA8: Pointer;
  Pad1: array[0..$C8-$AC-1] of Byte;
  FC8: Single;
  FCC: Single;
  FD0: Integer;
  FD4: Integer;
  FD8: Single;
  FDC: TA;
  procedure dep_004CC3C0(B: Boolean);
  constructor Create;
end;
var
  dep_0082888C: TDAC;
  dep_00764B50: Pointer;
procedure dep_00406E7C(var A: Pointer; T: Pointer);
implementation
procedure dep_00406E7C(var A: Pointer; T: Pointer); begin end;
constructor TDA.dep_0082AAB4; begin end;
constructor TP.Create; begin end;
procedure TX.dep_004CC3C0(B: Boolean); begin end;
constructor TX.Create;
begin
  inherited Create;
  FDC := dep_0082888C.dep_0082AAB4;
  FC8 := 0.01;
  FCC := 0.3;
  FD0 := 0;
  FD4 := 0;
  FD8 := 0.5;
  dep_004CC3C0(True);
  dep_00406E7C(FA8, dep_00764B50);
end;
end.
