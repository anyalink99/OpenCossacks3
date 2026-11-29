//sym TXDMScript.RunScriptFile
unit GB00707DDC_P4a;
{ XDMScript: loads a script file with the extended parser (TOSWParserEx, declared
  as TC00894E68 after its VMT so the prover can bind the class reference), runs its
  two passes, resolves an optional 'framework' include and executes the result,
  with the application file-IO flag forced on while parsing. }
interface
type
  TOSWParserNode = class(TObject)
  public
    function dep_00896BAC(const Name: string; Index: Integer): string;   { attribute value }
  end;
  TC00894E68 = class(TObject)
  public
    constructor dep_008986C0;
    function dep_008990CC(const FileName: string): Boolean;   { load }
    function dep_0089909C: Integer;                             { node count }
    function dep_008990A4(Index: Integer): TOSWParserNode;     { node }
  end;
  TXScriptObject = class(TObject)
  public
    procedure V00; virtual; abstract;
    procedure V04; virtual; abstract;
    procedure V08; virtual; abstract;
    procedure V0C; virtual; abstract;
    procedure V10; virtual; abstract;
    procedure V14; virtual; abstract;
    procedure V18; virtual; abstract;
    procedure V1C; virtual; abstract;
    procedure V20; virtual; abstract;
  end;
  PXScriptObjectArray = ^TXScriptObjectArray;
  TXScriptObjectArray = array[0..MaxInt div 16] of TXScriptObject;
  TXScriptObjectList = class(TObject)
  public
    F4: Pointer;
    FList: PXScriptObjectArray;
    FCount: Integer;
  end;
  TOSWFileIOSettings = class(TObject)
  public
    F4: array[$4..$F] of Byte;
    FActive: Boolean;
  end;
  TOSWApplicationFileIO = class(TObject)
  public
    F4: array[$4..$33] of Byte;
    FSettings: TOSWFileIOSettings;
  end;
  TXDMScript = class(TObject)
  public
    F4: array[$4..$87] of Byte;
    FObjects: TXScriptObjectList;
    F8C: array[$8C..$AF] of Byte;
    FFileName: string;
    procedure dep_0070746C(A, B: Boolean; C: Integer);
    procedure dep_007075F4(Parser: TC00894E68; Flag: Boolean; A, B, C, D: Integer);
    procedure dep_0070816C(const Name: string; Node: TOSWParserNode);
    procedure dep_007089B8(Node: TOSWParserNode; Flag: Boolean);
    procedure RunScriptFile(const FileName: string; Flag: Boolean);
  end;
function dep_004C3FAC: Boolean;                   { application file IO assigned }
function dep_004C3FB8: TOSWApplicationFileIO;     { application file IO }
procedure dep_00412B18(var Obj);                  { SysUtils.FreeAndNil }
implementation
function TOSWParserNode.dep_00896BAC(const Name: string; Index: Integer): string; begin Result := ''; end;
constructor TC00894E68.dep_008986C0; begin end;
function TC00894E68.dep_008990CC(const FileName: string): Boolean; begin Result := False; end;
function TC00894E68.dep_0089909C: Integer; begin Result := 0; end;
function TC00894E68.dep_008990A4(Index: Integer): TOSWParserNode; begin Result := nil; end;
procedure TXDMScript.dep_0070746C(A, B: Boolean; C: Integer); begin end;
procedure TXDMScript.dep_007075F4(Parser: TC00894E68; Flag: Boolean; A, B, C, D: Integer); begin end;
procedure TXDMScript.dep_0070816C(const Name: string; Node: TOSWParserNode); begin end;
procedure TXDMScript.dep_007089B8(Node: TOSWParserNode; Flag: Boolean); begin end;
function dep_004C3FAC: Boolean; begin Result := False; end;
function dep_004C3FB8: TOSWApplicationFileIO; begin Result := nil; end;
procedure dep_00412B18(var Obj); begin end;
procedure TXDMScript.RunScriptFile(const FileName: string; Flag: Boolean);
var
  SavedActive: Boolean;
  I: Integer;
  Framework: string;
  Included: TC00894E68;
  Parser: TC00894E68;
  Node: TOSWParserNode;
begin
  Parser := TC00894E68.dep_008986C0;
  if dep_004C3FAC then
  begin
    SavedActive := dep_004C3FB8.FSettings.FActive;
    dep_004C3FB8.FSettings.FActive := True;
  end;
  if Parser.dep_008990CC(FileName) and (Parser.dep_0089909C > 0) then
  begin
    FFileName := FileName;
    dep_007075F4(Parser, Flag, 1, 1, 0, 0);
    dep_0070746C(True, True, 0);
    for I := 0 to FObjects.FCount - 1 do
      FObjects.FList^[I].V20;
    dep_007075F4(Parser, False, 0, 0, 1, 0);
    dep_0070746C(False, False, 1);
    Included := nil;
    Node := Parser.dep_008990A4(2);
    if Node <> nil then
    begin
      Framework := Node.dep_00896BAC('framework', 0);
      if Framework <> '' then
      begin
        Included := TC00894E68.dep_008986C0;
        if Included.dep_008990CC(Framework) and (Included.dep_0089909C > 0) then
          Node := Included.dep_008990A4(0)
        else
          dep_00412B18(Included);
      end;
    end;
    dep_0070816C(Framework, Node);
    if dep_004C3FAC then
      dep_004C3FB8.FSettings.FActive := SavedActive;
    dep_007089B8(Node, Flag);
    if Included <> nil then
      Included.Free;
  end
  else if dep_004C3FAC then
    dep_004C3FB8.FSettings.FActive := SavedActive;
  Parser.Free;
end;
end.
