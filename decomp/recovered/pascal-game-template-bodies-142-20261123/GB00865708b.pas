unit GB00865708b;
interface
type
TXStateMachineStackItem = record
  S1: AnsiString;
  S2: AnsiString;
  X: Integer;
end;
TC00894DBC = class(TObject)
  constructor dep_008958C4(P: TObject);
  procedure dep_00898270(Src: TObject; Z: Integer);
end;
TX = class(TObject)
  F4: array of TXStateMachineStackItem;
  F8: TC00894DBC;
  procedure dep_00866140;
  procedure sub_00865708(Src: TX);
end;
implementation
constructor TC00894DBC.dep_008958C4(P: TObject); begin end;
procedure TC00894DBC.dep_00898270(Src: TObject; Z: Integer); begin end;
procedure TX.dep_00866140; begin end;
procedure TX.sub_00865708(Src: TX);
var O: TC00894DBC;
begin
  F4 := Src.F4;
  dep_00866140;
  if Src.F8 <> nil then begin
    F8 := TC00894DBC.dep_008958C4(nil);
    F8.dep_00898270(Src.F8, 0);
  end;
end;
end.
