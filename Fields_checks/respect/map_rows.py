import io
p = '/Users/tomloughran/C2A2-Formal/prs-formal-links/prs_formal_links_map.txt'
s = io.open(p, encoding='utf-8').read()
assert 'ST7 |' not in s and 'LO15 |' not in s and 'B26 |' not in s

stump = """ST7 | axiom | Whoever is united with God loves every person: love of others flows from union with God (Tom, 2026-12-18). | 10 19 |
ST8 | axiom | Wholehearted love of God is union with God (Tom, 2026-12-18). | |
ST9 | axiom | God is wholehearted, at every time (Tom, 2026-12-18). | |
ST10 | axiom | Two who both flourish, once each has told the other all that matters, are united (Tom's statement, 2026-12-18; not sourced to Stump). | |
the_flourishing_love_everyone | theorem | Whoever flourishes loves every person. | 10 19 |
union_is_wholehearted_love_of_God | theorem | To flourish is to be whole and to love God. | |
"""
a = "what_flourishing_takes | theorem | Flourishing takes wholeheartedness, the person's own desire, and knowledge of God as a \"you\" in both directions. | 19 29 50 |\n"
assert s.count(a) == 1
s = s.replace(a, a + stump)

lo = """honors, will_consider, will_act | definition | Respect for another's position on a question, willingness to think it through together, willingness to act together: three different things (Tom, 2026-12-18). | |
LO15 | axiom | To respect is to be willing to consider together, not necessarily to act together (Tom, 2026-12-18). | |
exchange_full | definition | Full exchange on which of two traditions is preferable: the group is fully informed, and no further exchange on any open course would change the outcome (Tom, 2026-12-18, from his informed-desire paper). | |
full_thus_far | definition | The candidate: an exchange not overturned by anything up to now, "thought to be full, thus far known". | |
a_full_exchange_with_a_verdict_is_a_won_wager | theorem | A full exchange with a verdict is the same as being fully informed now with the wager true: the two accounts of "fully informed" meet. | |
a_full_exchange_stays_full | theorem | A full exchange is still full at every later fully informed time. | |
a_later_contrary_judgment_shows_it_was_not_full | theorem | A later contrary judgment shows the earlier exchange was not full. | |
"""
b = "@arkanihamed\n"
assert s.count(b) == 1
s = s.replace(b, lo + b)

br = "B26 | bridge | Stump + Loughran: two persons united in Stump's sense each respect the other's position on every question (Tom, 2026-12-18; was Stump ST11). | |\n"
c = "B13 | bridge | Stump + Loughran: the two kinds of time keep their order. | |\n"
assert s.count(c) == 1
s = s.replace(c, c + br)
io.open(p, 'w', encoding='utf-8').write(s)
print('rows added')
