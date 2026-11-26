unit GB005BB19C;
interface
type
TQ = class(TObject) F4: Integer; F8: Integer; FC: Integer; F10: TObject; end;
TB = record F0, F4, F8, FC: Integer; end;
PB = ^TB;
TM = procedure of object;
TT = class(TObject)
  F4: Integer; F8: Integer; FC: Byte; FD: Boolean;
  procedure dep_0042E240(M: TM);
end;
TX = class(TT)
  Pad0: array[0..$40-$10-1] of Byte;
  F40: PB;
  F44: TQ;
  procedure dep_005BB184;
  procedure dep_005BB178;
  procedure dep_005BB1F0;
  procedure Execute;
end;
procedure dep_005B41B8(O: TObject; A, B, C: Integer);
implementation
procedure TT.dep_0042E240(M: TM); begin end;
procedure TX.dep_005BB184; begin end;
procedure TX.dep_005BB178; begin end;
procedure TX.dep_005BB1F0; begin end;
procedure dep_005B41B8(O: TObject; A, B, C: Integer); begin end;
procedure TX.Execute;
begin
  while not FD do
    if F40.FC > 0 then begin
      dep_0042E240(dep_005BB184);
      dep_005B41B8(F44.F10, F44.F4, F44.F8, F44.FC);
      F44.Free;
      dep_005BB1F0;
    end;
  dep_0042E240(dep_005BB178);
end;
end.
