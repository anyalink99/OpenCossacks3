unit C3OSWErrors;
interface
uses C3TerrainOSWModels,SysUtils;
type TExceptionClass=class of Exception;
var ReadExceptionClass,FilerExceptionClass:TExceptionClass;FilerResource:TResStringRec;
procedure RaiseReadTypeError(Value:TObject);procedure RaiseFilerError(Value:TObject;ArchiveVersion:Integer);
function VersionText(Value:Integer):AnsiString;
function ResourceText(Resource:PResStringRec):AnsiString;implementation
function VersionText(Value:Integer):AnsiString;begin Hit(31,nil,nil,Value);Result:=IntToStr(Value);end;
function ResourceText(Resource:PResStringRec):AnsiString;begin Hit(30,Resource,nil,0);Result:=C3TerrainOSWModels.ResourceName;end;
procedure RaiseReadTypeError(Value:TObject);begin raise ReadExceptionClass.CreateFmt('%s, read type error',[Value.ClassName]);end;
procedure RaiseFilerError(Value:TObject;ArchiveVersion:Integer);begin raise FilerExceptionClass.Create(Value.ClassName+ResourceText(@FilerResource)+VersionText(ArchiveVersion));end;
end.
