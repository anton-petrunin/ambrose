input macros
input hatching
input mparrows

verbatimtex
%&latex
\documentclass[a4paper,10pt]{article}
\usepackage{../paper-en}
\begin{document}
etex

filenametemplate "%j-%1c.mps";
prologues:=3;
setarrows(barbedsharp);
linecap:=butt;
%linejoin:=mitered;
%filenametemplate "%j-%1c.svg";
outputformat := "eps";



beginfig(10) 
save u,p;
path p[];
u:=1cm;

z.p=origin;
z.q=(11,0)*u;
z.u=.95*z.q;
z.v=z.u rotated 5;
z.vv=z.u rotated 7;
z.w=z.v yscaled -1;
z.ww=z.vv yscaled -1;
z.y=z.u rotated 2;
z.z=1.08*z.y;
z.W=1.05*z.y;


p1=z.ww..z.w..z.u..z.v..z.vv;
p2=z.v{(z.q-z.v) zscaled (0,-1)}..{(z.q-z.w) zscaled (0,-1)}z.w;
p3=p2--subpath (1,3) of p1--cycle;

%hatchfill p3  withcolor (30, 1mm, -.5bp);
fill p3  withcolor .8;

for i = 0 upto 10:
draw (i/10)[z.y,z.z]--z.q penhair;
endfor

draw p1;
draw p2;
draw z.p--z.z;
draw z.p--z.q;


dOt z.p,z.q, z.y, z.z;

label.bot (btex $p$ etex,  z.p);
label.bot (btex $q$ etex,  z.q);
label.urt (btex $y$ etex,  z.y);
label.top (btex $z$ etex,  z.z);
%label.top (btex $w$ etex,  z.W);
label.lft (btex $Y$ etex,  z.u rotated -1 +(1,0));
label.bot (btex $\gamma$ etex,  .5[z.p,z.q]);

endfig;



end
