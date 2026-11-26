unit GB0057AF04;
//M TX.Create
//B TP.Create=4D29AC
interface
type
TEvt = procedure(Sender: TObject) of object;
T30 = class(TObject)
  Pad0: array[0..$178-$4-1] of Byte;
  F178: TEvt;
end;
TP = class(TObject)
  constructor Create;
end;
TX = class(TP)
  Pad0: array[0..$30-$4-1] of Byte;
  F30: T30;
  Pad1: array[0..$58-$34-1] of Byte;
  F58: Boolean;
  Pad2: array[0..$5C-$59-1] of Byte;
  F5C: Integer;
  F60: Integer;
  F64: Byte;
  F65: Boolean;
  F66: Boolean;
  F67: Boolean;
  Pad3: array[0..$D8-$68-1] of Byte;
  FD8: Double;
  FE0: Byte;
  FE1: Boolean;
  Pad4: array[0..$E4-$E2-1] of Byte;
  FE4: Integer;
  FE8: Word;
  Pad5: array[0..$FC-$EA-1] of Byte;
  FFC: Boolean;
  procedure dep_004D2BC4(V: Integer);
  procedure dep_004D2BE8(V: Integer);
  procedure dep_0057AFE8(Sender: TObject);
  constructor Create;
end;
implementation
constructor TP.Create; begin end;
procedure TX.dep_004D2BC4(V: Integer); begin end;
procedure TX.dep_004D2BE8(V: Integer); begin end;
procedure TX.dep_0057AFE8(Sender: TObject); begin end;
constructor TX.Create;
begin
  inherited Create;
  FE4 := 0;
  F58 := False;
  F67 := False;
  FFC := True;
  F65 := False;
  F5C := 0;
  FD8 := 0;
  dep_004D2BC4(800);
  dep_004D2BE8(600);
  F64 := 3;
  FE1 := False;
  FE8 := 0;
  F30.F178 := dep_0057AFE8;
end;
end.
