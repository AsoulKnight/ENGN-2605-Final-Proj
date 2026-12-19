%importing the reference and space to look through 


sample_image=imread("Alphabet_reference.tiff");

target_image=imread("letter_a.png"); 


%we are going to be looping through the image

%doing pixel by pixel, counting, all the way up

difference_x=size(sample_image,1)-size(target_image,1); 
difference_y=size(sample_image,2)-size(target_image,2); 
%wanna save this value outside the loop, only change if there is a smaller
%number_inside


PSNR_max_recorded= 0;
optimum_psnr_starting_coordinate=[]; 



for a=1:difference_x-1 
    for b=1:difference_y-1

        sample_mosaic=sample_image(a:a+size(target_image,1)-1,b:b+size(target_image,2)-1,:);

        %calculating the difference in intensities:

        difference_reds=sample_mosaic(:,:,1)-target_image(:,:,1); 
        difference_greens=sample_mosaic(:,:,2)-target_image(:,:,2); 
        difference_blues=sample_mosaic(:,:,3)-target_image(:,:,3); 
        
        %calculating net differences squared of differences 
        net_amplitude=sum(difference_reds.^2 + difference_greens.^2 + difference_blues.^2,"all");

        mean_squared_error=net_amplitude/(size(target_image,1)*size(target_image,2)); 

        %PSNR=20*log_10(Max_Value/sqrt(MSE)). For our case, the max bit
        %value is 255

        PSNR_measurment= 20*log10(255/sqrt(mean_squared_error)); 

        if PSNR_measurment > PSNR_max_recorded
            PSNR_max_recorded=PSNR_measurment;
            optimum_psnr_starting_coordinate=[a,b];
        end 



    end 

end 


%it's finding that the best value was at (12,5), but for some reason it's
%not showing the actual amount


sample_mosaic=sample_image(12:12+size(target_image,1)-1,5:5+size(target_image,2)-1,:);

%calculating the difference in intensities:

difference_reds=sample_mosaic(:,:,1)-target_image(:,:,1); 
difference_greens=sample_mosaic(:,:,2)-target_image(:,:,2); 
difference_blues=sample_mosaic(:,:,3)-target_image(:,:,3); 

%calculating net differences squared of differences 
net_amplitude=sum(difference_reds.^2 + difference_greens.^2 + difference_blues.^2,"all");

mean_squared_error=net_amplitude/(size(target_image,1)*size(target_image,2)); 

%PSNR=20*log_10(Max_Value/sqrt(MSE)). For our case, the max bit
%value is 255

PSNR_measurment= 20*log10(255/sqrt(mean_squared_error)); 



%that's because it blew up lol, I think the algorithm works, now to test it
%on the images: 

figure(1); 
imshow(sample_image);

figure(2); 
imshow(sample_image(12:159,5:109,:))

figure(3);
imshow(target_image)