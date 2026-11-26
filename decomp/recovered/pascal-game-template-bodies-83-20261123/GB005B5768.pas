unit GB005B5768;
interface
type
TA = class(TObject)
  Pad0: array[0..$74-$4-1] of Byte;
  F74: AnsiString;
  procedure dep_005B27CC(B: Boolean);
  procedure dep_005B2808(B: Boolean);
end;
TI = class(TObject)
  Pad0: array[0..$10-$4-1] of Byte;
  F10: Integer;
  F14: Byte;
end;
TW = class(TObject)
  procedure dep_005B4544(N: Integer);
  procedure dep_005B426C(A: Integer; B: Integer; C: TA);
  procedure dep_005B4774(N: Integer);
  procedure dep_005B484C(B: Byte);
  procedure dep_005B41B8(A: Integer; B: Integer; C: Integer);
end;
TB = class(TObject)
  Pad0: array[0..$1C-$4-1] of Byte;
  F1C: Integer;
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
  function dep_005BAB34: Integer;
  function dep_005BAAE0(I: Integer): TI;
  procedure sub_005B5768;
end;
function dep_005B3D08: TW;
procedure dep_005B3D2C(W: TW);
implementation
procedure TA.dep_005B27CC(B: Boolean); begin end;
procedure TA.dep_005B2808(B: Boolean); begin end;
procedure TW.dep_005B4544(N: Integer); begin end;
procedure TW.dep_005B426C(A: Integer; B: Integer; C: TA); begin end;
procedure TW.dep_005B4774(N: Integer); begin end;
procedure TW.dep_005B484C(B: Byte); begin end;
procedure TW.dep_005B41B8(A: Integer; B: Integer; C: Integer); begin end;
function TX.dep_005B72C0: Boolean; begin Result := False; end;
function TX.dep_005BAB34: Integer; begin Result := 0; end;
function TX.dep_005BAAE0(I: Integer): TI; begin Result := nil; end;
function dep_005B3D08: TW; begin Result := nil; end;
procedure dep_005B3D2C(W: TW); begin end;
procedure TX.sub_005B5768;
var L: TW; I: Integer;
begin
  if F1C = 2 then begin
    F1C := 3;
    L := dep_005B3D08;
    try
      if not dep_005B72C0 then begin
        L.dep_005B4544(3);
        F10.F74 := '255.255.255.255';
        F10.dep_005B27CC(True);
        F10.dep_005B2808(True);
        L.dep_005B426C(F24.F1C, 0, F10);
        F10.dep_005B2808(False);
      end else begin
        L.dep_005B4544($1A2);
        L.dep_005B4774(dep_005BAB34);
        for I := 0 to dep_005BAB34 - 1 do begin
          L.dep_005B4774(dep_005BAAE0(I).F10);
          L.dep_005B484C(dep_005BAAE0(I).F14);
        end;
        L.dep_005B41B8(F80, 0, F8.F90);
      end;
    finally
      dep_005B3D2C(L);
    end;
  end;
end;
end.
