//0041E310 99 GB0041E310.sub_0041E310 @sub_0041E310
unit GB0041E310;
interface
type
TAnyProc = procedure (var V: TVarData);
var dep_008FFCD4: TAnyProc;
procedure dep_0041841C(var V: TVarData); stdcall;
procedure dep_00419F2C(var Dest: TVarData; const Source: TVarData);
procedure dep_00419AEC(var V: TVarData);
procedure sub_0041E310(var V: TVarData; const Value: TVarData);
implementation
procedure dep_0041841C(var V: TVarData); stdcall; begin end;
procedure dep_00419F2C(var Dest: TVarData; const Source: TVarData); begin end;
procedure dep_00419AEC(var V: TVarData); begin end;
procedure sub_0041E310(var V: TVarData; const Value: TVarData);
var
  LTemp: TVarData;
begin
  dep_0041841C(LTemp);
  try
    dep_00419F2C(LTemp, Value);
    dep_008FFCD4(LTemp);
    dep_00419F2C(V, LTemp);
  finally
    dep_00419AEC(LTemp);
  end;
end;
end.
