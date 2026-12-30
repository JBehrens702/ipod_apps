import sys
from PIL import Image, ImageDraw, ImageFont
S=57*8
im=Image.new("RGB",(S,S),(250,249,245)); d=ImageDraw.Draw(im)
d.rectangle((0,0,S,S*.27),fill=(28,62,110))
for i,(x,c) in enumerate([(.80,(28,62,110)),(.58,(214,120,40)),(.70,(60,140,90))]):
    y=S*(.39+.19*i)
    d.rectangle((S*.14,y,S*.20,y+S*.11),fill=c); d.rectangle((S*.26,y+S*.03,S*x,y+S*.08),fill=(90,90,95))
im.resize((57,57),Image.LANCZOS).save(sys.argv[1])
