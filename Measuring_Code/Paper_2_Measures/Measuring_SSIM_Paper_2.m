

measurements_of_SSIM=[]; 


%note:paper_2_seq_1_result image directory is pulling the mosaic photo,
%customize this to your directory

folderPath = 'Affine-Pose-Graph-Optimisation/Cropped_Images/Sequence_3/'; 
filePattern = fullfile(folderPath, '*.png');
imageFiles = dir(filePattern);




for k=1:length(imageFiles)

%getting the image results from paper 2 

fprintf('Iteration %d of %d\n', k, length(imageFiles));
paper_2_seq_1_result=(imread("Paper_Results/Paper_2/Sequence_3.png")); 


%note:sample_raw image directory is pulling the cropped sample photos photo,
%customize this to your directory

%getting a cropped picture   
base_file_name=imageFiles(k).name;
full_file_name=fullfile(imageFiles(k).folder,base_file_name); 

sample_raw=imread(full_file_name); 
%show the images 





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


SSIM_max_recorded= 0;
optimum_ssim_starting_coordinate=[]; 



for a=1:difference_x-1 
    for b=1:difference_y-1

        sample_from_mosaic=double(paper_2_seq_1_result(a:a+size(cropped_sample,1)-1,b:b+size(cropped_sample,2)-1,:));

        %calculating the SSIM:
        calculated_ssim=ssim(sample_from_mosaic,cropped_sample);
       
        %PSNR=20*log_10(Max_Value/sqrt(MSE)). For our case, the max bit
        %value is 255

        
        

        if calculated_ssim > SSIM_max_recorded
            SSIM_max_recorded=calculated_ssim;
            optimum_ssim_starting_coordinate=[a,b];
            
        end 



    end 

end 


%at this point, we append the PSNR to our list: 

measurements_of_SSIM=cat(2,measurements_of_SSIM,SSIM_max_recorded); 


end 


disp("Final_Average SSIM from sequence: " + num2str(mean(measurements_of_SSIM))); 