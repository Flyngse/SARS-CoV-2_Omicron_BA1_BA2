options obs=100; /* cap input rows for the captured run */
libname data ".";
data data.Analysis_daily_Muni;
  length variant_index $20;
  do house_number=1 to 20;
    C_KOM = 101 + mod(house_number,4);
    variant_index = ifc(mod(house_number,2)=0,"Omicron - BA.1","Omicron - BA.2");
    do time_from_index=1 to 3;
      count = 5 + mod(house_number*time_from_index,7);
      same_variant = (mod(house_number+time_from_index,3)>0)*100;
      variant_share_belowMedian = (mod(house_number,2)=0);
      variant_share_AboveMedian = 1-variant_share_belowMedian;
      incidence_AboveMedian = (C_KOM>102);
      incidence_BelowMedian = 1-incidence_AboveMedian;
      output;
    end;
  end;
run;
proc sort data=data.Analysis_daily_Muni; by variant_index; run;
