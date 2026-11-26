unit GB004A205C;
interface
type
TV = class(TObject)
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure v3; virtual; abstract;
  procedure v4; virtual; abstract;
  procedure v5; virtual; abstract;
  function Seek(const Offset: Int64; Origin: Byte): Int64; virtual; abstract;
end;
TX = class(TObject)
  F4: TV;
  function dep_00427E20(const Offset: Int64; Origin: Byte): Int64;
  function sub_004A205C(const Offset: Int64; Origin: Byte): Int64;
end;
implementation
function TX.dep_00427E20(const Offset: Int64; Origin: Byte): Int64; begin Result := 0; end;
function TX.sub_004A205C(const Offset: Int64; Origin: Byte): Int64;
begin
  if F4 <> nil then
    Result := F4.Seek(Offset, Origin)
  else
    Result := dep_00427E20(Offset, Origin);
end;
end.
