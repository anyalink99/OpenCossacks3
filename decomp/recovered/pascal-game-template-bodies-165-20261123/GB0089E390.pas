unit GB0089E390;
interface
uses SysUtils;
type
  TC0040AF14 = class(Exception) end;
  TC00422354 = class(TObject)
    function dep_00424BA4(Item: Pointer): Integer;
    function dep_00424D50(Index: Integer): Pointer;
  end;
  TR = class(TObject)
    procedure V0; virtual;
  procedure V1; virtual;
    function NextValue: Integer; virtual;
    function ReadInteger: Integer; virtual;
    procedure SkipBool; virtual;
    function ReadStr: string; virtual;
    procedure V6; virtual;
    procedure ReadListBegin; virtual;
    procedure ReadListEnd; virtual;
    function EndOfList: Boolean; virtual;
  end;
  TItem = class(TObject)
    procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
    constructor Create; virtual;
    procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
    procedure Load(R: TR); virtual;
  end;
  TItemClass = class of TItem;
  TItemEvent = procedure(Item: TItem) of object;
  TX = class(TObject)
    procedure W0; virtual;
  procedure W1; virtual;
  procedure W2; virtual;
  procedure W3; virtual;
    procedure W4; virtual;
  procedure W5; virtual;
  procedure W6; virtual;
  procedure W7; virtual;
    procedure W8; virtual;
  procedure W9; virtual;
  procedure W10; virtual;
  procedure W11; virtual;
    procedure W12; virtual;
  procedure W13; virtual;
  procedure W14; virtual;
  procedure W15; virtual;
    procedure W16; virtual;
  procedure W17; virtual;
  procedure W18; virtual;
    procedure Clear; virtual;
    procedure dep_0089DD90(Item: Pointer);
    procedure dep_0089D870(V: Integer);
    procedure sub_0089E390(R: TR; OnItem: TItemEvent);
  end;
var dep_0089D49C: TResStringRec;
function dep_00424258(const S: string): TItemClass;
implementation
function TC00422354.dep_00424BA4(Item: Pointer): Integer; begin Result := 0; end;
function TC00422354.dep_00424D50(Index: Integer): Pointer; begin Result := nil; end;
procedure TR.V0; begin end; procedure TR.V1; begin end;
function TR.NextValue: Integer; begin Result := 0; end;
function TR.ReadInteger: Integer; begin Result := 0; end;
procedure TR.SkipBool; begin end;
function TR.ReadStr: string; begin Result := ''; end;
procedure TR.V6; begin end; procedure TR.ReadListBegin; begin end; procedure TR.ReadListEnd; begin end;
function TR.EndOfList: Boolean; begin Result := False; end;
procedure TItem.V0; begin end; procedure TItem.V1; begin end; procedure TItem.V2; begin end;
constructor TItem.Create; begin end;
procedure TItem.V4; begin end; procedure TItem.V5; begin end; procedure TItem.V6; begin end; procedure TItem.V7; begin end; procedure TItem.V8; begin end;
procedure TItem.Load(R: TR); begin end;
procedure TX.W0; begin end; procedure TX.W1; begin end; procedure TX.W2; begin end; procedure TX.W3; begin end;
procedure TX.W4; begin end; procedure TX.W5; begin end; procedure TX.W6; begin end; procedure TX.W7; begin end;
procedure TX.W8; begin end; procedure TX.W9; begin end; procedure TX.W10; begin end; procedure TX.W11; begin end;
procedure TX.W12; begin end; procedure TX.W13; begin end; procedure TX.W14; begin end; procedure TX.W15; begin end;
procedure TX.W16; begin end; procedure TX.W17; begin end; procedure TX.W18; begin end;
procedure TX.Clear; begin end;
procedure TX.dep_0089DD90(Item: Pointer); begin end;
procedure TX.dep_0089D870(V: Integer); begin end;
function dep_00424258(const S: string): TItemClass; begin Result := nil; end;
procedure TX.sub_0089E390(R: TR; OnItem: TItemEvent);
var
  L: TC00422354;
  C: TItemClass;
  Obj: TItem;
  V: Integer;
begin
  L := TC00422354.Create;
  try
    Clear;
    V := R.ReadInteger;
    if V = 0 then
    begin
      R.ReadListBegin;
      while not R.EndOfList do
        case R.NextValue and $7F of
          8..9:
            begin
              R.SkipBool;
              dep_0089DD90(Pointer(R.ReadInteger));
            end;
          6, 12:
            begin
              C := dep_00424258(R.ReadStr);
              L.dep_00424BA4(C);
              Obj := C.Create;
              if Assigned(OnItem) then OnItem(Obj);
              Obj.Load(R);
              dep_0089DD90(Obj);
            end;
          2..4:
            begin
              C := TItemClass(L.dep_00424D50(R.ReadInteger));
              Obj := C.Create;
              if Assigned(OnItem) then OnItem(Obj);
              Obj.Load(R);
              dep_0089DD90(Obj);
            end;
        else
          raise TC0040AF14.Create(LoadResString(@dep_0089D49C));
        end;
      R.ReadListEnd;
    end
    else
      dep_0089D870(V);
  finally
    L.Free;
  end;
end;
end.
