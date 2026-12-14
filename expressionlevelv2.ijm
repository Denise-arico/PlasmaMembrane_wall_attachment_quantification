//This macro ask the user to choose a folder with the images to analyse. It should be images of seedlings (one seedling per image) in epifluorescence. It will then ask the user to correct the first segmentation to separate the rosette from the root. It will then measure pixel statistics in the 2 areas and create a resulting image to show in green the area that has been measured for the rosette and in red the area for the root.

//ask the user to choose the folder with the images
dir = getDirectory("Choose a folder");

//get the list of the images
list = getFileList(dir);

//initialize the ROI manager and the measurement parameters
roiManager("reset");
run("Set Measurements...", "area mean min redirect=None decimal=2");
run("Clear Results");

//this loop will do the same for each image of the folder
for (i = 0; i < list.length; i++) {
	
//it opens the image, then duplicate it and slightly blurs it to obtain a better mask
open(dir+File.separator()+list[i]);
run("Duplicate...", " ");
rename("mask");
selectImage("mask");
run("Median...", "radius=4");

//this should segment the whole seedling area
setAutoThreshold("Huang dark");
setOption("BlackBackground", true);
run("Convert to Mask");
resetThreshold;
selectImage("mask");
//the result is kept as an ROI in the ROI manager
run("Analyze Particles...", "size=50000-Infinity add composite");
run("Select None");
setForegroundColor(0, 0, 0);
//then we show the mask to the user and ask them to manually separate the root from the rosette with the brush in black, for example 
waitForUser("Cut the rosette from the rest of the plant and click ok");
//the only area big enough for the analyze particle function should be the rosette. this area is kept as a second ROI in the ROI manager
run("Analyze Particles...", "size=50000-Infinity add composite");
selectImage("mask");
close();
selectImage(list[i]);
//in the ROI manager, we now have 2 ROIs; the first one is the whole seedling, the second one is the rosette.
indexes = newArray(0, 1);
roiManager("select", 0);
run("Measure");
roiManager("select", 1);
run("Measure");
roiManager("select", indexes);
//after selecting these 2 ROIs, we use the XOR binary operation to obtain a third ROI: the root.
roiManager("XOR");
roiManager("add");
//now we can measure the pixel statistics in the 3 regions: seedling, rosette and root.
run("Measure");
setResult("Image", (i*3+0), list[i]);
setResult("Region", (i*3+0), "Seedling");
setResult("Image", (i*3+1), list[i]);
setResult("Region", (i*3+1), "Rosette");
setResult("Image", (i*3+2), list[i]);
setResult("Region", (i*3+2), "Root");
roiManager("Deselect");
selectImage(list[i]);
//to be able to check the results, we draw the ROIs for the rosette in green and for the root in red.
run("RGB Color");
roiManager("select", 1);
setForegroundColor(0, 255, 0);
roiManager("draw");
roiManager("select", 2);
setForegroundColor(255, 0, 0);
roiManager("draw");
//we save the resulting image with the same name and the suffix -result
saveAs("tiff", dir+File.separator()+list[i]+"-result"+".tif");
close();
roiManager("reset");
}
