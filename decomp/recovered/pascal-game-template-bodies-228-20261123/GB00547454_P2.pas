unit GB00547454_P2;
{ SYM TXRenderShaderLOD.dep_00547454 }
interface
uses Classes;
type
  PPointerObjectList = ^TPointerObjectList;
  TPointerObjectList = array[0..MaxInt shr 4] of TObject;

  { OSWPersistentClasses.TPersistentObjectList (VMT 0x89D228): FList at 0x08, FCount at 0x0C }
  TPersistentObjectList = class(TPersistent)
  private
    FIntf: Pointer;
    FList: PPointerObjectList;
    FCount: Integer;
  public
    property Count: Integer read FCount;
    property List: PPointerObjectList read FList;
  end;

  { _Unit146.TXShaderLOD (Create 0x5465E0): one level of detail }
  TXShaderLOD = class(TObject)
  private
    F04: Integer;
    F08: Integer;
    F0C: Integer;
    F10: Boolean;
    FDisabled: Boolean;               // 11
    F14: Integer;
    F18: Integer;
    F1C: Integer;
    F20: Integer;
    F24: Integer;
    FDistance: Single;                // 28
  end;

  { _Unit146.TXShaderLODList (Create 0x5469DC): the levels and their distance range }
  TXShaderLODList = class(TObject)
  private
    FLODs: TPersistentObjectList;     // 04
    F08: Integer;
    F0C: Integer;
    F10: Integer;
    F14: Integer;
    F18: Integer;
    FMinDistance: Single;             // 1C
    F20: Integer;
    FMaxDistance: Single;             // 24
  end;

  TXRenderShader = class(TObject)
  private
    FShader: TObject;                 // 04
  end;
  TXRenderShaderItem = class(TObject)
  private
    F04: Integer;
    F08: Integer;
    F0C: Integer;
    FShader: TXRenderShader;          // 10
  end;

  { _Unit146.TXRenderShaderLOD (Create 0x546FE0) }
  TXRenderShaderLOD = class(TObject)
  private
    FLODList: TXShaderLODList;        // 04
    FItems: TPersistentObjectList;    // 08
  public
    function dep_00547454(Distance: Single): TObject;
  end;

implementation

function TXRenderShaderLOD.dep_00547454(Distance: Single): TObject;
var
  I: Integer;
  LODs: PPointerObjectList;
begin
  with FLODList do
    if (Distance >= FMinDistance) and (Distance < FMaxDistance) then
    begin
      LODs := FLODs.List;
      for I := FLODs.Count - 1 downto 0 do
        if Distance >= TXShaderLOD(LODs[I]).FDistance then
        begin
          if TXShaderLOD(LODs[I]).FDisabled then
            Result := nil
          else
            Result := TXRenderShaderItem(FItems.List[I]).FShader.FShader;
          Exit;
        end;
    end
    else
      Result := nil;
end;

end.
