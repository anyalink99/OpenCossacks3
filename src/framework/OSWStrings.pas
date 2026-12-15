unit OSWStrings;

interface

resourcestring
  oswsNoRenderingContext = 'Could not create a rendering context';
  oswsWrongVersion = 'Need at least OpenGL version 1.1';
  oswsTooManyLights = 'Too many lights in the scene';
  oswsDisplayList = 'Failed to create a new display list for object ''%s''';
  oswsWrongBitmapCanvas = 'Couldn''t create a rendering context for the given bitmap';
  oswsWrongPrinter = 'Couldn''t render to printer';
  oswsAlreadyRendering = 'Already rendering';
  oswsSceneRoot = 'Scene root';
  oswsObjectRoot = 'Scene objects';
  oswsCameraRoot = 'Cameras';
  oswsCamera = 'Camera';
  oswsImageInvalid = 'Could not load texture, image is invalid';
  oswsNoNewTexture = 'Could not get new texture name';
  oswsSphereTopBottom = 'The top angle must be higher than the bottom angle';
  oswsSphereStartStop = 'The start angle must be smaller than then stop angle';
  oswsMaterialNotFound = 'Loading failed: could not find material %s';
  oswsInterleaveNotSupported = 'Interleaved Array format not supported yet. Sorry.';
  oswsOutOfMemory = 'Fatal: Out of memory';
  oswsFailedOpenFile = 'Could not open file: %s';
  oswsNoDescriptionAvailable = 'No description available';
  oswsUnBalancedBeginEndUpdate = 'Unbalanced Begin/EndUpdate';
  oswsUnknownExtension = 'Unknown file extension (%s), maybe you forgot to add the support ' +
    'unit to your uses? (%s?)';
  oswsOCBasicGeometry = 'Basic geometry';
  oswsOCAdvancedGeometry = 'Advanced geometry';
  oswsOCMeshObjects = 'Mesh objects';
  oswsOCParticleSystems = 'Particle systems';
  oswsOCEnvironmentObjects = 'Environment objects';
  oswsOCSpecialObjects = 'Special objects';
  oswsOCGraphPlottingObjects = 'Graph-plotting objects';
  oswsOCDoodad = 'Doodad objects';
  oswsOCHUDObjects = 'HUD objects';
  oswsOCGUIObjects = 'GUI objects';

implementation
// @unit-initialization $4C62FC
// @unit-finalization $4C62CC
initialization
end.
