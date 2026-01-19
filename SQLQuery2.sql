

select Vehicle_Display_Name, numdoors from VehicleDetails


SELECT 
Vehicle_Display_Name,
    NumDoors,
    CASE 
    WHEN NumDoors = 1 THEN 'one seats'
        WHEN NumDoors = 2 THEN 'two seats'
        WHEN NumDoors = 3 THEN 'three seats'
        WHEN NumDoors = 4 THEN 'four seats'
        WHEN NumDoors = 5 THEN 'five seats'
        ELSE NULL
    END AS NumberOfSeats
FROM VehicleDetails;



select * from(
select Vehicle_Display_Name, Year, age = year(GETDATE()) - VehicleDetails.Year from VehicleDetails
)R1
where age between 15 and 25