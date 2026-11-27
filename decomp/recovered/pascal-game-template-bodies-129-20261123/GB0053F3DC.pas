unit GB0053F3DC;
interface
type
TWArr = array[0..100000000] of WideChar;
PWArr = ^TWArr;
TX = class(TObject)
  Pad0: array[0..$F0-5] of Byte;
  FF0: Single;
  function dep_0053F620(C: WideChar): Single;
  procedure sub_0053F3DC(const S: WideString; Brk: WideChar; MaxW: Single; var Res: WideString);
end;
var dep_008F613C: WideString;
function dep_0053E000(const A, B: WideString): Integer;
implementation
function TX.dep_0053F620(C: WideChar): Single; begin Result := 0; end;
function dep_0053E000(const A, B: WideString): Integer; begin Result := 0; end;
procedure TX.sub_0053F3DC(const S: WideString; Brk: WideChar; MaxW: Single; var Res: WideString);
var Start, P, Q: PWideChar; W, CW: Single; SaveI: Integer; Sep: Boolean;
  I, J: Integer; Last: PWArr;
begin
  SetLength(Res, Length(S) * 2);
  Start := PWideChar(Res);
  P := Start;
  Last := nil;
  Q := nil;
  I := 1;
  SaveI := 1;
  W := 0;
  while I <= Length(S) do
  begin
    if S[I] = Brk then
    begin
      P^ := Brk;
      Inc(P);
      Last := nil;
      Q := nil;
      W := 0;
      Inc(I);
      Continue;
    end;
    Sep := dep_0053E000(S[I], dep_008F613C) > 0;
    if Sep then Last := nil;
    CW := dep_0053F620(S[I]);
    if CW <= 0 then
    begin
      Inc(I);
      Continue;
    end;
    W := W + CW + FF0;
    if W >= MaxW then
    begin
      if PWideChar(Last) = Q then
      begin
        P^ := Brk;
        Inc(P);
        Last := nil;
      end
      else if Last <> nil then
      begin
        for J := (Integer(P) - Integer(Last)) div 2 downto 1 do
          Last^[J] := Last^[J - 1];
        Last^[0] := Brk;
        P := PWideChar(Last);
        I := SaveI;
        Inc(P);
      end
      else
      begin
        P^ := Brk;
        Inc(P);
      end;
      Q := PWideChar(Last);
      W := 0;
    end;
    if not Sep and (Last = nil) then
    begin
      Last := PWArr(P);
      SaveI := I;
      if Q = nil then Q := PWideChar(Last);
    end;
    P^ := S[I];
    Inc(P);
    Inc(I);
  end;
  SetLength(Res, (Integer(P) - Integer(Start)) div 2);
end;
end.
