
  
    
        create or replace table `cdebite_bronze`.`bronze_dev`.`metadata`
      
      
    using delta
  
      
      
      
      
      
      
      
      
      as
      select '0.26.1' as dbt_pkg_version
  