
WITH source_data AS (
    SELECT * FROM {{ source('postgres', 'users') }}
),
/*
    Transformations
*/
fix_email AS(
    SELECT 
            user_id,
            REGEXP_REPLACE(
                REPLACE(
                SPLIT_PART(phone_number, 'x', 1),'(', ''),'[).]', '-'  ) as phone_number,
            SPLIT_PART(phone_number, 'x', 1) ,
            CONCAT(SPLIT_PART(email, '.', 1), SPLIT_PART(email, '.', 3)) as email
    FROM source_data
),
formatted AS (
    SELECT
            CAST(s.user_id as string) as user_id,
            CAST(full_name as string) as full_name,	
            CAST(f.email as string) as email,	
            CAST(f.phone_number as string) as phone_number,	
            CAST(city as string) as city,	
            CAST(signup_at as TIMESTAMP) as signup_at,	
            CAST(account_status as string) as account_status,	
            CAST(updated_at as TIMESTAMP) as updated_at
    FROM
        source_data as s
        Left join fix_email as f on s.user_id = f.user_id
)
SELECT * FROM formatted

