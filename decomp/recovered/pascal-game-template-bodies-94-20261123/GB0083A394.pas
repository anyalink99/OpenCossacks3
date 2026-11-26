unit GB0083A394;
interface
type
TS = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  function V4(const Buf; Count: Integer): Integer; virtual;
end;
TL = class(TObject)
  procedure W0; virtual; procedure W1; virtual; procedure W2; virtual;
  function W3(I: Integer): AnsiString; virtual;
  procedure W4; virtual;
  function W5: Integer; virtual;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
  F10: AnsiString;
  F14: TL;
  F18: Integer;
  procedure dep_00839488(S: TS);
  procedure sub_0083A394(S: TS);
end;
procedure dep_00846A88(S: TS; const V: AnsiString);
implementation
procedure TS.V0; begin end;
procedure TS.V1; begin end;
procedure TS.V2; begin end;
procedure TS.V3; begin end;
function TS.V4(const Buf; Count: Integer): Integer; begin Result := 0; end;
procedure TL.W0; begin end; procedure TL.W1; begin end; procedure TL.W2; begin end;
function TL.W3(I: Integer): AnsiString; begin end;
procedure TL.W4; begin end;
function TL.W5: Integer; begin Result := 0; end;
procedure TX.dep_00839488(S: TS); begin end;
procedure dep_00846A88(S: TS; const V: AnsiString); begin end;
procedure TX.sub_0083A394(S: TS);
var N, I: Integer; T: AnsiString;
begin
  if S <> nil then begin
    dep_00839488(S);
    dep_00846A88(S, FC);
    dep_00846A88(S, F10);
    S.V4(F18, 4);
    N := F14.W5;
    S.V4(N, 4);
    for I := 0 to F14.W5 - 1 do begin
      T := F14.W3(I);
      dep_00846A88(S, T);
    end;
  end;
end;
end.
