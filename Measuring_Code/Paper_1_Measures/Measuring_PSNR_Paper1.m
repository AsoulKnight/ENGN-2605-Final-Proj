


%make a bank of average PSNR values: 
average_PSNR_bank=[];


%initialize the index outside for the sample images
first_index_reference=1; 

second_index_reference=6; 
%Doing it for paper 1 now





sample_imagedirectory = dir(fullfile('Affine-Pose-Graph-Optimisation', ...
    'Cropped_Images', 'Sequence_1', '*.*'));
sample_imageFiles = sample_imagedirectory(~[sample_imagedirectory.isdir]);


mosaic_imageDirectory=dir(fullfile('Paper_Results',"Paper_1",...
    "updated_images", "composition_sq1re", "*.*")); 


mosaic_imageFiles=mosaic_imageDirectory(~[mosaic_imageDirectory.isdir]); 

%looping through every image:
for i=1:numel(mosaic_imageFiles)
%choose a mosaic image: 
    
    mosaic_sample_path=fullfile(mosaic_imageFiles(i).folder, mosaic_imageFiles(i).name);

    sample_mosaic=imread(mosaic_sample_path); 

    %for the first image, it's selected by the first and 6th image, and
    %then 12th, etc. how do we get these images? 

    %just starting with the first and 6th 


    reference_1_location=fullfile(sample_imageFiles(first_index_reference).folder,sample_imageFiles(first_index_reference).name);

    reference_2_location=fullfile(sample_imageFiles(second_index_reference).folder,sample_imageFiles(second_index_reference).name);

    reference_1_raw=imread(reference_1_location); 
    reference_2_raw=imread(reference_2_location); 

    %rescaling the mosaic

    rescaled_mosaic=imresize(sample_mosaic,[size(reference_2_raw,[1,2])]);

%evaluate PSNR between the mosaic and each one of these references 
    PSNR_score_ref_1=psnr(rescaled_mosaic,reference_1_raw); 
    PSNR_score_ref_2=psnr(rescaled_mosaic,reference_2_raw); 

    %average them 
    average_PSNR=(PSNR_score_ref_2 + PSNR_score_ref_1)/2; 
    %store the average 
    average_PSNR_bank=cat(2,average_PSNR_bank,average_PSNR); 
    %change the index now: 

    first_index_reference=second_index_reference; 

    second_index_reference=second_index_reference+6; 
end 



%find the average PSNR here:

final_psnr_of_sequence_average=mean(average_PSNR_bank); 

disp("The final average PSNR of Sequence: " + num2str(final_psnr_of_sequence_average)); 