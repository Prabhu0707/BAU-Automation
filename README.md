# Bau-wattmonk-tests


Prerequisite (What should you know to start)
•	Robot framework
•	Python basics
•	Minimal or no programming

Installation (local setup)
Latest Python ~3.9.6
Integrated Development Editor(IDE), any of the below
•	Eclipse
•	Pycharm
•	Visual Studio Code (VSC)

All the dependent libraries are under requirements.txt

Framework folder Structure
•	tests
	o	property_files
			stage.properties
			prod.properties
	o	utils
			property_file           #property file loader and reader methods
			api_utils                   #commonly used utility methods python based
			test_constants       #static test data	
	o	resources
			json		      #folder to keep json files 	
			•	json_data.json
			resourceFiles       #robot resource files
			•	headers.resource   #commonly used headers
			•	end_points   #all API end points
			•	resource_base      #common steps to be reused in scripts throughout
			•	assertions        #common assertions
•	results


Command to take all installed libraries to requirements.txt
	pip freeze > requirements.txt

Parallel execution command(just an example for reference)
	pabot --processes 5 --outputdir results -x junitresult.xml --include="wattmonk" .


Naming Conventions
	Suite Names: use the "lower_case_with_underscores".
	Test Steps: use the "Given/When/Then".
	Keyword Names: use the "Cap Words" style.
	Global General Variable Names: use the "${CapWords}".
	



