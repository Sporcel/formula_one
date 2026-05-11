SELECT *
FROM {{ ref('base__races') }}
WHERE TIME IS NULL
   OR TRIM(TIME) IN (
      '',
      '\\N',
      '\N',
      'NULL',
      'null',
      'N/A',
      'NA',
      'None',
      'none'
   )