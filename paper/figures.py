"""Vector diagrams for the article. Rebuilding the manuscript uses the supplied PDFs."""
from pathlib import Path
from reportlab.pdfgen.canvas import Canvas
from reportlab.lib.colors import HexColor
from math import cos,sin,atan2
from reportlab.pdfbase import pdfmetrics

ink="#142B42"
grey="#637589"
light="#C7D2DA"
teal="#006A61"
orange="#9D4927"
aqua="#E4F2F0"
cream="#FAECE4"
white="#FFFFFF"
W=438
def start(name,h):
    global c
    c=Canvas(str(Path(name+'.pdf')),pagesize=(W,h),invariant=True)
    c.setAuthor('Justin Du')
    c.setTitle('Simultaneous Height Assignments on Trees')
    c.setLineCap(1)
    c.setLineJoin(1)
def line(p,q,col=ink,width=1,dash=None):
    c.setStrokeColor(HexColor(col))
    c.setLineWidth(width)
    c.setDash(dash or [])
    c.line(*p,*q)
    c.setDash([])
def dot(p,col=ink,r=2,bg=None):
    c.setLineWidth(1)
    c.setStrokeColor(HexColor(col))
    c.setFillColor(HexColor(bg or col))
    c.circle(*p,r,stroke=1,fill=1)
def polygon(points,fill,edge=light):
    path=c.beginPath()
    path.moveTo(*points[0])
    for p in points[1:]: path.lineTo(*p)
    path.close()
    c.setFillColor(HexColor(fill))
    c.setStrokeColor(HexColor(edge))
    c.setLineWidth(.8)
    c.drawPath(path,stroke=1,fill=1)
def box(x,y,w,h,fill,edge=light):
    polygon([(x,y),(x+w,y),(x+w,y+h),(x,y+h)],fill,edge)
def label(x,y,txt,col=ink,size=10,style='Times-Italic',align='c'):
    c.setFillColor(HexColor(col))
    c.setFont(style,size)
    fn={'c':c.drawCentredString,'l':c.drawString,'r':c.drawRightString}[align]
    assert 0<=x<=W
    fn(x,y,txt)
def cap(x,y,t):
    label(x,y,t,ink,8,'Helvetica-Bold','l')
def arrow(p,q,col=ink):
    rad=atan2(q[1]-p[1],q[0]-p[0])
    line(p,q,col,.9)
    for ang in [rad-.45,rad+.45]:
        line(q,(q[0]-4*cos(ang),q[1]-4*sin(ang)),col,.9)
def finish():
    c.showPage()
    c.save()

start('blocks',129)
cap(6,116,'A    PARAMETER TREE')
cap(231,116,'B    HEIGHT PLANES')
line((217,6),(217,105),light,.65)
line((11,43),(199,43),ink,1.65)
for x,y in [(24,63),(36,13),(55,83),(71,33),(83,54),(100,19),(124,99),(136,32),(153,66),(163,14),(179,54),(189,33)]:
    line((x,43),(x,y),teal,1.3 if x!=124 else 1.85)
    dot((x,y),teal,1.15)
for x,y,u in [(55,55,40),(55,69,67),(36,26,25),(124,65,106),(124,84,145),(124,74,132),(163,25,151),(153,56,161),(100,26,85),(36,19,45)]:
    line((x,y),(u,y),teal,1)
dot((11,43));dot((199,43))
dot((124,43),orange,2.8)
label(11,29,'0');label(199,29,'1')
label(126,29,'a',orange)
label(129,96,'child',teal,9,'Times-Roman','l')
label(82,30,'p',ink)
# Schematic tangent planes, a single edge relation at one common point.
polygon([(235,13),(332,13),(377,51),(280,51)],aqua,teal)
polygon([(307,32),(242,56),(300,103),(365,79)],cream,orange)
for j in [1,2,3,4]:
    x=235+97*j/5
    # Grid stops before reaching the upper patch.
    line((x,13),(x+19,29),teal,.45)
    line((307+58*j/5,32+47*j/5),(242+58*j/5,56+47*j/5),orange,.4)
for j in [1,2,3]:
    line((307-65*j/4,32+24*j/4),(365-65*j/4,79+24*j/4),orange,.4)
dot((307,32),orange,2.5)
line((310,33),(375,63),ink,.7)
label(379,62,'joint',ink,10,'Times-Roman','l')
label(368,21,'parent',teal,10,'Times-Roman','l')
label(324,97,'child',orange,10,'Times-Roman','l')
finish()

start('compression',136)
cap(7,122,'ORIGINAL COORDINATE')
cap(275,122,'COMPRESSED COORDINATE')
label(50,100,'parent 1',teal,10,'Times-Roman')
label(181,100,'parent 2',teal,10,'Times-Roman')
for x,w in [(8,86),(130,99)]:
    line((x,94),(x+w,94),teal,.8)
    for xx in [x,x+w]:line((xx,91),(xx,96),teal,.8)
line((6,78),(230,78),ink,.8)
line((6,31),(230,31),ink,.8)
for x,w,u in [(11,10,14),(26,29,40),(65,8,74),(78,12,83),(135,11,135),(151,17,162),(180,29,190),(214,12,222)]:
    polygon([(x,78),(x+w,78),(u,31)],cream if x==26 else aqua,orange if x==26 else light)
    col=orange if x==26 else teal
    line((x,78),(x+w,78),col,2)
    dot((x,78),col,1.4);dot((x+w,78),col,1.4)
    dot((u,31),col,1.8)
line((113,78),(113,31),ink,.9,[2,2]);dot((113,78));dot((113,31))
for x,t in [(26,"a"),(55,"b"),(113,"t")]: label(x,84,t,orange if x!=113 else ink,10)
label(40,15,"q",orange,11);label(113,15,"z",ink,11)
arrow((264,19),(264,109))
arrow((264,19),(432,19))
# A nondecreasing compression with a displayed closed fibre.
for p,q in [((269,23),(291,40)),((291,40),(325,40)),((325,40),(362,71)),((362,71),(381,85)),((381,85),(406,85)),((406,85),(428,102))]:
    line(p,q,teal,1.65)
line((291,40),(325,40),orange,2.2)
for x,t in [(291,'a'),(325,'b'),(362,'t')]:
    y=71 if x==362 else 40
    col=ink if y>40 else orange
    line((x,y),(x,19),col,.65,[2,2]);dot((x,y),col,1.8)
    label(x,6,t,col)
for y,x,s,col in [(40,291,"q",orange),(71,362,"z",ink)]:
    line((264,y),(x,y),col,.65,[2,2]);label(256,y-3,s,col)
finish()

start('levels',89)
cap(5,76,'ABSOLUTE DIGIT LEVEL')
for i in range(17):
    x=66+21*i
    label(x+10,58,str(i+1),grey,8,'Helvetica')
    line((x,10),(x,54),light,.45,[1,2])
for y,t,data in [(34,"Code A",[2,4,3,4,4]),(12,"Code B",[4,4,3,3,3])]:
    label(5,y+5,t,ink,9,'Helvetica','l')
    i=0
    for j,k in enumerate(data):
        col=teal if j%2==1 else grey
        box(66+i*21,y,21*k,16,teal if j%2==1 else white,col)
        label(66+(i+k/2)*21+(13 if y==12 and j==1 else 0),y+5,"idle" if j%2==1 else "work",white if j%2==1 else grey,8,'Helvetica')
        i+=k
x=66+21*5
for xx in (x,x+21):line((xx,7),(xx,68),orange,1.25)
for yy in (7,68):line((x,yy),(x+21,yy),orange,1.25)
label(x+10,75,'common',orange,8,'Helvetica')
finish()

start('graft',132)
cap(6,119,'SOURCE')
cap(271,119,'TARGET SUBTREE')
for s,upper,lower,mid,f in [(0,99,19,92,''),(249,86,10,365,"'")]:
    lx=36+s;rx=183+s
    line((lx,57),(rx,57),teal,2)
    line((lx,57),(8+s,78),grey,1.8)
    line((lx,57),(10+s,30),grey,1.8)
    line((mid,57),(mid,upper),orange,1.45)
    line((mid,upper-10),(mid+14,upper-10),orange,1)
    dot((lx,57));dot((mid,57),orange,2.5);dot((rx,57),teal,2.5)
    label(lx,44,"a" if not s else "c");label(rx,44,"b" if not s else "d")
    label(mid,44,"r"+f,orange)
    label((lx+mid)/2,65,"new path",teal,9,'Times-Roman')
dot((92,99),orange,1.8);label(82,96,"t")
label(141,93,"side direction",orange,9,'Times-Roman')
label(347,93,"paired direction",orange,9,'Times-Roman')
arrow((196,57),(238,57),ink)
label(217,64,'f')
label(46,13,"old subtree",grey,9,'Times-Roman')
label(298,13,"old subtree",grey,9,'Times-Roman')
finish()
