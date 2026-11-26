unit GB005413FC;
//sym GB005413FC
//keep ["TC0053E920"]
interface
type
TC0053E920 = class(TObject) end;
var dep_00903034: Integer;
procedure dep_005413B0;
procedure dep_00405130(P: Pointer);
function dep_00408CEC(S: PChar): Integer; stdcall;
procedure dep_00424278(C: TClass);
procedure sub_005413FC;
implementation
procedure dep_005413B0; begin end;
procedure dep_00405130(P: Pointer); begin end;
function dep_00408CEC(S: PChar): Integer; stdcall; begin Result := 0; end;
procedure dep_00424278(C: TClass); begin end;
procedure sub_005413FC;
begin end;
initialization
  dep_00405130(@dep_005413B0);
  dep_00903034 := dep_00408CEC('Font Manager Message');
  dep_00424278(TC0053E920);
end.
