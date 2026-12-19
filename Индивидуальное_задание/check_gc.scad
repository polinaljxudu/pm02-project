$fn = 96;

use <guanine_model.scad>
use <cytosine_model.scad>

body_h = 11.5;   // match models

module assembly() {
    cytosine();
    translate([0, body_h, 0]) guanine();
}