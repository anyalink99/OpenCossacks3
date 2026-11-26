unit GB004F7C1C;
//va=4F7C1C
//size=170
//sym=TX.sub_004F7C1C
//keep=@TX.sub_004F7C1C
interface
type
TR = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  function V3: Integer; virtual;
  procedure V4; virtual;
  function V5: string; virtual;
end;
TF = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual;
  procedure V4; virtual; procedure V5; virtual; procedure V6; virtual; procedure V7; virtual;
  procedure V8; virtual;
  procedure V9(R: TR); virtual;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: string;
  F10: TF;
  F14: TF;
  F18: TF;
  Pad1: array[0..3] of Byte;
  F20: Byte;
  procedure dep_0089D86C(R: TR);
  procedure dep_0089D870(V: Integer);
  procedure dep_004F7FD4;
  procedure sub_004F7C1C(R: TR);
end;
implementation
procedure TR.V0; begin end;
procedure TR.V1; begin end;
procedure TR.V2; begin end;
function TR.V3: Integer; begin Result := 0; end;
procedure TR.V4; begin end;
function TR.V5: string; begin end;
procedure TF.V0; begin end; procedure TF.V1; begin end; procedure TF.V2; begin end; procedure TF.V3; begin end;
procedure TF.V4; begin end; procedure TF.V5; begin end; procedure TF.V6; begin end; procedure TF.V7; begin end;
procedure TF.V8; begin end;
procedure TF.V9(R: TR); begin end;
procedure TX.dep_0089D86C(R: TR); begin end;
procedure TX.dep_0089D870(V: Integer); begin end;
procedure TX.dep_004F7FD4; begin end;
procedure TX.sub_004F7C1C(R: TR);
var V: Integer;
begin
  dep_0089D86C(R);
  V := R.V3;
  if (V = 0) or (V = 1) then
  begin
    FC := R.V5;
    F10.V9(R);
    F14.V9(R);
    case V of
      1:
        begin
          F18.V9(R);
          F20 := R.V3;
        end;
    end;
  end
  else
    dep_0089D870(V);
  dep_004F7FD4;
end;
end.
