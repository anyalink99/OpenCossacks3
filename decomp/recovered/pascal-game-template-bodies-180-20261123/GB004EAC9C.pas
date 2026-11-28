unit GB004EAC9C;
interface
type
TEv = procedure(Sender: TObject) of object;
TSEv = procedure(Sender: TObject; var S: AnsiString) of object;
TH = class(TObject)
  Pad0: array[0..11] of Byte;
  FOn: TEv;
  procedure dep_00434E90(P: Integer);
end;
TC004E62A8 = class(TObject)
  class procedure dep_004E659C(const S: AnsiString; X: TH; P: Integer);
end;
TC004E62A8C = class of TC004E62A8;
TV004EAC9C = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: TSEv;
  Pad1: array[0..15] of Byte;
  F38: AnsiString;
  F3C: Boolean;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  function V7: Integer; virtual;
  function dep_004EA8F4: TH;
  function dep_004EA820(A: Integer): Integer;
  procedure dep_004EA8EC(Sender: TObject);
  function sub_004EAC9C(A: Integer): Integer;
end;
var dep_004E62A8: TC004E62A8C;
function dep_004C3618(const S: AnsiString): Boolean;
implementation
procedure TH.dep_00434E90(P: Integer); begin end;
class procedure TC004E62A8.dep_004E659C(const S: AnsiString; X: TH; P: Integer); begin end;
procedure TV004EAC9C.V0; begin end;
procedure TV004EAC9C.V1; begin end;
procedure TV004EAC9C.V2; begin end;
procedure TV004EAC9C.V3; begin end;
procedure TV004EAC9C.V4; begin end;
procedure TV004EAC9C.V5; begin end;
procedure TV004EAC9C.V6; begin end;
function TV004EAC9C.V7: Integer; begin Result := 0; end;
function TV004EAC9C.dep_004EA8F4: TH; begin Result := nil; end;
function TV004EAC9C.dep_004EA820(A: Integer): Integer; begin Result := 0; end;
procedure TV004EAC9C.dep_004EA8EC(Sender: TObject); begin end;
function dep_004C3618(const S: AnsiString): Boolean; begin Result := False; end;
function TV004EAC9C.sub_004EAC9C(A: Integer): Integer;
var S: AnsiString;
begin
  if (V7 <= 0) and (F38 <> '') then begin
    dep_004EA8F4.FOn := nil;
    try
      S := F38;
      if Assigned(F20) then F20(Self, S);
      if dep_004C3618(S) then
        dep_004E62A8.dep_004E659C(S, dep_004EA8F4, 0)
      else begin
        dep_004EA8F4.dep_00434E90(0);
        if not F3C then F3C := True;
      end;
      Result := dep_004EA820(A);
      dep_004EA8F4.dep_00434E90(0);
    finally
      dep_004EA8F4.FOn := dep_004EA8EC;
    end;
  end else
    Result := dep_004EA820(A);
end;
end.
