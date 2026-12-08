options obs=100; /* cap input rows for the captured run */
libname data ".";
data data.Analysis_daily_BIG;
  length variant_index $20;
  do v=1 to 2;
    variant_index = ifc(v=1,"Omicron - BA.1","Omicron - BA.2");
    do house_number=1 to 6;
      do time_from_index=0 to 6;
        ever_test_pos_100 = 100*(mod(house_number*3 + time_from_index*v + v, 4) < 1 + (time_from_index>1));
        output;
      end;
    end;
  end;
  drop v;
run;
