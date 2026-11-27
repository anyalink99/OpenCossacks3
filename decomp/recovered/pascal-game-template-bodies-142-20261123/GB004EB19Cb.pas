unit GB004EB19Cb;
interface
type
TEv = procedure(Sender: TObject) of object;
TD00434D58 = class(TObject)
  Pad: array[0..$10-5] of Byte;
  FEv: TEv;
  constructor dep_00434D58;
end;
TD00434D58C = class of TD00434D58;
TP = class(TObject)
  constructor Create;
end;
TX = class(TP)
  Pad: array[0..$30-5] of Byte;
  FO: array[0..5] of TD00434D58;
  FS: array[0..5] of string;
  constructor Create;
  procedure dep_004EB558(Sender: TObject);
end;
var dep_004305D0: TD00434D58C;
implementation
constructor TD00434D58.dep_00434D58; begin end;
constructor TP.Create; begin end;
procedure TX.dep_004EB558(Sender: TObject); begin end;
constructor TX.Create;
var I: Byte; O: TD00434D58;
begin
  inherited Create;
  for I := 0 to 5 do begin
    FO[I] := dep_004305D0.dep_00434D58;
    FO[I].FEv := dep_004EB558;
    FS[I] := '';
  end;
end;
end.
