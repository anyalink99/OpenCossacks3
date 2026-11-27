unit GB00893300;
interface
type
TReplaceFlag = (rfReplaceAll, rfIgnoreCase);
TReplaceFlags = set of TReplaceFlag;
const cS = [rfReplaceAll, rfIgnoreCase];
type
TX = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: AnsiString;
  procedure sub_00893300(S: AnsiString);
end;
function dep_004A17E8(const S: AnsiString): AnsiString;
function dep_00412404(const S, OldPattern, NewPattern: AnsiString; Flags: TReplaceFlags): AnsiString;
implementation
function dep_004A17E8(const S: AnsiString): AnsiString; begin Result := ''; end;
function dep_00412404(const S, OldPattern, NewPattern: AnsiString; Flags: TReplaceFlags): AnsiString; begin Result := ''; end;
procedure TX.sub_00893300(S: AnsiString);
begin
  F1C := dep_00412404(dep_004A17E8(S), '\\', '\', cS);
end;
end.
