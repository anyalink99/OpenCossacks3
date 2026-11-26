unit GB00888EE4;
//keep ["TC008873A8"]
interface
type
TC008873A8 = class(TObject)
  F4, F8, FC, F10: Integer;
end;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  procedure sub_00888EE4(P: TObject);
end;
implementation
procedure TX.sub_00888EE4(P: TObject);
begin
  (P as TC008873A8).F10 := F8;
end;
end.
