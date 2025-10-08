CREATE OR REPLACE TABLE `j4a-midterm-project.class_dw_lab.trips_clustered`
PARTITION BY DATE(pickup_datetime)
CLUSTER BY payment_type, vendor_id AS
SELECT 
  pickup_datetime,
  passenger_count,
  trip_distance,
  fare_amount,
  payment_type,
  vendor_id
FROM `j4a-midterm-project.class_dw_lab.trips_partitioned`;

