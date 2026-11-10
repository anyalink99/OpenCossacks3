unit CliffLibraries83;
{$C-}{$R-}{$Q-}{$B-}
interface
uses CliffBlocks83;
type
 TCliffBlocksView=class(TObject)
  Reserved004:Integer;Count:Integer;
  procedure Delete(Index:Integer);
  function Item(Index:Integer):TCliffBlockView;
 end;
 TCliffBlockArray=array[0..65535]of TCliffBlockView;
 PCliffBlockArray=^TCliffBlockArray;
 TCliffBlocksArray=array[0..65535]of TCliffBlocksView;
 PCliffBlocksArray=^TCliffBlocksArray;
 TCliffLibraryView=class(TObject)
  NativeName:AnsiString;
  Blocks:array[0..112]of PCliffBlockArray;
  ExtraBlocks:array[0..112]of PCliffBlocksArray;
  Name,SpringMaterial,SummerMaterial,AutumnMaterial,WinterMaterial:AnsiString;
  Native3A4:Pointer;MaterialIndex:Integer;Native3AC:array[0..3]of Byte;
  ModelContainer:TCliffSceneObjectView;Active:Boolean;Native3B5:array[0..2]of Byte;
  Native3B8,Native3BC,FirstLimit,SecondLimit,ThirdLimit:Single;
  Counts:array[0..112]of Byte;
  procedure Clear;
  procedure Deactivate;
  procedure SetName(const Value:AnsiString);
  procedure SetFirstLimit(Value:Single);
  procedure SetSecondLimit(Value:Single);
  procedure SetThirdLimit(Value:Single);
  procedure SetMaterialIndex(Value:Integer);
 end;
 procedure KeepCliffLibraries83;
implementation
uses SysUtils;
procedure TCliffBlocksView.Delete(Index:Integer);begin raise Exception.Create('Retained native boundary');end;
function TCliffBlocksView.Item(Index:Integer):TCliffBlockView;begin raise Exception.Create('Retained native boundary');end;
procedure TCliffLibraryView.SetName(const Value:AnsiString);
begin Name:=Value;end;
procedure TCliffLibraryView.SetFirstLimit(Value:Single);
begin if Value>=0 then FirstLimit:=Value;end;
procedure TCliffLibraryView.SetSecondLimit(Value:Single);
begin if Value>=0 then SecondLimit:=Value;end;
procedure TCliffLibraryView.SetThirdLimit(Value:Single);
begin if Value>=0 then ThirdLimit:=Value;end;
procedure TCliffLibraryView.SetMaterialIndex(Value:Integer);
var I,J,K:Integer;begin MaterialIndex:=Value;
 for I:=0 to 112 do for J:=0 to Counts[I]-1 do begin
  if Blocks[I]^[J]<>nil then Blocks[I]^[J].SetMaterialIndex(Value);
  for K:=0 to ExtraBlocks[I]^[J].Count-1 do ExtraBlocks[I]^[J].Item(K).SetMaterialIndex(Value);
 end;end;
procedure TCliffLibraryView.Clear;
var I,J,K:Integer;Child:TCliffBlockView;
begin for I:=0 to 112 do for J:=0 to Counts[I]-1 do begin
 ModelContainer.RemoveChild(Blocks[I]^[J],False);Blocks[I]^[J].Free;
 for K:=ExtraBlocks[I]^[J].Count-1 downto 0 do begin Child:=ExtraBlocks[I]^[J].Item(K);ExtraBlocks[I]^[J].Delete(K);ModelContainer.RemoveChild(Child,False);Child.Free;end;
 ExtraBlocks[I]^[J].Free;
end;end;
procedure TCliffLibraryView.Deactivate;
var I,J,K:Integer;Child:TCliffBlockView;
begin if Active then begin Active:=False;for I:=0 to 112 do for J:=0 to Counts[I]-1 do begin
 Blocks[I]^[J].Deactivate;
 for K:=ExtraBlocks[I]^[J].Count-1 downto 0 do begin Child:=ExtraBlocks[I]^[J].Item(K);ExtraBlocks[I]^[J].Delete(K);ModelContainer.RemoveChild(Child,False);Child.Free;end;
end;end;end;
var LibraryView:TCliffLibraryView;
procedure KeepCliffLibraries83;begin LibraryView.Clear;LibraryView.Deactivate;LibraryView.SetName('');LibraryView.SetFirstLimit(1);LibraryView.SetSecondLimit(1);LibraryView.SetThirdLimit(1);LibraryView.SetMaterialIndex(0);end;end.
