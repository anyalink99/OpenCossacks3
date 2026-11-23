unit GB007C73FC;
{$G+}
interface
uses GC007C73FC;
type
TV007C73FC = class;
TW007C73FC_1 = class;
TV007C73FC = class(TObject)
  function dep_007C7DF4: AnsiString;
  function sub_007C73FC(A: Integer; B: Integer): Integer;
end;
TW007C73FC_1 = class(TObject)

end;
function dep_00710068(P0: TObject): Integer;
function dep_00572DF0(P0: Integer; const P1: AnsiString): Integer;
implementation
var
  dep_008FA508: TW007C73FC_1 absolute GC007C73FC.dep_008FA508;
function TV007C73FC.dep_007C7DF4: AnsiString;
begin Result := ''; end;
function dep_00710068(P0: TObject): Integer;
begin Result := 0; end;
function dep_00572DF0(P0: Integer; const P1: AnsiString): Integer;
begin Result := 0; end;
function TV007C73FC.sub_007C73FC(A: Integer; B: Integer): Integer;
var L0: Integer;
begin
  L0 := dep_00572DF0(dep_00710068(dep_008FA508), dep_007C7DF4);
  Result := L0;
end;
end.
