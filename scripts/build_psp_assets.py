import sys
from pathlib import Path
from PIL import Image, ImageDraw
sd = Path(sys.argv[1] if len(sys.argv)>1 else "D:/")
pdir = sd/"PSP/PHOTO"; pdir.mkdir(parents=True,exist_ok=True)
for name,c1,c2,acc in [("Sunset_XMB.png",(43,16,85),(255,107,53),"#FFE8A3"),("AquaBlue_XMB.png",(8,20,26),(0,139,158),"#7CF7FF")]:
    im=Image.new("RGB",(480,272)); d=ImageDraw.Draw(im)
    for y in range(272): d.line([(0,y),(480,y)],fill=tuple(int(c1[i]+(c2[i]-c1[i])*y/272) for i in range(3)))
    d.rectangle([4,4,475,267],outline=acc,width=2); d.text((140,128),"PSP XMB // "+name.split("_")[0].upper(),fill=acc); im.save(pdir/name)
print("Generated 480x272 Sunset & Aqua Blue XMB wallpapers!")
