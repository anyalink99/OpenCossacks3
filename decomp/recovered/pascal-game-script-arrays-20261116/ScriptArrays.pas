unit ScriptArrays;
{$C-}{$R-}{$Q-}{$B-}
interface
type
  TIntArrayView = class(TObject)
    Gap004: array[0..3] of Byte;
    Items: Pointer;
    Count: Integer;
    procedure DeleteItem(Index: Integer);
    procedure DeleteRange(Index, ItemCount: Integer);
    function GetItem(Index: Integer): Integer;
    procedure SetItem(Index, Value: Integer);
    procedure AddMany(ItemCount: Integer);
  end;
  TVectorArrayView = class(TObject)
    Gap004: array[0..3] of Byte;
    Count: Integer;
    procedure DeleteItem(Index: Integer);
    procedure DeleteRange(Index, ItemCount: Integer);
    procedure Swap(Index1, Index2: Integer);
  end;
  TScriptRootView = class(TObject)
    Gap004: array[0..$4f] of Byte;
    IntArray: TIntArrayView;
    VectorArray: TVectorArrayView;
  end;

function GetDMScriptRoot: TScriptRootView;
procedure ArrayAffineVectorDeleteByIndex(Index: Integer); stdcall;
procedure ArrayAffineVectorDeleteByRange(Index0, Index1: Integer); stdcall;
procedure ArrayAffineVectorSwap(Index0, Index1: Integer); stdcall;
procedure ArrayDeleteItemByIndex(Index: Integer); stdcall;
function ArrayGetValueByIndex(Index: Integer): Integer; stdcall;
procedure ArraySetValueByIndex(Index, Value: Integer); stdcall;
procedure ArraySetCount(NewCount: Integer); stdcall;

implementation
uses SysUtils;
function GetDMScriptRoot: TScriptRootView;
begin raise Exception.Create('Retained native boundary'); end;
procedure TIntArrayView.DeleteItem(Index: Integer);
begin raise Exception.Create('Retained native boundary'); end;
procedure TIntArrayView.DeleteRange(Index, ItemCount: Integer);
begin raise Exception.Create('Retained native boundary'); end;
function TIntArrayView.GetItem(Index: Integer): Integer;
begin raise Exception.Create('Retained native boundary'); end;
procedure TIntArrayView.SetItem(Index, Value: Integer);
begin raise Exception.Create('Retained native boundary'); end;
procedure TIntArrayView.AddMany(ItemCount: Integer);
begin raise Exception.Create('Retained native boundary'); end;
procedure TVectorArrayView.DeleteItem(Index: Integer);
begin raise Exception.Create('Retained native boundary'); end;
procedure TVectorArrayView.DeleteRange(Index, ItemCount: Integer);
begin raise Exception.Create('Retained native boundary'); end;
procedure TVectorArrayView.Swap(Index1, Index2: Integer);
begin raise Exception.Create('Retained native boundary'); end;

procedure ArrayAffineVectorDeleteByIndex(Index: Integer); stdcall;
begin
  if (Index>=0) and (Index<GetDMScriptRoot.VectorArray.Count) then
    GetDMScriptRoot.VectorArray.DeleteItem(Index);
end;
procedure ArrayAffineVectorDeleteByRange(Index0, Index1: Integer); stdcall;
begin
  if (Index0>=0) and (Index0<GetDMScriptRoot.VectorArray.Count) and
     (Index1>=0) and (Index1<GetDMScriptRoot.VectorArray.Count) then
    GetDMScriptRoot.VectorArray.DeleteRange(Index0,Index1-Index0);
end;
procedure ArrayAffineVectorSwap(Index0, Index1: Integer); stdcall;
begin
  if (Index0>=0) and (Index0<GetDMScriptRoot.VectorArray.Count) and
     (Index1>=0) and (Index1<GetDMScriptRoot.VectorArray.Count) then
    GetDMScriptRoot.VectorArray.Swap(Index0,Index1);
end;
procedure ArrayDeleteItemByIndex(Index: Integer); stdcall;
begin
  if (Index>=0) and (Index<GetDMScriptRoot.IntArray.Count) then
    GetDMScriptRoot.IntArray.DeleteItem(Index);
end;
function ArrayGetValueByIndex(Index: Integer): Integer; stdcall;
begin
  if (Index>=0) and (Index<GetDMScriptRoot.IntArray.Count) then
    Result:=GetDMScriptRoot.IntArray.GetItem(Index)
  else Result:=0;
end;
procedure ArraySetValueByIndex(Index, Value: Integer); stdcall;
begin
  if (Index>=0) and (Index<GetDMScriptRoot.IntArray.Count) then
    GetDMScriptRoot.IntArray.SetItem(Index,Value);
end;
procedure ArraySetCount(NewCount: Integer); stdcall;
begin
  if NewCount>GetDMScriptRoot.IntArray.Count then
    GetDMScriptRoot.IntArray.AddMany(NewCount-GetDMScriptRoot.IntArray.Count)
  else
    GetDMScriptRoot.IntArray.DeleteRange(NewCount,GetDMScriptRoot.IntArray.Count-NewCount);
end;
end.
