REPORT  zah_ex_vorlage.

*
CLASS lcl_vehicle DEFINITION.
ENDCLASS.                    "lcl_vehicle

*
CLASS lcl_truck DEFINITION INHERITING FROM lcl_vehicle .
  PUBLIC SECTION.
  DATA: max_load TYPE I VALUE 1000.
ENDCLASS.                    "lcl_truck

*
CLASS lcl_bus DEFINITION INHERITING FROM lcl_vehicle .
  PUBLIC SECTION.
  DATA: max_pass TYPE I VALUE 50.
ENDCLASS.                    "lcl_bus

*
START-OF-SELECTION.
DATA:
      gt_vehicles TYPE TABLE OF REF TO lcl_vehicle,
      gr_vehicle  TYPE REF TO lcl_vehicle,
      gr_truck    TYPE REF TO lcl_truck,
      gr_bus      TYPE REF TO lcl_bus.

CREATE OBJECT: gr_truck, gr_bus.

APPEND: gr_truck TO gt_vehicles, gr_bus TO gt_vehicles.



*************
* The internal table now contains a bus and a truck.
* Within a loop, print the special attributes of these two vehicles.
* Make sure your coding is safe - use the object oriented exception
* concept.
* In order to do this, you must find out the name of the exception
* that is raised when the required downcast fails. The simplest way is
* to let the report run once and analyze the error report.
*
* Optional task: if an error occurs, issue a message, using method
* get_text( ) of the caught exception.

* Die itab enth lt jetzt einen Bus und einen LKW. Geben sie in
* einer Schleife  ber die itab die speziellen Attribute von Bus und
* LKW aus.
* Achten Sie auf eine sichere Programmierung - verwenden
* Sie hierzu das objektorientierte Ausnahmekonzept. (Hierzu m ssen
* Sie herausfinden, wie die Ausnahme hei t, die Sie abfangen m ssen.
* Am einfachsten: Lassen Sie die Schleife einmal laufen und untersuchen
* Sie den resultierenden Dump!)
*
* Optional: Falls ein Cast-Error vorliegt, geben Sie eine Fehlermeldung
* aus, indem Sie die Methode get_text() des abgefangenen Fehlerobjektes
* aufrufen.
