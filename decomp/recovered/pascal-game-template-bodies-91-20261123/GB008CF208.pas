unit GB008CF208;
//SYM TfrmDebug.Create
//BINDS {"GB008CF208.TP008CF208.Create": 4673028}
interface
type
TP008CF208 = class(TObject)
  constructor Create(AOwner: TObject);
end;
TE = class(TObject)
  constructor dep_00862740;
  procedure dep_00862854(const S: AnsiString);
end;
TEC = class of TE;
TApp = class(TObject) function dep_0047CF44: AnsiString; end;
TfrmDebug = class(TP008CF208)
  Pad: array[4..$34F] of Byte; F350: TE;
  constructor Create(AOwner: TObject);
end;
var dep_0086245C: TEC;
var dep_008FC6AC: ^TApp;
var dep_00905C32: Boolean;
function dep_0040D0A4(const S: AnsiString): AnsiString;
implementation
constructor TP008CF208.Create(AOwner: TObject); begin end;
constructor TE.dep_00862740; begin end;
procedure TE.dep_00862854(const S: AnsiString); begin end;
function TApp.dep_0047CF44: AnsiString; begin Result := ''; end;
function dep_0040D0A4(const S: AnsiString): AnsiString; begin Result := ''; end;
constructor TfrmDebug.Create(AOwner: TObject);
var O: TE;
begin
  inherited Create(AOwner);
  O := dep_0086245C.dep_00862740;
  F350 := O;
  if not dep_00905C32 then
    O.dep_00862854(dep_0040D0A4(dep_008FC6AC^.dep_0047CF44) + '\' + 'scripts' + '\' + 'editor.aix');
end;
end.
