//This macro ask the user to choose a folder with the images to analyse. It should be images of WT seedlings (one seedling per image) in epifluorescence. It will then measure pixel statistics in the area and create a resulting image to show in green the area that has been measured.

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

//this should segment the rosette area, as the root in WT is almost black
setAutoThreshold("Huang dark");
setOption("BlackBackground", true);
run("Convert to Mask");
resetThreshold;
selectImage("mask");
//the result is kept as an ROI in the ROI manager
run("Analyze Particles...", "size=50000-Infinity add composite");

selectImage("mask");
close();
selectImage(list[i]);
roiManager("select", 0);
run("Measure");
setResult("Image", (i), list[i]);
setResult("Region", (i), "Rosette");

selectImage(list[i]);
//to be able to check the results, we draw the ROI for the rosette in green
run("RGB Color");
roiManager("select", 0);
setForegroundColor(0, 255, 0);
roiManager("draw");

//we save the resulting image with the same name and the suffix -result
saveAs("tiff", dir+File.separator()+list[i]+"-result"+".tif");
close();
roiManager("reset");
}
