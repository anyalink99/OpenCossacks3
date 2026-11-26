unit GB0083E494;
interface
type
TFl = set of (f0, f1, f2, f3, f4, f5, f6, f7);
TBA = array[0..0] of Byte;
TS = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  function V4(const Buf; Count: Integer): Integer; virtual;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
  F10: Boolean;
  Pad1: array[0..2] of Byte;
  F14: AnsiString;
  F18: ^TBA;
  F1C: Boolean;
  procedure dep_00839488(S: TS);
  function dep_0083E2E0: Integer;
  procedure sub_0083E494(S: TS);
end;
procedure dep_00846A88(S: TS; const V: AnsiString);
implementation
procedure TS.V0; begin end;
procedure TS.V1; begin end;
procedure TS.V2; begin end;
procedure TS.V3; begin end;
function TS.V4(const Buf; Count: Integer): Integer; begin Result := 0; end;
procedure TX.dep_00839488(S: TS); begin end;
function TX.dep_0083E2E0: Integer; begin Result := 0; end;
procedure dep_00846A88(S: TS; const V: AnsiString); begin end;
procedure TX.sub_0083E494(S: TS);
var I, N: Integer; C: Byte; Fl: Byte;
begin
  if S <> nil then begin
    dep_00839488(S);
    dep_00846A88(S, FC);
    Fl := 0;
    if F10 then Fl := Fl or 1;
    if F1C then Fl := Fl or 2;
    S.V4(Fl, 1);
    dep_00846A88(S, F14);
    N := dep_0083E2E0;
    S.V4(N, 4);
    for I := 0 to N - 1 do begin
      C := F18^[I];
      S.V4(C, 1);
    end;
  end;
end;
end.
