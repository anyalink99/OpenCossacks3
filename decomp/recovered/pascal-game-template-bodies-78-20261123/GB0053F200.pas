unit GB0053F200;
interface
type
TX = class(TObject)
  Pad0: array[0..$F0-$4-1] of Byte;
  FF0: Single;
  function dep_0053F5B8(C: Char): Single;
  procedure sub_0053F200(const Text: AnsiString; Sep: Char; MaxW: Single; var Res: AnsiString);
end;
implementation
function TX.dep_0053F5B8(C: Char): Single; begin end;
procedure TX.sub_0053F200(const Text: AnsiString; Sep: Char; MaxW: Single; var Res: AnsiString);
var
  P0: PChar;
  P: record Q: PChar; end;
  LS: PChar;
  W, CW: Single;
  J: Integer;
  IsSp: Boolean;
  Sp: PChar;
  I, K: Integer;
  C: Char;
begin
  SetLength(Res, Length(Text) * 2);
  P0 := PChar(Res);
  P.Q := P0;
  Sp := nil;
  LS := nil;
  I := 1;
  J := 1;
  W := 0;
  while I <= Length(Text) do
  begin
    if Text[I] = Sep then
    begin
      P.Q^ := Sep;
      Inc(P.Q);
      Sp := nil;
      LS := nil;
      W := 0;
      Inc(I);
      Continue;
    end;
    C := Text[I];
    IsSp := C in [#9, ' '..'/', ':'..'<', '>'..'@', '['..'^', '`', '{'..'~'];
    if IsSp then
      Sp := nil;
    CW := dep_0053F5B8(C);
    if CW <= 0 then
    begin
      Inc(I);
      Continue;
    end;
    W := W + CW + FF0;
    if W >= MaxW then
    begin
      if Sp = LS then
      begin
        P.Q^ := Sep;
        Inc(P.Q);
        Sp := nil;
      end
      else if Sp <> nil then
      begin
        for K := Integer(P.Q) - Integer(Sp) downto 1 do
          Sp[K] := Sp[K - 1];
        Sp^ := Sep;
        P.Q := Sp;
        I := J;
        Inc(P.Q);
      end
      else
      begin
        P.Q^ := Sep;
        Inc(P.Q);
      end;
      LS := Sp;
      W := 0;
    end;
    if not IsSp and (Sp = nil) then
    begin
      Sp := P.Q;
      J := I;
      if LS = nil then
        LS := Sp;
    end;
    P.Q^ := Text[I];
    Inc(P.Q);
    Inc(I);
  end;
  SetLength(Res, P.Q - P0);
end;
end.
