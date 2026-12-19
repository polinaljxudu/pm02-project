$fn = 96;

w       = 11.0;
t       = 6.0;
body_h  = 11.5;
bowl_r  = 4.0;
fit     = 0.25;
cut_r   = bowl_r + fit;   // 4.25

module cytosine_2d() {
    difference() {
        square([w, body_h]);
        translate([w/2, body_h]) circle(r = cut_r);
    }
}

module cytosine_body() {
    linear_extrude(height = t) cytosine_2d();
}