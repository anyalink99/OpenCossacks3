unit GC00485E80_V2;
interface
type
  TSysLocale = packed record
    DefaultLCID: Integer;
    PriLangID: Integer;
    SubLangID: Integer;
    FarEast: Boolean;
    MiddleEast: Boolean;
  end;
var
  dep_008F2838: set of Char = [];
  dep_008FF964: TSysLocale;
implementation
end.
