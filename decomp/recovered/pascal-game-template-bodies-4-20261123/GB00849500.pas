unit GB00849500;
interface
type
TV00849500 = class;
TW00849500 = class;
TV00849500 = class(TObject)  function dep_00849374(X: Pointer): Pointer; function sub_00849500(P: TW00849500): Boolean; end;
TW00849500 = class(TObject) Pad0: array[0..7] of Byte; FC: Pointer;  end;
implementation
function TV00849500.dep_00849374(X: Pointer): Pointer;
begin Result := nil; end;
function TV00849500.sub_00849500(P: TW00849500): Boolean;
begin Result := dep_00849374(P.FC) <> nil; end;
end.
