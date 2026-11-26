// symbol=GB00744B50.TX.sub_00744B50 keep=@TX.sub_00744B50
unit GB00744B50;
interface
type
  TVec = record X, Y, Z: Single; end;
  TP = class(TObject)
    F4: TObject;
  end;
  TX = class(TObject)
    function dep_00743E60: Integer;
    function dep_00743E24(I: Integer): TObject;
    procedure sub_00744B50(P: TP; V: TVec);
  end;
implementation
function TX.dep_00743E60: Integer; begin Result := 0; end;
function TX.dep_00743E24(I: Integer): TObject; begin Result := nil; end;
procedure TX.sub_00744B50(P: TP; V: TVec);
var I: Integer;
  procedure dep_00744AFC(Q: TObject);
  begin
    if Q = nil then V.X := 0;
  end;
begin
  if P.F4 <> nil then
    dep_00744AFC(P.F4)
  else
    for I := 0 to dep_00743E60 - 1 do
      dep_00744AFC(dep_00743E24(I));
end;
end.
