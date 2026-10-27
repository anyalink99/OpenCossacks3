library LoaderProbe;
uses Classes, C3MapLoadNative;
function Load(Project: TLoadProject; Stream: TStream; Profile: AnsiString; Fast: Boolean): Boolean;
begin Result := Project.LoadMapStream(Stream, Profile, Fast); end;
exports Load;
begin
end.
