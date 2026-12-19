%starting with the first image: 


first_image_to_crop=imread("data/fetoscopic data/sequence 1/images/anon001_00831.png"); 



% figure(); 
% imshow(first_image_to_crop)

[image_cropped,spec_size]=imcrop(first_image_to_crop);

figure(2)
imshow(image_cropped); 

spec_size_for_all_rectangles=floor(spec_size); 

%im just going to do 


%the dimensions to use will be as followed:
%start with pixel x=68,y=98, width=320, height=320