unit SynEditWordWrapThunks;

{ Interface thunk witness (interface-thunk-witness-20261204, owner decision V1): SynEditWordWrap.TSynWordWrapPlugin as
  declared by the accepted SynEdit 2.0.x source (pascal-synedit79/upstream/SynEditWordWrap.pas: fields, parent,
  ISynEditBufferPlugin), with every ISynEditBufferPlugin method resolved to the dep_<VA> boundary of the installed body
  that the native thunk jumps to (QueryInterface/_AddRef/_Release are TInterfacedObject's bodies). }

interface

uses Classes, SysUtils, SynEditTypes, SynEdit;

type
  TLineIndex = 0..MaxListSize;
  TRowIndex = 0..MaxListSize;
  TRowLength = byte;

  TRowIndexArray = array [TLineIndex] of TRowIndex;
  PRowIndexArray = ^TRowIndexArray;

  TRowLengthArray = array [TRowIndex] of TRowLength;
  PRowLengthArray = ^TRowLengthArray;

  TSynWordWrapPlugin = class(TInterfacedObject, ISynEditBufferPlugin)
  private
    fLineOffsets: PRowIndexArray;
    fRowLengths: PRowLengthArray;
    fLineCapacity: integer;
    fRowCapacity: integer;
    fLineCount: integer;
    //
    fEditor: TCustomSynEdit;
    fMinRowLength: TRowLength;
    fMaxRowLength: TRowLength;
    fBreakChars: TSysCharSet;
  protected
    function ISynEditBufferPlugin.QueryInterface = dep_004076C8;
    function ISynEditBufferPlugin._AddRef = dep_004076F0;
    function ISynEditBufferPlugin._Release = dep_00407704;
    function ISynEditBufferPlugin.BufferToDisplayPos = dep_008A8D38;
    function ISynEditBufferPlugin.DisplayToBufferPos = dep_008A8ED8;
    function ISynEditBufferPlugin.RowCount = dep_008A97E4;
    function ISynEditBufferPlugin.GetRowLength = dep_008A8FD8;
    function ISynEditBufferPlugin.LinesInserted = dep_008A913C;
    function ISynEditBufferPlugin.LinesDeleted = dep_008A90BC;
    function ISynEditBufferPlugin.LinesPutted = dep_008A91DC;
    procedure ISynEditBufferPlugin.DisplayChanged = dep_008A8EC0;
    procedure ISynEditBufferPlugin.Reset = dep_008A9274;
    function dep_004076C8(const IID: TGUID; out Obj): HResult; stdcall;
    function dep_004076F0: Integer; stdcall;
    function dep_00407704: Integer; stdcall;
    function dep_008A8D38(const aPos: TBufferCoord): TDisplayCoord;
    function dep_008A8ED8(const aPos: TDisplayCoord): TBufferCoord;
    function dep_008A97E4: integer;
    function dep_008A8FD8(aRow: integer): integer;
    function dep_008A913C(aIndex: integer; aCount: integer): integer;
    function dep_008A90BC(aIndex: integer; aCount: integer): integer;
    function dep_008A91DC(aIndex: integer; aCount: integer): integer;
    procedure dep_008A8EC0;
    procedure dep_008A9274;
  end;

implementation

function TSynWordWrapPlugin.dep_004076C8(const IID: TGUID; out Obj): HResult; begin end;
function TSynWordWrapPlugin.dep_004076F0: Integer; begin end;
function TSynWordWrapPlugin.dep_00407704: Integer; begin end;
function TSynWordWrapPlugin.dep_008A8D38(const aPos: TBufferCoord): TDisplayCoord; begin end;
function TSynWordWrapPlugin.dep_008A8ED8(const aPos: TDisplayCoord): TBufferCoord; begin end;
function TSynWordWrapPlugin.dep_008A97E4: integer; begin end;
function TSynWordWrapPlugin.dep_008A8FD8(aRow: integer): integer; begin end;
function TSynWordWrapPlugin.dep_008A913C(aIndex: integer; aCount: integer): integer; begin end;
function TSynWordWrapPlugin.dep_008A90BC(aIndex: integer; aCount: integer): integer; begin end;
function TSynWordWrapPlugin.dep_008A91DC(aIndex: integer; aCount: integer): integer; begin end;
procedure TSynWordWrapPlugin.dep_008A8EC0; begin end;
procedure TSynWordWrapPlugin.dep_008A9274; begin end;

end.
