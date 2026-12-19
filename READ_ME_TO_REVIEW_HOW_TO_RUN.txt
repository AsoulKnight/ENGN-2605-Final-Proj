How do you run this code? You asked the wrong person (Just kidding lol)


This set has a couple of folders that contain either the resulting data provided by my peers, or the code I developed to evaluate the metrics we ended up using in our final presentation, I am explaining it below: 

1. Testing_Measuring_PSNR: 
	a. This folder just containers a test code to figure out how we can evaluate the PSNR between a sample photo and a subsection of a mosaic. If you would like to see how it's done feel free to peak into ther. 

2. Paper Results: 
 	This folder contains the final mosaics created using the algorithms from paper 2 and 1. From paper 2 we were able to create 3 mosaics (one from each unique sequence). From paper 1 we decided to make warped images pair wise, using every 6th image (i.e: Warp 1 was made using cropped sample images 1 and 6, Warp 2 made from image 6 and 12, etc). Feel free to modify this. 

3. Measuring code: 
	Contain the specific code created to evaluate the metric from either sequence. You may have some problems finding the files, so feel free to start by putting this files in the "Final Project" folder instead. 

4. Affine-Pose-Graph-Optimisation

 	This folder has both the original fetoscope sequence files (under the data folder) and the cropped images we developed to make the stiching for paper 1 (under Cropped_Images). Cropping_all_images.m is the code utilized to actually go through the photos and crop them a set size. If you want to change this, go to cropping_images, crop the sample image provided, and use the resulting specs to then crop all of the other photos 