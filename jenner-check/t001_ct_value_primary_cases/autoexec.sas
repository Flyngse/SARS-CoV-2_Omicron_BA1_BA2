options obs=100; /* cap input rows for the captured run */
libname data ".";
data data.Primary_cases_stat;
  length vaccination_status_index $20 variant_index $20;
  call streaminit(7);
  do i=1 to 60;
    if mod(i,3)=0 then vaccination_status_index="Fully vaccinated";
    else if mod(i,3)=1 then vaccination_status_index="Not vaccinated";
    else vaccination_status_index="Booster vaccinated";
    if mod(i,2)=0 then variant_index="Omicron - BA.1"; else variant_index="Omicron - BA.2";
    ct_value_index = round(16 + 20*rand('uniform'),0.1);
    output;
  end;
  drop i;
run;
