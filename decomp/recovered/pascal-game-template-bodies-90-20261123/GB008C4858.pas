unit GB008C4858;
interface
type
TCaption = type AnsiString;
TC = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  function V15: Boolean; virtual;
  function dep_0043F5B8: TCaption;
end;
TG = class(TObject)
  function dep_0047CF44: AnsiString;
end;
TX = class(TObject)
  Pad0: array[0..$348-5] of Byte;
  F348: TC;
  Pad1: array[0..$504-$34C-1] of Byte;
  F504: Integer;
  Pad2: array[0..$514-$508-1] of Byte;
  F514: AnsiString;
  procedure dep_008C46D4;
  procedure dep_008C4924;
  procedure sub_008C4858;
end;
var dep_008FC6AC: ^TG;
implementation
procedure TC.V0; begin end;
procedure TC.V1; begin end;
procedure TC.V2; begin end;
procedure TC.V3; begin end;
procedure TC.V4; begin end;
procedure TC.V5; begin end;
procedure TC.V6; begin end;
procedure TC.V7; begin end;
procedure TC.V8; begin end;
procedure TC.V9; begin end;
procedure TC.V10; begin end;
procedure TC.V11; begin end;
procedure TC.V12; begin end;
procedure TC.V13; begin end;
procedure TC.V14; begin end;
function TC.V15: Boolean; begin Result := False; end;
function TC.dep_0043F5B8: TCaption; begin end;
function TG.dep_0047CF44: AnsiString; begin end;
function dep_00846868(const A, B: AnsiString): AnsiString; begin end;
procedure TX.dep_008C46D4; begin end;
procedure TX.dep_008C4924; begin end;
procedure TX.sub_008C4858;
begin
  if (F504 <> 0) and F348.V15 and (F348.dep_0043F5B8 <> '') then begin
    F514 := dep_00846868(dep_008FC6AC^.dep_0047CF44, F348.dep_0043F5B8);
    dep_008C46D4;
    dep_008C4924;
  end;
end;
end.
