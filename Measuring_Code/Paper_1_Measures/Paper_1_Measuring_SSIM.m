


%make a bank of average PSNR values: 
average_SSIM_bank=[];


%initialize the index outside for the sample images
first_index_reference=1; 

second_index_reference=6; 
%Doing it for paper 1 now


%note: sample image directory is pulling the cropped sample photos,
%customize this to your directory


sample_imagedirectory = dir(fullfile('Affine-Pose-Graph-Optimisation', ...
    'Cropped_Images', 'Sequence_3', '*.*'));
sample_imageFiles = sample_imagedirectory(~[sample_imagedirectory.isdir]);


%note: mosaic image directory is pulling the mosaic photos,
%customize this to your directory


mosaic_imageDirectory=dir(fullfile('Paper_Results',"Paper_1",...
    "updated_images", "composition_sq3re", "*.*")); 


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
    SSIM_score_ref_1=ssim(rescaled_mosaic,reference_1_raw); 
    SSIM_score_ref_2=ssim(rescaled_mosaic,reference_2_raw); 

    %average them 
    average_SSIM=(SSIM_score_ref_2 + SSIM_score_ref_1)/2; 
    %store the average 
    average_SSIM_bank=cat(2,average_SSIM_bank,average_SSIM); 
    %change the index now: 

    first_index_reference=second_index_reference; 

    second_index_reference=second_index_reference+6; 
end 



%find the average PSNR here:

final_ssim_of_sequence_average=mean(average_SSIM_bank); 

disp("The final average SSIM of Sequence: " + num2str(final_ssim_of_sequence_average)); 