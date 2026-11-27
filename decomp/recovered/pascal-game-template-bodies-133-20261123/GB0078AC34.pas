unit GB0078AC34;
interface
type
TV = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V48; virtual;
end;
TIt = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: Integer;
  Pad1: array[0..$D8-$40-1] of Byte;
  FD8: Integer;
  function dep_007B1F4C: Integer;
  procedure dep_007B3C28;
  procedure dep_007B24BC(S: Single);
end;
TG = class(TObject)
  procedure dep_007B2100(S: Single);
  function dep_007B2288: Integer;
  function dep_007B229C(I: Integer): TIt;
end;
TQ = class(TObject)
  function dep_00425DDC: Integer;
  function dep_007C00F0(I: Integer): TG;
end;
TA = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TQ;
end;
TX = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TA;
  FC: TV;
  procedure dep_0078A368;
  procedure dep_0078A27C;
  function dep_0078A374: Integer;
  procedure dep_0078AD9C(I: Integer);
  procedure M;
end;
implementation
procedure TV.V0; begin end;
procedure TV.V1; begin end;
procedure TV.V2; begin end;
procedure TV.V3; begin end;
procedure TV.V4; begin end;
procedure TV.V5; begin end;
procedure TV.V6; begin end;
procedure TV.V7; begin end;
procedure TV.V8; begin end;
procedure TV.V9; begin end;
procedure TV.V10; begin end;
procedure TV.V11; begin end;
procedure TV.V12; begin end;
procedure TV.V13; begin end;
procedure TV.V14; begin end;
procedure TV.V15; begin end;
procedure TV.V16; begin end;
procedure TV.V17; begin end;
procedure TV.V48; begin end;
function TIt.dep_007B1F4C: Integer; begin Result := 0; end;
procedure TIt.dep_007B3C28; begin end;
procedure TIt.dep_007B24BC(S: Single); begin end;
procedure TG.dep_007B2100(S: Single); begin end;
function TG.dep_007B2288: Integer; begin Result := 0; end;
function TG.dep_007B229C(I: Integer): TIt; begin Result := nil; end;
function TQ.dep_00425DDC: Integer; begin Result := 0; end;
function TQ.dep_007C00F0(I: Integer): TG; begin Result := nil; end;
procedure TX.dep_0078A368; begin end;
procedure TX.dep_0078A27C; begin end;
function TX.dep_0078A374: Integer; begin Result := 0; end;
procedure TX.dep_0078AD9C(I: Integer); begin end;
procedure TX.M;
var
  G: TG;
  I: Integer;
  It: TIt;
  B: Boolean;
begin
  FC.V48;
  dep_0078A368;
  G := nil;
  if F8.F30.dep_00425DDC > 0 then
    G := F8.F30.dep_007C00F0(0);
  if G = nil then Exit;
  G.dep_007B2100(3.4e38);
  for I := 0 to G.dep_007B2288 - 1 do
  begin
    It := G.dep_007B229C(I);
    if It.dep_007B1F4C > 0 then
      It.dep_007B3C28;
    It.FD8 := -1;
    It.dep_007B24BC(3.4e38);
  end;
  for I := 0 to G.dep_007B2288 - 1 do
    if (G.dep_007B229C(I).dep_007B1F4C = 0) or (G.dep_007B229C(I).F3C = 8) then
      G.dep_007B229C(I).FD8 := -2;
  if G.dep_007B2288 > 0 then
  begin
    B := True;
    while B do
    begin
      dep_0078A27C;
      dep_0078AD9C(dep_0078A374 - 1);
      B := False;
      for I := 0 to G.dep_007B2288 - 1 do
        if (G.dep_007B229C(I).dep_007B1F4C > 0) and (G.dep_007B229C(I).FD8 > -2) then
        begin
          B := True;
          Break;
        end;
    end;
  end;
end;
end.
