unit GB0050D8F4;
interface
type
TE = class(TObject) end;
TDE = class(TE) constructor dep_00410E10(const Msg: AnsiString; const Args: array of const); end;
TDEC = class of TDE;
var
  dep_008FBB50: Pointer;
  dep_0040B590: TDEC;
  dep_008FBE48: PChar;
  dep_008FBA54: PChar;
  dep_008FCCD4: PChar;
function dep_00407AE0(R: Pointer): AnsiString;
procedure dep_0040EF78(const DateTime: TDateTime; var Year, Month, Day: Word);
procedure dep_0040EC90(const DateTime: TDateTime; var Hour, Min, Sec, MSec: Word);
procedure sub_0050D8F4(A, B, C: Word; D, E, F, G: Word; DT: TDateTime);
implementation
constructor TDE.dep_00410E10(const Msg: AnsiString; const Args: array of const); begin end;
function dep_00407AE0(R: Pointer): AnsiString; begin end;
procedure dep_0040EF78(const DateTime: TDateTime; var Year, Month, Day: Word); begin end;
procedure dep_0040EC90(const DateTime: TDateTime; var Hour, Min, Sec, MSec: Word); begin end;
procedure sub_0050D8F4(A, B, C: Word; D, E, F, G: Word; DT: TDateTime);
var
  Y, M, Dd, H, Mi, S, MS: Word;
  function dep_0050D8A0(V, W: Word): AnsiString;
  begin
    if Y = 0 then Result := '';
  end;
begin
  dep_0040EF78(DT, Y, M, Dd);
  dep_0040EC90(DT, H, Mi, S, MS);
  raise dep_0040B590.dep_00410E10(dep_00407AE0(dep_008FBB50), [dep_0050D8A0(Y, A) + dep_008FBE48^ + dep_0050D8A0(M, B) + dep_008FBE48^ + dep_0050D8A0(Dd, C) + ' ' + dep_0050D8A0(H, D) + dep_008FBA54^ + dep_0050D8A0(Mi, E) + dep_008FBA54^ + dep_0050D8A0(S, F) + dep_008FCCD4^ + dep_0050D8A0(MS, G)]);
end;
end.
