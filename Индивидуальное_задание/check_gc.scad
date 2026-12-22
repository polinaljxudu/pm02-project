$fn = 96;

use <guanine_model.scad>
use <cytosine_model.scad>

body_h = 14 * 1.5;   // match models

module assembly() {
    cytosine();
    translate([0, body_h, 0]) guanine();
}

module overlap_check() {
    intersection() {
        // cytosine body
        linear_extrude(height = t) {
            difference() {
                square([w, body_h]);
                translate([w/2, body_h]) circle(r = cut_r);
            }
        }
        // guanine body, shifted
        translate([0, body_h, 0])
            linear_extrude(height = t) {
                square([w, body_h]);
                translate([w/2, 0]) circle(r = bowl_r);
            }
    }
}

MODE = 1;

if (MODE == 1) assembly();
else           overlap_check();