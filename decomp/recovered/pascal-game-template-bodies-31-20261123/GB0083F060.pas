unit GB0083F060;
interface
type
TV0083F060 = class;
TW0083F060_1 = class;
TV0083F060 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW0083F060_1;
  function dep_0083F088: Integer;
  function sub_0083F060(A: Integer): Integer;
end;
TW0083F060_1 = class(TObject)
  function dep_0089DF30(P0: Integer): Integer;
end;
implementation
function TV0083F060.dep_0083F088: Integer;
begin Result := 0; end;
function TW0083F060_1.dep_0089DF30(P0: Integer): Integer;
begin Result := 0; end;
function TV0083F060.sub_0083F060(A: Integer): Integer;
begin
  if A >= 0 then begin
if A < dep_0083F088 then begin
Result := FC.dep_0089DF30(A);
Exit;
end;
end;
  Result := 0;
end;
end.
