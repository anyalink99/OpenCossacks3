unit GB008A9310_G6;
//VA 008A9310
//SYM TSynWordWrapPlugin.ReWrapLine
//NOTE SynEdit 2.0.x SynEditWordWrap TSynWordWrapPlugin.ReWrapLine (pre-2.0.6 form: unconditional whitespace run, vRunner from vRowEnd - 1, unconditional TRowLength overflow check, MBCS StrByteType)

{$DEFINE SYN_MBCSSUPPORT}

interface

uses
  Windows, SysUtils, Classes, Graphics;

type
  { Controls.TControl (VMT 0x487200, size 0x15C): Delphi 7 field list (Controls.pas), types reduced
    to size-equivalent ones where the VCL type is not declared here; new virtual slots 12..34 }
  TControl = class(TComponent)
  private
    FParent: TObject;   // TWinControl
    FWindowProc: TNotifyEvent;   // TWndMethod
    FLeft: Integer;
    FTop: Integer;
    FWidth: Integer;
    FHeight: Integer;
    FControlStyle: LongWord;   // TControlStyle
    FControlState: Word;   // TControlState
    FDesktopFont: Boolean;
    FVisible: Boolean;
    FEnabled: Boolean;
    FParentFont: Boolean;
    FParentColor: Boolean;
    FAlign: Byte;   // TAlign
    FAutoSize: Boolean;
    FDragMode: Byte;   // TDragMode
    FIsControl: Boolean;
    FBiDiMode: Byte;   // TBiDiMode
    FParentBiDiMode: Boolean;
    FAnchors: Byte;   // TAnchors
    FAnchorMove: Boolean;
    FText: PChar;
    FFont: TObject;   // TFont
    FActionLink: TObject;   // TControlActionLink
    FColor: Integer;   // TColor
    FConstraints: TObject;   // TSizeConstraints
    FCursor: Smallint;   // TCursor
    FDragCursor: Smallint;   // TCursor
    FPopupMenu: TObject;   // TPopupMenu
    FHint: string;
    FFontHeight: Integer;
    FAnchorRules: TPoint;
    FOriginalParentSize: TPoint;
    FScalingFlags: Byte;   // TScalingFlags
    FShowHint: Boolean;
    FParentShowHint: Boolean;
    FDragKind: Byte;   // TDragKind
    FDockOrientation: Byte;   // TDockOrientation
    FHostDockSite: TObject;   // TWinControl
    FWheelAccumulator: Integer;
    FUndockWidth: Integer;
    FUndockHeight: Integer;
    FLRDockWidth: Integer;
    FTBDockHeight: Integer;
    FFloatingDockSiteClass: TObject;   // TWinControlClass
    FOnCanResize: TNotifyEvent;   // TCanResizeEvent
    FOnConstrainedResize: TNotifyEvent;   // TConstrainedResizeEvent
    FOnMouseDown: TNotifyEvent;   // TMouseEvent
    FOnMouseMove: TNotifyEvent;   // TMouseMoveEvent
    FOnMouseUp: TNotifyEvent;   // TMouseEvent
    FOnDragDrop: TNotifyEvent;   // TDragDropEvent
    FOnDragOver: TNotifyEvent;   // TDragOverEvent
    FOnResize: TNotifyEvent;
    FOnStartDock: TNotifyEvent;   // TStartDockEvent
    FOnEndDock: TNotifyEvent;   // TEndDragEvent
    FOnStartDrag: TNotifyEvent;   // TStartDragEvent
    FOnEndDrag: TNotifyEvent;   // TEndDragEvent
    FOnClick: TNotifyEvent;
    FOnDblClick: TNotifyEvent;
    FOnContextPopup: TNotifyEvent;   // TContextPopupEvent
    FOnMouseWheel: TNotifyEvent;   // TMouseWheelEvent
    FOnMouseWheelDown: TNotifyEvent;   // TMouseWheelUpDownEvent
    FOnMouseWheelUp: TNotifyEvent;   // TMouseWheelUpDownEvent
    FHelpType: Byte;   // THelpType
    FHelpKeyword: string;   // String
    FHelpContext: Integer;   // THelpContext
  end;

  { Controls.TWinControl (VMT 0x4878E4, size 0x204): new virtual slots 35..49 }
  TWinControl = class(TControl)
  private
    FAlignLevel: Word;
    FBevelEdges: Byte;   // TBevelEdges
    FBevelInner: Byte;   // TBevelCut
    FBevelOuter: Byte;   // TBevelCut
    FBevelKind: Byte;   // TBevelKind
    FBevelWidth: Integer;   // TBevelWidth
    FBorderWidth: Integer;   // TBorderWidth
    FBrush: TObject;   // TBrush
    FDefWndProc: Pointer;
    FDockClients: TList;
    FDockManager: IInterface;   // IDockManager
    FHandle: Integer;   // HWnd
    FImeMode: Byte;   // TImeMode
    FImeName: string;   // TImeName
    FObjectInstance: Pointer;
    FParentWindow: Integer;   // HWnd
    FTabList: TList;
    FControls: TList;
    FWinControls: TList;
    FTabOrder: Integer;
    FTabStop: Boolean;
    FCtl3D: Boolean;
    FShowing: Boolean;
    FUseDockManager: Boolean;
    FDockSite: Boolean;
    FParentCtl3D: Boolean;
    FOnDockDrop: TNotifyEvent;   // TDockDropEvent
    FOnDockOver: TNotifyEvent;   // TDockOverEvent
    FOnEnter: TNotifyEvent;
    FOnExit: TNotifyEvent;
    FOnGetSiteInfo: TNotifyEvent;   // TGetSiteInfoEvent
    FOnKeyDown: TNotifyEvent;   // TKeyEvent
    FOnKeyPress: TNotifyEvent;   // TKeyPressEvent
    FOnKeyUp: TNotifyEvent;   // TKeyEvent
    FOnUnDock: TNotifyEvent;   // TUnDockEvent
    FDoubleBuffered: Boolean;
    FInImeComposition: Boolean;
    FDesignSize: TPoint;
  end;

  { Controls.TCustomControl (VMT 0x4889E0, size 0x20C) }
  TCustomControl = class(TWinControl)
  private
    FCanvas: TCanvas;
  end;

  { Forms / StdCtrls enumerations used by the editor fields }
  TFormBorderStyle = (bsNone, bsSingle, bsSizeable, bsDialog, bsToolWindow, bsSizeToolWin);
  TBorderStyle = bsNone..bsSingle;
  TScrollStyle = (ssNone, ssHorizontal, ssVertical, ssBoth);

  TBufferCoord = record
    Char: integer;
    Line: integer;
  end;

  TDisplayCoord = record
    Column: integer;
    Row: integer;
  end;

  TScrollHintFormat = (shfTopLineOnly, shfTopToBottom);
  TSynSelectionMode = (smNormal, smLine, smColumn);
  TSynEditCaretType = (ctVerticalLine, ctHorizontalLine, ctHalfBlock, ctBlock);
  TSynBorderStyle = TBorderStyle;

  TSynEditUndoList = class(TPersistent);
  TSynCustomHighlighter = class(TComponent);
  TSynSelectedColor = class(TPersistent);
  TSynEditMark = class(TObject);
  TSynBookMarkOpt = class(TPersistent);
  TSynEditKeyStrokes = class(TCollection);
  TSynEditMarkList = class(TList);
  TSynGlyph = class(TPersistent);
  TSynGutter = class(TPersistent);

  ISynEditBufferPlugin = interface
    // conversion methods
    function BufferToDisplayPos(const aPos: TBufferCoord): TDisplayCoord;
    function DisplayToBufferPos(const aPos: TDisplayCoord): TBufferCoord;
    function RowCount: integer;
    function GetRowLength(aRow: integer): integer;
    // plugin notifications
    function LinesInserted(aIndex: integer; aCount: integer): integer;
    function LinesDeleted(aIndex: integer; aCount: integer): integer;
    function LinesPutted(aIndex: integer; aCount: integer): integer;
    // font or size change
    procedure DisplayChanged;
    // pretty clear, heh?
    procedure Reset;
  end;

  TCustomSynEdit = class(TCustomControl)
  private
    fAlwaysShowCaret: Boolean;
    fBlockBegin: TBufferCoord;
    fBlockEnd: TBufferCoord;
    fCaretX: Integer;
    fLastCaretX: integer;
    fCaretY: Integer;
    fCharsInWindow: Integer;
    fCharWidth: Integer;
    fFontDummy: TFont;
{$IFDEF SYN_MBCSSUPPORT}
    fImeCount: Integer;
    fMBCSStepAside: Boolean;
{$ENDIF}
    fInserting: Boolean;
    fLines: TStrings;
    fOrigLines : TStrings;
    fOrigUndoList: TSynEditUndoList;
    fOrigRedoList: TSynEditUndoList;
    fLinesInWindow: Integer;
    fLeftChar: Integer;
    fMaxScrollWidth: Integer;
    fPaintLock: Integer;
    fReadOnly: Boolean;
    fRightEdge: Integer;
    fRightEdgeColor: TColor;
    fScrollHintColor: TColor;
    fScrollHintFormat: TScrollHintFormat;
    FScrollBars: TScrollStyle;
    fTextHeight: Integer;
    fTextOffset: Integer;
    fTopLine: Integer;
    fHighlighter: TSynCustomHighlighter;
    fSelectedColor: TSynSelectedColor;
    fActiveLineColor: TColor;
    fUndoList: TSynEditUndoList;
    fRedoList: TSynEditUndoList;
    fBookMarks: array[0..9] of TSynEditMark;
    fMouseDownX: integer;
    fMouseDownY: integer;
    fBookMarkOpt: TSynBookMarkOpt;
    fBorderStyle: TSynBorderStyle;
    fHideSelection: boolean;
    fMouseWheelAccumulator: integer;
    fOverwriteCaret: TSynEditCaretType;
    fInsertCaret: TSynEditCaretType;
    fCaretOffset: TPoint;
    fKeyStrokes: TSynEditKeyStrokes;
    fModified: Boolean;
    fMarkList: TSynEditMarkList;
    fExtraLineSpacing: integer;
    fSelectionMode: TSynSelectionMode;
    fActiveSelectionMode: TSynSelectionMode; //mode of the active selection
    fWantReturns: boolean;
    fWantTabs: boolean;
    fWordWrapPlugin: ISynEditBufferPlugin;
    fWordWrapGlyph: TSynGlyph;
    fCaretAtEOL: boolean; // used by wordwrap

    fGutter: TSynGutter;
    fTabWidth: integer;
  public
    property Lines: TStrings read fLines;
    property TabWidth: integer read fTabWidth;
  end;

  TSynEditStringList = class(TStrings)
  private
    function GetExpandedString(Index: integer): string;
  public
    property ExpandedStrings[Index: integer]: string read GetExpandedString;
  end;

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
    procedure GrowRows(aMinSize: integer);
    procedure MoveRows(aStart: TRowIndex; aMoveBy: integer);
  protected
    property Editor: TCustomSynEdit read fEditor;
  public
    // protected in SynEditWordWrap; public here so the probe library can keep it
    function ReWrapLine(aIndex: TLineIndex): integer;
    property LineCount: integer read fLineCount;
    { ISynEditBufferPlugin }
    function BufferToDisplayPos(const aPos: TBufferCoord): TDisplayCoord;
    function DisplayToBufferPos(const aPos: TDisplayCoord): TBufferCoord;
    function RowCount: integer;
    function GetRowLength(aRow: integer): integer;
    function LinesInserted(aIndex: integer; aCount: integer): integer;
    function LinesDeleted(aIndex: integer; aCount: integer): integer;
    function LinesPutted(aIndex: integer; aCount: integer): integer;
    procedure Reset;
    procedure DisplayChanged;
  end;

implementation

function TSynEditStringList.GetExpandedString(Index: integer): string;
begin
  Result := '';
end;

procedure TSynWordWrapPlugin.GrowRows(aMinSize: integer);
begin
end;

procedure TSynWordWrapPlugin.MoveRows(aStart: TRowIndex; aMoveBy: integer);
begin
end;

function TSynWordWrapPlugin.BufferToDisplayPos(const aPos: TBufferCoord): TDisplayCoord;
begin
end;

function TSynWordWrapPlugin.DisplayToBufferPos(const aPos: TDisplayCoord): TBufferCoord;
begin
end;

function TSynWordWrapPlugin.RowCount: integer;
begin
  Result := 0;
end;

function TSynWordWrapPlugin.GetRowLength(aRow: integer): integer;
begin
  Result := 0;
end;

function TSynWordWrapPlugin.LinesInserted(aIndex: integer; aCount: integer): integer;
begin
  Result := 0;
end;

function TSynWordWrapPlugin.LinesDeleted(aIndex: integer; aCount: integer): integer;
begin
  Result := 0;
end;

function TSynWordWrapPlugin.LinesPutted(aIndex: integer; aCount: integer): integer;
begin
  Result := 0;
end;

procedure TSynWordWrapPlugin.Reset;
begin
end;

procedure TSynWordWrapPlugin.DisplayChanged;
begin
end;

function TSynWordWrapPlugin.ReWrapLine(aIndex: TLineIndex): integer;
// Returns RowCount delta (how many wrapped lines were added or removed by this change).
var
  vMaxNewRows: Cardinal;
  vLine: string;
  vLineRowCount: Integer; //numbers of rows parsed in this line
  vTempRowLengths: PRowLengthArray;
  vRowBegin: PChar;
  vLineEnd: PChar;
  vRowEnd: PChar;
  vRunner: PChar;
  vRowMinEnd: PChar;
  //
  vStartRow: Integer; // first row of the line
  vOldNextRow: Integer; // first row of the next line, before the change
  cLine: Integer;
begin
  // ****** First parse the new string using an auxiliar array *****
  vLine := TSynEditStringList(Editor.Lines).ExpandedStrings[aIndex];
  // Pre-allocate a buffer for rowlengths
  vMaxNewRows := ((Length(vLine) - 1) div fMinRowLength) + 1;
  vTempRowLengths := AllocMem(vMaxNewRows);
  try
    vLineRowCount := 0;
    vRowBegin := PChar(vLine);
    vRowEnd := vRowBegin + fMaxRowLength;
    vLineEnd := vRowBegin + Length(vLine);
    while vRowEnd < vLineEnd do
    begin
      //
      if vRowEnd^ in [#32, #9] then
      begin
        repeat
          Inc(vRowEnd);
        until not(vRowEnd^ in [#32, #9]);
      end
      else begin
        vRowMinEnd := vRowBegin + fMinRowLength;
        vRunner := vRowEnd - 1;
        while vRunner > vRowMinEnd do
        begin
          if vRunner^ in fBreakChars then
          begin
            vRowEnd := vRunner + 1;
            break;
          end;
          Dec(vRunner);
        end;
      end;
      // Check TRowLength overflow
      if vRowEnd - vRowBegin > High(TRowLength) then
      begin
        vRowEnd := vRowBegin + High(TRowLength);
        vRowMinEnd := vRowEnd - (High(TRowLength) mod Editor.TabWidth);
        while (vRowEnd^ = #9) and (vRowEnd > vRowMinEnd) do
          Dec(vRowEnd);
      end;
{$IFDEF SYN_MBCSSUPPORT}
      if StrByteType(vRowBegin, vRowEnd - vRowBegin) = mbTrailByte then
        Dec(vRowEnd);
{$ENDIF}
      // Finally store the rowlength
      vTempRowLengths[vLineRowCount] := vRowEnd - vRowBegin;
      //
      Inc(vLineRowCount);
      vRowBegin := vRowEnd;
      Inc(vRowEnd, fMaxRowLength);
    end; //endwhile vRowEnd < vLineEnd
    if (vLineEnd > vRowBegin) or (Length(vLine) = 0) then
    begin
      vTempRowLengths[vLineRowCount] := vLineEnd - vRowBegin;
      Inc(vLineRowCount);
    end;

    // ****** Then updates the main arrays ******
    if aIndex = 0 then
      vStartRow := 0
    else
      vStartRow := fLineOffsets[aIndex - 1];
    vOldNextRow := fLineOffsets[aIndex];
    Result := vLineRowCount - (vOldNextRow - vStartRow);
    if Result <> 0 then
    begin
      // MoveRows depends on RowCount, so we need some special processing...
      if Result > 0 then
      begin
        // ...if growing, update offsets (and thus RowCount) before rowlengths
        GrowRows(RowCount + Result);
        for cLine := aIndex to LineCount - 1 do
          Inc(fLineOffsets[cLine], Result);
        if vOldNextRow < RowCount - Result then
          MoveRows(vOldNextRow, Result);
      end
      else begin
        // ...if shrinking, update offsets after rowlengths
        if vOldNextRow < RowCount then
          MoveRows(vOldNextRow, Result);
        for cLine := aIndex to LineCount - 1 do
          Inc(fLineOffsets[cLine], Result);
      end;
    end;
    Move(vTempRowLengths[0], fRowLengths[vStartRow], vLineRowCount * SizeOf(TRowLength));
  finally
    FreeMem(vTempRowLengths);
  end;
end;

end.
