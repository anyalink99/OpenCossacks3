unit GB0040769C;
interface
type
TP = class(TObject)
  F4: Integer;
end;
procedure dep_00401438(P: Pointer); stdcall;
procedure sub_0040769C(P: TP);
implementation
procedure dep_00401438(P: Pointer); stdcall; begin end;
procedure sub_0040769C(P: TP);
begin
  dep_00401438(@P.F4);
end;
end.
