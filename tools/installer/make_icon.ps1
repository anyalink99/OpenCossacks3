# Packages the OpenCossacks3 forged-medallion icon (icon_art.png) into a
# multi-size .ico: 16..64 px as 32-bit DIBs, 256 px as PNG.
#   powershell -NoProfile -File tools/installer/make_icon.ps1 -Out tools/installer/installer.ico [-Source tools/installer/icon_art.png] [-PreviewDir dir]
param(
    [Parameter(Mandatory = $true)][string]$Out,
    [string]$Source = '',
    [string]$PreviewDir = ''
)
$ErrorActionPreference = 'Stop'
if (-not $Source) {
    $Source = Join-Path $PSScriptRoot 'icon_art.png'
}
$Source = [IO.Path]::GetFullPath($Source)
if (-not (Test-Path $Source)) {
    throw "Icon artwork not found: $Source"
}

Add-Type -AssemblyName System.Drawing
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition @'
using System;
using System.IO;
using System.Drawing;
using System.Drawing.Drawing2D;
using System.Drawing.Imaging;

public static class OC3Icon
{
    static Bitmap Resize(Image src, int s)
    {
        var bmp = new Bitmap(s, s, PixelFormat.Format32bppArgb);
        using (var g = Graphics.FromImage(bmp))
        {
            g.Clear(Color.Transparent);
            g.CompositingQuality = CompositingQuality.HighQuality;
            g.InterpolationMode = InterpolationMode.HighQualityBicubic;
            g.SmoothingMode = SmoothingMode.HighQuality;
            g.PixelOffsetMode = PixelOffsetMode.HighQuality;
            using (var ia = new ImageAttributes())
            {
                ia.SetWrapMode(WrapMode.TileFlipXY);
                g.DrawImage(src, new Rectangle(0, 0, s, s), 0, 0, src.Width, src.Height, GraphicsUnit.Pixel, ia);
            }
        }
        return bmp;
    }

    static byte[] Dib(Bitmap b)
    {
        int s = b.Width;
        var ms = new MemoryStream();
        var w = new BinaryWriter(ms);
        w.Write(40); w.Write(s); w.Write(s * 2); w.Write((short)1); w.Write((short)32);
        w.Write(0); w.Write(0); w.Write(0); w.Write(0); w.Write(0); w.Write(0);
        for (int y = s - 1; y >= 0; y--)
            for (int x = 0; x < s; x++)
            {
                Color c = b.GetPixel(x, y);
                w.Write(c.B); w.Write(c.G); w.Write(c.R); w.Write(c.A);
            }
        int maskRow = ((s + 31) / 32) * 4;
        for (int y = s - 1; y >= 0; y--)
        {
            var row = new byte[maskRow];
            for (int x = 0; x < s; x++)
                if (b.GetPixel(x, y).A < 16) row[x / 8] |= (byte)(0x80 >> (x % 8));
            w.Write(row);
        }
        return ms.ToArray();
    }

    public static void Save(string srcPath, string outPath, string previewDir)
    {
        int[] sizes = { 16, 20, 24, 32, 40, 48, 64, 256 };
        var data = new byte[sizes.Length][];
        using (var src = Image.FromFile(srcPath))
        {
            for (int i = 0; i < sizes.Length; i++)
            {
                using (var b = Resize(src, sizes[i]))
                {
                    if (sizes[i] >= 256)
                    {
                        var ms = new MemoryStream();
                        b.Save(ms, ImageFormat.Png);
                        data[i] = ms.ToArray();
                    }
                    else
                        data[i] = Dib(b);
                    if (!string.IsNullOrEmpty(previewDir))
                        b.Save(Path.Combine(previewDir, "icon-" + sizes[i] + ".png"), ImageFormat.Png);
                }
            }
        }
        using (var f = new BinaryWriter(File.Create(outPath)))
        {
            f.Write((short)0); f.Write((short)1); f.Write((short)sizes.Length);
            int off = 6 + 16 * sizes.Length;
            for (int i = 0; i < sizes.Length; i++)
            {
                f.Write((byte)(sizes[i] >= 256 ? 0 : sizes[i]));
                f.Write((byte)(sizes[i] >= 256 ? 0 : sizes[i]));
                f.Write((byte)0); f.Write((byte)0);
                f.Write((short)1); f.Write((short)32);
                f.Write(data[i].Length); f.Write(off);
                off += data[i].Length;
            }
            foreach (var d in data) f.Write(d);
        }
    }
}
'@
if ($PreviewDir) { New-Item -ItemType Directory -Force $PreviewDir | Out-Null }
[OC3Icon]::Save($Source, [IO.Path]::GetFullPath($Out), $(if ($PreviewDir) { [IO.Path]::GetFullPath($PreviewDir) } else { '' }))
"wrote $Out"
