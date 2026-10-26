unit NativeDataLists;
{ Native OSWVectorLists views. Only the listed proved bodies are installed.
  Engine objects retain their original VMT, allocator and lifetime. These
  compiler classes must not be used to allocate native engine objects. }
interface
uses VectorLists;
type
  TMatrixList = class(TBaseVectorList)
  protected
    FList: Pointer;
    procedure SetCapacity(NewCapacity: Integer); override;
  end;
  TPtrList = class(TBaseList)
  protected
    FList: Pointer;
    procedure SetCapacity(NewCapacity: Integer); override;
  public
    constructor Create; override;
  end;
implementation
procedure TMatrixList.SetCapacity(NewCapacity: Integer);
begin
  inherited;
  FList:=Pointer(FBaseList);
end;
constructor TPtrList.Create;
begin
  FItemSize:=SizeOf(Pointer);
  inherited Create;
  GrowthDelta:=16;
end;
procedure TPtrList.SetCapacity(NewCapacity: Integer);
begin
  inherited;
  FList:=Pointer(FBaseList);
end;
end.
