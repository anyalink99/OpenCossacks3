unit HelpIntfsThunks;

{ Interface thunk witness (interface-thunk-witness-20261204, owner decision V1): HelpIntfs.THelpManager as declared by
  the Delphi 7 HelpIntfs.pas (fields, parent, IHelpSystem and IHelpManager), with every interface method resolved to
  the dep_<VA> boundary of the installed body that the native thunk jumps to (GetHandle and ShowTableOfContents are
  installed by template rounds under stub names; QueryInterface/_AddRef/_Release are TInterfacedObject's bodies). }

interface

uses Contnrs, HelpIntfs;

type
  THelpManager = class(TInterfacedObject, IHelpSystem, IHelpManager)
  private
    FHelpSelector: IHelpSelector;
    FViewerList: TObjectList;
    FExtendedViewerList: TObjectList;
    FSpecialWinHelpViewerList: TObjectList;
    FMinCookie : Integer;
    FHandle: LongInt;
    FHelpFile: String;
  protected
    function IHelpSystem.QueryInterface = dep_004076C8;
    function IHelpSystem._AddRef = dep_004076F0;
    function IHelpSystem._Release = dep_00407704;
    procedure IHelpSystem.ShowHelp = dep_0043B950;
    procedure IHelpSystem.ShowContextHelp = dep_0043BB64;
    procedure IHelpSystem.ShowTableOfContents = dep_0043BC78;
    procedure IHelpSystem.ShowTopicHelp = dep_0043BC80;
    procedure IHelpSystem.AssignHelpSelector = dep_0043BD7C;
    function IHelpSystem.Hook = dep_0043BDD8;
    function IHelpManager.QueryInterface = dep_004076C8;
    function IHelpManager._AddRef = dep_004076F0;
    function IHelpManager._Release = dep_00407704;
    function IHelpManager.GetHandle = dep_0043BE80;
    function IHelpManager.GetHelpFile = dep_0043BE84;
    procedure IHelpManager.Release = dep_0043BE98;
    function dep_004076C8(const IID: TGUID; out Obj): HResult; stdcall;
    function dep_004076F0: Integer; stdcall;
    function dep_00407704: Integer; stdcall;
    procedure dep_0043B950(const HelpKeyword, HelpFileName: String);
    procedure dep_0043BB64(const ContextID: Longint; const HelpFileName: String);
    procedure dep_0043BC78;
    procedure dep_0043BC80(const Topic, HelpFileName: String);
    procedure dep_0043BD7C(Selector: IHelpSelector);
    function dep_0043BDD8(Handle: Longint; HelpFile: String; Command: Word; Data: Longint): Boolean;
    function dep_0043BE80: LongInt;
    function dep_0043BE84: String;
    procedure dep_0043BE98(const ViewerID: Integer);
  end;

implementation

function THelpManager.dep_004076C8(const IID: TGUID; out Obj): HResult; begin end;
function THelpManager.dep_004076F0: Integer; begin end;
function THelpManager.dep_00407704: Integer; begin end;
procedure THelpManager.dep_0043B950(const HelpKeyword, HelpFileName: String); begin end;
procedure THelpManager.dep_0043BB64(const ContextID: Longint; const HelpFileName: String); begin end;
procedure THelpManager.dep_0043BC78; begin end;
procedure THelpManager.dep_0043BC80(const Topic, HelpFileName: String); begin end;
procedure THelpManager.dep_0043BD7C(Selector: IHelpSelector); begin end;
function THelpManager.dep_0043BDD8(Handle: Longint; HelpFile: String; Command: Word; Data: Longint): Boolean; begin end;
function THelpManager.dep_0043BE80: LongInt; begin end;
function THelpManager.dep_0043BE84: String; begin end;
procedure THelpManager.dep_0043BE98(const ViewerID: Integer); begin end;

end.
