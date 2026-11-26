unit GB00729924;
interface
type
TN = class(TObject)
  function dep_00896A8C(const S: AnsiString; D: Integer): Integer;
  function dep_008959F8(const S: AnsiString): TN;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TN;
end;
TB = class(TObject)
  procedure dep_0072959C(N: TN);
end;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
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
  procedure V18; virtual;
  procedure V19; virtual;
  function dep_00729904: TB;
  procedure sub_00729924(P: TN);
end;
implementation
function TN.dep_00896A8C(const S: AnsiString; D: Integer): Integer; begin Result := 0; end;
function TN.dep_008959F8(const S: AnsiString): TN; begin Result := nil; end;
function TN.dep_008959B0: Integer; begin Result := 0; end;
function TN.dep_00895D5C(I: Integer): TN; begin Result := nil; end;
procedure TB.dep_0072959C(N: TN); begin end;
procedure TX.V0; begin end;
procedure TX.V1; begin end;
procedure TX.V2; begin end;
procedure TX.V3; begin end;
procedure TX.V4; begin end;
procedure TX.V5; begin end;
procedure TX.V6; begin end;
procedure TX.V7; begin end;
procedure TX.V8; begin end;
procedure TX.V9; begin end;
procedure TX.V10; begin end;
procedure TX.V11; begin end;
procedure TX.V12; begin end;
procedure TX.V13; begin end;
procedure TX.V14; begin end;
procedure TX.V15; begin end;
procedure TX.V16; begin end;
procedure TX.V17; begin end;
procedure TX.V18; begin end;
procedure TX.V19; begin end;
function TX.dep_00729904: TB; begin Result := nil; end;
procedure TX.sub_00729924(P: TN);
var N: TN; B: TB; I: Integer;
begin
  Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; Self := Self; N := N;
  if P = nil then Exit;
  F1C := P.dep_00896A8C('Red', 0);
  F20 := P.dep_00896A8C('Green', 0);
  F24 := P.dep_00896A8C('Blue', 0);
  N := P.dep_008959F8('CastleBlocks');
  V19;
  if N = nil then Exit;
  for I := 0 to N.dep_008959B0 - 1 do
  begin
    B := dep_00729904;
    B.dep_0072959C(N.dep_00895D5C(I));
  end;
end;
end.
