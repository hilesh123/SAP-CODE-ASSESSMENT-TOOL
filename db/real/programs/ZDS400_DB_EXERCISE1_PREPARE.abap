REPORT ZDS400_EXERCISE1 .
parameters: test(1) default 'X'.


***********GENERATE EXERCISE DATA for 8 different Query types in
***********exercise 1, report runs about 5 minutes

data: begin of lnames occurs 0,
        lname(40),
      end of lnames,

      begin of fnames occurs 0,
        fname(40),
      end of fnames,

      begin of cities occurs 0,
        city(20),
      end of cities,

      begin of city_codes occurs 0,
        city_code(10),
      end of city_codes,

      begin of streets occurs 0,
        street(40),
      end of streets,

      gt_zds400_tab1 like zds400_tab1 occurs 0 with header line,

      street_lines like sy-tabix,
      tmp_street_index like sy-tabix value 1,
      sytabix_city like sy-tabix,
      time1 like sy-uzeit. "time measurement


start-of-selection.


  perform fill_values.



*---------------------------------------------------------------------*
*       FORM fill_values                                              *
*---------------------------------------------------------------------*
*       ........                                                      *
*---------------------------------------------------------------------*
form fill_values.


  lnames-lname = 'ARMLEUCHTER'. append lnames.
  lnames-lname = 'BAUER'. append lnames.
  lnames-lname = 'CAESAR'. append lnames.
  lnames-lname = 'DUERRENMATT'. append lnames.
  lnames-lname = 'EIERMANN'. append lnames.
  lnames-lname = 'FRIEDBURG'. append lnames.
  lnames-lname = 'GROSSSPUR'. append lnames.
  lnames-lname = 'HANSER'. append lnames.
  lnames-lname = 'IGITTIGITT'. append lnames.
  lnames-lname = 'JAVAHACKER'. append lnames.
  lnames-lname = 'KAKERLAKE'. append lnames.
  lnames-lname = 'LAUSCHER'. append lnames.
  lnames-lname = 'MEIER'. append lnames.
  lnames-lname = 'NIXGUT'. append lnames.
  lnames-lname = 'OHNEMUS'. append lnames.
  lnames-lname = 'PROTZER'. append lnames.
  lnames-lname = 'QUAELGEIST'. append lnames.
  lnames-lname = 'RANANDENCODE'. append lnames.
  lnames-lname = 'SCHLIMMFINGER'. append lnames.
  lnames-lname = 'TRAUDICHDOCH'. append lnames.
  lnames-lname = 'URGESTEIN'. append lnames.
  lnames-lname = 'VOLLKORNSOCKE'. append lnames.
  lnames-lname = 'WURSTMACHER'. append lnames.
  lnames-lname = 'XAVER'. append lnames.
  lnames-lname = 'YPSWURST'. append lnames.
  lnames-lname = 'ZIMPERLICH'. append lnames.


  fnames-fname = 'ANTON'. append fnames.
  fnames-fname = 'ALBERT'. append fnames.
  fnames-fname = 'ARTUR'. append fnames.
  fnames-fname = 'ARNLOD'. append fnames.
  fnames-fname = 'ANNA'. append fnames.
  fnames-fname = 'ANNEFRIED'. append fnames.
  fnames-fname = 'ANETTE'. append fnames.
  fnames-fname = 'ANNETTE'. append fnames.
  fnames-fname = 'BERTA'. append fnames.
  fnames-fname = 'BRUNHILDE'. append fnames.
  fnames-fname = 'BRUNO'. append fnames.
  fnames-fname = 'CAESAR'. append fnames.
  fnames-fname = 'CHRISTOPH'. append fnames.
  fnames-fname = 'CHRISTIAN'. append fnames.
  fnames-fname = 'CLAUS'. append fnames.
  fnames-fname = 'DORIS'. append fnames.
  fnames-fname = 'DORLE'. append fnames.
  fnames-fname = 'DANIEL'. append fnames.
  fnames-fname = 'DANIELA'. append fnames.
  fnames-fname = 'EMIL'. append fnames.
  fnames-fname = 'ERIKA'. append fnames.
  fnames-fname = 'EDWIN'. append fnames.
  fnames-fname = 'FRIEDER'. append fnames.
  fnames-fname = 'FRANZ'. append fnames.
  fnames-fname = 'FAULI'. append fnames.
  fnames-fname = 'FRANZISKA'. append fnames.
  fnames-fname = 'GEROLD'. append fnames.
  fnames-fname = 'GERNOLD'. append fnames.
  fnames-fname = 'GUTFRIED'. append fnames.
  fnames-fname = 'HANS'. append fnames.
  fnames-fname = 'HILDEGARD'. append fnames.
  fnames-fname = 'HERTA'. append fnames.
  fnames-fname = 'HUNOLD'. append fnames.
  fnames-fname = 'INGRID'. append fnames.
  fnames-fname = 'INGOLF'. append fnames.
  fnames-fname = 'JAN'. append fnames.
  fnames-fname = 'JOE'. append fnames.
  fnames-fname = 'JOHN'. append fnames.
  fnames-fname = 'KAI'. append fnames.
  fnames-fname = 'KARL'. append fnames.
  fnames-fname = 'KONRAD'. append fnames.
  fnames-fname = 'KURT'. append fnames.
  fnames-fname = 'LILA'. append fnames.
  fnames-fname = 'LOLA'. append fnames.
  fnames-fname = 'LEILA'. append fnames.
  fnames-fname = 'MARGOT'. append fnames.
  fnames-fname = 'MANFRED'. append fnames.
  fnames-fname = 'MANNI'. append fnames.
  fnames-fname = 'NORBERT'. append fnames.
  fnames-fname = 'NORA'. append fnames.
  fnames-fname = 'NINA'. append fnames.
  fnames-fname = 'NENA'. append fnames.
  fnames-fname = 'OTTO'. append fnames.
  fnames-fname = 'OLAF'. append fnames.
  fnames-fname = 'OTFRIED'. append fnames.
  fnames-fname = 'OLGA'. append fnames.
  fnames-fname = 'PAUL'. append fnames.
  fnames-fname = 'PAULA'. append fnames.
  fnames-fname = 'PAULINE'. append fnames.
  fnames-fname = 'QUASI'. append fnames.
  fnames-fname = 'RICHARD'. append fnames.
  fnames-fname = 'RALF'. append fnames.
  fnames-fname = 'ROLF'. append fnames.
  fnames-fname = 'RANDY'. append fnames.
  fnames-fname = 'RANDOLF'. append fnames.
  fnames-fname = 'STELLA'. append fnames.
  fnames-fname = 'SABINE'. append fnames.
  fnames-fname = 'SUSE'. append fnames.
  fnames-fname = 'SUSANNE'. append fnames.
  fnames-fname = 'SIGFRIED'. append fnames.
  fnames-fname = 'SAMUEL'. append fnames.
  fnames-fname = 'SIGRID'. append fnames.
  fnames-fname = 'TEO'. append fnames.
  fnames-fname = 'THEOBALD'. append fnames.
  fnames-fname = 'TINA'. append fnames.
  fnames-fname = 'ULF'. append fnames.
  fnames-fname = 'ULRICH'. append fnames.
  fnames-fname = 'ULRICKE'. append fnames.
  fnames-fname = 'UNDOLF'. append fnames.
  fnames-fname = 'URS'. append fnames.
  fnames-fname = 'VANNI'. append fnames.
  fnames-fname = 'VRENI'. append fnames.
  fnames-fname = 'WALTER'. append fnames.
  fnames-fname = 'WALTRAUD'. append fnames.
  fnames-fname = 'WOLF'. append fnames.
  fnames-fname = 'WENDY'. append fnames.
  fnames-fname = 'WULF'. append fnames.
  fnames-fname = 'XAVER'. append fnames.
  fnames-fname = 'YPSI'. append fnames.
  fnames-fname = 'ZANDER'. append fnames.


  cities-city = 'AUGSBURG'. append cities.
  cities-city = 'BERLIN'. append cities.
  cities-city = 'CELLE'. append cities.
  cities-city = 'DORTMUND'. append cities.
  cities-city = 'ESSEN'. append cities.
  cities-city = 'FREIBURG'. append cities.
  cities-city = 'GARMISCH'. append cities.
  cities-city = 'HANOVER'. append cities.
  cities-city = 'IHRINGEN'. append cities.
  cities-city = 'JENA'. append cities.
  cities-city = 'KONSTANZ'. append cities.
  cities-city = 'LINDAU'. append cities.
  cities-city = 'MAINZ'. append cities.
  cities-city = 'OLDENBURG'. append cities.
  cities-city = 'PASSAU'. append cities.
  cities-city = 'REGENSBURG'. append cities.
  cities-city = 'STUTTGART'. append cities.
  cities-city = 'TODNAU'. append cities.
  cities-city = 'ULM'. append cities.
  cities-city = 'VOLKSBURG'. append cities.
  cities-city = 'WORMS'. append cities.
  cities-city = 'ZINZEL'. append cities.


  loop at cities.
    city_codes-city_code = sy-tabix. append city_codes.
  endloop.



  loop at fnames.
    streets-street = fnames-fname.
    concatenate streets-street '-STRASSE' into streets-street.
    append streets.
  endloop.
  describe table streets lines street_lines.



  loop at fnames.
    loop at lnames.
      loop at cities.
        sytabix_city = sy-tabix.
        gt_zds400_tab1-lname = lnames-lname.
        gt_zds400_tab1-fname = fnames-fname.
        gt_zds400_tab1-city = cities-city.
        read table city_codes index sytabix_city.
        gt_zds400_tab1-city_code = city_codes-city_code.

        read table streets index tmp_street_index.
        tmp_street_index = tmp_street_index + 1.
        if tmp_street_index > street_lines.
          tmp_street_index = 1.
        endif.
        gt_zds400_tab1-street = streets-street.
        gt_zds400_tab1-phone = '0049-6227-70000000'.
        gt_zds400_tab1-mail = 'SOMEONE@SOMEWHERE.SOMEDOMAIN'.
        append gt_zds400_tab1.
      endloop.
    endloop.
  endloop.


  if test = 'X'.
    write: / 'Following rows would be inserted:'.
    write: / '*********************************'.

   loop at gt_zds400_tab1.
    write: / sy-tabix, gt_zds400_tab1-fname(10),
                       gt_zds400_tab1-lname(15),
                       gt_zds400_tab1-city_code(10),
                       gt_zds400_tab1-city(10),
                       gt_zds400_tab1-street(15).
    endloop.

  else.
    get time. time1 = sy-uzeit.

    insert zds400_tab1 from table gt_zds400_tab1
        accepting duplicate keys.
    "write: / sy-dbcnt, 'rows inserted'.

    "now insert the row which is in all selects in the exercise

    gt_zds400_tab1-lname = 'MEIER'.
    gt_zds400_tab1-fname = 'FRIEDER'.
    gt_zds400_tab1-city = 'KOELN'.
    gt_zds400_tab1-street = 'TURNVATERJAHNSTRASSE'.
    gt_zds400_tab1-city_code = '100'.
    insert zds400_tab1 from gt_zds400_tab1.
    "write: / sy-dbcnt, 'row(s) inserted'.


    commit work.

    if sy-dbsys(3) = 'ORA'.
      exec sql.
        analyze table ZDS400_TAB1 compute statistics
      endexec.
    endif.


    get time. time1 = sy-uzeit - time1.
    "write: / 'Ellpase time to prepare table ZDS400_TAB1:', time1.

  endif.




  gt_zds400_tab1-lname = 'MEIER'.
  gt_zds400_tab1-fname = 'FRIEDER'.
  gt_zds400_tab1-city = 'KOELN'.
  gt_zds400_tab1-street = 'TURNVATERJAHNSTRASSE'.
  gt_zds400_tab1-city_code = '100'.
  insert zds400_tab1 from gt_zds400_tab1.
  "write: / sy-dbcnt, 'row(s) inserted'.
  commit work.







endform.
