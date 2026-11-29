// RetroTune Week 2 editable clearance concept, millimetres.
// Electronics are approximate envelopes; measure exact purchased modules.
view="assembly"; // [assembly,exploded,print]
$fn=48; W=95; H=80; B=32; wall=2.4; lid_t=2.8;
cx=W/2-6; cy=H/2-6; heart_x=-25; heart_y=18; joy_x=-25; joy_y=-15;
module heart2d(){ union(){ translate([-4,2]) circle(r=6); translate([4,2]) circle(r=6); polygon([[-10,1],[10,1],[0,-10]]); } }
module hole(h=10,d=2.3){ cylinder(h=h,d=d,center=true); }
module base(){ difference(){ union(){ difference(){ cube([W,H,B],center=true); translate([0,0,wall]) cube([W-2*wall,H-2*wall,B],center=true); }
 // Four bosses anchored at corners accept heat-set inserts.
 for(x=[-cx,cx],y=[-cy,cy]) translate([x,y,0]) cylinder(h=B,d=8,center=true);
 // Battery tray and support rails for modules, tied down with straps through slots.
 for(x=[-39,-3],y=[-26,9]) translate([x,y,-B/2+5]) cube([5,5,6],center=true);
 for(p=[[-32,-29],[12,-26],[13,9],[35,-18]]) translate([p[0],p[1],-B/2+6]) cube([13,8,4],center=true);
 }
 for(x=[-cx,cx],y=[-cy,cy]) translate([x,y,B/2-5]) hole(11,3.2);
 // Charge, microSD, headphones and switch access.
 translate([-31,-H/2,0]) cube([11,8,7],center=true);
 translate([18,-H/2,0]) cube([14,8,5],center=true);
 translate([W/2,-18,0]) rotate([0,90,0]) hole(8,7);
 translate([W/2,15,0]) cube([8,11,5],center=true);
 // Strap slots at battery and module locations.
 for(x=[-35,-5],y=[-15,14]) translate([x,y,-B/2]) cube([3,7,6],center=true);
 for(x=[7,31],y=[-30,14]) translate([x,y,-B/2]) cube([3,7,6],center=true);
 } }
module lid(){ difference(){ union(){ cube([W,H,lid_t],center=true);
 translate([0,0,-lid_t/2-1.1]) difference(){ cube([W-2*wall-.7,H-2*wall-.7,2.2],center=true); cube([W-2*wall-4,H-2*wall-4,3],center=true); }
 for(y=[heart_y,joy_y],x=[-40,-10]) translate([x,y,-3]) cylinder(h=5,d=6,center=true);
 }
 translate([18,14,0]) cube([31,17,8],center=true);
 translate([heart_x,heart_y,0]) linear_extrude(height=8,center=true) offset(delta=-2) heart2d();
 translate([joy_x,joy_y,0]) hole(8,25);
 for(x=[-cx,cx],y=[-cy,cy]) translate([x,y,0]) hole();
 for(y=[heart_y,joy_y],x=[-40,-10]) translate([x,y,-3]) hole(4,3.2);
 } }
module heart_insert(){ translate([heart_x,heart_y,0]) linear_extrude(height=2.1,center=true) heart2d(); }
module bezel(){ translate([joy_x,joy_y,0]) difference(){ union(){ cylinder(h=1.5,d=31,center=true); translate([0,0,1.4]) cylinder(h=1.4,d=27,center=true); } hole(8,20); } }
module retainer(y,round=false){ translate([-25,y,-2.5]) difference(){ cube([36,26,2],center=true); if(round) hole(5,23); else linear_extrude(height=5,center=true) offset(delta=-4) heart2d(); for(x=[-15,15]) translate([x,0,0]) hole(5); } }
module electronics(){
 color("steelblue") translate([18,14,B/2-5]) cube([35,35,3],center=true); // OLED
 color("silver") translate([joy_x,joy_y,B/2-9]) cube([28,26,6],center=true); // joystick board
 color("black") translate([joy_x,joy_y,B/2-3]) hole(12,9); // stick
 color("green") translate([12,10,-4]) cube([22,18,5],center=true); // ESP32-C3
 color("forestgreen") translate([18,-25,-5]) cube([22,21,6],center=true); // DFPlayer + microSD
 color("orange") translate([-29,-27,-5]) cube([27,18,5],center=true); // TP4056
 color("purple") translate([-4,-26,-5]) cube([22,17,6],center=true); // boost
 color("gold") translate([37,-18,-4]) cube([18,12,6],center=true); // jack
 color("gray") translate([38,15,-4]) cube([12,7,6],center=true); // switch
 color("slategray") translate([-23,2,-B/2+7]) cube([42,30,9],center=true); // battery
}
module assembly(gap=0){ color([.08,.08,.09,.45]) base(); electronics(); translate([0,0,B/2+lid_t/2+gap]){
 color("firebrick") lid(); color("mistyrose") heart_insert(); color("lightblue") bezel();
 color("firebrick") retainer(heart_y); color("firebrick") retainer(joy_y,true);
 for(x=[-cx,cx],y=[-cy,cy]) color("silver") translate([x,y,-2]) hole(8,2);
 for(y=[heart_y,joy_y],x=[-40,-10]) color("silver") translate([x,y,-2.5]) hole(5,2);
} }
if(view=="assembly") assembly(); else if(view=="exploded") assembly(16); else { base(); translate([110,0,0]) lid(); translate([160,0,0]) heart_insert(); translate([185,0,0]) bezel(); translate([220,0,5]) retainer(0); translate([260,0,5]) retainer(0,true); }
