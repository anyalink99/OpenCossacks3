unit OSWTextureImageEditors;
{$I oc3.inc}

{ Classes of the native unit OSWTextureImageEditors declared by the twenty-fourth class witness route (class-metadata-witness-24, META17).
  The texture image editors of the native unit OSWTextureImageEditors (IDR segment _Unit356; unit name by the owner
  decision Q-META14-2 of 2026-12-05: GLScene's GLTextureImageEditors with GL -> OSW, a free PACKAGEINFO unit name,
  whose TGLBlankTIE / TGLPersistentTIE / TGLPicFileTIE cover the segment); no own fields.
  Only the layout is described: the methods stay native. }

interface

uses OSWTexture;

type
  TOSWBlankTIE = class(TOSWTextureImageEditor);

  TOSWPersistentTIE = class(TOSWTextureImageEditor);

  TOSWPicFileTIE = class(TOSWTextureImageEditor);

implementation

end.
