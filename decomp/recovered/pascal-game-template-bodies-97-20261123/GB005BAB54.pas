unit GB005BAB54;
interface
type TK = class(TObject)
  procedure dep_005B4544(A: Integer);
  procedure dep_005B484C(B: Byte);
  procedure dep_005B41B8(A, B, C: Integer);
  procedure dep_005B3D2C;
end;
TV = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: Byte;
  procedure V0; virtual; abstract;
  procedure V1(O: TK); virtual; abstract;
end;
TY = class(TObject)
  Pad0: array[0..$90-5] of Byte;
  F90: Integer;
end;
TX = class(TObject)
  F4: Integer;
  F8: TY;
  Pad0: array[0..$1C-13] of Byte;
  F1C: Byte;
  Pad2: array[0..2] of Byte;
  F20: TV;
  Pad1: array[0..$80-$24-1] of Byte;
  F80: Integer;
  function dep_005B72C0: Boolean;
  procedure dep_005BA5C8(O: TK; A, B: Integer);
  procedure sub_005BAB54;
end;
function dep_005B3D08: TK;

implementation
procedure TK.dep_005B4544(A: Integer); begin end;
procedure TK.dep_005B484C(B: Byte); begin end;
procedure TK.dep_005B41B8(A, B, C: Integer); begin end;
procedure TK.dep_005B3D2C; begin end;
function TX.dep_005B72C0: Boolean; begin Result := False; end;
procedure TX.dep_005BA5C8(O: TK; A, B: Integer); begin end;
function dep_005B3D08: TK; begin Result := nil; end;
procedure TX.sub_005BAB54;
var O: TK;
begin
  if F1C <> 0 then
  begin
    O := nil;
    try
      O := dep_005B3D08;
      O.dep_005B4544($64);
      F20.V1(O);
      dep_005BA5C8(O, 0, 1);
      if dep_005B72C0 then
      begin
        O.dep_005B4544($1AB);
        O.dep_005B484C(F20.F14);
        O.dep_005B41B8(F80, 0, F8.F90);
      end;
    finally
      O.dep_005B3D2C;
    end;
  end;
end;
end.
