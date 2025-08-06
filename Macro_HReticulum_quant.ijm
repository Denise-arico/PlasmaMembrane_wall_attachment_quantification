//open classified image and surfcut projection but select classified image first
//recover image name, ORIGINALE IMAGE IS VARIABLE t

t=getTitle();
dir=File.directory();




setAutoThreshold("Default no-reset");
//run("Threshold...");
setThreshold(0, 0);
setOption("BlackBackground", true);
run("Convert to Mask");
saveAs("Tiff", dir+t+"mask");
run("Create Selection");

//selectWindow(t);		
waitForUser("select surfcut projection");

x=getTitle();
run("Restore Selection");
setBackgroundColor(0, 0, 0);
run("Clear Outside");
saveAs("Tiff", dir+x+"HR");
//save
run("Measure"); 

//area limited to threshold. save
run("Convert to Mask");
saveAs("Tiff", dir+x+"mask");
//save
run("Skeletonize");

saveAs("Tiff", dir+x+"skeleton");
getStatistics(area, mean, min, max, std, histogram);
zero=histogram[0];
//print(zero);
max=histogram[255];
//print(max);
setResult("nPixel_0", nResults-1, zero);
setResult("nPixel_255", nResults-1, max);
saveAs("Results", dir+x+"area_pixels.csv");
//save list
selectWindow(x+"skeleton.tif");


run("Analyze Skeleton (2D/3D)", "prune=none display");
//save results and tagged skeleton
selectWindow("Tagged skeleton");
saveAs("Tiff", dir+x+"Tagged_skeleton");
saveAs("Results", dir+x+"analysis_network.csv");