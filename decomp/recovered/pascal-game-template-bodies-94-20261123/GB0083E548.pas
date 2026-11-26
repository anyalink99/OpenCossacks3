unit GB0083E548;
//va=83E548
//size=254
//sym=TX.sub_0083E548
//keep=@TX.sub_0083E548
interface
type
TS = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  function Read(var Buf; Count: Integer): Integer; virtual;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: string;
  F10: Boolean;
  Pad1: array[0..2] of Byte;
  F14: string;
  Pad2: array[0..3] of Byte;
  F1C: Boolean;
  procedure dep_008394B8(S: TS);
  procedure dep_0083E2EC(N: Integer);
  function dep_0083E2E0: Integer;
  procedure dep_0083E2B4(I: Integer; C: Byte);
  procedure sub_0083E548(S: TS);
end;
function dep_00846A44(S: TS): string;
implementation
procedure TS.V0; begin end;
procedure TS.V1; begin end;
procedure TS.V2; begin end;
function TS.Read(var Buf; Count: Integer): Integer; begin Result := 0; end;
procedure TX.dep_008394B8(S: TS); begin end;
procedure TX.dep_0083E2EC(N: Integer); begin end;
function TX.dep_0083E2E0: Integer; begin Result := 0; end;
procedure TX.dep_0083E2B4(I: Integer; C: Byte); begin end;
function dep_00846A44(S: TS): string; begin end;
procedure TX.sub_0083E548(S: TS);
var I, N: Integer; C, B: Byte;
begin
  if S <> nil then
  begin
    dep_008394B8(S);
    FC := dep_00846A44(S);
    S.Read(B, 1);
    F10 := B and 1 <> 0;
    F1C := B and 2 <> 0;
    F14 := dep_00846A44(S);
    S.Read(N, 4);
    dep_0083E2EC(N);
    for I := 0 to dep_0083E2E0 - 1 do
    begin
      S.Read(C, 1);
      dep_0083E2B4(I, C);
    end;
  end;
end;
end.
