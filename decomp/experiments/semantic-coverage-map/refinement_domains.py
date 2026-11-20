"""Independent witnesses for previously unresolved, bounded native bodies."""
from collections import Counter, defaultdict, deque
from dataclasses import dataclass
import re

import capstone
from capstone.x86 import X86_OP_IMM, X86_OP_MEM, X86_OP_REG

from bounded_domains import CLASS_ROLES, FP, FP_ACCESS, lifecycle_slots, vector_adapters
from bounded_receivers import receiver_observations
from bounded_signatures import literal_reference
from build import SCHEMA
from native_domains import lexical_role
from residual_layout import call_target, import_thunk


@dataclass(frozen=True)
class BodyRule:
    category: str
    description: str
    calls: tuple[int, ...] = ()
    callers: tuple[int, ...] = ()
    literals: tuple[str, ...] = ()
    operations: tuple[str, ...] = ()
    pointers: tuple[int, ...] = ()


# Each rule checks the evidence in the pinned file at an instruction boundary.
# The same library class can have code in several semantic regions.
BODY_RULES = {
    0x747A50: BodyRule('castle', 'Wall splitting and TXCastleWall construction',
                       calls=(0x74B02C, 0x745584), callers=(0x6B23EC,)),
    0x82176C: BodyRule('world_navigation', 'Mouse-ray intersection in XSpacePartition',
                       calls=(0x822048, 0x8220C4), callers=(0x6AAB30, 0x7420D8)),
    0x7420D8: BodyRule('world_navigation', 'Camera ray routed to the map spatial partition',
                       calls=(0x710280, 0x710238, 0x82176C)),
    0x717620: BodyRule('world_navigation', 'Scene-ray construction for map ray casts',
                       calls=(0x4CA428, 0x4A257C), callers=(0x6AAB30, 0x7420D8)),
    0x591534: BodyRule('render_assets', 'Random cloud generation and activation',
                       calls=(0x5909D4, 0x872EC8), callers=(0x60398C,)),
    0x84631C: BodyRule('persistence', 'Property class selection from a document',
                       calls=(0x8986C0, 0x89917C, 0x40BE30), literals=('ClassName',)),
    0x845E38: BodyRule('gameplay', 'Propagate TXProperties owner from XGameObject',
                       calls=(0x84610C, 0x846160), callers=(0x7C7180, 0x846244)),
    0x550448: BodyRule('render_assets', 'OSM mesh stream token reader',
                       calls=(0x427C64, 0x4A95B4, 0x4A967C), callers=(0x553A98, 0x553D2C)),
    0x88E474: BodyRule('render_assets', 'OpenGL texture upload and bitmap staging',
                       calls=(0x4AFBDC, 0x4C2214, 0x4ED28C), callers=(0x4ED38C,)),
    0x543620: BodyRule('render_assets', 'Material and texture coordinate description',
                       calls=(0x8986C0, 0x890D34), literals=('Texture.Image', 'TextureOffset', 'TextureCoord')),
    0x53C8E0: BodyRule('game_ui_tools', 'Bitmap font formatting tag decoder',
                       calls=(0x4AB874, 0x53C340), literals=(r'%([\w]*?)\((.*?)\)%',)),
    0x8C2178: BodyRule('game_ui_tools', 'AI state editor control updates',
                       calls=(0x40470C, 0x48BB64), callers=(0x8C68B4,)),
    0x8A9310: BodyRule('rtl_vcl', 'SynEdit text buffer and multibyte string operations',
                       calls=(0x8A5EE4, 0x411804, 0x8A97E4), callers=(0x8A913C,)),
    0x522250: BodyRule('script_compiler', 'DS assembler instruction description parser',
                       calls=(0x517364, 0x521F30), literals=('modrm', 'prAddress', 'prOperand')),
    0x67E180: BodyRule('network', 'WinInet HTTP response reader',
                       calls=(0x43DCC4, 0x43DCCC, 0x43DCB4), literals=('WinHTTPGet',)),
    0x53F3DC: BodyRule('game_ui_tools', 'GUI wide text wrapping by font',
                       calls=(0x405D84, 0x53F620), callers=(0x677AE0, 0x67CD68)),
    0x51A1E0: BodyRule('script_compiler', 'DS language object assembly with variant data',
                       calls=(0x517DB4, 0x519484, 0x419F2C), callers=(0x51A78C, 0x534F30)),
    0x4AF6CC: BodyRule('math_containers', 'Cubic spline table computation',
                       calls=(0x402E7C, 0x4AF500, 0x402EAC), callers=(0x4AF938,)),
    0x4AF500: BodyRule('math_containers', 'Cubic spline coefficient solver',
                       calls=(0x402E7C, 0x402EAC), callers=(0x4AF6CC,)),
    0x58ED74: BodyRule('persistence', 'Weather state serialization schema',
                       calls=(0x8986C0, 0x896A8C), literals=('weatherrandomstart', 'windvector', 'windvectortarget')),
    0x753160: BodyRule('world_navigation', 'Bind tile and cliff libraries to terrain season',
                       calls=(0x82E5E8, 0x82E5DC, 0x576F9C), callers=(0x739268,)),
    0x5B39C4: BodyRule('network', 'Multiplayer lobby session document',
                       calls=(0x8970B0, 0x896E90), literals=('ClientsList', 'SessionID', 'MaxPlayers')),
    0x8D2618: BodyRule('render_assets', 'GL vendor, renderer and version queries',
                       calls=(0x4AFBCC, 0x4C0464, 0x4C04C8), callers=(0x8D2540,)),
    0x754088: BodyRule('render_assets', 'Reload material, lens flare and scene textures',
                       calls=(0x4F0E78, 0x584398, 0x871848), callers=(0x6B49EC,)),
    0x50BA58: BodyRule('render_assets', 'Perlin effect vector preparation',
                       calls=(0x50B9EC, 0x50BA2C, 0x4A2B6C), callers=(0x50C3DC,)),
    0x6ECCA0: BodyRule('network', 'Steam application export loader',
                       calls=(0x40836C, 0x6ECC98), callers=(0x6F896C,),
                       literals=('InitSteam', 'SteamTriggerAchievements', 'SteamClearAchievements')),
    0x82618C: BodyRule('render_assets', 'Texture setup and scene render-state calls',
                       calls=(0x4F00DC, 0x4EEC6C, 0x88F148, 0x4CBD38)),
    0x7C48B4: BodyRule('render_assets', 'Game-object actor, proxy and effect updates',
                       calls=(0x5658F4, 0x562394, 0x4CC430, 0x568A78)),
    0x7AB060: BodyRule('camera', 'Camera mark and tracking parameter serialization',
                       calls=(0x89713C, 0x8971C4), literals=('FocalLength', 'TrackingDistance', 'TurnToMarkObject')),
    0x7AAF10: BodyRule('camera', 'Camera list and smoothing configuration',
                       calls=(0x7A9ED8, 0x7AA23C), literals=('Cameras', 'SmoothingChange', 'SmoothingTime')),
    0x4188D4: BodyRule('rtl_vcl', 'Delphi Variant OLE automation dispatch setup',
                       calls=(0x4188A8, 0x4082B4), literals=('oleaut32.dll', 'VariantChangeTypeEx', 'VarBstrFromDate')),
    0x8E89E4: BodyRule('game_ui_tools', 'Configuration form GUI and static parameter definitions',
                       calls=(0x896BAC, 0x40BE30), callers=(0x8EC080,),
                       literals=('gui.class', 'engine.static.', 'values')),
    0x8E8580: BodyRule('game_ui_tools', 'Configuration form default resource entry',
                       calls=(0x40D1C0, 0x896BAC), callers=(0x8E998C,), literals=('resource.default',)),
    0x865F30: BodyRule('persistence', 'State variable name and value serialization',
                       calls=(0x895D5C, 0x896BAC), callers=(0x862988, 0x862FD4), literals=('Names', 'Values')),
    0x863D4C: BodyRule('gameplay', 'Resolve runtime state by name with state-machine diagnostic',
                       literals=('error (%s): TXStateMachine.StateByName(%s)',)),
    0x863EB8: BodyRule('gameplay', 'Copy the state machine assigned to races and game objects',
                       calls=(0x8628BC, 0x863B54, 0x863B5C), callers=(0x572A74, 0x572A90, 0x766D18)),
    0x7A430C: BodyRule('gameplay', 'State arguments derived from group and game-object player data',
                       calls=(0x7B04A4, 0x7C7E58, 0x7C7D48, 0x865750)),
    0x54685C: BodyRule('render_assets', 'Shader LOD thresholds and shader variants',
                       literals=('ShaderIDNoBones', 'MatDisableInIMMode', 'MinDistIM', 'MaxDistIM')),
    0x546DBC: BodyRule('render_assets', 'LOD actor child-pool configuration',
                       calls=(0x8967B4, 0x5469B4), callers=(0x562F24,), literals=('ChildPooled', 'ChildPoolMax')),
    0x547048: BodyRule('render_assets', 'Construct and register a render shader LOD',
                       calls=(0x546FE0, 0x546B4C, 0x547014)),
    0x891EE0: BodyRule('persistence', 'Game save directory selection',
                       literals=('GameSaveDirectoryPath', 'cossacks')),
    0x89208C: BodyRule('persistence', 'Resolve the settings INI path',
                       callers=(0x891EE0,), literals=('cossacks.ini', '.ini')),
    0x5B5768: BodyRule('network', 'LAN UDP broadcast connection lock',
                       calls=(0x5B4544,), literals=('255.255.255.255',)),
    0x57A5A4: BodyRule('render_assets', 'Select a display mode by resolution and bits per pixel',
                       calls=(0x4087E4, 0x40DDF8), literals=('%d x %d, %d bpp',)),
    0x74E67C: BodyRule('gameplay', 'Game resource setup across terrain, material, interface and sound libraries',
                       calls=(0x4048EC, 0x82E4B4, 0x8707F0, 0x861F28, 0x5A681C)),
    0x7532AC: BodyRule('gameplay', 'Game project resource reset across terrain and asset collections',
                       calls=(0x425D38, 0x75380C, 0x870AF4, 0x8509C4), callers=(0x715F14,)),
    0x4C5798: BodyRule('math_containers', 'Ray versus axis-aligned box intersection kernel',
                       calls=(0x4A758C, 0x4A328C, 0x4A2504), callers=(0x652244, 0x65236C, 0x82176C)),
    0x53E138: BodyRule('rtl_vcl', 'Wide string substitution',
                       calls=(0x405D84, 0x405F24, 0x40609C), callers=(0x60F134,)),
    0x742688: BodyRule('game_ui_tools', 'Start a brush command from the game manager interface',
                       calls=(0x742628, 0x890D34), callers=(0x6AE4F8,)),
    0x5F2A70: BodyRule('gameplay', 'Move target for selected game objects and groups',
                       calls=(0x7B39F0, 0x7CA574), callers=(0x6AB7C8,)),
    0x5A261C: BodyRule('game_ui_tools', 'Apply the editor keyboard shortcut mapping',
                       calls=(0x40BCEC, 0x5A2574), callers=(0x5FAF68, 0x7701F0)),
    0x5FA6C8: BodyRule('game_ui_tools', 'Lay out the editor execution form',
                       calls=(0x48B27C, 0x48B2A0), callers=(0x5FB25C,), literals=('Close',)),
    0x76FD50: BodyRule('game_ui_tools', 'Clear deferred GUI elements from the scene',
                       calls=(0x4C9D70, 0x4C9D90, 0x770BB8), callers=(0x6741A8,)),
    0x5D957C: BodyRule('game_ui_tools', 'Build restrictions for the group data viewer',
                       calls=(0x5D9008, 0x4A9C10, 0x4A9D04), callers=(0x67B91C,)),
    0x6ECEB8: BodyRule('network', 'Trigger Steam achievements by parsed ID list',
                       calls=(0x6ECE58, 0x40C9B4, 0x848484), callers=(0x6F89D4,)),
    0x6ECFF8: BodyRule('network', 'Clear Steam achievements by parsed ID list',
                       calls=(0x6ECE58, 0x40C9B4, 0x848484), callers=(0x6F89EC,)),
    0x53BD6C: BodyRule('game_ui_tools', 'Strip bitmap text rendering tags',
                       calls=(0x4AB9EC, 0x4ABAC0), callers=(0x67D918,), literals=(r'\((.*?)\)%',)),
    0x607F10: BodyRule('game_ui_tools', 'DPI query for the window monitor',
                       calls=(0x4082BC,), callers=(0x611704,), literals=('GetDpiForMonitor', 'MonitorFromWindow')),
    0x608080: BodyRule('game_ui_tools', 'DPI query for the monitor at a screen point',
                       calls=(0x4082BC,), callers=(0x61171C,), literals=('GetDpiForMonitor', 'MonitorFromPoint')),
    0x510C60: BodyRule('math_containers', 'Triangle circumcenter computation',
                       calls=(0x4A27D0, 0x4A2504, 0x4A328C), callers=(0x60F998,)),
    0x510D6C: BodyRule('math_containers', 'Center of a circle tangent to triangle sides',
                       calls=(0x4A2504, 0x4A328C, 0x4A3B9C), callers=(0x60F9BC,)),
    0x6A9360: BodyRule('ai_region', 'Script dispatch for AI region evade portal scans',
                       calls=(0x5103E0, 0x705944, 0x705DE0), callers=(0x6A9744,)),
    0x712E88: BodyRule('persistence', 'Collect thumbnail buffer for user profile map save',
                       calls=(0x4D24D8,), callers=(0x6C7940, 0x6C7A24)),
    0x73FC60: BodyRule('gameplay', 'Player stretch-brush ray tracing',
                       calls=(0x79AC88, 0x79AF6C, 0x73FA38), callers=(0x6951F8,)),
    0x57A700: BodyRule('game_ui_tools', 'Export available display resolutions for the settings interface',
                       calls=(0x4085CC, 0x406D50, 0x47A1D0), callers=(0x6AEAC0,), literals=('default',)),
    0x742518: BodyRule('game_ui_tools', 'Start a GUI selection command',
                       calls=(0x716420, 0x7415A0, 0x742890), callers=(0x6AE538,)),
    0x76C728: BodyRule('game_ui_tools', 'Reset GUI fonts in attached scene controls',
                       calls=(0x4C9D70, 0x4C9D90, 0x5A4734), callers=(0x67DE50,)),
    0x7144C0: BodyRule('render_assets', 'Select a map snapshot image for a render material',
                       calls=(0x846A44, 0x846B40), callers=(0x67B5B8,), literals=('OSWMap13', 'GameMapSnapShotBegin')),
    0x80C904: BodyRule('render_assets', 'Resolve a decal by material and decal name',
                       calls=(0x40BE30, 0x405424), callers=(0x6B45B4,)),
    0x64BB60: BodyRule('render_assets', 'Reload the named LOD actor for a game object',
                       calls=(0x7C74C8, 0x64BAF4, 0x7C74E8), callers=(0x64BC24,)),
    0x4A6410: BodyRule('math_containers', 'Power kernel and fractional exponent handling',
                       calls=(0x4A69CC, 0x4A6A5C, 0x4A648C), callers=(0x60E42C,)),
    0x866BB4: BodyRule('script_tools', 'Set state-machine argument data from a script context',
                       calls=(0x705944, 0x866B88, 0x866AD8), callers=(0x6C4FBC, 0x6C5230)),
    0x5DDDB0: BodyRule('persistence', 'Save the named locale table list',
                       calls=(0x4C32FC, 0x865328), callers=(0x6AE85C,)),
    0x846868: BodyRule('persistence', 'Resolve the map name against the current file path',
                       calls=(0x405A04, 0x405454), callers=(0x6AC3A4,), literals=('.\\', ':\\')),
    0x7AA9D0: BodyRule('camera', 'Import the camera definitions from a text document',
                       calls=(0x8990A4, 0x4C3618, 0x8986C0), callers=(0x6AFA78,)),
    0x74B468: BodyRule('castle', 'Remap wall pieces after a castle wall is split',
                       calls=(0x74B05C, 0x74B068, 0x74B088), callers=(0x747A50,)),
    0x4131DC: BodyRule('rtl_vcl', 'Processor identification queries return the four CPUID registers',
                       callers=(0x4138DC, 0x41340C), operations=('cpuid', 'mov dword ptr [edi + 0xc], edx')),
    0x4131F8: BodyRule('rtl_vcl', 'Copy the CPU vendor and compare recognized vendor strings',
                       calls=(0x4131DC, 0x403104, 0x40397C), callers=(0x4138DC,)),
    0x413280: BodyRule('rtl_vcl', 'Processor family and feature bit decoding',
                       calls=(0x4131DC,), callers=(0x4138DC,), operations=('and eax, 0xf00', 'shr eax, 8')),
    0x41340C: BodyRule('rtl_vcl', 'Decode CPUID leaf 2 descriptor table',
                       calls=(0x4131DC,), callers=(0x4138DC,), operations=('mov eax, 2', 'mov edx, 0xf')),
    0x413804: BodyRule('rtl_vcl', 'Extended processor identification leaf queries',
                       calls=(0x4131DC,), callers=(0x4138DC,)),
    0x4138DC: BodyRule('rtl_vcl', 'Initialize processor feature discovery',
                       calls=(0x4131DC, 0x413280, 0x41340C, 0x413804), callers=(0x413AA0,)),
    0x41399C: BodyRule('rtl_vcl', 'Select a processor compatibility profile',
                       callers=(0x413AA0,), operations=('mov byte ptr [0x8ff9dc], 0', 'test byte ptr [0x8ff9d9], 1')),
    0x484A28: BodyRule('rtl_vcl', 'Delphi menu shortcut search helper',
                       calls=(0x484880, 0x484A18, 0x483928), callers=(0x484B7C,)),
    0x40E0B8: BodyRule('rtl_vcl', 'SysUtils wide format buffer number and variant formatting',
                       calls=(0x40DED4, 0x40DF54, 0x40E45C), callers=(0x40DF78,)),
    0x51B2A0: BodyRule('rtl_vcl', 'Delphi unit finalizer for managed constant arrays',
                       calls=(0x406270,), operations=('inc dword ptr [0x902f50]',), pointers=(0x8F10F4,)),
    0x4AF0A4: BodyRule('rtl_vcl', 'Windows PSAPI loader for process and module diagnostics',
                       calls=(0x4082BC, 0x40836C), literals=('PSAPI.dll', 'EnumProcesses', 'EnumProcessModules')),
    0x605FD0: BodyRule('rtl_vcl', 'Windows Toolhelp API initialization for process diagnostics',
                       calls=(0x4082B4, 0x4082BC), literals=('CreateToolhelp32Snapshot', 'Heap32ListFirst', 'Process32First')),
    0x4098EC: BodyRule('rtl_vcl', 'FastMM allocation/resize helper',
                       calls=(0x40843C, 0x409A38, 0x409D48, 0x40845C)),
    0x74191C: BodyRule('game_ui_tools', 'Forward interface and minimap input to the game manager GUI',
                       calls=(0x7406D0, 0x7704C8, 0x776040, 0x776118)),
    0x607A04: BodyRule('rtl_vcl', 'CPU and power information collected for the hardware profile',
                       calls=(0x6079B8, 0x405670), callers=(0x6108D0, 0x8D25C4)),
    0x865CD8: BodyRule('persistence', 'Parse a quoted locale table into named state values',
                       calls=(0x865534, 0x427C64, 0x412404), callers=(0x5DDB20,), literals=('""',)),
    0x8A95A4: BodyRule('rtl_vcl', 'SynEdit text search using multibyte boundaries',
                       calls=(0x8A5EE4, 0x8A97F8, 0x411804), callers=(0x8A9274,)),
    0x4BA8A0: BodyRule('render_assets', 'Parse GL version numbers from glGetString result',
                       calls=(0x405920, 0x40C978), callers=(0x4BAAB8,)),
    0x4B0304: BodyRule('render_assets', 'OpenGL error to Delphi exception conversion',
                       calls=(0x4AFBB4, 0x4AFEBC, 0x410DD4), callers=(0x4D24D8,)),
    0x899F88: BodyRule('persistence', 'Normalize form and document tokens for TOSWParserEx',
                       calls=(0x8990A4, 0x89909C, 0x405920), callers=(0x898788, 0x89917C)),
    0x846160: BodyRule('gameplay', 'Reset component owner links in TXProperties',
                       calls=(0x84614C,), callers=(0x845E38,)),
    0x8462BC: BodyRule('persistence', 'Load a property definition document via application file I/O',
                       calls=(0x4C3618, 0x4C32FC, 0x84631C), callers=(0x573FE4,)),
    0x5B4458: BodyRule('network', 'Socket receive buffer and connection message framing',
                       calls=(0x5ABF38, 0x5B3E30, 0x5B48B4)),
    0x76DFB4: BodyRule('game_ui_tools', 'GUI element lookup and script mouse-enter event arguments',
                       calls=(0x770E7C, 0x770EB4), literals=('ElementHandle', 'mouseenter', 'Status')),
    0x57A4BC: BodyRule('render_assets', 'Use the display-mode list in the full-screen renderer',
                       calls=(0x57A700,), callers=(0x8EB1F0, 0x57B014)),
    0x607D08: BodyRule('game_ui_tools', 'Resolve the process DPI-awareness setting',
                       calls=(0x40836C, 0x4082BC), literals=('shcore.dll', 'GetProcessDpiAwareness')),
    0x5AEBB0: BodyRule('network', 'Indy dynamic Winsock bootstrap with WSAStartup',
                       calls=(0x40836C, 0x4082BC, 0x5ADC54), literals=('WS2_32.DLL', 'WSAStartup')),
    0x4D14F4: BodyRule('render_assets', 'Create and paint a scene bitmap',
                       calls=(0x4C2214, 0x4C26F8, 0x4C0464, 0x4C04C8), callers=(0x4D15B8,)),
    0x848078: BodyRule('render_assets', 'Graphics vendor query and detection',
                       calls=(0x4B004C, 0x40BE30), literals=('NVidia', 'ATI', 'Intel', 'VMWare')),
    0x7A4A00: BodyRule('gameplay', 'Prepare and invoke scenario arguments from group state',
                       calls=(0x7A4AEC, 0x7A430C, 0x7A2720), callers=(0x7B1FB0, 0x7B2004)),
    0x7A4A90: BodyRule('gameplay', 'Immediate playback of a selected scenario',
                       calls=(0x7A4598, 0x7A4A88), callers=(0x6ACC04,)),
    0x53C774: BodyRule('game_ui_tools', 'Extract inline parameters for bitmap text drawing',
                       calls=(0x405920, 0x53C368), callers=(0x53C8E0,)),
    0x8E0850: BodyRule('rtl_vcl', 'Tnt Unicode form message dispatch',
                       calls=(0x8E0770, 0x47DC64, 0x408BF4, 0x4088D4), callers=(0x8E0A88,)),
    0x8EC7A8: BodyRule('game_ui_tools', 'Configuration form preview renders test shaders in its own window',
                       calls=(0x474E04, 0x492324, 0x4AFD74, 0x4AFE94),
                       literals=('.\\data\\shaders\\obj\\test.config.frag', '.\\data\\shaders\\obj\\test.config.vert')),
    0x8D280C: BodyRule('persistence', 'Serialize CPU and graphics adapter information for the configuration form',
                       calls=(0x8986C0, 0x896E90, 0x8973DC), callers=(0x8EB0B8,),
                       literals=('AdapterDescription', 'AdapterVendorId', 'CurrentMhz', 'AMDMMX')),
    0x8E8C04: BodyRule('game_ui_tools', 'Configuration form definitions for game settings',
                       calls=(0x896BAC, 0x8E8110, 0x8E8314), literals=('game.static.', 'gui.class', 'values')),
    0x8E8E10: BodyRule('game_ui_tools', 'Configuration form definitions for resource settings',
                       calls=(0x896BAC, 0x8E8204, 0x8E836C), literals=('resource.static.', 'gui.class', 'values')),
    0x8E7EE0: BodyRule('persistence', 'Read the Engine/Variables document into TXConfig',
                       calls=(0x8986C0, 0x8E84A4, 0x8E906C), literals=('Engine', 'Variables')),
    0x83A0EC: BodyRule('persistence', 'Read the classification and string properties of an object',
                       calls=(0x8960F4, 0x896A8C), literals=('CategorieName', 'StringTag', 'Classification', 'Description')),
    0x74ECA8: BodyRule('gameplay', 'TXResource destruction releases the game resource collections',
                       calls=(0x404954, 0x404574, 0x404564, 0x40493C), pointers=(0x74B8A4,)),
    0x5A3E18: BodyRule('network', 'Winsock unit initialization and local hostname resolution',
                       calls=(0x5A3018, 0x5A2FE8, 0x5A2FD8, 0x5A3020), literals=('localhost',)),
    0x418498: BodyRule('rtl_vcl', 'OLE conversion shim resolves a locale-dependent status',
                       calls=(0x405688, 0x40C9CC, 0x405400), operations=('cmp dword ptr [ebp + 0xc], 0x400',)),
    0x425024: BodyRule('rtl_vcl', 'Delphi TList set operations and assignment',
                       calls=(0x425024, 0x424D50, 0x424DAC, 0x424BA4, 0x424BF0, 0x424F38)),
    0x6075D4: BodyRule('rtl_vcl', 'Read the application compatibility setting from the Windows registry',
                       calls=(0x449F3C, 0x47CF44, 0x44A038),
                       literals=('DisableNXShowUI', '\\Software\\Microsoft\\Windows NT\\CurrentVersion\\AppCompatFlags\\Layers')),
    0x607758: BodyRule('rtl_vcl', 'Write the application compatibility setting to the Windows registry',
                       calls=(0x449F3C, 0x47CF44, 0x44A038, 0x6074EC),
                       literals=('DisableNXShowUI', '\\Software\\Microsoft\\Windows NT\\CurrentVersion\\AppCompatFlags\\Layers')),
    0x8E8034: BodyRule('persistence', 'Load a configuration profile by its stored name',
                       calls=(0x8986C0, 0x899DBC, 0x8E8580), literals=('ProfileName',)),
    0x8E84A4: BodyRule('persistence', 'Resolve profile configuration file location',
                       calls=(0x891EE0, 0x405780), literals=('profile.cfg', 'profiles\\')),
    0x8E83C8: BodyRule('persistence', 'Resolve profile data file location',
                       calls=(0x891EE0, 0x405780), literals=('profile.dat', 'profiles\\')),
    0x83A014: BodyRule('persistence', 'Write the classification and text properties of an object',
                       calls=(0x8960F4, 0x8970B0, 0x895F6C),
                       literals=('CategorieName', 'StringTag', 'Classification', 'Description')),
    0x8973DC: BodyRule('persistence', 'Read and convert a typed OSW document field',
                       calls=(0x895430, 0x89BED0, 0x40580C), callers=(0x8D280C,)),
    0x897468: BodyRule('persistence', 'Read and convert a typed OSW document field',
                       calls=(0x895430, 0x89BF80, 0x40580C), callers=(0x8D280C,)),
    0x865338: BodyRule('gameplay', 'Find a state variable name in its dynamic array',
                       calls=(0x406B7C, 0x40BE30), callers=(0x6160D8, 0x865534)),
    0x865534: BodyRule('gameplay', 'Add or replace a variable in the state variable table',
                       calls=(0x406B7C, 0x406D50, 0x865338), callers=(0x86565C, 0x865CD8)),
    0x8643A8: BodyRule('gameplay', 'Read a game-object state variable as a boolean by index',
                       calls=(0x8653AC, 0x40BE30), callers=(0x64D018, 0x64D2A4), literals=('true',)),
    0x86414C: BodyRule('gameplay', 'Read a game-object state variable as a boolean by key',
                       calls=(0x8653E4, 0x40BE30), callers=(0x64CE68, 0x64D0E4), literals=('true',)),
    0x864040: BodyRule('gameplay', 'Write a floating-point state variable by name',
                       calls=(0x89A60C, 0x865458), callers=(0x64C2B0, 0x662138)),
    0x86429C: BodyRule('gameplay', 'Write a floating-point state variable by index',
                       calls=(0x89A60C, 0x865418), callers=(0x64CFE8, 0x64D274)),
}


def curated_domains(image, bodies, incoming):
    result = {}
    for va, code in bodies.items():
        rule = BODY_RULES.get(va)
        if rule is None:
            continue
        calls = {call_target(ins): ins.address for ins in code if ins.mnemonic == 'call'}
        literals = {reference[2]: ins.address for ins in code if (reference := literal_reference(image, ins))}
        callers = incoming.get(va, {})
        operations = {f'{ins.mnemonic} {ins.op_str}'.rstrip(): ins.address for ins in code}
        if not (set(rule.calls) <= calls.keys() and set(rule.callers) <= callers.keys()
                and set(rule.literals) <= literals.keys() and set(rule.operations) <= operations.keys()
                and all(image.relocations.get(site) == va for site in rule.pointers)):
            continue
        sites = sorted({calls[at] for at in rule.calls} | {callers[at] for at in rule.callers}
                       | {literals[key] for key in rule.literals}
                       | {operations[op] for op in rule.operations} | set(rule.pointers))
        result[va] = rule.category, rule.description + ' at ' + ', '.join(map(hex, sites))
    return result


def import_domains(image, bodies):
    result = {}
    for va, code in bodies.items():
        if len(code) != 1 or code[0].size != 6 or code[0].address != va:
            continue
        slot = image.relocations.get(va + 2)
        if slot not in image.imports or import_thunk(image, va) != image.imports[slot]:
            continue
        dll, name = image.imports[slot]
        key = {'opengl32.dll': 'render_assets', 'glu32.dll': 'render_assets',
               'ws2_32.dll': 'network', 'wsock32.dll': 'network', 'wininet.dll': 'network',
               'dsound.dll': 'audio'}.get(dll.lower(), 'rtl_vcl')
        result[va] = key, f'Exact PE import thunk {dll}!{name}, relocated IAT slot {slot:#x}'
    return result


def api_context_domains(bodies, incoming, declarations, idr):
    """Verify direct calls in API wrappers and domain-specific backend operations."""
    names = {}
    for va, decls in declarations.items():
        names[va] = sorted({match[1] for decl in decls
                            if (match := re.match(r'^(?:function|procedure)\s+(\w+)\b', decl, re.I))})
    result = {}
    for va, code in bodies.items():
        witnesses = [(name, site) for caller, site in incoming.get(va, {}).items()
                     for name in names.get(caller, ())]
        calls = {call_target(ins): ins.address for ins in code if ins.mnemonic == 'call'}
        lan = [(name, site) for name, site in witnesses if name.startswith('Lan')]
        if (lan and {0x5B4544, 0x5B3D08} <= calls.keys()
                and (calls.keys() & {0x5B47F4, 0x5B41B8, 0x5BA5C8} or
                     any(idr.get(callee, ('',))[0] == 'IdUDPBase' for callee in calls))):
            name, site = min(lan)
            result[va] = ('network', f'{name} calls helper at {site:#x}; LAN backend calls at '
                                     f'{calls[0x5B4544]:#x}, {calls[0x5B3D08]:#x}')
        tag = [(name, site) for name, site in witnesses if name.startswith('FormatGetGUIElementText')]
        fonts = sorted(site for at, site in calls.items()
                       if idr.get(at, ('',))[0] == 'OSWBitmapFont')
        if tag and fonts:
            name, site = min(tag)
            result[va] = ('game_ui_tools', f'{name} calls helper at {site:#x}; bitmap font call at {fonts[0]:#x}')
    return result


def is_register(ins, operand, name):
    return operand.type == X86_OP_REG and ins.reg_name(operand.reg) == name


def is_field(ins, operand, register, offset):
    return (operand.type == X86_OP_MEM and ins.reg_name(operand.mem.base) == register
            and not operand.mem.index and not operand.mem.segment and operand.mem.disp == offset)


def resource_accessors(idr, bodies, fields):
    """Use TXResource.Project -> TXProject published object links."""
    project = fields.get('TXResource', {}).get(0x14)
    map_field = fields.get('TXProject', {}).get(0x5c)
    if not project or project[:2] != ('TObject', 'Project') or not map_field or map_field[:2] != ('TXMap', 'Map'):
        return {}
    result = {}
    project_getters = {
        'GetRender': 'render_assets', 'GetRenderTree': 'render_assets', 'GetTerrain': 'world_navigation',
        'GetDecalManager': 'render_assets',
    }
    for va, code in bodies.items():
        parts = idr.get(va, ())
        if len(parts) != 3 or parts[:2] != ('_Unit308', 'TXResource') or len(code) < 3:
            continue
        first, second = code[:2]
        if (first.mnemonic != 'mov' or not is_register(first, first.operands[0], 'eax')
                or not is_field(first, first.operands[1], 'eax', 0x14)
                or not code[-1].group(capstone.CS_GRP_RET)):
            continue
        method = parts[2]
        category = None
        if len(code) == 3 and method in project_getters:
            if idr.get(call_target(second)) == ('XProject', 'TXProject', method):
                category = project_getters[method]
        elif second.mnemonic == 'mov' and is_register(second, second.operands[0], 'eax'):
            if method == 'GetMap' and is_field(second, second.operands[1], 'eax', 0x5c) and len(code) == 3:
                category = 'world_navigation'
            elif (method == 'GetDecalSetManager' and len(code) == 3
                  and is_field(second, second.operands[1], 'eax', 0x1ac)
                  and fields['TXProject'].get(0x1ac, ())[:2] == ('TXDecalSetManager', 'DecalSetManager')):
                category = 'render_assets'
            elif (len(code) == 4 and is_field(second, second.operands[1], 'eax', 0x5c)
                  and re.fullmatch(r'(?:Get|Set)Map(?:Stack|InfoStruct|StateMachine)(?:Store|Reset)', method)):
                op = code[2]
                offset = {'StackStore': 0x54, 'StateMachineReset': 0x55, 'StateMachineStore': 0x56,
                          'InfoStructStore': 0x8c, 'InfoStructReset': 0x8d}.get(method[6:])
                if (op.mnemonic == 'mov' and ((method.startswith('Set') and is_field(op, op.operands[0], 'eax', offset)
                                              and is_register(op, op.operands[1], 'dl'))
                                             or (method.startswith('Get') and is_register(op, op.operands[0], 'al')
                                                 and is_field(op, op.operands[1], 'eax', offset)))):
                    category = 'persistence'
        if category:
            result[va] = category, f'TXResource.{method} via the Project field at {first.address:#x}'
    return result


NUMERIC_UNITS = {'_Unit87', '_Unit102', '_Unit117'}
VECTOR_ADAPTER_BYTES = {
    '8b4808894a088b4804894a048b008902c3': '3-component reverse-order vector copy',
    '8b08890a8b4804894a048b4008894208c3': '3-component vector copy',
    '8b0a89088b4a048948048b5208895008c3': '3-component vector copy',
    '558bec8b551089108b550c8950048b55088950085dc20c00': '3-component vector construction',
    '558bec8b08890a8b4804894a048b40088942088b450889420c5dc20400': 'Copy 3 components and append a fourth',
    '8bc88b023b0175148b42043b4104750c8b42083b41087504b001c333c0c3': '3-component exact vector equality',
    '558becd94508db5d088b45085dc20400': 'x87 rounding of a single to an integer',
}


def numeric_domains(image, idr, bodies, current, extra):
    """Close domestic numerical dependency chains on verified math primitives."""
    trusted = set(vector_adapters(image))
    trusted.update(va for va, parts in idr.items() if parts[0] in ('OSWVectorLists', 'OSWVectorGeometry', 'Math'))
    trusted.update(va for va, parts in idr.items()
                   if parts[0] == 'system' and len(parts) == 2 and parts[1] in ('@EXP', '@SIN', '@COS', '@Round'))
    trusted.update(va for va, key in current.items() if key == 'math_containers')
    trusted.update(va for va, (key, _) in extra.items() if key == 'math_containers')
    result, eligible = {}, {}
    for va, code in bodies.items():
        if not code or idr.get(va, ('',))[0] not in NUMERIC_UNITS or code[0].address != va:
            continue
        raw = b''.join(bytes(ins.bytes) for ins in code).hex()
        reads = sum(bool(FP_ACCESS.match(ins.mnemonic)) for ins in code)
        arithmetic = sum(bool(FP.match(ins.mnemonic)) for ins in code)
        if raw in VECTOR_ADAPTER_BYTES:
            trusted.add(va)
            result[va] = ('math_containers', 'Exact ' + VECTOR_ADAPTER_BYTES[raw])
            continue
        addresses = {ins.address for ins in code}
        calls = Counter()
        for ins in code:
            if ins.group(capstone.CS_GRP_CALL):
                target = call_target(ins)
                if target is None or target in addresses:
                    break
                calls[target] += 1
            elif ins.group(capstone.CS_GRP_JUMP) or ins.group(capstone.CS_GRP_BRANCH_RELATIVE):
                if not ins.operands or ins.operands[0].type != X86_OP_IMM or ins.operands[0].imm not in addresses:
                    break
            if ins.group(capstone.CS_GRP_INT) or ins.mnemonic in ('hlt', 'in', 'out', 'sysenter'):
                break
            if any(op.type == X86_OP_MEM and ((op.mem.segment and bytes(ins.bytes) not in (b'\xa5', b'\xf3\xa5'))
                       or (not op.mem.base and op.access & capstone.CS_AC_WRITE)) for op in ins.operands):
                break
        else:
            if code[-1].group(capstone.CS_GRP_RET) and (
                    arithmetic >= 3 or (reads >= 2 and calls) or (len(calls) >= 3 and sum(calls.values()) >= 8)):
                eligible[va] = calls, arithmetic, reads
    while ready := sorted(va for va, (calls, _, _) in eligible.items() if calls.keys() <= trusted):
        for va in ready:
            calls, arithmetic, reads = eligible.pop(va)
            examples = ', '.join(map(hex, sorted(calls)[:4]))
            basis = f'Numeric/geometry computation with {arithmetic + reads} FP operations'
            if examples:
                basis += ' and verified vector/numeric callees ' + examples
            result[va] = 'math_containers', basis
        trusted.update(ready)
    return result


RECEIVER_ROLES = {
    **CLASS_ROLES,
    'TXStateMachine': 'gameplay', 'TXStateMachineArgs': 'gameplay',
    'TXStateMachineStack': 'gameplay', 'TXBaseState': 'gameplay', 'TXDWSState': 'script_tools',
    'TAIXEditor': 'game_ui_tools', 'TXConfig': 'game_ui_tools',
    'TX64_Commands': 'script_compiler', 'TX64_InstrStream': 'script_compiler',
    'TX64_Linker': 'script_compiler', 'TX64_LinkerProg': 'script_compiler',
    'TXGameObject': 'gameplay', 'TXGroup': 'gameplay', 'TXPlayer': 'gameplay',
    'TXAIRegion': 'ai_region', 'TXSpacePartition': 'world_navigation',
    'TXCastleWall': 'castle', 'TXCastleCollection': 'castle',
    'TXCamera': 'camera', 'TXCameraManager': 'camera',
    'TXProperties': 'gameplay', 'TXGameManager': 'gameplay', 'TXEditManager': 'game_ui_tools',
    'TOSWParserEx': 'persistence', 'TCubicSpline': 'math_containers',
    'TXWideTable': 'math_containers', 'TXWideTableList': 'math_containers',
    'TXLocaleTable': 'game_ui_tools', 'TOSWPerlin3DNoise': 'render_assets',
}


def receiver_domains(image, idr, classes, overrides, fields, bodies, current):
    """Follow witnessed class receivers to private methods in the same unit."""
    class_names = Counter(cls['name'] for cls in classes.values())
    class_by_name = {cls['name']: cls for cls in classes.values() if class_names[cls['name']] == 1}
    sizes = {name: cls['size'] for name, cls in class_by_name.items()}
    anchors = defaultdict(set)
    for va, slots in overrides.items():
        anchors[va].update(classes[vmt]['name'] for vmt, _ in slots)
    for vmt, _, va, name in lifecycle_slots(image, classes):
        if name == 'Destroy':
            anchors[va].add(classes[vmt]['name'])
    entries = defaultdict(set)
    for va, parts in idr.items():
        if len(parts) == 3 and parts[1] in RECEIVER_ROLES and parts[2] != 'Create':
            entries[parts[1]].add(parts[0])
            if current.get(va) == RECEIVER_ROLES[parts[1]]:
                anchors[va].add(parts[1])
    work = deque((va, name) for va, names in sorted(anchors.items()) for name in sorted(names)
                 if name in RECEIVER_ROLES and name in sizes and va in bodies)
    observed = {}
    candidates = defaultdict(dict)
    while work:
        va, name = work.popleft()
        if (va, name) in observed:
            continue
        calls, direct = receiver_observations(image, va, name, bodies[va], fields, sizes)
        observed[va, name] = direct
        if not direct:
            continue
        for target, site, (actual, prop, table) in calls:
            if (target not in bodies or actual not in sizes or actual not in RECEIVER_ROLES
                    or idr.get(target, ('',))[0] not in entries[actual]):
                continue
            if prop:
                basis = f'{name}.{prop} typed at {table:#x}, passed to private method at {site:#x}'
            else:
                basis = f'{name} Self retained from {va:#x} and passed to private method at {site:#x}'
            candidates[target].setdefault(actual, basis)
            work.append((target, actual))
    result = {}
    for va, types in sorted(candidates.items()):
        actual = {name for name in types if observed.get((va, name))}
        if len(actual) == 1:
            name = next(iter(actual))
            if not lexical_role(image, idr, bodies[va]):
                result[va] = RECEIVER_ROLES[name], types[name]
    return result
