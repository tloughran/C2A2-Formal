import io, sys
R = '/Users/tomloughran/C2A2-Formal/'
S = R + 'Fields_checks/respect/'
def rd(p):
    return io.open(p, encoding='utf-8').read()
def wr(p, s):
    io.open(p, 'w', encoding='utf-8').write(s)

lo = rd(R + 'Loughran.thy')
sec = rd(S + 'loughran_section.txt').replace('Was Stump ST12 for an hour; moved here on his ruling.', 'Was Stump ST12; moved here on his ruling.')
assert lo.rstrip().endswith('end') and 'LO15' not in lo
body = lo.rstrip()[:-3].rstrip('\n')
wr(R + 'Loughran.thy', body + '\n\n' + sec.rstrip('\n') + '\n\nend\n')

stp = rd(R + 'Stump.thy')
a = stp.index('section \\<open>Union among those who flourish; respect')
b = stp.index('section \\<open>The defense, as a hypothesis')
stp = stp[:a] + rd(S + 'stump_section.txt').rstrip('\n') + '\n\n' + stp[b:]
old = """ST9: God is wholehearted.  ST10 to ST12 (own section): two who flourish
  and have fully exchanged are united; union brings respect for the other's
  position on every matter, not agreement; respect is willingness to consider
  together, not to act together.  ST10 to ST12 are Tom's statement, not
  sourced to Stump.  Since ST9 every check uses at least two persons."""
new = """ST9: God is wholehearted.  ST10 (own section): two who flourish and have
  fully exchanged are united; Tom's statement, not sourced to Stump.  ST11
  and ST12 (respect) were moved to Loughran.thy the same day, on his ruling.
  Since ST9 every check uses at least two persons."""
assert stp.count(old) == 1
stp = stp.replace(old, new)
for w in ('honors', 'will_consider', 'will_act', 'affirms', 'agree_on', 'typedecl matter'):
    assert (w + ' ') not in stp.replace('affirms, honors,', '').replace('will_consider and will_act', ''), w
wr(R + 'Stump.thy', stp)

ig = rd(R + 'C2A2_Integration_Stump.thy')
assert ig.rstrip().endswith('end') and 'B26' not in ig
old = "  B13 the match between the two kinds of time keeps their order.\\<close>"
assert ig.count(old) == 1
ig = ig.replace(old, "  B13 the match between the two kinds of time keeps their order.\n  B26 (Tom, 2026-12-18) union gives mutual respect; own section, last.\\<close>")
body = ig.rstrip()[:-3].rstrip('\n')
wr(R + 'C2A2_Integration_Stump.thy', body + '\n\n' + rd(S + 'integration_section.txt').rstrip('\n') + '\n\nend\n')
print('spliced')
