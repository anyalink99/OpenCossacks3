unit GB007342F0;
interface
type
TVec3 = record X, Y, Z: Single; end;
TP = class(TObject)
  function dep_005B4110(A, B: Single): Single;
  function dep_005B4148: Single;
  function dep_005B40BC: Byte;
end;
T4C = class(TObject)
  Pad0: array[0..$1C-$4-1] of Byte;
  F1C: Single;
  procedure dep_00890D34(A: Integer; S: Single);
end;
TCC = class(TObject)
  procedure dep_007D1D34(A: Integer);
end;
T70 = class(TObject)
  procedure dep_007175F0(var Y: Single; X, Z: Single);
end;
{$A1}
TOb = class(TObject)
  Pad0: array[0..$44-$4-1] of Byte;
  F44: Integer;
  Pad1: array[0..$4C-$48-1] of Byte;
  F4C: T4C;
  Pad2: array[0..$CC-$50-1] of Byte;
  FCC: TCC;
  Pad3: array[0..$10C-$D0-1] of Byte;
  F10C: Boolean;
  Pad4: array[0..$15C-$10D-1] of Byte;
  F15C: Boolean;
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V5; virtual; abstract;
  procedure V6; virtual; abstract;
  procedure V7; virtual; abstract;
  procedure V8; virtual; abstract;
  procedure V9; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V11; virtual; abstract;
  procedure V12; virtual; abstract;
  procedure V13; virtual; abstract;
  procedure V14; virtual; abstract;
  procedure V15; virtual; abstract;
  procedure V16; virtual; abstract;
  procedure V17; virtual; abstract;
  procedure V18; virtual; abstract;
  procedure V19; virtual; abstract;
  procedure V20; virtual; abstract;
  procedure V21; virtual; abstract;
  procedure V22; virtual; abstract;
  procedure V23; virtual; abstract;
  procedure V24; virtual; abstract;
  procedure V25; virtual; abstract;
  procedure V26; virtual; abstract;
  procedure V27; virtual; abstract;
  procedure V28; virtual; abstract;
  procedure V29; virtual; abstract;
  procedure V30; virtual; abstract;
  procedure V31; virtual; abstract;
  procedure V32; virtual; abstract;
  procedure V33; virtual; abstract;
  procedure V34; virtual; abstract;
  procedure V35; virtual; abstract;
  procedure V36; virtual; abstract;
  procedure V37; virtual; abstract;
  procedure V38; virtual; abstract;
  procedure V39; virtual; abstract;
  procedure V40; virtual; abstract;
  procedure V41(A: Integer); virtual; abstract;
  procedure dep_007CFD1C(const V: TVec3);
end;
TX = class(TObject)
  Pad0: array[0..$70-$4-1] of Byte;
  F70: T70;
  Pad1: array[0..$13C-$74-1] of Byte;
  F13C: Integer;
  F140: Single;
  F144: Single;
  procedure dep_007341E4(P: TP; var O: TOb);
  function sub_007342F0(P1: TP): Boolean;
end;
{$A8}
implementation
function TP.dep_005B4110(A, B: Single): Single; begin end;
function TP.dep_005B4148: Single; begin end;
function TP.dep_005B40BC: Byte; begin end;
procedure T4C.dep_00890D34(A: Integer; S: Single); begin end;
procedure TCC.dep_007D1D34(A: Integer); begin end;
procedure T70.dep_007175F0(var Y: Single; X, Z: Single); begin end;
procedure TOb.dep_007CFD1C(const V: TVec3); begin end;
procedure TX.dep_007341E4(P: TP; var O: TOb); begin end;
function TX.sub_007342F0(P1: TP): Boolean;
var
  A: Single;
  O: TOb;
  V: TVec3;
  B: Integer;
begin
  Result := False;
  dep_007341E4(P1, O);
  if F13C > 0 then
    A := P1.dep_005B4110(F140, F144)
  else
    A := P1.dep_005B4148;
  B := P1.dep_005B40BC;
  if F13C > 0 then
  begin
    V.X := P1.dep_005B4110(F140, F144);
    V.Z := P1.dep_005B4110(F140, F144);
  end
  else
  begin
    V.X := P1.dep_005B4148;
    V.Z := P1.dep_005B4148;
  end;
  V.Y := 0;
  F70.dep_007175F0(V.Y, V.X, V.Z);
  V.Y := V.Y + 3.25;
  if O <> nil then
  begin
    O.F4C.F1C := Sin(A);
    O.F4C.dep_00890D34(2, Cos(A));
    O.F10C := True;
    O.FCC.dep_007D1D34(B);
    O.F15C := False;
    O.dep_007CFD1C(V);
    O.V41(O.F44);
    Result := True;
  end;
end;
end.
