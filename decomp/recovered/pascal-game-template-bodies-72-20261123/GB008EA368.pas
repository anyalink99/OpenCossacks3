unit GB008EA368;
interface
type
TRF = set of (rfReplaceAll, rfIgnoreCase);
TW360 = class(TObject)
  function dep_005DDBE8(const S: AnsiString): AnsiString;
end;
TW364 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Byte;
  function dep_005DE22C(const A, B: AnsiString; C: Byte): AnsiString;
end;
TW368 = class(TObject)
  function dep_008E86A4: AnsiString;
end;
TV008EA368 = class(TObject)
  Pad0: array[0..$360-5] of Byte;
  F360: TW360;
  F364: TW364;
  F368: TW368;
  function GetText(const S: AnsiString): WideString;
end;
function dep_00412404(const S, OldPattern, NewPattern: AnsiString; Flags: TRF): AnsiString;
implementation
function TW360.dep_005DDBE8(const S: AnsiString): AnsiString; begin Result := ''; end;
function TW364.dep_005DE22C(const A, B: AnsiString; C: Byte): AnsiString; begin Result := ''; end;
function TW368.dep_008E86A4: AnsiString; begin Result := ''; end;
function dep_00412404(const S, OldPattern, NewPattern: AnsiString; Flags: TRF): AnsiString; begin Result := ''; end;
function TV008EA368.GetText(const S: AnsiString): WideString;
begin
  if F368.dep_008E86A4 = '' then
    Result := F360.dep_005DDBE8(S)
  else
    Result := F364.dep_005DE22C(F368.dep_008E86A4, S, F364.F10);
  if Result = '' then Result := S;
  Result := dep_00412404(Result, #13#10, ' ', [rfReplaceAll, rfIgnoreCase]);
  Result := dep_00412404(Result, #10#13, ' ', [rfReplaceAll, rfIgnoreCase]);
end;
end.
