unit GB0070A7F0;
interface
type
TT = class;
TV = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: Integer;
  F18: TT;
end;
TN = class(TObject)
  function dep_00865328: Integer;
  function dep_00865338(const S: AnsiString): Integer;
  procedure dep_00865374(I: Integer; var S: AnsiString);
  procedure dep_008653AC(I: Integer; var S: AnsiString);
end;
TT = class(TObject)
  Pad0: array[0..$2C-5] of Byte;
  F2C: Byte;
  function dep_0051FCC8(const S: AnsiString): TV;
  procedure sub_0070A7F0(Node: TN; const P: AnsiString; const Idx: AnsiString);
end;
function dep_0040C9B4(const S: AnsiString; D: Integer): Integer;
function dep_0089A5D4(const S: AnsiString; D: Extended): Extended;
function dep_0040CB04(const S: AnsiString; D: Boolean): Boolean;
implementation
function TN.dep_00865328: Integer; begin Result := 0; end;
function TN.dep_00865338(const S: AnsiString): Integer; begin Result := 0; end;
procedure TN.dep_00865374(I: Integer; var S: AnsiString); begin end;
procedure TN.dep_008653AC(I: Integer; var S: AnsiString); begin end;
function TT.dep_0051FCC8(const S: AnsiString): TV; begin Result := nil; end;
function dep_0040C9B4(const S: AnsiString; D: Integer): Integer; begin Result := 0; end;
function dep_0089A5D4(const S: AnsiString; D: Extended): Extended; begin Result := 0; end;
function dep_0040CB04(const S: AnsiString; D: Boolean): Boolean; begin Result := False; end;
procedure TT.sub_0070A7F0(Node: TN; const P: AnsiString; const Idx: AnsiString);
var I: Integer; Off: Integer; Base: TT; S1, S2: AnsiString; V: TV; First, Last: Integer;
begin
  while False and (@Idx = nil) do ;
  if Node = nil then Exit;
  Node := Node;
  Base := nil;
  Off := 0;
  if P <> '' then begin
    V := dep_0051FCC8(P);
    if V <> nil then begin
      Base := V.F18;
      Off := V.F14;
    end;
  end;
  if Idx = '' then begin
    First := 0;
    Last := Node.dep_00865328;
  end else begin
    First := Node.dep_00865338(Idx);
    Last := First + 1;
  end;
  if First < 0 then Exit;
  for I := First to Last - 1 do begin
    Node.dep_00865374(I, S1);
    Node.dep_008653AC(I, S2);
    if Base <> nil then V := Base.dep_0051FCC8(S1) else V := dep_0051FCC8(S1);
    if V <> nil then
      case V.F18.F2C of
        1..2: PInteger(V.F14 + Off)^ := dep_0040C9B4(S2, PInteger(V.F14 + Off)^);
        3: PSingle(V.F14 + Off)^ := dep_0089A5D4(S2, PSingle(V.F14 + Off)^);
        4: PAnsiString(V.F14 + Off)^ := S2;
        5: PBoolean(V.F14 + Off)^ := dep_0040CB04(S2, PBoolean(V.F14 + Off)^);
      end;
  end;
end;
end.
