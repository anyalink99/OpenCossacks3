unit GB0056E168;
interface
type
TCnt = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
end;
TG = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TCnt;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  constructor Create(A: TObject); virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6(const S: string); virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  function V12: Integer; virtual;
  function V13: Integer; virtual;
end;
TGClass = class of TG;
TFmt = class(TObject)
  function dep_005137FC(const E: string): TGClass;
end;
TA = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(S: TCnt); virtual;
end;
TFn = function(A, B, C, D, E: Integer): Integer; stdcall;
TX = class(TObject)
  F4: TA;
  F8: Integer;
  procedure dep_0056E140;
  function sub_0056E168(S: string): Boolean;
end;
function dep_0040D1F8(const S: string): string;
function dep_00512F84: TFmt;
var dep_008FC8EC: ^Integer;
implementation
procedure TG.V0; begin end;
procedure TG.V1; begin end;
procedure TG.V2; begin end;
constructor TG.Create(A: TObject); begin end;
procedure TG.V4; begin end;
procedure TG.V5; begin end;
procedure TG.V6(const S: string); begin end;
procedure TG.V7; begin end;
procedure TG.V8; begin end;
procedure TG.V9; begin end;
procedure TG.V10; begin end;
procedure TG.V11; begin end;
function TG.V12: Integer; begin Result := 0; end;
function TG.V13: Integer; begin Result := 0; end;
function TFmt.dep_005137FC(const E: string): TGClass; begin Result := nil; end;
procedure TA.V0; begin end;
procedure TA.V1; begin end;
procedure TA.V2(S: TCnt); begin end;
procedure TX.dep_0056E140; begin end;
function dep_0040D1F8(const S: string): string; begin Result := ''; end;
function dep_00512F84: TFmt; begin Result := nil; end;
function TX.sub_0056E168(S: string): Boolean;
var
  C: TGClass;
  G: TG;
begin
  Result := False;
  dep_0056E140;
  C := dep_00512F84.dep_005137FC(dep_0040D1F8(S));
  if C <> nil then begin
    G := C.Create(nil);
    G.V6(S);
    if G.V13 <> 0 then begin
      F4.V2(G.FC);
      if G.FC.FC > 1 then
        F8 := TFn(dep_008FC8EC^ + 0)(-1, G.V12, $A001, 0, G.V13)
      else
        F8 := TFn(dep_008FC8EC^ + 0)(-1, G.V12, $9001, 0, G.V13);
    end;
    Result := F8 <> 0;
    G.Free;
  end;
end;
end.
