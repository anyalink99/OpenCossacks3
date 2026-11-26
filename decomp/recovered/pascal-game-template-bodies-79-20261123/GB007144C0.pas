unit GB007144C0;
interface
type
TS = class(TObject)
  procedure v0; virtual;
  procedure v1; virtual;
  procedure v2; virtual;
  function Read(var Buffer; Count: Longint): Longint; virtual;
  function dep_00846A44: AnsiString;
  function dep_00846B40(const S: AnsiString; B: Boolean): Boolean;
end;
TT = class(TObject)
  procedure w0; virtual;
  procedure w1; virtual;
  procedure w2; virtual;
  procedure w3; virtual;
  procedure w4; virtual;
  procedure w5; virtual;
  procedure w6; virtual;
  procedure w7; virtual;
  procedure w8; virtual;
  procedure w9; virtual;
  procedure w10; virtual;
  procedure w11; virtual;
  procedure w12; virtual;
  procedure v34(A: Integer); virtual;
  procedure w14; virtual;
  procedure w15; virtual;
  procedure v40(A: Integer); virtual;
  procedure w17; virtual;
  procedure w18; virtual;
  procedure w19; virtual;
  procedure w20; virtual;
  procedure v54(S: TS); virtual;
end;
TX = class(TObject)
  function sub_007144C0(S: TS; T: TT): Boolean;
end;
implementation
procedure TS.v0; begin end;
procedure TS.v1; begin end;
procedure TS.v2; begin end;
function TS.Read(var Buffer; Count: Longint): Longint; begin Result := 0; end;
function TS.dep_00846A44: AnsiString; begin end;
function TS.dep_00846B40(const S: AnsiString; B: Boolean): Boolean; begin Result := False; end;
procedure TT.w0; begin end;
procedure TT.w1; begin end;
procedure TT.w2; begin end;
procedure TT.w3; begin end;
procedure TT.w4; begin end;
procedure TT.w5; begin end;
procedure TT.w6; begin end;
procedure TT.w7; begin end;
procedure TT.w8; begin end;
procedure TT.w9; begin end;
procedure TT.w10; begin end;
procedure TT.w11; begin end;
procedure TT.w12; begin end;
procedure TT.v34(A: Integer); begin end;
procedure TT.w14; begin end;
procedure TT.w15; begin end;
procedure TT.v40(A: Integer); begin end;
procedure TT.w17; begin end;
procedure TT.w18; begin end;
procedure TT.w19; begin end;
procedure TT.w20; begin end;
procedure TT.v54(S: TS); begin end;
function TX.sub_007144C0(S: TS; T: TT): Boolean;
var N: Integer; Buf: string[32];
begin
  Result := False;
  if S <> nil then
    if Pos('OSWMap13', S.dep_00846A44) > 0 then
    begin
      S.Read(N, 4);
      S.Read(Buf, $20);
      if S.dep_00846B40('GameMapSnapShotBegin', True) then
      begin
        S.Read(N, 4);
        if N = 0 then
        begin
          T.v40(0);
          T.v34(0);
        end
        else
        begin
          T.v54(S);
          Result := True;
        end;
      end;
    end;
end;
end.
