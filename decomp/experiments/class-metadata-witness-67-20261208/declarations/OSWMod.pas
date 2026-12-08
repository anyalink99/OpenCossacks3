unit OSWMod;

{ Sixty-seventh route (class-metadata-witness-67, ANON17): the workshop item record of the native unit OSWMod (unit from
  the TypeInfo records of its unnamed IDR segment, Q-META12-1). Field names after the keys that its save routine
  0x8944C0 writes (the identifier case is not evidenced); FVersion is descriptive. The two Int64 fields are evidenced
  by their by-value Int64 argument to SysUtils.IntToStr (Q-ANON17-W66-1). Methods are outside this description. }

interface

uses Classes;

type
  TOSWModDat = class(TObject)
  private
    FVersion: String;                            { 04 identifier not evidenced; role from code }
    FPublishedfileid: Int64;                     { 08 }
    FCreatorappid: Integer;                      { 10 }
    FConsumerappid: Integer;                     { 14 }
    FContentfolder: String;                      { 18 }
    FPreviewfile: String;                        { 1C }
    FOwnersteamid: Int64;                        { 20 }
    FTimecreated: Integer;                       { 28 }
    FTimeupdated: Integer;                       { 2C }
    FVisibility: Integer;                        { 30 }
    FBanned: Boolean;                            { 34 }
    FTitle: String;                              { 38 }
    FDescription: String;                        { 3C }
    FMetadata: String;                           { 40 }
    FTags: TStringList;                          { 44 }
    FFilename: String;                           { 48 }
    FFilesize: Integer;                          { 4C }
    FPreviewfilesize: Integer;                   { 50 }
    FUrl: String;                                { 54 }
    FFiletype: Integer;                          { 58 }
    FAcceptedforuse: Boolean;                    { 5C }
  end;

implementation

end.
