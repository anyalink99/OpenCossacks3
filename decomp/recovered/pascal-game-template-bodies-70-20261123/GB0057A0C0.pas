unit GB0057A0C0;
interface
type
TPt = record X, Y: Integer; end;
TPS = record Data: array[0..63] of Byte; end;
TMsgR = record Msg, W, L, Result: Integer; end;
TW1 = class(TObject)
  function dep_004D1308: Boolean;
  procedure dep_004D24D8(I: Integer);
end;
{$A1}
TV0057A0C0 = class(TObject)
  Pad0: array[0..67] of Byte;
  F48: Integer;
  F4C: Integer;
  Pad1: array[0..439] of Byte;
  F208: TW1;
  Pad2: array[0..29] of Byte;
  F22A: TPt;
  function dep_0048B64C(const P: TPt): TPt;
  function dep_00492324: Integer;
  function dep_0057A368: Boolean;
  procedure sub_0057A0C0(var Message: TMsgR);
end;
{$A8}
function dep_00423680(X, Y: Integer): TPt;
function dep_00408CA4(H, M, W, L: Integer): Integer; stdcall;
function dep_004087B4(H: Integer; var PS: TPS): Integer; stdcall;
function dep_00408944(H: Integer; const PS: TPS): Integer; stdcall;
implementation
function TW1.dep_004D1308: Boolean; begin Result := False; end;
procedure TW1.dep_004D24D8(I: Integer); begin end;
function TV0057A0C0.dep_0048B64C(const P: TPt): TPt; begin Result.X := 0; end;
function TV0057A0C0.dep_00492324: Integer; begin Result := 0; end;
function TV0057A0C0.dep_0057A368: Boolean; begin Result := False; end;
function dep_00423680(X, Y: Integer): TPt; begin Result.X := 0; end;
function dep_00408CA4(H, M, W, L: Integer): Integer; stdcall; begin Result := 0; end;
function dep_004087B4(H: Integer; var PS: TPS): Integer; stdcall; begin Result := 0; end;
function dep_00408944(H: Integer; const PS: TPS): Integer; stdcall; begin Result := 0; end;
procedure TV0057A0C0.sub_0057A0C0(var Message: TMsgR);
var Q: TPt; PS: TPS;
begin
  Q := dep_0048B64C(dep_00423680(0, 0));
  if (F22A.X <> Q.X) or (F22A.Y <> Q.Y) then begin
    if F208.dep_004D1308 then
      dep_00408CA4(dep_00492324, 5, 0, F48 + F4C shl 16);
    F22A := Q;
  end;
  dep_004087B4(dep_00492324, PS);
  try
    if dep_0057A368 and (F48 > 0) and (F4C > 0) then
      F208.dep_004D24D8(0);
  finally
    dep_00408944(dep_00492324, PS);
    Message.Result := 0;
  end;
end;
end.
