unit GB005B6AF0;
interface
type
TMsg = class(TObject)
  procedure dep_005B4544(I: Integer);
  procedure dep_005B4774(I: Integer);
  procedure dep_005B47F4(const S: string);
  procedure dep_005B41B8(A: Integer; B: Integer; C: Integer);
  procedure dep_005B3D2C;
end;
T8 = class(TObject)
  Pad0: array[0..$90-5] of Byte;
  F90: Integer;
end;
TX = class(TObject)
  F4: Integer;
  F8: T8;
  Pad0: array[0..$80-$C-1] of Byte;
  F80: Integer;
  procedure sub_005B6AF0(P1, P2: Integer; S: string);
end;
function dep_005B3D08: TMsg;
implementation
procedure TMsg.dep_005B4544(I: Integer); begin end;
procedure TMsg.dep_005B4774(I: Integer); begin end;
procedure TMsg.dep_005B47F4(const S: string); begin end;
procedure TMsg.dep_005B41B8(A: Integer; B: Integer; C: Integer); begin end;
procedure TMsg.dep_005B3D2C; begin end;
function dep_005B3D08: TMsg; begin Result := nil; end;
procedure TX.sub_005B6AF0(P1, P2: Integer; S: string);
var M: TMsg;
begin
  M := nil;
  try
    M := dep_005B3D08;
    M.dep_005B4544(462);
    M.dep_005B4774(P1);
    M.dep_005B4774(P2);
    M.dep_005B47F4(S);
    M.dep_005B41B8(F80, 0, F8.F90);
  finally
    M.dep_005B3D2C;
  end;
end;
end.
