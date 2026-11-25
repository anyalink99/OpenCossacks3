unit GB00821060;
interface
type
TVec3 = record X, Y, Z: Single; end;
{$A1}
TP = class(TObject)
  F4: Integer;
  F8: TVec3;
  Pad0: array[0..$61-$14-1] of Byte;
  F61: Byte;
end;
TIC = class(TObject)
  Pad0: array[0..$64-$4-1] of Byte;
  F64: Boolean;
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V5; virtual; abstract;
  procedure V6; virtual; abstract;
  procedure V7; virtual; abstract;
  procedure V8; virtual; abstract;
  procedure V9; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V11; virtual; abstract;
  procedure V12; virtual; abstract;
  procedure V13; virtual; abstract;
  procedure V14; virtual; abstract;
  procedure V15; virtual; abstract;
  procedure V16; virtual; abstract;
  procedure V17; virtual; abstract;
  function V18: Boolean; virtual; abstract;
end;
TItem = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: TIC;
  procedure dep_0081F5EC(P: TP);
  function dep_0081F818(const V: TVec3): Single;
end;
T158 = class(TObject)
  Pad0: array[0..$14-$4-1] of Byte;
  F14: Integer;
  procedure dep_0089DD90(X: TIC);
end;
T15C = class(TObject)
  Pad0: array[0..$10-$4-1] of Byte;
  F10: Integer;
  procedure dep_004AA7AC(S: Single);
end;
T1C = class(TObject)
  Pad0: array[0..$158-$4-1] of Byte;
  F158: T158;
  F15C: T15C;
end;
TItemArr = array[0..1000] of TItem;
PItemArr = ^TItemArr;
TX = class(TObject)
  F4: Integer;
  F8: PItemArr;
  FC: Integer;
  Pad0: array[0..$1C-$10-1] of Byte;
  F1C: T1C;
  procedure sub_00821060(P1: TP);
end;
{$A8}
implementation
procedure TItem.dep_0081F5EC(P: TP); begin end;
function TItem.dep_0081F818(const V: TVec3): Single; begin end;
procedure T158.dep_0089DD90(X: TIC); begin end;
procedure T15C.dep_004AA7AC(S: Single); begin end;
procedure TX.sub_00821060(P1: TP);
var
  I: Integer;
  It: TItem;
begin
  I := I; I := I;
  if FC <> 0 then
    case P1.F61 of
      1:
        for I := FC - 1 downto 0 do
          if F8^[I].FC.F64 then
            F8^[I].dep_0081F5EC(P1);
      2..4:
        begin
          if FC > F1C.F15C.F10 then
          begin
            F1C.F15C.F10 := FC;
            F1C.F158.F14 := F1C.F15C.F10;
          end;
          case P1.F61 of
            3:
              for I := FC - 1 downto 0 do
              begin
                It := F8^[I];
                if It.FC.F64 then
                  if not It.FC.V18 then
                    It.dep_0081F5EC(P1)
                  else
                  begin
                    F1C.F158.dep_0089DD90(It.FC);
                    F1C.F15C.dep_004AA7AC(It.dep_0081F818(P1.F8) + 1);
                  end;
              end;
            2:
              for I := FC - 1 downto 0 do
              begin
                It := F8^[I];
                if It.FC.F64 then
                begin
                  F1C.F158.dep_0089DD90(It.FC);
                  F1C.F15C.dep_004AA7AC(It.dep_0081F818(P1.F8) + 1);
                end;
              end;
            4:
              for I := FC - 1 downto 0 do
              begin
                It := F8^[I];
                if It.FC.F64 then
                begin
                  F1C.F158.dep_0089DD90(It.FC);
                  F1C.F15C.dep_004AA7AC(-1 - It.dep_0081F818(P1.F8));
                end;
              end;
          end;
        end;
    end;
end;
end.
