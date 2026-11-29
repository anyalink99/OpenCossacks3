//sym GB00579518_P4
//keep dep_004BFA28
unit GB00579518_P4;
{ OSWWin32Context (_Unit227; the unit name is in its RTTI): the initialization registers the
  context class, as GLScene's GLWin32Context does with RegisterGLContextClass. }
interface
type
  TOSWAttribPair = record
    Attrib, Value: Integer;
  end;
var dep_00903858: array of Integer;
  dep_0090385C: array of TOSWAttribPair;
  dep_00903868: AnsiString;
  dep_00577A88: TClass;            { TOSWWin32Context (class reference) }
procedure dep_004BFA28(AClass: TClass);   { RegisterGLContextClass }
implementation
procedure dep_004BFA28(AClass: TClass); begin end;
initialization
  dep_004BFA28(dep_00577A88);

end.
