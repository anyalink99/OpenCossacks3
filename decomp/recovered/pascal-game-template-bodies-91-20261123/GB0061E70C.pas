unit GB0061E70C;
interface
type
TVec3 = record X, Y, Z: Single; end;
TNd = class(TObject)
  procedure dep_008971C4(const Name, V: string);
  procedure dep_008970B0(const Name: string; V: Integer);
  procedure dep_0089713C(const Name: string; V: Single);
  procedure dep_00897600(const Name: string; const V; N: Integer);
end;
TU = class(TObject)
  Pad0: array[0..$174-$4-1] of Byte;
  F174: Integer;
  function dep_007C7E58: string;
  function dep_007C7D48: string;
end;
TX = class(TObject)
  Pad0: array[0..$8-$4-1] of Byte;
  F08: string;
  F0C: Single;
  F10: TVec3;
  F1C: TVec3;
  F28: Single;
  F2C: Single;
  F30: Byte;
  Pad1: array[0..2] of Byte;
  F34: TVec3;
  F40: TVec3;
  F4C: TU;
  F50: string;
  F54: TU;
  F58: Single;
  function sub_0061E70C(Node: TNd): Boolean;
end;
var dep_007C3160: TClass;
dep_008FA310: array[Byte] of string;
function dep_004A6520(X: Single): Extended;
implementation
procedure TNd.dep_008971C4(const Name, V: string); begin end;
procedure TNd.dep_008970B0(const Name: string; V: Integer); begin end;
procedure TNd.dep_0089713C(const Name: string; V: Single); begin end;
procedure TNd.dep_00897600(const Name: string; const V; N: Integer); begin end;
function TU.dep_007C7E58: string; begin end;
function TU.dep_007C7D48: string; begin end;
function dep_004A6520(X: Single): Extended; begin Result := 0; end;
function TX.sub_0061E70C(Node: TNd): Boolean;
var RA: Boolean absolute Result; S: string; X: TU;
begin
  Self := Self;
  Self := Self;
  Self := Self;
  Result := False;
  if Node <> nil then
  begin
    S := ClassName;
    Node.dep_008971C4('ClassName', S);
    Node.dep_008971C4('Name', F08);
    Node.dep_0089713C('Speed', F0C);
    Node.dep_00897600('UpVector', F10, 3);
    Node.dep_00897600('DirVector', F1C, 3);
    Node.dep_0089713C('LeftAngle', dep_004A6520(F28));
    Node.dep_0089713C('RightAngle', dep_004A6520(F2C));
    Node.dep_00897600('TargetDir', F34, 3);
    Node.dep_00897600('TargetPos', F40, 3);
    Node.dep_008971C4('Mode', dep_008FA310[F30]);
    X := F4C;
    if (X <> nil) and (X is dep_007C3160) then
    begin
      Node.dep_008970B0('TargetObjUID', X.F174);
      Node.dep_008971C4('TargetObjPlayerName', F4C.dep_007C7E58);
      Node.dep_008971C4('TargetObjCustomName', F4C.dep_007C7D48);
    end
    else
    begin
      Node.dep_008970B0('TargetObjUID', 0);
      Node.dep_008971C4('TargetObjPlayerName', '');
      Node.dep_008971C4('TargetObjCustomName', '');
    end;
    Node.dep_008971C4('ReachedEvent', F50);
    if (F54 <> nil) and (F54 <> nil) then
    begin
      Node.dep_008970B0('ReachedObjectUID', F54.F174);
      Node.dep_008971C4('ReachedObjectPlayerName', F54.dep_007C7E58);
      Node.dep_008971C4('ReachedObjectCustomName', F54.dep_007C7D48);
    end
    else
    begin
      Node.dep_008970B0('ReachedObjectUID', 0);
      Node.dep_008971C4('ReachedObjectPlayerName', '');
      Node.dep_008971C4('ReachedObjectCustomName', '');
    end;
    Node.dep_0089713C('ReachedEpsilon', F58);
    Result := True;
  end;
end;
end.
