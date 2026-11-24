unit GB007A29FC;
interface
type TM00710268 = class(TObject) class function dep_00710268: Integer; end; TM00710268C = class of TM00710268;
type
TV007A29FC = class;
TV007A29FC = class(TObject)
  function dep_007A26F8: Integer;
  function sub_007A29FC: Integer;
end;
var dep_0070EF78: TM00710268C;
implementation
class function TM00710268.dep_00710268: Integer;
begin Result := 0; end;
function TV007A29FC.dep_007A26F8: Integer;
begin Result := 0; end;
function TV007A29FC.sub_007A29FC: Integer;
begin
  if dep_007A26F8 <> 0 then begin
Result := Integer(dep_0070EF78.dep_00710268);
Exit;
end;
  Result := 0;
end;
end.
