unit GB004F0A3C;
//va=4F0A3C
//size=287
//sym=TX.sub_004F0A3C
//keep=@TX.sub_004F0A3C
//kc=["TC004E8FAC"]
interface
type
TEv = procedure(Sender: TObject; var S: string) of object;
TL = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  function V3(I: Integer): string; virtual;
  procedure V4; virtual;
  function V5: Integer; virtual;
end;
TOo = class(TObject)
  Pad0: array[0..$40-5] of Byte;
  F40: TEv;
  F48: TL;
end;
TC004E8FAC = class(TObject)
  function dep_Dyn: TOo; dynamic;
end;
TX = class(TObject)
  F4: TObject;
  procedure sub_004F0A3C(D: Integer; var S: string);
end;
function dep_004E993C(const S: string): string;
function dep_004C3618(const S: string): Boolean;
implementation
procedure TL.V0; begin end;
procedure TL.V1; begin end;
procedure TL.V2; begin end;
function TL.V3(I: Integer): string; begin end;
procedure TL.V4; begin end;
function TL.V5: Integer; begin Result := 0; end;
function TC004E8FAC.dep_Dyn: TOo; begin Result := nil; end;
function dep_004E993C(const S: string): string; begin end;
function dep_004C3618(const S: string): Boolean; begin Result := False; end;
procedure TX.sub_004F0A3C(D: Integer; var S: string);
var I: Integer; P: string; O: TOo;
begin
  O := (F4 as TC004E8FAC).dep_Dyn;
  if (O <> nil) and Assigned(O.F40) then O.F40(O, S);
  if (Pos(':', S) <= 0) and (Copy(S, 1, 1) <> '\') then
    if O.F48 <> nil then
      for I := 0 to O.F48.V5 - 1 do
      begin
        P := dep_004E993C(O.F48.V3(I)) + S;
        if dep_004C3618(P) then
        begin
          S := P;
          Break;
        end;
      end;
end;
end.
