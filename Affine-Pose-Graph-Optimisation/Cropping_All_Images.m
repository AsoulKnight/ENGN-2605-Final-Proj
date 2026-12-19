%cropping all of the images:
load("spec_for_crop_size.mat"); 

%spec size for all rectangles will instead be x=y=79, w=h=320
spec_size_for_all_rectangles=[79,79,319,319];
%first step, get a path for the photo: 

image_folder="data/fetoscopic data/sequence 3/images/"; 

files=dir(fullfile(image_folder,"*.png"));


%looping through the images

for i=1:numel(files)
    sample_path=fullfile(files(i).folder,files(i).name); 
    sample_image=imread(sample_path); 

    %doing the cropping from this step
    sample_cropped_imaged=imcrop(sample_image,spec_size_for_all_rectangles); 
    
    %now saving it under cropped_images
    
    

    folder_to_send_to="Cropped_Images/Sequence_3/";
    name_to_use="Sample_" + num2str(i)+".png";
    final_path=fullfile(folder_to_send_to,name_to_use); 
    imwrite(sample_cropped_imaged,final_path)

    


end 