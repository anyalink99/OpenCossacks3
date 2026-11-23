unit GB005BAF04;
interface
function sub_005BAF04: Pointer;
function dep_005A3D98: Pointer;
implementation
function dep_005A3D98: Pointer;
begin Result := nil; end;
function sub_005BAF04: Pointer;
begin Result := dep_005A3D98; end;
end.
