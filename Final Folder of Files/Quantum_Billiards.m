function [k_effective_mean,time_to_calculate]=Quantum_Billiards(starting_count,number_of_generations,side_length)
%% 

neuts=starting_count; %this we can modify the counts
l=side_length; %meters
neutron_position=rand(2,neuts)*l-l/2; %Total Dimension
%recording the median of  cross_sections and energies for the different
%events; my total will just be the sum of fission, capture, and inelastic
%scattering; 
mid_Fis_Cross=7.23855;
mid_Scat_Cross=12.150;
mid_Cap_Cross=12.9647;
atomic_density=(1.91e7/235.0493)*6.02e23; %atoms/m3
total_cross= mid_Fis_Cross+mid_Scat_Cross+mid_Cap_Cross; %currently in barns/atom, but we should have this set
%to cm^2 so multiply by 10^-28  
m2_cross=total_cross*(1e-28);%m2/atom
cross_section_proper=m2_cross*atomic_density; %1/m
%record the number of columns to get the number of neutrons 
count_neutrons=zeros(1,4);
k_effective=zeros(1,4);
adding_neut=0;
losing_neut=0;

tic 
for generation=1:number_of_generations
    %clear new_neutron_position and new_position_index
    new_neutron_position=[];
    new_neutron_index=1;
    for old_neutron=1:size(neutron_position,2)
        %settup of randnom direction that the electron will go; the x
        %position (x_pos)
    %will be a value from -1 to 1. The magnitude of the y-value will be
    % 1-x^2, either going poisitve or negative. Add x_pos*mean_distance an y_pos*mean_distance to the
    % respective x and y components of each neutron
    mean_length=(-1/cross_section_proper)*log(abs(rand(1)));
    angle=rand(1)*2*pi;
    x_pos=cos(angle);
    y_pos=sin(angle);
    
        neutron_position(1,old_neutron)= neutron_position(1,old_neutron)+ x_pos*mean_length;
        neutron_position(2,old_neutron)= neutron_position(2,old_neutron)+ y_pos*mean_length;
        
        %terminate the number of neutrons if goes outside our region
        if abs(neutron_position(1,old_neutron))>=l/2 || abs(neutron_position(2,old_neutron))>=l/2
            losing_neut=losing_neut+1;
        else 
     
                %now running the probability check, whether or not fussion, scattering, or capture.  
            probability=rand(1)*total_cross;
            %now setting up the case scenarios for the fussion, scattering, and
            %capture
            
            %Line For Capture
            if 0<=probability<=mid_Cap_Cross/total_cross
                losing_neut=losing_neut+1;
            %undergoing scattering
            elseif  probability <= (mid_Cap_Cross+mid_Scat_Cross)/total_cross
                new_neutron_position(:,new_neutron_index)=neutron_position(:,old_neutron);
                new_neutron_index=new_neutron_index+1;
            %undergoing fussion
            else 
                check=rand(1);
                if check <.5 % add two neutrons, terminate original
                    put_on_2rows=ones(2,2).*neutron_position(:,old_neutron);
                    new_neutron_position=cat(2,put_on_2rows,new_neutron_position);
                    new_neutron_index=new_neutron_index+2;
                    adding_neut=adding_neut+2;
                    losing_neut=losing_neut+1;
                else %adding three nuetrons, terminate original
                    put_on_3rows=ones(2,3).*neutron_position(:,old_neutron);
                    new_neutron_position=cat(2,put_on_3rows,new_neutron_position);
                    new_neutron_index=new_neutron_index+3;
                    adding_neut=adding_neut+3;
                    losing_neut=losing_neut+1;
                end
               
            end
            
            
            end 
    end 
    
    
    count_neutrons(generation)=size(neutron_position,2);
    k_effective(generation)=adding_neut/losing_neut;
    %resetting adding and losing neutron counts, and assign the values in new_neutron_position_to be neutron_position 
    adding_neut=0;
    losing_neut=0;
    neutron_position=new_neutron_position;
end 
time_to_calculate=toc;
k_effective_mean=mean(k_effective);

end