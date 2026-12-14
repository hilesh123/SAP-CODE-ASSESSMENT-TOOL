REPORT Y_STRINGS.

data text type string value '12A45'.

if text cn '0123456789'.
write: 'contains non-numeric charters'.
endif.
