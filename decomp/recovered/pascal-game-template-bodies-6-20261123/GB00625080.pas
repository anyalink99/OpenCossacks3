unit GB00625080;
interface
type
TV00625080 = class;
TW00625080 = class;
TV00625080 = class(TObject) Pad0: array[0..7] of Byte; FL: TW00625080; FM: TW00625080; Pad1: array[0..3] of Byte; FN: Integer; procedure sub_00625080(P: Pointer); end;
TW00625080 = class(TObject)  function dep_0089DF38(P: Pointer): Integer; procedure dep_0089DE54(I: Integer); procedure dep_004A96E8(I: Integer); end;
implementation
function TW00625080.dep_0089DF38(P: Pointer): Integer;
begin Result := 0; end;
procedure TW00625080.dep_0089DE54(I: Integer);
begin end;
procedure TW00625080.dep_004A96E8(I: Integer);
begin end;
procedure TV00625080.sub_00625080(P: Pointer);
var I: Integer;
begin I := FL.dep_0089DF38(P); if I <> -1 then begin FL.dep_0089DE54(I); FM.dep_004A96E8(I); end; FN := -1; end;
end.
