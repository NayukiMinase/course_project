%Name: Li Weiming
%Student_ID: 524370910279

function splitData(Filename)
    crime_data=readtable(Filename);
    crime_data_2023=crime_data(crime_data.Year==2023,:);
    crime_data_2024=crime_data(crime_data.Year==2024,:);
    %These are used to read lines whose Year are 2023/2024.
    writetable(crime_data_2023,'Crimes_2023.csv');
    writetable(crime_data_2024,'Crimes_2024.csv');
end