%cropping the mosaic image generated


alphabet_raw=imread("Alphabet_reference.tiff"); 

imshow(alphabet_raw)

[letter_a,spec_size]=imcrop(alphabet_raw); 


figure(2); 
imshow(letter_a); 


spec_size_for_mosaic=floor(spec_size); 


%saving the file

imwrite(letter_a,"letter_a.png"); 


