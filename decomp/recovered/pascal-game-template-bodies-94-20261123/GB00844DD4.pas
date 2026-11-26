unit GB00844DD4;
//va=844DD4
//size=198
//sym=TX.sub_00844DD4
//keep=@TX.sub_00844DD4
interface
type
TS = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  function Write(const Buf; Count: Integer): Integer; virtual;
end;
TL = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  function V3(I: Integer): string; virtual;
  procedure V4; virtual;
  function V5: Integer; virtual;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Byte;
  Pad1: array[0..2] of Byte;
  F10: string;
  F14: Byte;
  Pad2: array[0..2] of Byte;
  F18: TL;
  procedure dep_00839488(S: TS);
  procedure sub_00844DD4(S: TS);
end;
procedure dep_00846A88(S: TS; const V: string);
implementation
procedure TS.V0; begin end;
procedure TS.V1; begin end;
procedure TS.V2; begin end;
procedure TS.V3; begin end;
function TS.Write(const Buf; Count: Integer): Integer; begin Result := 0; end;
procedure TL.V0; begin end;
procedure TL.V1; begin end;
procedure TL.V2; begin end;
function TL.V3(I: Integer): string; begin end;
procedure TL.V4; begin end;
function TL.V5: Integer; begin Result := 0; end;
procedure TX.dep_00839488(S: TS); begin end;
procedure dep_00846A88(S: TS; const V: string); begin end;
procedure TX.sub_00844DD4(S: TS);
var I, N: Integer;
begin
  if S <> nil then
  begin
    dep_00839488(S);
    S.Write(FC, 1);
    dep_00846A88(S, F10);
    S.Write(F14, 1);
    N := F18.V5;
    S.Write(N, 4);
    for I := 0 to N - 1 do
      dep_00846A88(S, F18.V3(I));
  end;
end;
end.
