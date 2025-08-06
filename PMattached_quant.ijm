// Aurelie LE RU FRAIB  july 2023
//FIJI 1.54f, need macro "mesure skeleton length"
//first open membrane and calcofluor images, merge them, merge image will be named RGB 
//then click on calcofluor image
// don't forget to save ROI manager, result table and skeltonize image
//		To save roiManager: select all the ROI in the list, click More, save as. try to indicated a reference to corresponding image in the name
//		To save results: just file/ save as in the result table
//		To save skeltonize image: in FIJI menu, file/save as/tiff 

roiManager("reset");

run("Set Measurements...", "perimeter shape display redirect=None decimal=3");

//open calco fluor image
//recover image name, ORIGINALE IMAGE IS VARIABLE t

t=getTitle();
dir=File.directory();
tt= t+"_SKL";

//adjust B&C 
setMinAndMax(23, 226);

//make a copy for the skelotonization NAMED WITH VARIABLE tt

run("Duplicate...", " ");
rename(tt);


//perform threshold and skeletonize

setThreshold(59, 255, "raw");
setOption("BlackBackground", true);
run("Convert to Mask");
//process/ binary/skeletonize
run("Skeletonize");


//selection of individual cell
selectWindow(t);
setTool("wand");
run("Wand Tool...", "tolerance=40 mode=Legacy");

for (i = 0; i < 15; i++) 
	{
selectWindow(t);		
waitForUser("analyze a new cell", "click inside a cell to analyze new cell or click cancel");

//selectWindow(t);
run("Enlarge...", "enlarge=12 pixel");
roiManager("Add");
n=roiManager("count");
roiManager("select", n-1);
roiManager("rename", "cell"+n);

// create an skelton image for selected cell
selectWindow(tt);
run("Duplicate...", " ");
roiManager("Select", n-1);
setBackgroundColor(0, 0, 0);
run("Clear Outside");
runMacro("C:/Users/denise.arico/Documents/fiji-win64/Fiji.app/macros/Measure_Skeleton_Length_Tool.ijm");

// create an merge image for selected cell
selectWindow("Composite (RGB)");
run("Duplicate...", " ");
roiManager("Select", n-1);
setBackgroundColor(0, 0, 0);
run("Clear Outside");

}

