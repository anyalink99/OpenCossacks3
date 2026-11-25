unit GB004C11D8;
{$G+}
interface
uses GC004C11D8;
type
TV = class(TObject)
  F4: Integer;
  F8: Integer;
  FC, F10, F14: Integer;
  F18: Boolean;
  F19: Byte;
  procedure dep_004C06C0;
  procedure sub_004C11D8;
end;
function dep_004B004C: Byte;
procedure dep_004AFBC4(P: Integer; var V: Integer); stdcall;
implementation
procedure TV.dep_004C06C0; begin end;
function dep_004B004C: Byte; begin Result := 0; end;
procedure dep_004AFBC4(P: Integer; var V: Integer); stdcall; begin end;
procedure TV.sub_004C11D8;
var N: Integer;
begin
  if F8 = 0 then dep_004C06C0;
  if (F8 > 0) and not F18 then begin
    dep_00902BC4($8D41, F8);
    if (F19 = 1) or not dep_00901B8C or not dep_00901B8B or ((dep_004B004C = 2) and (dep_00902DDC > $20012)) then
      dep_00902BD0($8D41, FC, F10, F14)
    else begin
      dep_004AFBC4($8D57, N);
      case F19 of
        2: if N >= 2 then dep_00902C10($8D41, 2, FC, F10, F14)
           else dep_00902BD0($8D41, FC, F10, F14);
        3: if N >= 2 then begin
             if dep_00901BD8 then dep_00902A84($8D41, 2, 2, FC, F10, F14)
             else dep_00902C10($8D41, 2, FC, F10, F14);
           end else dep_00902BD0($8D41, FC, F10, F14);
        4: if N >= 4 then dep_00902C10($8D41, 4, FC, F10, F14)
           else if N >= 2 then dep_00902C10($8D41, 2, FC, F10, F14)
           else dep_00902BD0($8D41, FC, F10, F14);
        5: if N >= 4 then begin
             if dep_00901BD8 then dep_00902A84($8D41, 4, 4, FC, F10, F14)
             else dep_00902C10($8D41, 4, FC, F10, F14);
           end else if N >= 2 then begin
             if dep_00901BD8 then dep_00902A84($8D41, 2, 2, FC, F10, F14)
             else dep_00902C10($8D41, 2, FC, F10, F14);
           end else dep_00902BD0($8D41, FC, F10, F14);
      end;
    end;
    F18 := True;
  end;
end;

end.
