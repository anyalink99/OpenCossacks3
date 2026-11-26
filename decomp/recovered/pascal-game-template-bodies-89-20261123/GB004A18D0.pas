//@TOSWProgressStream.Seek
unit GB004A18D0;
interface
type
TQ = class(TObject)
  procedure v0; virtual;
  procedure v1; virtual;
  procedure v2; virtual;
  procedure v3; virtual;
  procedure v4; virtual;
  procedure v5; virtual;
  function v18(const Offset: Int64; Origin: Byte): Int64; virtual;
end;
TOSWProgressStream = class(TObject)
  F4: TQ;
  function Seek(const Offset: Int64; Origin: Byte): Int64;
end;
implementation
procedure TQ.v0; begin end;
procedure TQ.v1; begin end;
procedure TQ.v2; begin end;
procedure TQ.v3; begin end;
procedure TQ.v4; begin end;
procedure TQ.v5; begin end;
function TQ.v18(const Offset: Int64; Origin: Byte): Int64; begin Result := 0; end;
function TOSWProgressStream.Seek(const Offset: Int64; Origin: Byte): Int64;
begin
  Result := F4.v18(Offset, Origin);
end;
end.
