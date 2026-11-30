unit GB005A681C_X2;
{@KEY 005A681C} {@SYM TXCursorsCollection.Create} {@NOTE XCursor.TXCursorsCollection constructor: cursor path, icon-cursor flag, inherited TCollection.Create with the cursor item class, owned material library}
interface
uses Classes;
type
  { XCursor cursor item (VMT 005A5DE0): the collection's item class }
  TC005A5D94 = class(TCollectionItem)
  end;

  { OSWTexture.TOSWMaterialLibrary (VMT 004E90B0) }
  TC004E9064 = class(TComponent)
  public
    constructor dep_004F0DF4(AOwner: TComponent);   { TOSWMaterialLibrary.Create }
  end;

  TXCursorsCollection = class(TCollection)
  private
    FFileName: string;
    FUseIconCursors: Boolean;
    FMaterials: TC004E9064;
  public
    constructor Create;
  end;

implementation

constructor TC004E9064.dep_004F0DF4(AOwner: TComponent);
begin
end;

constructor TXCursorsCollection.Create;
begin
  FFileName := '';
  FUseIconCursors := True;
  inherited Create(TC005A5D94);
  FMaterials := TC004E9064.dep_004F0DF4(nil);
end;

end.
