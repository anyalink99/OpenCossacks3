unit GB0088F918;
interface
type
TV0088F918 = class;
TV0088F918 = class(TObject) Pad0: array[0..180] of Byte; FB9: Byte; procedure sub_0088F918(A: Integer); end;
procedure dep_004AFD74(P0: Integer); stdcall;
procedure dep_004AFD54(P0: Integer); stdcall;
implementation
procedure dep_004AFD74(P0: Integer); stdcall;
begin end;
procedure dep_004AFD54(P0: Integer); stdcall;
begin end;
procedure TV0088F918.sub_0088F918(A: Integer);
begin FB9 := 0; dep_004AFD74(5890); dep_004AFD54(A); dep_004AFD74(5888); end;
end.
