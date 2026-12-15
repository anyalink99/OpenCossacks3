unit OSWFileStream;

interface

uses
  Classes;

type
  TOSWMemoryStream = class(TMemoryStream)
  public
    FFileName: AnsiString;
    FMode: Word;
  end;

  TOSWDMemoryStream = class(TMemoryStream)
  public
    FMode: Word;
    FFileName: AnsiString;
    FBufferedBytes: Integer;
    FDestination: TStream;
  end;

  TOSWZipWriter = class(TMemoryStream)
  public
    FFileName: AnsiString;
  end;

  TOSWZipReader = class(TStream)
  public
    FData: TStringStream;
    FSource: TStream;
  end;

implementation

end.
