unit GB005B7674;
//va=5B7674
//size=367
//sym=TX.sub_005B7674
//keep=@TX.sub_005B7674
interface
type
TQ = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
end;
TM = class(TObject)
  function dep_005B3E30: Integer;
  function dep_005B3DF8: Integer;
  procedure dep_005B48B4;
  function dep_005B4458(P: TObject): Boolean;
  function dep_005B3980: TQ;
end;
TP = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: TM;
end;
TF = class(TObject)
  function dep_005B366C(I: Integer): TM;
end;
TX = class(TObject)
  Pad0: array[0..$60-5] of Byte;
  F60: Int64;
  Pad1: array[0..$7C-$68-1] of Byte;
  F7C: TF;
  Pad2: array[0..$D4-$80-1] of Byte;
  FD4: Boolean;
  Pad3: array[0..2] of Byte;
  FD8: Integer;
  FDC: Integer;
  FE0: Integer;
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
  function dep_005BAB04(I: Integer): TObject;
  procedure dep_005B77E4(O: TObject; M: TM);
  procedure dep_005B5254(A: Integer; const S: string; B: Integer);
  procedure dep_005B5CC8;
  procedure dep_005B62B4;
  procedure sub_005B7674(D: Integer; P: TP);
end;
procedure dep_008CE250(B: Boolean; S: Pointer);
function dep_0040C758(I: Integer): string;
implementation
function TM.dep_005B3E30: Integer; begin Result := 0; end;
function TM.dep_005B3DF8: Integer; begin Result := 0; end;
procedure TM.dep_005B48B4; begin end;
function TM.dep_005B4458(P: TObject): Boolean; begin Result := False; end;
function TM.dep_005B3980: TQ; begin Result := nil; end;
function TF.dep_005B366C(I: Integer): TM; begin Result := nil; end;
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
function TX.dep_005BAB04(I: Integer): TObject; begin Result := nil; end;
procedure TX.dep_005B77E4(O: TObject; M: TM); begin end;
procedure TX.dep_005B5254(A: Integer; const S: string; B: Integer); begin end;
procedure TX.dep_005B5CC8; begin end;
procedure TX.dep_005B62B4; begin end;
procedure dep_008CE250(B: Boolean; S: Pointer); begin end;
function dep_0040C758(I: Integer): string; begin end;
procedure TX.sub_005B7674(D: Integer; P: TP);
var M: TM; N: Integer; O: TObject;
begin
  dep_008CE250(P.F48 <> nil, nil);
  M := P.F48;
  while M.dep_005B4458(P) do
  begin
    F60 := F60 + M.dep_005B3E30;
    O := dep_005BAB04(M.dep_005B3DF8);
    dep_005B77E4(O, M);
    if P.F48 = nil then Break;
    M.dep_005B48B4;
  end;
  if FD4 and (FE0 = $1A6) then
  begin
    FE0 := 0;
    N := FD8;
    if (N > 0) or (FDC > 0) then
    begin
      if N > 0 then
        dep_005B5254(0, dep_0040C758(N), 0)
      else
      begin
        M := F7C.dep_005B366C(FDC);
        if (M <> nil) and (M.dep_005B3980 <> nil) then
          dep_005B5254(0, dep_0040C758(M.dep_005B3980.F10), 0);
      end;
    end;
    dep_005B5CC8;
  end;
  if FE0 = $1C0 then
  begin
    FE0 := 0;
    dep_005B62B4;
  end;
  if FE0 = $1E5 then
  begin
    FE0 := 0;
    V15;
  end;
end;
end.
