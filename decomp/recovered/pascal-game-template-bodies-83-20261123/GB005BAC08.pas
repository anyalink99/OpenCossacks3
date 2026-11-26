unit GB005BAC08;
interface
type
TA = class(TObject)
  Pad0: array[0..$74-$4-1] of Byte;
  F74: AnsiString;
  procedure dep_005B27CC(B: Boolean);
  procedure dep_005B2808(B: Boolean);
end;
TW = class(TObject)
  procedure dep_005B4544(N: Integer);
  procedure dep_005B426C(A: Integer; B: Integer; C: TA);
  procedure dep_005B47F4(N: Integer);
  procedure dep_005B4774(N: Integer);
  procedure dep_005B4760(B: Byte);
  procedure dep_005B4838(B: Byte);
  procedure dep_005B41B8(A: Integer; B: Integer; C: Integer);
end;
TB = class(TObject)
  F4: Integer;
  F8: Integer;
  Pad0: array[0..$1C-$C-1] of Byte;
  F1C: Integer;
  Pad1: array[0..$24-$20-1] of Byte;
  F24: Byte;
  F25: Byte;
  Pad2: array[0..$28-$26-1] of Byte;
  F28: Integer;
  procedure V0; virtual;
  procedure V1(W: TW); virtual;
end;
TE = class(TObject)
  Pad0: array[0..$90-$4-1] of Byte;
  F90: Integer;
end;
TX = class(TObject)
  F4: Integer;
  F8: TE;
  FC: Integer;
  F10: TA;
  Pad0: array[0..$1C-$14-1] of Byte;
  F1C: Byte;
  Pad1: array[0..$24-$1D-1] of Byte;
  F24: TB;
  Pad2: array[0..$80-$28-1] of Byte;
  F80: Integer;
  function dep_005B72C0: Boolean;
  procedure dep_005BA5C8(W: TW; A: Integer; B: Integer);
  procedure sub_005BAC08;
end;
function dep_005B3D08: TW;
procedure dep_005B3D2C(W: TW);
implementation
procedure TA.dep_005B27CC(B: Boolean); begin end;
procedure TA.dep_005B2808(B: Boolean); begin end;
procedure TW.dep_005B4544(N: Integer); begin end;
procedure TW.dep_005B426C(A: Integer; B: Integer; C: TA); begin end;
procedure TW.dep_005B47F4(N: Integer); begin end;
procedure TW.dep_005B4774(N: Integer); begin end;
procedure TW.dep_005B4760(B: Byte); begin end;
procedure TW.dep_005B4838(B: Byte); begin end;
procedure TW.dep_005B41B8(A: Integer; B: Integer; C: Integer); begin end;
procedure TB.V0; begin end;
procedure TB.V1(W: TW); begin end;
function TX.dep_005B72C0: Boolean; begin Result := False; end;
procedure TX.dep_005BA5C8(W: TW; A: Integer; B: Integer); begin end;
function dep_005B3D08: TW; begin Result := nil; end;
procedure dep_005B3D2C(W: TW); begin end;
procedure TX.sub_005BAC08;
var L: TW;
begin
  if F1C in [2..3] then begin
    L := nil;
    try
      L := dep_005B3D08;
      if F1C = 2 then begin
        L.dep_005B4544(4);
        F24.V1(L);
        F10.F74 := '255.255.255.255';
        F10.dep_005B27CC(True);
        F10.dep_005B2808(True);
        L.dep_005B426C(F24.F1C, 0, F10);
        F10.dep_005B2808(False);
      end;
      L.dep_005B4544($C8);
      F24.V1(L);
      dep_005BA5C8(L, 0, 0);
      if dep_005B72C0 then begin
        L.dep_005B4544($1AA);
        L.dep_005B47F4(F24.F4);
        L.dep_005B47F4(F24.F8);
        L.dep_005B4774(F24.F28);
        L.dep_005B4760(F24.F25);
        L.dep_005B4838(F24.F24);
        L.dep_005B41B8(F80, 0, F8.F90);
      end;
    finally
      dep_005B3D2C(L);
    end;
  end;
end;
end.
