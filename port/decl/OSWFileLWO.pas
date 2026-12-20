unit OSWFileLWO;
{$I oc3.inc}

{ TOSWLWOVectorFile of the native unit OSWFileLWO (RTTI unit name; GLScene GLFileLWO TGLLWOVectorFile under the
  OSW fork's name, owner decision B3), declared by the fifteenth class witness route (class-metadata-witness-15).
  Own fields from installed code (declarations.json): LoadFromStream 0x557E9C (a slot of the class) creates the
  TLWObjectFile kept in FLWO; the unit routines AddLayr 0x5571B0 and AddPnts 0x5572F0 set FPnts. Both hold classes of
  the GLScene LWObjects unit (native unit filelwo), which this group does not declare: typed as their nearest
  declarable ancestors (owner decision B2). Methods are outside this description. }

interface

uses Classes, OSWVectorFileObjects;

type
  TOSWLWOVectorFile = class(TVectorFile)
  private
    FLWO: TObject;                           { 14 TLWObjectFile }
    FPnts: TPersistent;                      { 18 TLWPnts }
  end;

implementation

end.
