Select pipe_name,
   start_at,
   CASE
      when rows_in <= 0 OR rows_out < 0 THEN NULL
      else round(rows_out::numeric / rows_in::numeric, 4) End as throughput_ratio
From data_pipes
order by pipe_name asc, start_at asc
limit 200
