unit GB005B53A8;
interface
type
TO4 = class(TObject)
  procedure dep_005AD258;
end;
TO8 = class(TObject)
  Pad0: array[0..$90-5] of Byte;
  F90: Integer;
end;
TO10 = class(TObject)
  Pad0: array[0..$74-5] of Byte;
  F74: AnsiString;
  procedure dep_005B27CC(B: Boolean);
  procedure dep_005B2808(B: Boolean);
end;
TOb = class(TObject)
  procedure dep_005B4544(I: Integer);
  procedure dep_005B4774(I: Integer);
  procedure dep_005B47F4(const S: AnsiString);
  procedure dep_005B4760(B: Byte);
  procedure dep_005B4838(B: Byte);
  procedure dep_005B41B8(A, B, C: Integer);
  procedure dep_005B426C(A, B: Integer; C: TO10);
end;
TO20 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Boolean;
  Pad1: array[0..2] of Byte;
  F10: Integer;
end;
TO18 = class(TObject)
  procedure dep_0089DD90(A: TO20);
end;
TO24 = class(TObject)
  F4: AnsiString;
  F8: AnsiString;
  FC: Integer;
  F10: AnsiString;
  F14: Boolean;
  Pad0: array[0..2] of Byte;
  F18: AnsiString;
  F1C: Integer;
  Pad1: array[0..3] of Byte;
  F24: Byte;
  F25: Byte;
  Pad2: array[0..1] of Byte;
  F28: Integer;
  procedure V0; virtual;
  procedure V1(O: TOb); virtual;
end;
TV = class(TObject)
  F4: TO4;
  F8: TO8;
  Pad0: array[0..3] of Byte;
  F10: TO10;
  Pad1: array[0..3] of Byte;
  F18: TO18;
  F1C: Byte;
  Pad2: array[0..2] of Byte;
  F20: TO20;
  F24: TO24;
  Pad3: array[0..$80-$28-1] of Byte;
  F80: Integer;
  procedure V0(A: TO20); virtual;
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
  procedure dep_005B58A4(P: Pointer);
  function dep_005B72C0: Boolean;
  function sub_005B53A8(const P1: AnsiString): Boolean;
end;
function dep_005B3D08: TOb;
procedure dep_005B3D2C(O: TOb);
function dep_005A3DA0: AnsiString;
function dep_005A3D98: Integer;
implementation
procedure TOb.dep_005B4544(I: Integer); begin end;
procedure TOb.dep_005B4774(I: Integer); begin end;
procedure TOb.dep_005B47F4(const S: AnsiString); begin end;
procedure TOb.dep_005B4760(B: Byte); begin end;
procedure TOb.dep_005B4838(B: Byte); begin end;
procedure TOb.dep_005B41B8(A, B, C: Integer); begin end;
procedure TOb.dep_005B426C(A, B: Integer; C: TO10); begin end;
procedure TO4.dep_005AD258; begin end;
procedure TO10.dep_005B27CC(B: Boolean); begin end;
procedure TO10.dep_005B2808(B: Boolean); begin end;
procedure TO18.dep_0089DD90(A: TO20); begin end;
procedure TO24.V0; begin end;
procedure TO24.V1(O: TOb); begin end;
procedure TV.V0(A: TO20); begin end;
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
procedure TV.dep_005B58A4(P: Pointer); begin end;
function TV.dep_005B72C0: Boolean; begin Result := False; end;
function dep_005B3D08: TOb; begin Result := nil; end;
procedure dep_005B3D2C(O: TOb); begin end;
function dep_005A3DA0: AnsiString; begin end;
function dep_005A3D98: Integer; begin Result := 0; end;
function TV.sub_005B53A8(const P1: AnsiString): Boolean;
var O: TOb;
begin
  dep_005B58A4(nil);
  O := nil;
  try
    O := dep_005B3D08;
    F1C := 2;
    F24.F10 := dep_005A3DA0;
    F20.FC := False;
    F18.dep_0089DD90(F20);
    if dep_005B72C0 then
    begin
      F24.F14 := False;
      F24.F18 := '';
      F24.F1C := F80;
      F20.F10 := F80;
      O.dep_005B4544($19C);
      O.dep_005B4774(F24.FC);
      O.dep_005B47F4(P1);
      O.dep_005B47F4(F24.F4);
      O.dep_005B47F4(F24.F8);
      O.dep_005B4774(F24.F28);
      O.dep_005B4760(F24.F25);
      O.dep_005B4838(F24.F24);
      O.dep_005B41B8(F80, 0, F8.F90);
      V9;
      V0(F20);
    end
    else
    begin
      F24.F14 := P1 <> '';
      F24.F18 := P1;
      F80 := dep_005A3D98;
      F24.F1C := F80;
      F20.F10 := F80;
      V10;
      F4.dep_005AD258;
      V9;
      V0(F20);
      O.dep_005B4544(2);
      F24.V1(O);
      F10.F74 := '255.255.255.255';
      F10.dep_005B27CC(True);
      F10.dep_005B2808(True);
      O.dep_005B426C(F24.F1C, 0, F10);
      F10.dep_005B2808(False);
    end;
  finally
    dep_005B3D2C(O);
  end;
  Result := F1C in [2, 3];
end;
end.
