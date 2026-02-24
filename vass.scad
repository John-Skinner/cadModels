
function arcx(i,n,r) = cos(360.0*(i/(n-1.0)))*r;
function arcy(i,n,r) = sin(360.0*(i/(n-1.0)))*r;

module regularPoly(numSides,height, radiusToVertices, scale, twist) {

    vertices=[for(v=[0:numSides-1]) let 
    (ax=arcx(v,numSides,radiusToVertices),ay=arcy(v,numSides,radiusToVertices))
    [ax,ay]
    ];
    linear_extrude(height,[0,0,1],scale=scale,slices=500,twist=twist)
    polygon(vertices);

};
module shelledRegularPoly(numSides,height,radiusVertices,scale,twist) {
    union() {
    difference() { regularPoly(numSides,height, radiusVertices,scale,twist);
        translate([0,0,11]) regularPoly(numSides,height-10,radiusVertices-4,scale,twist);
    };
}
}
shelledRegularPoly(7,200,60,1.5,20);

translate([0,0,400]) {
    rotate([0,0,20]) {
    rotate([180,0,0]) {
    shelledRegularPoly(7,200,60,1.5,20);
    };
}

}


