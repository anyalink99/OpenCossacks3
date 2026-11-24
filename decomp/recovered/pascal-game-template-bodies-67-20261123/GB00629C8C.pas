unit GB00629C8C;
{$G+}
interface
uses GC00629C8C;
type
TW00629C8C_0 = class;
TV00629C8C = class;
TW00629C8C_0 = class(TObject)

end;
TV00629C8C = class(TObject)
  function dep_00629C6C(P0: Integer; P1: Integer): Integer;
  function sub_00629C8C(A: Integer; B: Integer): Integer;
end;
function dep_00710220(P0: TObject): Integer;
function dep_00710238(P0: TObject): Integer;
function dep_0080C728(P0: Integer; P1: Integer; P2: Integer): Integer;
implementation
var
  dep_008FA508: TW00629C8C_0 absolute GC00629C8C.dep_008FA508;
function TV00629C8C.dep_00629C6C(P0: Integer; P1: Integer): Integer;
begin Result := 0; end;
function dep_00710220(P0: TObject): Integer;
begin Result := 0; end;
function dep_00710238(P0: TObject): Integer;
begin Result := 0; end;
function dep_0080C728(P0: Integer; P1: Integer; P2: Integer): Integer;
begin Result := 0; end;
function TV00629C8C.sub_00629C8C(A: Integer; B: Integer): Integer;
var T0: Integer;
begin
  if dep_00710220(dep_008FA508) <> 0 then begin
T0 := dep_0080C728(dep_00710220(dep_008FA508), dep_00710238(dep_008FA508), A);
if T0 <> 0 then begin
Result := dep_00629C6C(T0, B);
Exit;
end;
Result := 0;
end else begin
Result := 0;
end;
end;
end.
