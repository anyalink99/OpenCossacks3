unit GB008C3B18;
interface
type
TF = class(TObject)
  Pad0: array[0..$504-$4-1] of Byte;
  F504: TObject;
  Pad1: array[0..$510-$508-1] of Byte;
  F510: Integer;
  constructor dep_008C5618(AOwner: TObject);
  procedure dep_008C3F78(A: TObject);
end;
TFC = class of TF;
TArr = array[0..1000] of TF;
PArr = ^TArr;
TL = class(TObject)
  F4: Integer;
  F8: PArr;
  FC: Integer;
  procedure dep_0089DD90(X: TF);
end;
function sub_008C3B18(A: TObject; B: Integer): TF;
function dep_008C3A98: TL;
var dep_009059BC: TF;
var dep_009059C0: TL;
var dep_008C255C: TFC;
implementation
constructor TF.dep_008C5618(AOwner: TObject); begin end;
procedure TF.dep_008C3F78(A: TObject); begin end;
procedure TL.dep_0089DD90(X: TF); begin end;
function dep_008C3A98: TL; begin Result := nil; end;
function sub_008C3B18(A: TObject; B: Integer): TF;
var I: Integer;
begin
  Result := nil;
  if (dep_009059BC <> nil) and (A = dep_009059BC.F504) then
    Result := dep_009059BC
  else if dep_009059C0 <> nil then
    for I := 0 to dep_009059C0.FC - 1 do
    begin
      if A = dep_009059C0.F8^[I].F504 then
      begin
        Result := dep_009059C0.F8^[I];
        Break;
      end;
    end;
  if Result = nil then
  begin
    if (dep_009059BC <> nil) and (dep_009059BC.F504 = nil) then
      Result := dep_009059BC
    else if dep_009059C0 <> nil then
      for I := 0 to dep_009059C0.FC - 1 do
      begin
          if dep_009059C0.F8^[I].F504 = nil then
        begin
          Result := dep_009059C0.F8^[I];
          Break;
        end;
      end;
    if Result = nil then
    begin
      Result := dep_008C255C.dep_008C5618(nil);
      dep_008C3A98.dep_0089DD90(Result);
    end;
    Result.F510 := B;
    Result.dep_008C3F78(A);
  end;
end;
end.
