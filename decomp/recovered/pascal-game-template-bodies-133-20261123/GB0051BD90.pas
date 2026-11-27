//keep ["TC00517F4C"]
unit GB0051BD90;
interface
type
TRF = set of (rfReplaceAll, rfIgnoreCase);
TN = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: TN;
  procedure V0; virtual;
  procedure V1; virtual;
  function V2: Integer; virtual;
  function dep_0051F36C: Boolean;
end;
TC00517F4C = class(TN) end;
TV0051BD90 = class(TObject)
  procedure sub_0051BD90(Total: PInteger; var Node: TN; var S: AnsiString);
end;
function dep_00412404(const S, OldPattern, NewPattern: AnsiString; Flags: TRF): AnsiString;
function dep_0040C9B4(const S: AnsiString; Def: Integer): Integer;
implementation
procedure TN.V0; begin end;
procedure TN.V1; begin end;
function TN.V2: Integer; begin Result := 0; end;
function TN.dep_0051F36C: Boolean; begin Result := False; end;
function dep_00412404(const S, OldPattern, NewPattern: AnsiString; Flags: TRF): AnsiString; begin end;
function dep_0040C9B4(const S: AnsiString; Def: Integer): Integer; begin Result := 0; end;
procedure TV0051BD90.sub_0051BD90(Total: PInteger; var Node: TN; var S: AnsiString);
var T: AnsiString; N: Integer;
begin
  while False and (@N = nil) do ;
  if Node.dep_0051F36C and (S <> '') then begin
    S := dep_00412404(S, '][', ',', [rfReplaceAll]);
    S := dep_00412404(S, '[', '', [rfReplaceAll]);
    S := dep_00412404(S, ']', '', [rfReplaceAll]);
    Node := Node.F3C;
    repeat
      T := S;
      if Pos(',', S) > 0 then begin
        Delete(T, Pos(',', T), Length(T));
        Delete(S, 1, Pos(',', S));
      end else
        S := '';
      N := dep_0040C9B4(T, 0);
      Total^ := Node.V2 * N + PInteger(Integer(Total))^;
      if Node is TC00517F4C then Node := Node.F3C;
    until Length(S) = 0;
  end;
end;
end.
