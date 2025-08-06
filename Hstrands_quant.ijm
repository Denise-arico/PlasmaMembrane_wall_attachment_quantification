//Add all the ROIs in the ROI manager but select and run the macro one by one
// Clear previous results
run("Clear Results");

// Get pixel size and measure
getPixelSize(unit, pixelWidth, pixelHeight);
run("Measure");

// Get length from measurement results (column "Length")
length = getResult("Length", 0);

// Get intensity profile along the selection
profile = getProfile();

// Initialize peak counting variables
v = 0;
thres = 40;
N = 0;

for (i = 0; i < profile.length - 1; i++) {
    d = profile[i + 1] - profile[i];
    if (d < 0 && v > 0) {
        if (profile[i] > thres) {
            N++;
        }
    }
    v = d;
}

// Show peak count and length in the Results table
run("Clear Results"); // Clear again to keep only these two outputs
setResult("Length", 0, length);
setResult("Peaks", 0, N);
updateResults();

// Optional: plot the profile
Plot.create("Profile", "Length", "Intensity", profile);
//Close the plot and "Result" table to analyze the next ROI
