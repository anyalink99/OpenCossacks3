unit GB008831F8_P2;
{ SYM TXTracerFXManager.dep_008831F8 }
{ KEEPCLASS TC00881584 }
interface
uses Classes;
type
  { OSWPersistentClasses.TPersistentObjectList (VMT 0x89D228): Count at 0x0C, Pop 0x89E560 }
  TPersistentObjectList = class(TPersistent)
  private
    FIntf: Pointer;
    FList: Pointer;
    FCount: Integer;
  public
    function dep_0089E560: TObject;
    property Count: Integer read FCount;
  end;

  { XTracerFX.TXTracerFXPoint (VMT 0x8815D0, size 0x48; the TC<VMT-76 slot> name binds the class reference) }
  TC00881584 = class(TObject)
  end;
  TXTracerFXPoint = TC00881584;

  { XTracerFX.TXTracerFXManager (VMT 0x8816FC, size 0xF4): its point pool at 0x44 (Create 0x882C50) }
  TXTracerFXManager = class(TComponent)
  private
    F30: array[0..3] of Integer;
    FCadencer: TComponent;                  // 40
    FPointPool: TPersistentObjectList;      // 44
  public
    function dep_008831F8: TXTracerFXPoint;
  end;

implementation

function TPersistentObjectList.dep_0089E560: TObject; begin Result := nil; end;

function TXTracerFXManager.dep_008831F8: TXTracerFXPoint;
begin
  if FPointPool.Count = 0 then
    Result := TXTracerFXPoint.Create
  else
    Result := TXTracerFXPoint(FPointPool.dep_0089E560);
end;

end.
