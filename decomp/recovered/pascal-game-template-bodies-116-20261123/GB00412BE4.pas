//SIZE 84
//SYM Supports
unit GB00412BE4;
interface
function dep_00412B4C(const Instance: TObject; const IID: TGUID; out Intf: IInterface): Boolean;
function Supports(const Instance: TObject; const IID: TGUID): Boolean;
implementation
function dep_00412B4C(const Instance: TObject; const IID: TGUID; out Intf: IInterface): Boolean; begin Result := False; end;
function Supports(const Instance: TObject; const IID: TGUID): Boolean;
var
  Temp: IInterface;
begin
  Result := dep_00412B4C(Instance, IID, Temp);
end;
end.
