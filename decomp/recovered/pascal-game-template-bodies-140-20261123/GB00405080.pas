unit GB00405080;
interface
type
  PLibModule = ^TLibModule;
  TLibModule = record Next: PLibModule; Instance: LongWord; end;
  TInitContext = record InitTable: Pointer; InitCount: Integer; Module: PLibModule; end;
procedure StartExe(InitTable: Pointer; Module: PLibModule);
procedure dep_00401310;
procedure dep_00401320;
procedure dep_00404F58;
procedure dep_00405010;
var
  dep_008FD014: Pointer;
  dep_008FD018: Pointer;
  dep_008FD640: Pointer;
  dep_008FD644: Integer;
  dep_008FD648: PLibModule;
  dep_008FD030: LongWord;
  dep_008FD038: Boolean;
implementation
procedure dep_00401310; begin end;
procedure dep_00401320; begin end;
procedure dep_00404F58; begin end;
procedure dep_00405010; begin end;
procedure StartExe(InitTable: Pointer; Module: PLibModule);
begin
  dep_008FD014 := @dep_00401310;
  dep_008FD018 := @dep_00401320;
  dep_008FD640 := InitTable;
  dep_008FD644 := 0;
  dep_008FD648 := Module;
  dep_008FD030 := Module.Instance;
  dep_00404F58;
  dep_008FD038 := False;
  dep_00405010;
end;
end.
