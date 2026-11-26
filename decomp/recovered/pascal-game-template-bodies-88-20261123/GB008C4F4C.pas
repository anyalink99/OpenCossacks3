unit GB008C4F4C;
interface
type
TC = class(TObject)
  function dep_0048BB34: AnsiString;
end;
TR = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
end;
TQ = class(TObject)
  F4: TR;
end;
TS = class(TObject)
  Pad0: array[0..$3A8-5] of Byte;
  F3A8: TC;
  Pad1: array[0..$500-$3AC-1] of Byte;
  F500: Boolean;
  Pad2: array[0..2] of Byte;
  F504: Pointer;
  function dep_008C70D8: TQ;
  procedure dep_008C3EF0;
  procedure MEDescriptionChange(Sender: TObject);
end;
implementation
function TC.dep_0048BB34: AnsiString; begin end;
function TS.dep_008C70D8: TQ; begin Result := nil; end;
procedure TS.dep_008C3EF0; begin end;
procedure TS.MEDescriptionChange(Sender: TObject);
begin
  if (F504 <> nil) and (dep_008C70D8 <> nil) then begin
    dep_008C70D8.F4.FC := F3A8.dep_0048BB34;
    F500 := True;
    dep_008C3EF0;
  end;
end;
end.
