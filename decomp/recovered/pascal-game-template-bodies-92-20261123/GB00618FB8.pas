// symbol=GB00618FB8.TX.sub_00618FB8 keep=@TX.sub_00618FB8 keep_classes=TC007C3160
unit GB00618FB8;
interface
type
  TC007C3160 = class(TObject)
  end;
  TX = class(TObject)
    F4: Integer;
    function dep_004CC5C8: TObject;
    procedure dep_00618C1C(A: Integer);
    procedure dep_00618C34(A: Integer);
    procedure dep_00618CA8(const S: string);
    procedure sub_00618FB8(const S: string; V: string);
  end;
function dep_0040BE30(const A, B: string): Boolean;
implementation
function dep_0040BE30(const A, B: string): Boolean; begin Result := False; end;
function TX.dep_004CC5C8: TObject; begin Result := nil; end;
procedure TX.dep_00618C1C(A: Integer); begin end;
procedure TX.dep_00618C34(A: Integer); begin end;
procedure TX.dep_00618CA8(const S: string); begin end;
procedure TX.sub_00618FB8(const S: string; V: string);
  function dep_00618F68: Integer;
  begin
    Result := Length(V) + F4;
  end;
begin
  if dep_004CC5C8 is TC007C3160 then
    if dep_0040BE30(S, 'StateMachineAsStatic') then
      dep_00618C1C(dep_00618F68)
    else if dep_0040BE30(S, 'StateMachineAsDynamic') then
      dep_00618C34(dep_00618F68)
    else if dep_0040BE30(S, 'StateName') then
      dep_00618CA8(V);
end;
end.
