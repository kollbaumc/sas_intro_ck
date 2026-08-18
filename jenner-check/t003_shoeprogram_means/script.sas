/*Accesses the table class in the sashelp library*/
DATA myclass;
	set sashelp.class;
run;

/*Prints out the data table*/
proc print data=myclass;
run;

/*Accessing the shoes table -- substituted with a small inline sample matching
  the sashelp.shoes schema (Region Product Sales Returns), since sashelp.shoes
  is not present in this environment's sashelp library*/
data work.shoes;
	input Region $ Product $ Sales Returns;
	datalines;
Africa Boot 8000 500
Africa Sandal 4500 300
Asia Boot 12000 900
Asia Slipper 6200 400
Canada Boot 9800 620
Canada Slipper 5100 350
Europe Boot 3900 210
Europe Sandal 2600 180
Pacific Boot 7100 480
Pacific Slipper 3300 260
;
run;

data work.shoes;
    set work.shoes;
    NetSales=Sales-Returns;
run;

/*coming up with some stats from the table (maxdec rounds to two decimal places) mean netsales and 
sum net sales by region*/
proc means data=work.shoes mean sum maxdec=2;
 	var NetSales;
    class region;
run;
