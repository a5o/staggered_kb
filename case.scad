// -*- mode: c -*-
/* All distances are in mm. */

/* set output quality */
$fn = 100;
plate_width=287.7500000000; 
plate_height=97.2500000000;
plate_corner_radius=2;

module switch_holes(){
	translate(v = [-285.75/2,-95.25/2,0]) {
		include <holes.scad>;
	}
}

module plate(corner_radius,plate_width,plate_height){
	hull(){
		circle(corner_radius);
		translate(v = [plate_width,0,0]){
			circle(corner_radius);
		}
		translate(v = [plate_width,plate_height,0]){
			circle(corner_radius);
		}
		translate(v = [0,plate_height,0]){
			circle(corner_radius);
		}
	}
}

module case_level(width,height,radius,internal_width,internal_height,internal_radius){
	cir_rad=sqrt(pow(width,2)+pow(height,2))/2*1.2;
	cir_cen=sqrt(pow(cir_rad*2,2)-pow(height,2))/2-width/2;//diagˆ2 = widthˆ2 + heightˆ2 ==> width=sqrt(diagˆ2-heightˆ2)
	difference(){
		hull(){
			union(){
				intersection(){
					translate(v=[cir_cen,0]){
						circle(cir_rad);
					}
					translate(v=[-cir_cen,0]){
						circle(cir_rad);
					}
					translate(v=[-cir_rad,-height/2]){
						square(size = [cir_rad*2, height]);
					}
				}
				translate(v=[-width/2+radius,-height/2,0]){
					plate(radius,width-radius*2,height);
				}
			}
		}
		translate(v=[-internal_width/2,-internal_height/2,0]){
			plate(internal_radius,internal_width,internal_height);
		}
	}
}

module switch_plate(plate_width,plate_height,plate_corner_radius){
	difference(){
		translate(v=[-plate_width/2,-plate_height/2]){
			plate(plate_corner_radius,plate_width,plate_height);
		}
		switch_holes();
	}
}

translate(v=[0,120,0]){
	switch_plate(plate_width,plate_height,plate_corner_radius);
}
case_level(plate_width+20,plate_height+8,6,plate_width,plate_height,2);
