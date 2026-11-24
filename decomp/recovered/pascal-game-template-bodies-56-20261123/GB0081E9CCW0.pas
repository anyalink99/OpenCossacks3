unit GB0081E9CCW0;
{$G+}
interface
uses GC0081E9CC;
type
TW0081E9CC_0 = class;
TW0081E9CC_1 = class;
TW0081E9CC_0 = class(TObject)
  Pad0: array[0..95] of Byte;
  F64: TW0081E9CC_1;
end;
TW0081E9CC_1 = class(TObject)
  procedure dep_0088F8A8(P0: Integer; P1: Integer; P2: Integer);
end;
TV0081E9CC = class(TObject) procedure sub_0081E9CC(A: TW0081E9CC_0); end;
procedure dep_004AFB6C(P0: Integer); stdcall;
function dep_004AFD74(P0: Integer): Integer; stdcall;
procedure dep_004AFDBC(P0: Integer);
implementation
procedure TW0081E9CC_1.dep_0088F8A8(P0: Integer; P1: Integer; P2: Integer);
begin end;
procedure dep_004AFB6C(P0: Integer); stdcall;
begin end;
function dep_004AFD74(P0: Integer): Integer; stdcall;
begin Result := 0; end;
procedure dep_004AFDBC(P0: Integer);
begin end;
procedure TV0081E9CC.sub_0081E9CC(A: TW0081E9CC_0);
begin
  dep_00902170(33987);
  dep_004AFB6C(3553);
  dep_004AFB6C(3168);
  dep_004AFB6C(3169);
  dep_004AFB6C(3170);
  dep_004AFB6C(3171);
with TW0081E9CC_0(A) do begin
  F64.dep_0088F8A8(3, 3553, 0);
end;
  dep_004AFDBC(dep_004AFD74(5890));
  dep_004AFD74(5888);
  dep_00902170(33984);
end;
end.
