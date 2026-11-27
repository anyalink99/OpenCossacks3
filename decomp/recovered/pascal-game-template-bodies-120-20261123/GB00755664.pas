unit GB00755664;
interface
type
TRec24 = record B: array[0..3] of Byte; Pad: array[0..19] of Byte; end;
TQ = class(TObject)
  function dep_0059B8A4(A, B: Integer; var R: TRec24): Integer;
end;
TC8 = class(TObject)
  F4: Integer;
  F8: Integer;
  function dep_0082ECAC(A, B: Integer; var R: TRec24): Integer;
end;
TE8 = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8, FAC, FB0, FB4, FB8, FBC, FC0, FC4: TQ;
  Pad1: array[0..$118-$C8-1] of Byte;
  F118: Single;
  function dep_004A6A5C(Q: Single): Integer;
end;
T10 = class(TObject)
  Pad0: array[0..$C8-5] of Byte;
  FC8: TC8;
  Pad1: array[0..$E8-$CC-1] of Byte;
  FE8: TE8;
end;
T4 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: T10;
end;
TX = class(TObject)
  F4: T4;
  Pad0: array[0..$83-9] of Byte;
  F83: Boolean;
  F84: Byte;
  function sub_00755664(X, Y: Integer; R: TRec24; B: Boolean): Integer;
end;
implementation
function TQ.dep_0059B8A4(A, B: Integer; var R: TRec24): Integer; begin Result := 0; end;
function TC8.dep_0082ECAC(A, B: Integer; var R: TRec24): Integer; begin Result := 0; end;
function TE8.dep_004A6A5C(Q: Single): Integer; begin Result := 0; end;
function TX.sub_00755664(X, Y: Integer; R: TRec24; B: Boolean): Integer;
var
  W, H, LC: Integer;
  T: Byte;
  function dep_00755578(V: Integer): Byte;
  begin
    Result := V;
    if F84 = 0 then Result := 0;
  end;
begin
  with F4.F10, FC8 do
  begin
    W := F8 div 2;
    H := F4 div 2;
    H := H;
    H := H;
    W := W;
    with FE8 do LC := dep_004A6A5C(F118);
  end;
  if (-W > X) or (W <= X) or (Y < -H) or (Y >= H) then
  begin
    T := R.B[0];
    R.B[0] := R.B[1];
    R.B[1] := R.B[3];
    R.B[3] := R.B[2];
    R.B[2] := T;
  end;
  if F83 then if B then
  begin
    R.B[0] := dep_00755578(R.B[0]);
    R.B[1] := dep_00755578(R.B[1]);
    R.B[3] := dep_00755578(R.B[3]);
    R.B[2] := dep_00755578(R.B[2]);
  end;
  if -W > X then
  begin
    if Y < -H then Result := F4.F10.FE8.FA8.dep_0059B8A4(-X - W - 1, LC + Y + H, R)
    else if Y < H then Result := F4.F10.FE8.FAC.dep_0059B8A4(-X - W - 1, Y + H, R)
    else Result := F4.F10.FE8.FB0.dep_0059B8A4(-X - W - 1, Y - H, R);
  end
  else if W > X then
  begin
    if Y < -H then Result := F4.F10.FE8.FB4.dep_0059B8A4(-X + W - 1, LC + Y + H, R)
    else if Y < H then Result := F4.F10.FC8.dep_0082ECAC(Y + H, X + W, R)
    else Result := F4.F10.FE8.FB8.dep_0059B8A4(-X + W - 1, Y - H, R);
  end
  else
  begin
    if Y < -H then Result := F4.F10.FE8.FBC.dep_0059B8A4(-X + LC + W - 1, LC + Y + H, R)
    else if Y < H then Result := F4.F10.FE8.FC0.dep_0059B8A4(-X + LC + W - 1, Y + H, R)
    else Result := F4.F10.FE8.FC4.dep_0059B8A4(-X + LC + W - 1, Y - H, R);
  end;
end;
end.
