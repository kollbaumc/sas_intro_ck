/* pg1.np_species substituted with a small inline sample matching the National
   Park Service species-list schema (Species_ID/Category/Scientific_Name/
   Common_Names/Abundance/Conservation_Status), since pg1 points at a local
   EPG1V2 course-data path that isn't available here. */
data np_species;
	length Species_ID $10. Category $20. Scientific_Name $40. Common_Names $40.
	       Abundance $20. Conservation_Status $30.;
	input Species_ID $ Category $ Scientific_Name $ Common_Names $
	      Abundance $ Conservation_Status $;
	datalines;
YOSE-0001 Mammal Ursus_americanus American_Black_Bear Common None
YOSE-0002 Mammal Odocoileus_hemionus Mule_Deer Common None
YOSE-0003 Mammal Puma_concolor Mountain_Lion Rare Species_of_Concern
YOSE-0004 Mammal Canis_latrans Coyote Common None
YOSE-0005 Bird Aquila_chrysaetos Golden_Eagle Uncommon Species_of_Concern
YOSE-0006 Mammal Marmota_flaviventris Yellow-bellied_Marmot Common None
GRCA-0001 Mammal Ovis_canadensis Bighorn_Sheep Rare Species_of_Concern
GRCA-0002 Bird Corvus_corax Common_Raven Common None
;
run;

proc freq data=np_species;
	tables abundance conservation_status;
	where species_id like "YOSE%" and Category="Mammal";
run;


proc print data=np_species;
    var Species_ID Category Scientific_Name Common_Names;
    where Species_ID like "YOSE%" and
          Category="Mammal";
run;

%let ParkCode=YOSE;
%let SpeciesCat=Mammal;

proc freq data=np_species;
    tables Abundance Conservation_Status;
    where Species_ID like "&ParkCode%" and
          Category="&SpeciesCat";
run;

proc print data=np_species;
    var Species_ID Category Scientific_Name Common_Names;
    where Species_ID like "&ParkCode%" and
          Category="&SpeciesCat";
run;
