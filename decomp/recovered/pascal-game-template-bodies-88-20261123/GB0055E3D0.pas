unit GB0055E3D0;
//sym TOSWImposterBuilder.SetFBOEnable
interface
type
TD004C151C = class(TObject) constructor dep_004C151C; end;
TD004C151CC = class of TD004C151C;
TI = class(TObject)
  Pad: array[0..$C-5] of Byte;
  FC: TObject;
  Pad2: array[0..$88-$10-1] of Byte;
  F88: TObject;
end;
TL = class(TObject)
  Pad: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TI;
end;
PBool = ^Boolean;
TOSWImposterBuilder = class(TObject)
  Pad: array[0..$38-5] of Byte;
  F38: TL;
  Pad2: array[0..$64-$3C-1] of Byte;
  F64: Boolean;
  procedure SetFBOEnable(Value: Boolean);
end;
procedure dep_004C0710(O: TObject);
var
  dep_008FC914: PBool;
  dep_004BF7C0: TD004C151CC;
implementation
constructor TD004C151C.dep_004C151C; begin end;
function TL.dep_0089DF30(I: Integer): TI; begin Result := nil; end;
procedure dep_004C0710(O: TObject); begin end;
procedure TOSWImposterBuilder.SetFBOEnable(Value: Boolean);
var I: Integer;
begin
  if Value <> F64 then begin
    F64 := Value;
    if F64 and not dep_008FC914^ then F64 := False;
    if not F64 then begin
      for I := 0 to F38.FC - 1 do begin
        dep_004C0710(F38.dep_0089DF30(I).FC);
        if F38.dep_0089DF30(I).F88 <> nil then begin
          F38.dep_0089DF30(I).F88.Free;
          F38.dep_0089DF30(I).F88 := nil;
        end;
      end;
    end else
      for I := 0 to F38.FC - 1 do begin
        dep_004C0710(F38.dep_0089DF30(I).FC);
        if F38.dep_0089DF30(I).F88 = nil then
          F38.dep_0089DF30(I).F88 := dep_004BF7C0.dep_004C151C;
      end;
  end;
end;
end.
