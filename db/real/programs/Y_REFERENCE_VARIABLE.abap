REPORT Y_REFERENCE_VARIABLE.

data ref_prise type i value 10.
data ref_uprise type REF TO i.

ref_uprise = REF #( ref_prise ).
write: /'original value:',ref_prise.

ref_uprise->* = 20.
write: /'changed through reference:',ref_prise.
