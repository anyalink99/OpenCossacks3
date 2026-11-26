unit GB0073B8E4;
interface
type
TQ = class(TObject)
  Pad: array[0..$30-4-1] of Byte;
  F30: Integer;
end;
TN = class(TObject)
  Pad: array[0..$14-4-1] of Byte;
  F14: TQ;
  function dep_00852264: Single;
end;
TG = class(TObject)
  function dep_00545E0C(N: TN; P: Pointer; A: Integer; S: Single; O: TObject; Proc: Pointer): TQ;
end;
TH = class(TObject)
  Pad: array[0..$1A0-4-1] of Byte;
  F1A0: TG;
  procedure b0; virtual; abstract;
  procedure b1; virtual; abstract;
  procedure b2; virtual; abstract;
  procedure b3; virtual; abstract;
  procedure b4; virtual; abstract;
  procedure b5; virtual; abstract;
  procedure b6; virtual; abstract;
  procedure b7; virtual; abstract;
  procedure b8; virtual; abstract;
  procedure b9; virtual; abstract;
  procedure b10; virtual; abstract;
  procedure b11; virtual; abstract;
  procedure b12; virtual; abstract;
  procedure b13; virtual; abstract;
  procedure b14; virtual; abstract;
  procedure b15; virtual; abstract;
  procedure b16; virtual; abstract;
  procedure b17; virtual; abstract;
  procedure b18; virtual; abstract;
  procedure b19; virtual; abstract;
  procedure b20; virtual; abstract;
  procedure b21; virtual; abstract;
  procedure b22; virtual; abstract;
  procedure b23; virtual; abstract;
  procedure b24; virtual; abstract;
  procedure b25; virtual; abstract;
  procedure b26; virtual; abstract;
  procedure b27; virtual; abstract;
  procedure b28; virtual; abstract;
  procedure Add(O: TObject); virtual; abstract;
end;
TR98 = class(TObject)
  Pad: array[0..$54-4-1] of Byte;
  F54: TQ;
end;
TR = class(TObject)
  Pad: array[0..$98-4-1] of Byte;
  F98: TR98;
  Pad2: array[0..$AC-$9C-1] of Byte;
  FAC: TObject;
end;
TD0073AB88 = class(TR) constructor dep_0073AB88(P: Pointer); end;
TD0073AB88C = class of TD0073AB88;
TW = class(TObject)
  procedure dep_0089DD90(R: TR);
end;
TX = class(TObject)
  F4: TW;
  F8: TH;
  FC: TN;
  function sub_0073B8E4: TR;
end;
var dep_0073A8F8: TD0073AB88C;
procedure dep_00826B30;
implementation
constructor TD0073AB88.dep_0073AB88(P: Pointer); begin end;
function TN.dep_00852264: Single; begin Result := 0; end;
function TG.dep_00545E0C(N: TN; P: Pointer; A: Integer; S: Single; O: TObject; Proc: Pointer): TQ; begin Result := nil; end;
procedure TW.dep_0089DD90(R: TR); begin end;
procedure dep_00826B30; begin end;
function TX.sub_0073B8E4: TR;
begin
  Result := nil;
  if F8 <> nil then
  begin
    Result := dep_0073A8F8.dep_0073AB88(nil);
    F8.Add(Result);
    if Result <> nil then
    begin
      Result.FAC := Self;
      Result.F98.F54 := F8.F1A0.dep_00545E0C(FC, nil, 0, FC.dep_00852264, F8, @dep_00826B30);
      Result.F98.F54.F30 := 100;
      FC.F14 := Result.F98.F54;
      F4.dep_0089DD90(Result);
    end;
  end;
end;
end.
