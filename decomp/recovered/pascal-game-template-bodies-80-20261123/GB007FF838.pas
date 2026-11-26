unit GB007FF838;
interface
type
TMat = array[0..15] of Single;
TR = record A: array[0..15] of Integer; end;
{$A1}
TQ = class(TObject)
  Pad0: array[0..$18-$4-1] of Byte;
  F18: TR;
  procedure dep_004E9A90(const R: TR);
end;
TC007FE570 = class(TObject)
  Pad0: array[0..$64-$4-1] of Byte;
  F64: Byte;
  Pad1: array[0..$B0-$65-1] of Byte;
  FB0: Integer;
  FB4: Byte;
  Pad2: array[0..$B8-$B5-1] of Byte;
  FB8: Integer;
  FBC: Integer;
  FC0: Integer;
  FC4: TQ;
  FC8: TQ;
  procedure V00; virtual; abstract;
  procedure V04; virtual; abstract;
  procedure V08; virtual; abstract;
  procedure V0C; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V14; virtual; abstract;
  procedure V18; virtual; abstract;
  procedure V1C; virtual; abstract;
  procedure V20; virtual; abstract;
  procedure V24; virtual; abstract;
  procedure V28; virtual; abstract;
  procedure V2C; virtual; abstract;
  procedure V30; virtual; abstract;
  procedure V34; virtual; abstract;
  procedure V38(B: Byte); virtual; abstract;
  procedure dep_007FFB50(A: Integer);
  function dep_004CC268: TMat;
  procedure dep_004CC298(const M: TMat);
  procedure sub_007FF838(Source: TObject);
end;
{$A8}
implementation
procedure TQ.dep_004E9A90(const R: TR); begin end;
procedure TC007FE570.dep_007FFB50(A: Integer); begin end;
function TC007FE570.dep_004CC268: TMat; begin end;
procedure TC007FE570.dep_004CC298(const M: TMat); begin end;
procedure TC007FE570.sub_007FF838(Source: TObject);
var M: TMat;
begin
  if Source is TC007FE570 then
    with TC007FE570(Source) do
    begin
      Self.dep_007FFB50(FB0);
      Self.FC0 := FC0;
      Self.FBC := FBC;
      Self.FB8 := FB8;
      Self.FC4.dep_004E9A90(FC4.F18);
      Self.FC8.dep_004E9A90(FC8.F18);
      Self.FB4 := FB4;
      M := dep_004CC268;
      Self.dep_004CC298(M);
      Self.V38(F64);
    end;
end;
end.
