REPORT Y_BITWISW_OPERATER.

data: A type X value '18',
      B type X value '24',
      res_and type X,
      res_or type X,
      res_Xor type X,
      res_not type X.

res_and = A bit-and B.
write: / 'A bit-and B =',res_and.

res_or = A bit-or B.
write: /'A bit-or B =',res_or.

res_Xor = A bit-or B.
write: /'A bit-Xor  B =',res_Xor.

res_not = bit-not B.
write: /'bit-not a =', res_not.

res_not = bit-not A.
write: /'bit-not b=', res_not.
