unit GB005D30B8;
interface
type
TXP = class(TObject)
  class function GetHDRSupport: Boolean;
end;
var dep_008FC914, dep_008FCDB0, dep_008FBD28, dep_008FC748, dep_008FBF78, dep_008FC1C0, dep_008FCABC: ^Boolean;
implementation
class function TXP.GetHDRSupport: Boolean;
begin
  Result := dep_008FC914^ and dep_008FCDB0^ and dep_008FBD28^ and dep_008FC748^ and
    (dep_008FBF78^ or dep_008FC1C0^) and dep_008FCABC^;
end;
end.
