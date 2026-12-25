unit XShaderLOD;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWPersistentClasses, OSWSerializer, OSWTexture, OSWVectorTypes;

type
  TXShaderLOD = class;
  TXShaderLODList = class;
  TXRenderShaderLOD = class;
  TXRenderShaderLODList = class;
  TXPoolOption = (poNone, poLibMat, poFull);

  { InstanceSize 52 }
  TXShaderLOD = class(TObject)
  public
    FShaderID: Integer; // +4
    FShaderIDNoBones: Integer; // +8
    FShaderIDIM: Integer; // +C
    FMatDisableInIMMode: Boolean; // +10
    FNoRenderInIMMode: Boolean; // +11
    FMinDist: Single; // +14
    FMinDistSqr: Single; // +18
    FMaxDist: Single; // +1C
    FMaxDistSqr: Single; // +20
    FMinDistIM: Single; // +24
    FMinDistIMSqr: Single; // +28
    FMaxDistIM: Single; // +2C
    FMaxDistIMSqr: Single; // +30
    procedure SetMinDist(Value: Single); // @0055A2F4
    procedure SetMaxDist(Value: Single); // @0055A31C
    procedure SetMinDistIM(Value: Single); // @0055A344
    procedure SetMaxDistIM(Value: Single); // @0055A36C
    destructor Destroy; override; // @0055A3FC
    constructor Create; // @0055A394
    procedure Assign(Source: TXShaderLOD); // @0055A424
    procedure LoadFromStruct(Node: TOSWParserStruct);
    procedure SaveToStruct(Node: TOSWParserStruct); // @0055A670
    property Field10: Boolean read FMatDisableInIMMode write FMatDisableInIMMode;
    property Field11: Boolean read FNoRenderInIMMode write FNoRenderInIMMode;
    property Field14: Single read FMinDist write FMinDist;
    property Field18: Single read FMinDistSqr write FMinDistSqr;
    property Field1C: Single read FMaxDist write FMaxDist;
    property Field20: Single read FMaxDistSqr write FMaxDistSqr;
    property Field24: Single read FMinDistIM write FMinDistIM;
    property Field28: Single read FMinDistIMSqr write FMinDistIMSqr;
    property Field2C: Single read FMaxDistIM write FMaxDistIM;
    property Field30: Single read FMaxDistIMSqr write FMaxDistIMSqr;
    property Field4: Integer read FShaderID write FShaderID;
    property Field8: Integer read FShaderIDNoBones write FShaderIDNoBones;
    property FieldC: Integer read FShaderIDIM write FShaderIDIM;
    property MatDisableInIMMode: Boolean read FMatDisableInIMMode write FMatDisableInIMMode;
    property MaxDist: Single read FMaxDist write SetMaxDist;
    property MaxDistIM: Single read FMaxDistIM write SetMaxDistIM;
    property MaxDistIMSqr: Single read FMaxDistIMSqr write FMaxDistIMSqr;
    property MaxDistSqr: Single read FMaxDistSqr write FMaxDistSqr;
    property MinDist: Single read FMinDist write SetMinDist;
    property MinDistIM: Single read FMinDistIM write SetMinDistIM;
    property MinDistIMSqr: Single read FMinDistIMSqr write FMinDistIMSqr;
    property MinDistSqr: Single read FMinDistSqr write FMinDistSqr;
    property NoRenderInIMMode: Boolean read FNoRenderInIMMode write FNoRenderInIMMode;
    property ShaderID: Integer read FShaderID write FShaderID;
    property ShaderIDIM: Integer read FShaderIDIM write FShaderIDIM;
    property ShaderIDNoBones: Integer read FShaderIDNoBones write FShaderIDNoBones;
  end;

  { InstanceSize 52 }
  TXShaderLODList = class(TObject)
  public
    FItems: TPersistentObjectList; // +4
    FMinDist: Single; // +8
    FMinDistSqr: Single; // +C
    FMaxDist: Single; // +10
    FMaxDistSqr: Single; // +14
    FMinDistIM: Single; // +18
    FMinDistIMSqr: Single; // +1C
    FMaxDistIM: Single; // +20
    FMaxDistIMSqr: Single; // +24
    FEnabled: Boolean; // +28
    FChildPooled: Byte; // +29
    FChildPoolMax: Single; // +2C
    FChildPoolMaxSqr: Single; // +30
    procedure SetChildPoolMax(Value: Single); // @0055A7C8
    constructor Create; // @0055A7F0
    destructor Destroy; override; // @0055A868
    procedure Assign(Source: TXShaderLODList); // @0055A89C
    procedure Clear; // @0055A924
    function Get(Index: Integer): TXShaderLOD; // @0055A930
    function Add: TXShaderLOD; // @0055A93C
    function Count: Integer; // @0055A960
    procedure Delete(Index: Integer);
    function GetIndByID(AShaderID: Integer): Integer; // @0055A968
    function GetByDist(Value: Single): TXShaderLOD;
    function GetIndByDist(Value: Single): Integer;
    function GetByDistim(DistanceSqr: Single): TXShaderLOD; // @0055A9F0
    function GetIndByDistim(DistanceSqr: Single): Integer; // @0055A998
    procedure CalcMinmax; // @0055AA48
    procedure LoadFromStruct(Node: TOSWParserStruct);
    procedure SaveToStruct(Node: TOSWParserStruct); // @0055AD2C
    property IndByID[AShaderID: Integer]: Integer read GetIndByID; // ?
    property ByDistim[DistanceSqr: Single]: TXShaderLOD read GetByDistim; // ?
    property IndByDistim[DistanceSqr: Single]: Integer read GetIndByDistim; // ?
    property Items[Index: Integer]: TXShaderLOD read Get; default;
    property ChildPooled: Byte read FChildPooled write FChildPooled;
    property ChildPoolMax: Single read FChildPoolMax write SetChildPoolMax;
    property ChildPoolMaxSqr: Single read FChildPoolMaxSqr write FChildPoolMaxSqr; // ?
    property Enabled: Boolean read FEnabled write FEnabled;
    property Field10: Single read FMaxDist write FMaxDist;
    property Field14: Single read FMaxDistSqr write FMaxDistSqr;
    property Field18: Single read FMinDistIM write FMinDistIM;
    property Field1C: Single read FMinDistIMSqr write FMinDistIMSqr;
    property Field20: Single read FMaxDistIM write FMaxDistIM;
    property Field24: Single read FMaxDistIMSqr write FMaxDistIMSqr;
    property Field28: Boolean read FEnabled write FEnabled;
    property Field29: Byte read FChildPooled write FChildPooled;
    property Field2C: Single read FChildPoolMax write FChildPoolMax;
    property Field30: Single read FChildPoolMaxSqr write FChildPoolMaxSqr;
    property Field8: Single read FMinDist write FMinDist;
    property FieldC: Single read FMinDistSqr write FMinDistSqr;
    property MaxDist: Single read FMaxDist write FMaxDist;
    property MaxDistIM: Single read FMaxDistIM write FMaxDistIM;
    property MaxDistIMSqr: Single read FMaxDistIMSqr write FMaxDistIMSqr; // ?
    property MaxDistSqr: Single read FMaxDistSqr write FMaxDistSqr; // ?
    property MinDist: Single read FMinDist write FMinDist;
    property MinDistIM: Single read FMinDistIM write FMinDistIM;
    property MinDistIMSqr: Single read FMinDistIMSqr write FMinDistIMSqr; // ?
    property MinDistSqr: Single read FMinDistSqr write FMinDistSqr; // ?
  end;

  { InstanceSize 20 }
  TXRenderShaderLOD = class(TObject)
  public
    FField04: TObject; // +4
    FField08: TObject; // +8
    FPoolItem: TObject; // +C
    FPoolItemIM: TObject; // +10
    constructor Create; // @0055AE0C
    property Field04: TObject read FField04 write FField04;
    property Field08: TObject read FField08 write FField08;
    property Field10: TObject read FPoolItemIM write FPoolItemIM;
    property FieldC: TObject read FPoolItem write FPoolItem;
    property PoolItem: TObject read FPoolItem write FPoolItem;
    property PoolItemIM: TObject read FPoolItemIM write FPoolItemIM;
  end;

  { InstanceSize 48 }
  TXRenderShaderLODList = class(TObject)
  public
    Member1176: TObject; // +4
    Items: TPersistentObjectList; // +8
    Member0005: TNotifyEvent; // +10
    Member0003: TNotifyEvent; // +18
    GetNormal: TNotifyEvent; // +20
    GetItem1029: TNotifyEvent; // +28
    function IsNoRenderInimModeExists: Boolean; // @0055AE40
    procedure SetShaderLODList(Value: TXShaderLODList); // @0055AE74
    function ToPoolFull(AObject: Single; DistanceSqr: TObject): Integer; // @0055AF64
    function ToPoolFullim(AObject: Single; DistanceSqr: TObject): Integer; // @0055AFDC
    function ToPoolFullCtrlim(AObject: Single; DistanceSqr: TObject): Integer; // @0055B054
    function ToPoolFast(AObject: Single; DistanceSqr: TObject): Integer; // @0055B0D4
    function ToPoolFastim(AObject: Single; DistanceSqr: TObject): Integer; // @0055B118
    function ToPoolFastCtrlim(AObject: Single; DistanceSqr: TObject): Integer; // @0055B15C
    function GetPoolListFull(DistanceSqr: Single): TPersistentObjectList; // @0055B1B0
    function GetPoolListFullim(DistanceSqr: Single): TPersistentObjectList; // @0055B218
    function GetPoolListFullCtrlim(DistanceSqr: Single): TPersistentObjectList; // @0055B280
    function GetPoolListFast(DistanceSqr: Single): TPersistentObjectList; // @0055B2F4
    function GetPoolListFastim(DistanceSqr: Single): TPersistentObjectList; // @0055B328
    function GetPoolListFastCtrlim(DistanceSqr: Single): TPersistentObjectList; // @0055B35C
    constructor Create; // @0055B3A4
    destructor Destroy; override; // @0055B40C
    function GetShaderLOD(Index: Integer): TXShaderLOD; // @0055B43C
    function GetRenderShaderLOD(Index: Integer): TXRenderShaderLOD; // @0055B44C
    function GetIndByDist(Value: Single): Integer;
    function GetShaderLODByDist(Value: Single): TXShaderLOD;
    function GetIndByDistim(DistanceSqr: Single): Integer; // @0055B458
    function GetShaderLODByDistim(DistanceSqr: Single): TXShaderLOD; // @0055B46C
    function CountLOD: Integer; // @0055B480
    function LibMaterial: TOSWLibMaterial; // @0055B494
    function GetMinDist2LowLOD: Single; // @0055B4C8
    function ToPoolLowLOD(AObject: TObject): Integer; // @0055B4E4
    property PoolListFull[DistanceSqr: Single]: TPersistentObjectList read GetPoolListFull; // ?
    property PoolListFullim[DistanceSqr: Single]: TPersistentObjectList read GetPoolListFullim; // ?
    property PoolListFullCtrlim[DistanceSqr: Single]: TPersistentObjectList read GetPoolListFullCtrlim; // ?
    property PoolListFast[DistanceSqr: Single]: TPersistentObjectList read GetPoolListFast; // ?
    property PoolListFastim[DistanceSqr: Single]: TPersistentObjectList read GetPoolListFastim; // ?
    property PoolListFastCtrlim[DistanceSqr: Single]: TPersistentObjectList read GetPoolListFastCtrlim; // ?
    property ShaderLOD[Index: Integer]: TXShaderLOD read GetShaderLOD; // ?
    property RenderShaderLOD[Index: Integer]: TXRenderShaderLOD read GetRenderShaderLOD; // ?
    property IndByDistim[DistanceSqr: Single]: Integer read GetIndByDistim; // ?
    property ShaderLODByDistim[DistanceSqr: Single]: TXShaderLOD read GetShaderLODByDistim; // ?
    property MinDist2LowLOD: Single read GetMinDist2LowLOD; // ?
    property ShaderLODList: TXShaderLODList write SetShaderLODList; // ?
  end;

var
  ctXPoolOption: array[TXPoolOption] of string; // @00A2A2E4


implementation

uses
  XConst;

procedure TXShaderLOD.SetMinDist(Value: Single); {@0055A2F4}
begin
end;

procedure TXShaderLOD.SetMaxDist(Value: Single); {@0055A31C}
begin
end;

procedure TXShaderLOD.SetMinDistIM(Value: Single); {@0055A344}
begin
end;

procedure TXShaderLOD.SetMaxDistIM(Value: Single); {@0055A36C}
begin
end;

destructor TXShaderLOD.Destroy; {@0055A3FC}
begin
end;

constructor TXShaderLOD.Create; {@0055A394}
begin
end;

procedure TXShaderLOD.Assign(Source: TXShaderLOD); {@0055A424}
begin
end;

procedure TXShaderLOD.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Node <> nil then
  begin
    ShaderID := Node.ReadAsInteger('ShaderID', -1);
    ShaderIDNoBones := Node.ReadAsInteger('ShaderIDNoBones', -1);
    ShaderIDIM := Node.ReadAsInteger('ShaderIDIM', -2);
    MatDisableInIMMode := Node.ReadAsBoolean('MatDisableInIMMode', False);
    NoRenderInIMMode := Node.ReadAsBoolean('NoRenderInIMMode', False);
    MinDist := Node.ReadAsSingle('MinDist', 0);
    MaxDist := Node.ReadAsSingle('MaxDist', 0);
    MinDistIM := Node.ReadAsSingle('MinDistIM', 0);
    MaxDistIM := Node.ReadAsSingle('MaxDistIM', 0);
    MinDist := MinDist * vConstLODFactor;
    MaxDist := MaxDist * vConstLODFactor;
    MinDistIM := MinDistIM * vConstLODFactor;
    MaxDistIM := MaxDistIM * vConstLODFactor;
  end;
end;

procedure TXShaderLOD.SaveToStruct(Node: TOSWParserStruct); {@0055A670}
begin
end;

procedure TXShaderLODList.SetChildPoolMax(Value: Single); {@0055A7C8}
begin
end;

constructor TXShaderLODList.Create; {@0055A7F0}
begin
end;

destructor TXShaderLODList.Destroy; {@0055A868}
begin
end;

procedure TXShaderLODList.Assign(Source: TXShaderLODList); {@0055A89C}
begin
end;

procedure TXShaderLODList.Clear; {@0055A924}
begin
end;

function TXShaderLODList.Get(Index: Integer): TXShaderLOD; {@0055A930}
begin
end;

function TXShaderLODList.Add: TXShaderLOD; {@0055A93C}
begin
end;

function TXShaderLODList.Count: Integer; {@0055A960}
begin
end;

procedure TXShaderLODList.Delete(Index: Integer);
begin
end;

function TXShaderLODList.GetIndByID(AShaderID: Integer): Integer; {@0055A968}
begin
end;

function TXShaderLODList.GetByDist(Value: Single): TXShaderLOD;
begin
end;

function TXShaderLODList.GetIndByDist(Value: Single): Integer;
begin
end;

function TXShaderLODList.GetByDistim(DistanceSqr: Single): TXShaderLOD; {@0055A9F0}
begin
end;

function TXShaderLODList.GetIndByDistim(DistanceSqr: Single): Integer; {@0055A998}
begin
end;

procedure TXShaderLODList.CalcMinmax; {@0055AA48}
begin
end;

procedure TXShaderLODList.LoadFromStruct(Node: TOSWParserStruct);
var
  I: Integer;
  List: TOSWParserStruct;
begin
  Clear;
  if Node <> nil then
  begin
    Enabled := Node.ReadAsBoolean('Enabled', False);
    ChildPooled := GetEnumByName(ctXPoolOption, Node.ReadAsString('ChildPooled', ''), 0);
    ChildPoolMax := Node.ReadAsSingle('ChildPoolMax', 0);
    ChildPoolMax := ChildPoolMax * vConstLODFactor;
    List := Node.GetChild('List');
    if List <> nil then
      for I := 0 to List.GetCount - 1 do
        Add.LoadFromStruct(List.GetChildByIndex(I));
  end;
  CalcMinmax;
end;

procedure TXShaderLODList.SaveToStruct(Node: TOSWParserStruct); {@0055AD2C}
begin
end;

constructor TXRenderShaderLOD.Create; {@0055AE0C}
begin
end;

function TXRenderShaderLODList.IsNoRenderInimModeExists: Boolean; {@0055AE40}
begin
end;

procedure TXRenderShaderLODList.SetShaderLODList(Value: TXShaderLODList); {@0055AE74}
begin
end;

function TXRenderShaderLODList.ToPoolFull(AObject: Single; DistanceSqr: TObject): Integer; {@0055AF64}
begin
end;

function TXRenderShaderLODList.ToPoolFullim(AObject: Single; DistanceSqr: TObject): Integer; {@0055AFDC}
begin
end;

function TXRenderShaderLODList.ToPoolFullCtrlim(AObject: Single; DistanceSqr: TObject): Integer; {@0055B054}
begin
end;

function TXRenderShaderLODList.ToPoolFast(AObject: Single; DistanceSqr: TObject): Integer; {@0055B0D4}
begin
end;

function TXRenderShaderLODList.ToPoolFastim(AObject: Single; DistanceSqr: TObject): Integer; {@0055B118}
begin
end;

function TXRenderShaderLODList.ToPoolFastCtrlim(AObject: Single; DistanceSqr: TObject): Integer; {@0055B15C}
begin
end;

function TXRenderShaderLODList.GetPoolListFull(DistanceSqr: Single): TPersistentObjectList; {@0055B1B0}
begin
end;

function TXRenderShaderLODList.GetPoolListFullim(DistanceSqr: Single): TPersistentObjectList; {@0055B218}
begin
end;

function TXRenderShaderLODList.GetPoolListFullCtrlim(DistanceSqr: Single): TPersistentObjectList; {@0055B280}
begin
end;

function TXRenderShaderLODList.GetPoolListFast(DistanceSqr: Single): TPersistentObjectList; {@0055B2F4}
begin
end;

function TXRenderShaderLODList.GetPoolListFastim(DistanceSqr: Single): TPersistentObjectList; {@0055B328}
begin
end;

function TXRenderShaderLODList.GetPoolListFastCtrlim(DistanceSqr: Single): TPersistentObjectList; {@0055B35C}
begin
end;

constructor TXRenderShaderLODList.Create; {@0055B3A4}
begin
end;

destructor TXRenderShaderLODList.Destroy; {@0055B40C}
begin
end;

function TXRenderShaderLODList.GetShaderLOD(Index: Integer): TXShaderLOD; {@0055B43C}
begin
end;

function TXRenderShaderLODList.GetRenderShaderLOD(Index: Integer): TXRenderShaderLOD; {@0055B44C}
begin
end;

function TXRenderShaderLODList.GetIndByDist(Value: Single): Integer;
begin
end;

function TXRenderShaderLODList.GetShaderLODByDist(Value: Single): TXShaderLOD;
begin
end;

function TXRenderShaderLODList.GetIndByDistim(DistanceSqr: Single): Integer; {@0055B458}
begin
end;

function TXRenderShaderLODList.GetShaderLODByDistim(DistanceSqr: Single): TXShaderLOD; {@0055B46C}
begin
end;

function TXRenderShaderLODList.CountLOD: Integer; {@0055B480}
begin
end;

function TXRenderShaderLODList.LibMaterial: TOSWLibMaterial; {@0055B494}
begin
end;

function TXRenderShaderLODList.GetMinDist2LowLOD: Single; {@0055B4C8}
begin
end;

function TXRenderShaderLODList.ToPoolLowLOD(AObject: TObject): Integer; {@0055B4E4}
begin
end;

end.
