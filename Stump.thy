theory Stump
  imports Main
begin

text \<open>C2A2 v0.3 -- Eleonore Stump: love, union and the defeat of suffering.
  DRAFT by Claude, 2026-12-09/10.  LogiKEy style: plain HOL, axioms stated
  openly, nitpick for consistency and for countermodels.  Sources: the C2A2
  vault's Stump tradition wiki (PRS-05, PRS-18, PRS-34 to PRS-36) and the
  account of love and union in "Wandering in Darkness" (2010) and "Aquinas"
  (2003), which I have not re-read for this draft.  Every axiom is my reading
  of Stump, not her wording, and none has been checked with her.

  Scope.  Only the love-union-suffering core.  NOT formalized: hylomorphism,
  final causality in biology, tradition vitality, forgiveness, eternity.

  Tom's rulings, 2026-12-10.  (1) ST2 takes the sharper form: nobody can be
  close to a person divided against herself.  (2) Her DEFENSE of divine
  permission of suffering is a named hypothesis, not an axiom.  (3) The theory
  is DATED: love, closeness, knowledge and wholeheartedness are each as of a
  time, so that a person can be divided at one time and whole at a later one,
  "in response to an invitation to receive love".  Sufferings are not dated.

  Tom's ruling, 2026-12-18.  flourishes stays union with God alone; love of
  every other person flows from it (new axiom ST7) and is not a second part
  of flourishing.  ST7 gives LOVE of others, not union with them: by ST2
  nobody can be close to a divided person.  ST8 (same day): wholehearted
  love of God is union with God, so flourishing = being whole and loving God.
  ST9: God is wholehearted.  ST10 to ST12 (own section): two who flourish
  and have fully exchanged are united; union brings respect for the other's
  position on every matter, not agreement; respect is willingness to consider
  together, not to act together.  ST10 to ST12 are Tom's statement, not
  sourced to Stump.  Since ST9 every check uses at least two persons.\<close>

typedecl sp      \<comment> \<open>persons, divine and human\<close>
typedecl ill     \<comment> \<open>particular sufferings\<close>
typedecl stime   \<comment> \<open>times in a life, ordered by sle\<close>

consts
  God           :: "sp"
  sle           :: "stime \<Rightarrow> stime \<Rightarrow> bool"       \<comment> \<open>sle s r: r is s itself, or later\<close>
  wills_good    :: "stime \<Rightarrow> sp \<Rightarrow> sp \<Rightarrow> bool"    \<comment> \<open>at s, a desires the good of b\<close>
  desires_union :: "stime \<Rightarrow> sp \<Rightarrow> sp \<Rightarrow> bool"    \<comment> \<open>at s, a desires union with b\<close>
  close         :: "stime \<Rightarrow> sp \<Rightarrow> sp \<Rightarrow> bool"    \<comment> \<open>at s, a is close to b: shares what matters, is present to b\<close>
  knows2        :: "stime \<Rightarrow> sp \<Rightarrow> sp \<Rightarrow> bool"    \<comment> \<open>at s, a knows b second-personally, as a "you"\<close>
  integrated    :: "stime \<Rightarrow> sp \<Rightarrow> bool"          \<comment> \<open>at s, a is wholehearted: not divided against itself in will\<close>
  suffers       :: "sp \<Rightarrow> ill \<Rightarrow> bool"   \<comment> \<open>p undergoes x\<close>
  serves_union  :: "sp \<Rightarrow> ill \<Rightarrow> bool"   \<comment> \<open>x is, in p's circumstances, a means toward p's OWN union with God\<close>
  heart         :: "sp \<Rightarrow> ill \<Rightarrow> bool"   \<comment> \<open>x costs p a desire of the heart\<close>
  mournable     :: "sp \<Rightarrow> ill \<Rightarrow> bool"   \<comment> \<open>p's mourning over x is fitting\<close>

definition loves :: "stime \<Rightarrow> sp \<Rightarrow> sp \<Rightarrow> bool" where
  \<comment> \<open>Aquinas's two desires: for the good of the beloved, and for union with the beloved\<close>
  "loves s a b \<equiv> wills_good s a b \<and> desires_union s a b"

definition united :: "stime \<Rightarrow> sp \<Rightarrow> sp \<Rightarrow> bool" where
  "united s a b \<equiv> close s a b \<and> close s b a"

definition flourishes :: "stime \<Rightarrow> sp \<Rightarrow> bool" where
  "flourishes s p \<equiv> united s p God"

axiomatization where
  SO1: "sle s s" and
  SO2: "sle s r \<and> sle r w \<longrightarrow> sle s w" and
  ST1: "close s a b \<longrightarrow> knows2 s a b" and
       \<comment> \<open>No closeness without second-personal knowledge.\<close>
  ST2: "close s a b \<longrightarrow> integrated s b" and
       \<comment> \<open>Nobody can be close to a person divided against herself.\<close>
  ST3: "loves s God p" and
       \<comment> \<open>God loves every person at every time: the standing invitation.\<close>
  ST4: "united s p God \<longrightarrow> desires_union s p God" and
       \<comment> \<open>Union with God is not imposed: it needs the person's own desire for it.\<close>
  ST6: "suffers p x \<and> heart p x \<longrightarrow> mournable p x" and
       \<comment> \<open>The problem of mourning: what costs a desire of the heart is fitly mourned.\<close>
  ST7: "united s p God \<longrightarrow> loves s p q"
       \<comment> \<open>Whoever is united with God loves every person (Tom, 2026-12-18: union with
           God "entails love of other persons"; love of others FLOWS FROM union with
           God and is not a second part of flourishing; PRS-10, PRS-19).\<close> and
  ST8: "integrated s p \<and> loves s p God \<longrightarrow> united s p God"
       \<comment> \<open>Wholehearted love of God is union with God: God's love is never the missing
           part (ST3), so nothing but the person's own will stands in the way
           (Tom, 2026-12-18 13:56: God necessarily loves every person, so "union and
           loving come together"; being loved and union do not).  RULED yes 14:19.\<close> and
  ST9: "integrated s God"
       \<comment> \<open>God is wholehearted, at every time (Tom, 2026-12-18 14:19).\<close>

section \<open>Consistency (nitpick must find a model, or the build fails)\<close>

lemma True nitpick[satisfy, user_axioms, card sp = 2, card ill = 1, card stime = 1, expect = genuine] oops
lemma "\<exists>s p. p \<noteq> God \<and> flourishes s p"
  nitpick[satisfy, user_axioms, card sp = 2, card ill = 1, card stime = 1, expect = genuine] oops
lemma "\<exists>s p. p \<noteq> God \<and> \<not> flourishes s p"
  nitpick[satisfy, user_axioms, card sp = 2, card ill = 1, card stime = 1, expect = genuine] oops
lemma "\<exists>s r p. sle s r \<and> p \<noteq> God \<and> \<not> integrated s p \<and> loves s God p \<and> flourishes r p"
  \<comment> \<open>integration in response to an invitation is possible: divided and loved at one time, whole and united at a later one\<close>
  nitpick[satisfy, user_axioms, card sp = 2, card ill = 1, card stime = 2, expect = genuine] oops

section \<open>What follows\<close>

theorem God_seeks_union_with_all: "wills_good s God p \<and> desires_union s God p"
  using ST3 unfolding loves_def by blast

theorem what_flourishing_takes:
  "flourishes s p \<longrightarrow> integrated s p \<and> desires_union s p God \<and> knows2 s p God \<and> knows2 s God p"
  unfolding flourishes_def using ST1 ST2 ST4 unfolding united_def by blast

theorem union_needs_both_whole: "united s a b \<longrightarrow> integrated s a \<and> integrated s b"
  unfolding united_def using ST2 by blast

theorem not_even_God_is_close_to_the_divided:
  "\<not> integrated s p \<longrightarrow> \<not> close s God p \<and> loves s God p"
  using ST2 ST3 by blast

theorem divided_cannot_flourish: "\<not> integrated s p \<longrightarrow> \<not> flourishes s p"
  unfolding flourishes_def united_def using ST2 by blast

theorem unwilling_not_united: "\<not> desires_union s p God \<longrightarrow> \<not> flourishes s p"
  unfolding flourishes_def using ST4 by blast

text \<open>Love of others flows from union with God (ST7; Tom, 2026-12-18).
  flourishes stays defined as union with God alone.\<close>

theorem the_flourishing_love_everyone: "flourishes s p \<longrightarrow> loves s p q"
  unfolding flourishes_def using ST7 by blast

theorem two_who_flourish_love_each_other:
  "flourishes s p \<and> flourishes s q \<longrightarrow>
     loves s p q \<and> loves s q p \<and> integrated s p \<and> integrated s q"
  using the_flourishing_love_everyone divided_cannot_flourish by blast

theorem whoever_fails_to_love_someone_does_not_flourish:
  "\<not> loves s p q \<longrightarrow> \<not> flourishes s p"
  using the_flourishing_love_everyone by blast

text \<open>Union and loving come together (ST8; Tom, 2026-12-18).\<close>

theorem union_is_wholehearted_love_of_God:
  "flourishes s p \<longleftrightarrow> integrated s p \<and> loves s p God"
  by (metis ST8 the_flourishing_love_everyone divided_cannot_flourish flourishes_def)

theorem the_wholehearted_who_love_God_love_everyone:
  "integrated s p \<and> loves s p God \<longrightarrow> loves s p q"
  using union_is_wholehearted_love_of_God the_flourishing_love_everyone by blast

section \<open>Union among those who flourish; respect (Tom, 2026-12-18 14:19)\<close>

text \<open>Tom's own statement, not sourced to Stump's text or to a PRS entry:
  two who both flourish are united "on full information exchange"; union does
  not entail agreeing about everything, only respecting one another's position
  on everything; and "to respect entails being willing to collaborate on
  considering (not necessarily on acting)".
  Claude's readings: full exchange = each has disclosed to the other all that
  matters to him; a position = affirming or not affirming a matter; respect and
  the two kinds of willingness are primitives, yes-or-no, each as of a time.\<close>

typedecl matter   \<comment> \<open>anything a person can take a position on\<close>

consts
  told          :: "stime \<Rightarrow> sp \<Rightarrow> sp \<Rightarrow> bool"            \<comment> \<open>at s, a has disclosed to b all that matters to a\<close>
  affirms       :: "stime \<Rightarrow> sp \<Rightarrow> matter \<Rightarrow> bool"        \<comment> \<open>at s, a's position on m is yes\<close>
  honors        :: "stime \<Rightarrow> sp \<Rightarrow> sp \<Rightarrow> matter \<Rightarrow> bool"  \<comment> \<open>at s, a respects b's position on m\<close>
  will_consider :: "stime \<Rightarrow> sp \<Rightarrow> sp \<Rightarrow> matter \<Rightarrow> bool"  \<comment> \<open>at s, a is willing to think m through together with b\<close>
  will_act      :: "stime \<Rightarrow> sp \<Rightarrow> sp \<Rightarrow> matter \<Rightarrow> bool"  \<comment> \<open>at s, a is willing to act together with b on m\<close>

definition full_exchange :: "stime \<Rightarrow> sp \<Rightarrow> sp \<Rightarrow> bool" where
  "full_exchange s a b \<equiv> told s a b \<and> told s b a"

definition agree_on :: "stime \<Rightarrow> sp \<Rightarrow> sp \<Rightarrow> matter \<Rightarrow> bool" where
  "agree_on s a b m \<equiv> (affirms s a m \<longleftrightarrow> affirms s b m)"

axiomatization where
  ST10: "flourishes s p \<and> flourishes s q \<and> full_exchange s p q \<longrightarrow> united s p q" and
        \<comment> \<open>Two who both flourish, once each has told the other all that matters, are united.\<close>
  ST11: "united s a b \<longrightarrow> honors s a b m" and
        \<comment> \<open>Union brings respect for the other's position on every matter.\<close>
  ST12: "honors s a b m \<longrightarrow> will_consider s a b m"
        \<comment> \<open>To respect is to be willing to consider together.\<close>

lemma True nitpick[satisfy, user_axioms, card sp = 2, card ill = 1, card stime = 1, card matter = 1, expect = genuine] oops
lemma "\<exists>s p q m. p \<noteq> God \<and> q \<noteq> God \<and> p \<noteq> q \<and> united s p q \<and> \<not> agree_on s p q m"
  \<comment> \<open>union without agreement: two united persons who differ on a matter\<close>
  nitpick[satisfy, user_axioms, card sp = 3, card ill = 1, card stime = 1, card matter = 1, expect = genuine] oops

theorem union_is_mutual_respect:
  "united s a b \<longrightarrow> honors s a b m \<and> honors s b a m"
  using ST11[of s a b m] ST11[of s b a m] unfolding united_def by blast

theorem those_who_flourish_and_exchange_will_consider_together:
  "flourishes s p \<and> flourishes s q \<and> full_exchange s p q \<longrightarrow>
     will_consider s p q m \<and> will_consider s q p m"
  using ST10 union_is_mutual_respect ST12 by blast

theorem union_with_God_is_mutual_respect:
  \<comment> \<open>for Tom: a consequence he did not state.  God respects, and is willing to consider with, whoever is united with him.\<close>
  "flourishes s p \<longrightarrow> honors s God p m \<and> honors s p God m \<and> will_consider s God p m"
  using union_is_mutual_respect ST12 unfolding flourishes_def by blast

lemma "honors s a b m \<longrightarrow> will_act s a b m"   \<comment> \<open>respect is willingness to consider together, not yet to act together\<close>
  nitpick[user_axioms, card sp = 2, card ill = 1, card stime = 1, card matter = 1, expect = genuine] oops
lemma "united s a b \<longrightarrow> will_act s a b m"   \<comment> \<open>nor does union give willingness to act together\<close>
  nitpick[user_axioms, card sp = 2, card ill = 1, card stime = 1, card matter = 1, expect = genuine] oops
lemma "will_consider s a b m \<longrightarrow> honors s a b m"   \<comment> \<open>willingness to consider together is not yet respect\<close>
  nitpick[user_axioms, card sp = 2, card ill = 1, card stime = 1, card matter = 1, expect = genuine] oops

section \<open>The defense, as a hypothesis (Tom, 2026-12-10)\<close>

text \<open>The defense: every suffering serves the sufferer's own union with God.
  Stump claims that this is possible, not that it is so.  The first check shows
  it possible alongside real suffering; the second shows the other axioms do
  not deliver it.\<close>

lemma "(\<exists>p x. suffers p x) \<and> (\<forall>p x. suffers p x \<longrightarrow> serves_union p x)"   \<comment> \<open>universal redemptive suffering is possible\<close>
  nitpick[satisfy, user_axioms, card sp = 2, card ill = 1, card stime = 1, expect = genuine] oops
lemma "suffers p x \<longrightarrow> serves_union p x"   \<comment> \<open>... and is not a consequence of the rest\<close>
  nitpick[user_axioms, card sp = 2, card ill = 1, card stime = 1, expect = genuine] oops

theorem defeat_leaves_mourning:
  \<comment> \<open>IF the defense holds, a suffering serves the sufferer's union and is still fitly mourned\<close>
  "(\<forall>q y. suffers q y \<longrightarrow> serves_union q y) \<longrightarrow>
     (suffers p x \<and> heart p x \<longrightarrow> serves_union p x \<and> mournable p x)"
  using ST6 by blast

section \<open>What does NOT follow (nitpick must find a countermodel)\<close>

lemma "flourishes s p"   \<comment> \<open>universal salvation is not derivable\<close>
  nitpick[user_axioms, card sp = 2, card ill = 1, card stime = 1, expect = genuine] oops
lemma "loves s a b \<longrightarrow> united s a b"   \<comment> \<open>love can go unanswered\<close>
  nitpick[user_axioms, card sp = 2, card ill = 1, card stime = 1, expect = genuine] oops
lemma "serves_union p x \<longrightarrow> flourishes s p"   \<comment> \<open>a suffering that serves union does not guarantee it\<close>
  nitpick[user_axioms, card sp = 2, card ill = 1, card stime = 1, expect = genuine] oops
lemma "serves_union p x \<longrightarrow> \<not> mournable p x"   \<comment> \<open>defeat does not cancel mourning\<close>
  nitpick[user_axioms, card sp = 2, card ill = 1, card stime = 1, expect = genuine] oops
lemma "knows2 s a b \<longrightarrow> close s a b"   \<comment> \<open>knowing someone is not yet being close to them\<close>
  nitpick[user_axioms, card sp = 2, card ill = 1, card stime = 1, expect = genuine] oops
lemma "integrated s p \<longrightarrow> flourishes s p"   \<comment> \<open>wholeheartedness alone is not union (2 persons since ST8: a whole person who does not love God)\<close>
  nitpick[user_axioms, card sp = 2, card ill = 1, card stime = 1, expect = genuine] oops
lemma "loves s p God \<longrightarrow> loves s p q"   \<comment> \<open>a DIVIDED person can love God and fail to love someone: ST8 is for the wholehearted\<close>
  nitpick[user_axioms, card sp = 2, card ill = 1, card stime = 1, expect = genuine] oops
lemma "integrated s p \<and> sle s r \<longrightarrow> integrated r p"   \<comment> \<open>wholeheartedness can be lost\<close>
  nitpick[user_axioms, card sp = 2, card ill = 1, card stime = 2, expect = genuine] oops

lemma "flourishes s p \<and> flourishes s q \<longrightarrow> united s p q"   \<comment> \<open>two who flourish are not united without full exchange (ST10 needs it)\<close>
  nitpick[user_axioms, card sp = 3, card ill = 1, card stime = 1, expect = genuine] oops
lemma "(\<forall>q. loves s p q) \<longrightarrow> flourishes s p"   \<comment> \<open>loving everyone is not yet union with God (since ST8: only for the divided)\<close>
  nitpick[user_axioms, card sp = 2, card ill = 1, card stime = 1, expect = genuine] oops

section \<open>Love of the divided (nitpick must find a model)\<close>

lemma "\<exists>s p q. p \<noteq> God \<and> q \<noteq> God \<and> flourishes s p \<and> \<not> integrated s q \<and> loves s p q \<and> \<not> close s p q"
  \<comment> \<open>one who flourishes loves a divided person and, by ST2, cannot be close to her\<close>
  nitpick[satisfy, user_axioms, card sp = 3, card ill = 1, card stime = 1, expect = genuine] oops

section \<open>Left open (satisfiable, and refutable above)\<close>

lemma "(\<exists>p. p \<noteq> God) \<and> (\<forall>s p. flourishes s p)"
  nitpick[satisfy, user_axioms, card sp = 2, card ill = 1, card stime = 1, expect = genuine] oops

end
