//SYM TSE.GetPositionOfMouse
unit GB008BC510;
interface
type
  TBufferCoord = record
    Char: Integer;
    Line: Integer;
  end;
  TDisplayCoord = record
    Column: Integer;
    Row: Integer;
  end;
  TPoint = record X, Y: Longint; end;
  TUndo = class(TObject)
    function dep_008A6BDC: Boolean;
  end;
  TSE = class(TObject)
    Pad0: array[0..$48-4-1] of Byte;
    FWidth: Integer;
    FHeight: Integer;
    Pad1: array[0..$224-$50-1] of Byte;
    FCaretX: Integer;
    Pad2: array[0..3] of Byte;
    FCaretY: Integer;
    Pad3: array[0..$294-$230-1] of Byte;
    FUndoList: TUndo;
    procedure V0; virtual; abstract;
    procedure V1; virtual; abstract;
    procedure V2; virtual; abstract;
    procedure V3; virtual; abstract;
    procedure V4; virtual; abstract;
    procedure V5; virtual; abstract;
    procedure V6; virtual; abstract;
    procedure V7; virtual; abstract;
    procedure V8; virtual; abstract;
    procedure V9; virtual; abstract;
    procedure V10; virtual; abstract;
    procedure V11; virtual; abstract;
    procedure V12; virtual; abstract;
    procedure V13; virtual; abstract;
    procedure V14; virtual; abstract;
    procedure V15; virtual; abstract;
    procedure V16; virtual; abstract;
    procedure V17; virtual; abstract;
    procedure V18; virtual; abstract;
    procedure V19; virtual; abstract;
    procedure V20; virtual; abstract;
    procedure V21; virtual; abstract;
    procedure V22; virtual; abstract;
    procedure V23; virtual; abstract;
    procedure V24; virtual; abstract;
    procedure V25; virtual; abstract;
    procedure V26; virtual; abstract;
    procedure V27; virtual; abstract;
    procedure V28; virtual; abstract;
    procedure V29; virtual; abstract;
    procedure V30; virtual; abstract;
    procedure V31; virtual; abstract;
    procedure V32; virtual; abstract;
    procedure V33; virtual; abstract;
    procedure V34; virtual; abstract;
    procedure V35; virtual; abstract;
    procedure V36; virtual; abstract;
    procedure V37; virtual; abstract;
    procedure V38; virtual; abstract;
    procedure V39; virtual; abstract;
    procedure V40; virtual; abstract;
    procedure V41; virtual; abstract;
    procedure V42; virtual; abstract;
    procedure V43; virtual; abstract;
    procedure V44; virtual; abstract;
    procedure V45; virtual; abstract;
    procedure V46; virtual; abstract;
    procedure V47; virtual; abstract;
    procedure V48; virtual; abstract;
    procedure V49; virtual; abstract;
    procedure V50; virtual; abstract;
    procedure V51; virtual; abstract;
    procedure V52; virtual; abstract;
    function GetReadOnly: Boolean; virtual; abstract;
    procedure V54; virtual; abstract;
    procedure V55; virtual; abstract;
    procedure V56; virtual; abstract;
    procedure V57; virtual; abstract;
    procedure V58(const Value: TBufferCoord); virtual; abstract;
    procedure SetCaretXY(const Value: TBufferCoord); virtual; abstract;
    function dep_008AC210: Boolean;
    function dep_008AC110: TBufferCoord;
    function dep_008B06D4: TBufferCoord;
    procedure dep_008BC640(const Value: TBufferCoord);
    procedure dep_00492300;
    function dep_008BC594(Value: Integer): TBufferCoord;
    procedure dep_008B0210(const Value: TBufferCoord);
    function dep_0048B678(const Point: TPoint): TPoint;
    function dep_008AB4EC(aX, aY: Integer): TDisplayCoord;
    function dep_008BC0A8(const AValue: TDisplayCoord): TBufferCoord;
    function GetPositionOfMouse(out aPos: TBufferCoord): Boolean;
  end;
function dep_004089E4(var lpPoint: TPoint): LongBool; stdcall;
implementation
function TUndo.dep_008A6BDC: Boolean; begin Result := False; end;
function TSE.dep_008AC210: Boolean; begin Result := False; end;
function TSE.dep_008AC110: TBufferCoord; begin end;
function TSE.dep_008B06D4: TBufferCoord; begin end;
procedure TSE.dep_008BC640(const Value: TBufferCoord); begin end;
procedure TSE.dep_00492300; begin end;
function TSE.dep_008BC594(Value: Integer): TBufferCoord; begin end;
procedure TSE.dep_008B0210(const Value: TBufferCoord); begin end;
function TSE.dep_0048B678(const Point: TPoint): TPoint; begin end;
function TSE.dep_008AB4EC(aX, aY: Integer): TDisplayCoord; begin end;
function TSE.dep_008BC0A8(const AValue: TDisplayCoord): TBufferCoord; begin end;
function dep_004089E4(var lpPoint: TPoint): LongBool; stdcall; begin Result := False; end;
function TSE.GetPositionOfMouse(out aPos: TBufferCoord): Boolean;
var
  Point: TPoint;
begin
  dep_004089E4(Point);
  Point := dep_0048B678(Point);
  if (Point.X < 0) or (Point.Y < 0) or (Point.X > FWidth) or (Point.Y > FHeight) then
  begin
    Result := False;
    Exit;
  end;
  aPos := dep_008BC0A8(dep_008AB4EC(Point.X, Point.Y));
  Result := True;
end;
end.
