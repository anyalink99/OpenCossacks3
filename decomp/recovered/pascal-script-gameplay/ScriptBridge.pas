unit ScriptBridge;
interface
type TScriptRegistrar=class(TObject)public
procedure Reserved0;virtual;abstract;
procedure Reserved4;virtual;abstract;
procedure Reserved8;virtual;abstract;
procedure ReservedC;virtual;abstract;
procedure Reserved10;virtual;abstract;
procedure Reserved14;virtual;abstract;
procedure Reserved18;virtual;abstract;
procedure Reserved1C;virtual;abstract;
procedure Reserved20;virtual;abstract;
procedure Reserved24;virtual;abstract;
procedure Reserved28;virtual;abstract;
procedure Reserved2C;virtual;abstract;
procedure RegisterFunction(const Declaration:AnsiString;Handler:Pointer);virtual;abstract;
procedure RegisterDeclaration(const Declaration:AnsiString);virtual;abstract;
procedure Reserved38;virtual;abstract;
procedure Reserved3C;virtual;abstract;
procedure Reserved40;virtual;abstract;
procedure Reserved44;virtual;abstract;
procedure RegisterVariable(const Declaration:AnsiString;Binding:Pointer);virtual;abstract;
end;
function NativeFactory51F560(Address:Pointer):Pointer;stdcall;
function NativeFactory51F570(Address:Pointer):Pointer;stdcall;
function NativeFactory51F578(Address:Pointer):Pointer;stdcall;
function NativeFactory51F580(Address:Pointer):Pointer;stdcall;
implementation
uses SysUtils;
function NativeFactory51F560(Address:Pointer):Pointer;begin raise Exception.Create('Retained native variable factory');end;
function NativeFactory51F570(Address:Pointer):Pointer;begin raise Exception.Create('Retained native variable factory');end;
function NativeFactory51F578(Address:Pointer):Pointer;begin raise Exception.Create('Retained native variable factory');end;
function NativeFactory51F580(Address:Pointer):Pointer;begin raise Exception.Create('Retained native variable factory');end;
end.
