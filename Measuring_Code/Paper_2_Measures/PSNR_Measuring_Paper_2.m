

measurements_of_PSNR=[]; 


folderPath = 'Affine-Pose-Graph-Optimisation/Cropped_Images/Sequence_1/'; 
filePattern = fullfile(folderPath, '*.png');
imageFiles = dir(filePattern);




for k=1:length(imageFiles)

%getting the image results from paper 2 

%note:paper_2_seq_1_result image directory is pulling the mosaic photo,
%customize this to your directory

paper_2_seq_1_result=imread("Paper_Results/Paper_2/Sequence_1.png"); 


%note:sample_raw image directory is pulling the cropped sample photos photo,
%customize this to your directory



%getting a cropped picture
base_file_name=imageFiles(k).name;
full_file_name=fullfile(imageFiles(k).folder,base_file_name); 

sample_raw=imread(full_file_name); 




%how can we get a measure? We'll im going to do an arbitrary square size:
%whats the size of the mosaic: 

%we need to downsize the cropped image, to be able to fit insize, but what
%size should we chose? I'm going to say to chose it to be 60 x 70 

cropped_sample=double(imresize(sample_raw,[60,70])); 
 
% figure(1); 
% imshow(paper_2_seq_1_result); 
% 
% figure(2); 
% imshow(uint8(cropped_sample)); 

 
%we are going to be looping through the image

%doing pixel by pixel, counting, all the way up

difference_x=size(paper_2_seq_1_result,1)-size(cropped_sample,1); 
difference_y=size(paper_2_seq_1_result,2)-size(cropped_sample,2); 
%wanna save this value outside the loop, only change if there is a smaller
%number_inside


PSNR_max_recorded= 0;
optimum_psnr_starting_coordinate=[]; 



for a=1:difference_x-1 
    for b=1:difference_y-1

        sample_from_mosaic=double(paper_2_seq_1_result(a:a+size(cropped_sample,1)-1,b:b+size(cropped_sample,2)-1,:));

        %calculating the difference in intensities:
        
        difference_reds=sample_from_mosaic(:,:,1)-cropped_sample(:,:,1); 
        difference_greens=sample_from_mosaic(:,:,2)-cropped_sample(:,:,2); 
        difference_blues=sample_from_mosaic(:,:,3)-cropped_sample(:,:,3); 

        %calculating net differences squared of differences 
        net_amplitude=sum(difference_reds.^2 + difference_greens.^2 + difference_blues.^2,"all");

        mean_squared_error=net_amplitude/(60*70); 

        %PSNR=20*log_10(Max_Value/sqrt(MSE)). For our case, the max bit
        %value is 255

        PSNR_measurment= 20*log10(255/sqrt(mean_squared_error)); 
        

        if PSNR_measurment > PSNR_max_recorded
            PSNR_max_recorded=PSNR_measurment;
            optimum_psnr_starting_coordinate=[a,b];
            
        end 



    end 

end 


%at this point, we append the PSNR to our list: 

measurements_of_PSNR=cat(2,measurements_of_PSNR,PSNR_max_recorded); 


end 


disp("Final_Average PSNR from sequence: " + num2str(mean(measurements_of_PSNR))); 