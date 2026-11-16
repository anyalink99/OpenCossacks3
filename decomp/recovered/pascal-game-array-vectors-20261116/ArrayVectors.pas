unit ArrayVectors;
{$C-}{$R-}{$Q-}{$B-}
interface
type
  TVector3 = packed record X,Y,Z: Single; end;
  TIntData = array[0..$fffff] of Integer;
  PIntData = ^TIntData;
  TIntArrayView = class(TObject)
    Gap004: array[0..3] of Byte;
    Items: PIntData;
    Count: Integer;
  end;
  TVectorArrayView = class(TObject)
    Gap004: array[0..3] of Byte;
    Count: Integer;
    procedure GetValue(Index: Integer; var Value: TVector3);
    procedure Pop(var Value: TVector3);
  end;
  TScriptRootView = class(TObject)
    Gap004: array[0..$4f] of Byte;
    IntArray: TIntArrayView;
    VectorArray: TVectorArrayView;
  end;

function GetDMScriptRoot: TScriptRootView;
procedure ArrayAffineVectorGetValueByIndex(Index: Integer; var X,Y,Z: Single); stdcall;
procedure ArrayAffineVectorPop(var X,Y,Z: Single); stdcall;
procedure ArrayFlip; stdcall;
procedure ArraySort(Grow: Boolean); stdcall;

implementation
uses SysUtils;
function GetDMScriptRoot: TScriptRootView;
begin raise Exception.Create('Retained native boundary'); end;
procedure TVectorArrayView.GetValue(Index: Integer; var Value: TVector3);
begin raise Exception.Create('Retained native boundary'); end;
procedure TVectorArrayView.Pop(var Value: TVector3);
begin raise Exception.Create('Retained native boundary'); end;

procedure ArrayAffineVectorGetValueByIndex(Index: Integer; var X,Y,Z: Single); stdcall;
var Value: TVector3;
begin
  if (Index>=0) and (Index<GetDMScriptRoot.VectorArray.Count) then begin
    GetDMScriptRoot.VectorArray.GetValue(Index,Value);
    X:=Value.X; Y:=Value.Y; Z:=Value.Z;
  end;
end;

procedure ArrayAffineVectorPop(var X,Y,Z: Single); stdcall;
var Value: TVector3;
begin
  GetDMScriptRoot.VectorArray.Pop(Value);
  X:=Value.X; Y:=Value.Y; Z:=Value.Z;
end;

procedure ArrayFlip; stdcall;
var I, Temp: Integer;
begin
  if GetDMScriptRoot.IntArray.Count>0 then
    for I:=GetDMScriptRoot.IntArray.Count div 2 - 1 downto 0 do begin
      Temp:=GetDMScriptRoot.IntArray.Items^[GetDMScriptRoot.IntArray.Count-1-I];
      GetDMScriptRoot.IntArray.Items^[GetDMScriptRoot.IntArray.Count-1-I]:=
        GetDMScriptRoot.IntArray.Items^[I];
      GetDMScriptRoot.IntArray.Items^[I]:=Temp;
    end;
end;

procedure ArraySort(Grow: Boolean); stdcall;
var I,J,Temp: Integer;
begin
  if GetDMScriptRoot.IntArray.Count>0 then begin
    if Grow then begin
      for I:=0 to GetDMScriptRoot.IntArray.Count-2 do
        for J:=I+1 to GetDMScriptRoot.IntArray.Count-1 do
          if GetDMScriptRoot.IntArray.Items^[I]<GetDMScriptRoot.IntArray.Items^[J] then begin
            Temp:=GetDMScriptRoot.IntArray.Items^[I];
            GetDMScriptRoot.IntArray.Items^[I]:=GetDMScriptRoot.IntArray.Items^[J];
            GetDMScriptRoot.IntArray.Items^[J]:=Temp;
          end;
    end else begin
      for I:=0 to GetDMScriptRoot.IntArray.Count-2 do
        for J:=I+1 to GetDMScriptRoot.IntArray.Count-1 do
          if GetDMScriptRoot.IntArray.Items^[I]>GetDMScriptRoot.IntArray.Items^[J] then begin
            Temp:=GetDMScriptRoot.IntArray.Items^[I];
            GetDMScriptRoot.IntArray.Items^[I]:=GetDMScriptRoot.IntArray.Items^[J];
            GetDMScriptRoot.IntArray.Items^[J]:=Temp;
          end;
    end;
  end;
end;
end.
