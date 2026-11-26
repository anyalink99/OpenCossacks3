unit GB006EA3BC;
interface
type TQ = class(TObject)
  procedure dep_00895878;
  procedure dep_00898270(P: TObject; B: Boolean);
end;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  function dep_008990CC(A: Integer): Boolean;
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TObject;
end;
TD008986C0C = class of TD008986C0;
TM = class(TObject)
  Pad0: array[0..$74-5] of Byte;
  F74: TQ;
end;
var dep_00894E68: TD008986C0C;
function dep_00705944: TM;
function sub_006EA3BC(A: Integer): Boolean; stdcall;
implementation
procedure TQ.dep_00895878; begin end;
procedure TQ.dep_00898270(P: TObject; B: Boolean); begin end;
constructor TD008986C0.dep_008986C0; begin end;
function TD008986C0.dep_008990CC(A: Integer): Boolean; begin Result := False; end;
function TD008986C0.dep_0089909C: Integer; begin Result := 0; end;
function TD008986C0.dep_008990A4(I: Integer): TObject; begin Result := nil; end;
function dep_00705944: TM; begin Result := nil; end;
function sub_006EA3BC(A: Integer): Boolean; stdcall;
var O: TD008986C0;
begin
  Result := False;
  if dep_00705944.F74 <> nil then
  begin
    O := dep_00894E68.dep_008986C0;
    try
      dep_00705944.F74.dep_00895878;
      if O.dep_008990CC(A) then
      begin
        if O.dep_0089909C > 0 then dep_00705944.F74.dep_00898270(O.dep_008990A4(0), True);
        Result := True;
      end;
    finally
      O.Free;
    end;
  end;
end;
end.
