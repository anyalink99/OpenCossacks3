//sym TXSpacePartition.BuildSectors
unit GB008214D8_P14;
{ XSpacePartition: TXSpacePartition (a TOSWBaseSceneObject) splits its area into
  a grid of sectors. TXSpaceSector is declared as TC0081ECB4 after its VMT so the
  prover can bind the constructor's class reference. }
interface
uses Classes;
type
  { PersistentClasses (GLScene): TPersistentObject implements an interface, whose table pointer
    is the first instance field }
  TPersistentObject = class(TPersistent, IInterface)
  protected
    function QueryInterface(const IID: TGUID; out Obj): HResult; stdcall;
    function _AddRef: Integer; stdcall;
    function _Release: Integer; stdcall;
  end;
  TPersistentObjectList = class(TPersistentObject)
  private
    FList: Pointer;
    FCount: Integer;
    FCapacity: Integer;
    FGrowthDelta: Integer;
  end;
  { XSpacePartition.TXSpaceSector: one cell of the partition grid }
  TXSpaceSector = class(TPersistentObjectList)
  private
    F18, F1C: Integer;
  public
    FX: Integer;
    FY: Integer;
    constructor dep_00820600(AOwner: TObject);
  end;
  { the sector class referenced by its class slot }
  TC0081ECB4 = class(TXSpaceSector)
  end;
TOSWCadenceAbleComponent = class(TComponent)
  public
  procedure dep_00890850; virtual; // slot $30 OSWMisc.sub_00890850
end;
TOSWUpdateAbleComponent = class(TOSWCadenceAbleComponent)
  public
  procedure dep_00890854; virtual; // slot $34 OSWMisc.sub_00890854
end;
TOSWBaseSceneObject = class(TOSWUpdateAbleComponent)
  public
  F30: array[$30..$9F] of Byte;
  procedure dep_004CC3A4; virtual; // slot $38 OSWScene.TOSWImmaterialSceneObject.SetVisible
  procedure dep_004CC3B0; virtual; // slot $3C OSWScene.sub_004CC3B0
  procedure dep_004C99A8; virtual; // slot $40 OSWScene.sub_004C99A8
  procedure dep_004CAB0C; virtual; // slot $44 OSWScene.sub_004CAB0C
  procedure dep_004C99EC; virtual; // slot $48 OSWScene.sub_004C99EC
  procedure dep_004C9928; virtual; // slot $4C OSWScene.sub_004C9928
  procedure dep_004CA590; virtual; // slot $50 OSWScene.sub_004CA590
  procedure dep_004CA690; virtual; // slot $54 OSWScene.sub_004CA690
  procedure dep_004CA6AC; virtual; // slot $58 OSWScene.sub_004CA6AC
  procedure dep_004CA740; virtual; // slot $5C OSWScene.sub_004CA740
  procedure dep_004CA884; virtual; // slot $60 OSWScene.sub_004CA884
  procedure dep_004CA8F4; virtual; // slot $64 OSWScene.sub_004CA8F4
  procedure dep_004CA980; virtual; // slot $68 OSWScene.sub_004CA980
  procedure dep_004C9EE4; virtual; // slot $6C OSWScene.sub_004C9EE4
  procedure dep_004C9F04; virtual; // slot $70 OSWScene.sub_004C9F04
  procedure dep_004C9E8C; virtual; // slot $74 OSWScene.sub_004C9E8C
  procedure dep_004C9A64; virtual; // slot $78 OSWScene.sub_004C9A64
  procedure dep_004CBBA0; virtual; // slot $7C OSWScene.sub_004CBBA0
  procedure dep_004CBC20; virtual; // slot $80 OSWScene.sub_004CBC20
  procedure dep_004CB90C; virtual; // slot $84 OSWScene.sub_004CB90C
  procedure dep_004C99F0; virtual; // slot $88 OSWScene.sub_004C99F0
  procedure dep_004C99F4; virtual; // slot $8C OSWScene.sub_004C99F4
  procedure dep_004C9A0C; virtual; // slot $90 OSWScene.sub_004C9A0C
  procedure dep_004CBD30; virtual; // slot $94 OSWScene.sub_004CBD30
  procedure dep_004CBF58; virtual; // slot $98 OSWScene.sub_004CBF58
  procedure dep_004CBFB4; virtual; // slot $9C OSWScene.sub_004CBFB4
  procedure dep_004CB85C; virtual; // slot $A0 OSWScene.sub_004CB85C
  procedure dep_004CB948; virtual; // slot $A4 OSWScene.sub_004CB948
  procedure dep_004CB8DC; virtual; // slot $A8 OSWScene.sub_004CB8DC
  procedure dep_004CC514; virtual; // slot $AC OSWScene.sub_004CC514
end;
TXSpacePartition = class(TOSWBaseSceneObject)
  public
    FA0: Integer;
    FCountX: Integer;
    FCountY: Integer;
    FWidth: Single;
    FHeight: Single;
    FSectorWidth: Single;
    FSectorHeight: Single;
    FSectors: array of array of TXSpaceSector;
    FC0: array[$C0..$14F] of Byte;
    F150: Integer;
    F154: Integer;
    F158: array[$158..$1BB] of Byte;
    F1BC: Integer;
    F1C0: array[$1C0..$1D3] of Byte;
    F1D4: Integer;
    F1D8: array[$1D8..$1DF] of Byte;
    procedure dep_008215C8;      { clears the sectors }
    procedure dep_00822338;
    procedure BuildSectors;
  end;
function dep_004A6A6C(V: Single): Integer;    { VectorGeometry.Ceil }
implementation
function TPersistentObject.QueryInterface(const IID: TGUID; out Obj): HResult;
begin
  if GetInterface(IID, Obj) then Result := 0 else Result := HResult($80004002);
end;
function TPersistentObject._AddRef: Integer; begin Result := -1; end;
function TPersistentObject._Release: Integer; begin Result := -1; end;
constructor TXSpaceSector.dep_00820600(AOwner: TObject); begin end;
procedure TOSWCadenceAbleComponent.dep_00890850; begin end;
procedure TOSWUpdateAbleComponent.dep_00890854; begin end;
procedure TOSWBaseSceneObject.dep_004CC3A4; begin end;
procedure TOSWBaseSceneObject.dep_004CC3B0; begin end;
procedure TOSWBaseSceneObject.dep_004C99A8; begin end;
procedure TOSWBaseSceneObject.dep_004CAB0C; begin end;
procedure TOSWBaseSceneObject.dep_004C99EC; begin end;
procedure TOSWBaseSceneObject.dep_004C9928; begin end;
procedure TOSWBaseSceneObject.dep_004CA590; begin end;
procedure TOSWBaseSceneObject.dep_004CA690; begin end;
procedure TOSWBaseSceneObject.dep_004CA6AC; begin end;
procedure TOSWBaseSceneObject.dep_004CA740; begin end;
procedure TOSWBaseSceneObject.dep_004CA884; begin end;
procedure TOSWBaseSceneObject.dep_004CA8F4; begin end;
procedure TOSWBaseSceneObject.dep_004CA980; begin end;
procedure TOSWBaseSceneObject.dep_004C9EE4; begin end;
procedure TOSWBaseSceneObject.dep_004C9F04; begin end;
procedure TOSWBaseSceneObject.dep_004C9E8C; begin end;
procedure TOSWBaseSceneObject.dep_004C9A64; begin end;
procedure TOSWBaseSceneObject.dep_004CBBA0; begin end;
procedure TOSWBaseSceneObject.dep_004CBC20; begin end;
procedure TOSWBaseSceneObject.dep_004CB90C; begin end;
procedure TOSWBaseSceneObject.dep_004C99F0; begin end;
procedure TOSWBaseSceneObject.dep_004C99F4; begin end;
procedure TOSWBaseSceneObject.dep_004C9A0C; begin end;
procedure TOSWBaseSceneObject.dep_004CBD30; begin end;
procedure TOSWBaseSceneObject.dep_004CBF58; begin end;
procedure TOSWBaseSceneObject.dep_004CBFB4; begin end;
procedure TOSWBaseSceneObject.dep_004CB85C; begin end;
procedure TOSWBaseSceneObject.dep_004CB948; begin end;
procedure TOSWBaseSceneObject.dep_004CB8DC; begin end;
procedure TOSWBaseSceneObject.dep_004CC514; begin end;
procedure TXSpacePartition.dep_008215C8; begin end;
procedure TXSpacePartition.dep_00822338; begin end;
function dep_004A6A6C(V: Single): Integer; begin Result := 0; end;
procedure TXSpacePartition.BuildSectors;
var
  I, J: Integer;
begin
  dep_008215C8;
  FCountX := dep_004A6A6C(FWidth / FSectorWidth);
  FCountY := dep_004A6A6C(FHeight / FSectorHeight);
  SetLength(FSectors, FCountX, FCountY);
  for J := 0 to FCountY - 1 do
    for I := 0 to FCountX - 1 do
    begin
      FSectors[I, J] := TC0081ECB4.dep_00820600(Self);
      FSectors[I, J].FX := I;
      FSectors[I, J].FY := J;
    end;
  F150 := 0;
  F154 := 0;
  F1BC := 0;
  F1D4 := 0;
  dep_00822338;
end;
end.
