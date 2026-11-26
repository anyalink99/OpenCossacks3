unit GB007714A0;
interface
type
TThreadMethod = procedure of object;
TQ = class(TObject)
  Pad0: array[0..$74-5] of Byte;
  F74: Byte;
end;
TP = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: Boolean;
  Pad65: array[0..$348-$65-1] of Byte;
  F348: Integer;
  Pad34C: Integer;
  F350: Double;
  F358: Boolean;
  Pad359: array[0..2] of Byte;
  F35C: TQ;
end;
TX = class(TObject)
  Pad0: array[0..$D-5] of Byte;
  FD: Boolean;
  PadE: array[0..$40-$E-1] of Byte;
  F40: TP;
  procedure dep_0042E240(M: TThreadMethod);
  procedure dep_007713DC;
  procedure dep_00771310;
  procedure sub_007714A0;
end;
implementation
procedure dep_0040842C(Ms: Integer); stdcall; begin end;
procedure TX.dep_0042E240(M: TThreadMethod); begin end;
procedure TX.dep_007713DC; begin end;
procedure TX.dep_00771310; begin end;
procedure TX.sub_007714A0;
begin
  while not FD do
    if (F40 <> nil) and (F40.F35C <> nil) and (F40.F35C.F74 = 2) then begin
      dep_0042E240(dep_007713DC);
      if F40.F358 and (F40.F348 > 0) and F40.F64 and (F40.F350 > 1.0) then
        dep_0042E240(dep_00771310);
      dep_0040842C(10);
    end else
      dep_0040842C(100);
end;
end.