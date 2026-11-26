unit GB00407D98;
interface
var
  dep_008F20B4: Integer;
  dep_008F20BC: Integer;
  dep_008F20C0: Integer;
  dep_008F20C4: Integer;
  dep_008F20C8: Integer;
  dep_008FD668: Integer;
function dep_00407CD4(P: Pointer): Integer; stdcall;
procedure dep_00407D8C;
procedure dep_00405080(Table: Pointer; var M: Integer);
procedure sub_00407D98(Table: Pointer);
implementation
function dep_00407CD4(P: Pointer): Integer; stdcall; begin Result := 0; end;
procedure dep_00407D8C; begin end;
procedure dep_00405080(Table: Pointer; var M: Integer); begin end;
procedure sub_00407D98(Table: Pointer);
begin
  dep_008F20B4 := 0;
  dep_008FD668 := dep_00407CD4(nil);
  dep_008F20C0 := dep_008FD668;
  dep_008F20C4 := 0;
  dep_008F20C8 := 0;
  dep_00407D8C;
  dep_00405080(Table, dep_008F20BC);
end;
end.
