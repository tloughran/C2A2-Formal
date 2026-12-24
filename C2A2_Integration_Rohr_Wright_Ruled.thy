theory C2A2_Integration_Rohr_Wright_Ruled
  imports Rohr Wright Loughran
begin

text \<open>C2A2 -- Rohr joined to Wright, rewritten from Tom's rulings of
  2026-12-23, numbers 1 to 20 and 45 to 48 of a list of 48.
  Drafted by Claude, 2026-12-23, from those rulings.  Checked in Isabelle the
  same day: 17 theorems, 14 Nitpick calls.  Its 19 axioms and those of the 34
  theories then in ROOT have one model together.  Replaces the first draft of
  2026-12-22, which was never in ROOT.

  The K axioms are the rulings, numbered as in that list (K1 is number 1).
  They stand here so that they can be tested together.  If carried over, K7,
  K10 and K11 belong in Wright.thy and K15 to K17 in Rohr.thy.  No bridge number
  is used.  Rulings that change no formula: 2 (a stronger form is left
  open, see awake_is_seeing), 3 (RO3 is already about a lasting pattern),
  6 (WR4 already covers every text), 12 (RO1 stays; awareness has no degrees
  here yet).

  Coming through a full exchange is a notion of theory Loughran, so 7, 8 and 9
  are stated with Loughran's terms.  This is what the 20 owe to 45 to 48.\<close>

typedecl rwevent   \<comment> \<open>something that comes about\<close>

consts
  rwself      :: "wrag \<Rightarrow> roob"             \<comment> \<open>a Wright knower, seen as one of Rohr's beings\<close>
  rwperson    :: "roob \<Rightarrow> bool"             \<comment> \<open>x is a person.  Not every person need be a knower (ruling 5)\<close>
  rwhuman     :: "wrag \<Rightarrow> bool"             \<comment> \<open>a is one of us, a human being as we now are (ruling 16)\<close>
  rwabout     :: "wrclaim \<Rightarrow> roob \<Rightarrow> bool"  \<comment> \<open>claim or reading c is about x\<close>
  rwlives_by  :: "wrag \<Rightarrow> wrclaim \<Rightarrow> bool"  \<comment> \<open>a holds c and lives by it\<close>
  rwheld      :: "wrag \<Rightarrow> wrclaim \<Rightarrow> bool"  \<comment> \<open>a held c in the first order, before the descent\<close>
  rwgood_use  :: "wrclaim \<Rightarrow> bool"          \<comment> \<open>c is rightly used\<close>
  rwheals     :: "wrclaim \<Rightarrow> bool"          \<comment> \<open>living by c heals, as far as anyone can see now\<close>
  rwfruit_good :: "time \<Rightarrow> person \<Rightarrow> trad \<Rightarrow> wrclaim \<Rightarrow> bool" \<comment> \<open>at t, p, as a member of A, judges all the fruit of living by c good\<close>
  rwwould_shut :: "time \<Rightarrow> wrclaim \<Rightarrow> roob \<Rightarrow> bool"  \<comment> \<open>in the circumstances t, whoever lives by c shuts x out.  rwshuts_out stays the word for what happens now\<close>
  rwtrue_for  :: "trad \<Rightarrow> wrclaim \<Rightarrow> bool"  \<comment> \<open>c is true for the members of A (ruling 9).  wrtrue stays Wright's word: c is so, whoever holds it\<close>
  rwpart_of   :: "wrclaim \<Rightarrow> trad \<Rightarrow> bool"  \<comment> \<open>c belongs to the whole story A tells\<close>
  rwbelongs   :: "roob \<Rightarrow> bool"             \<comment> \<open>x belongs to God's people, whether or not anyone sees it\<close>
  rwmeets     :: "roob \<Rightarrow> bool"             \<comment> \<open>heaven and earth meet in x\<close>
  rwwakes     :: "roob \<Rightarrow> wrag \<Rightarrow> bool"     \<comment> \<open>x works as a sacrament for a, in church or out of it, and opens a's eyes\<close>
  rwmalformed :: "roob \<Rightarrow> bool"             \<comment> \<open>damaged by growing up within flawed traditions: original sin, in the one sense ruling 15 uses\<close>
  rwby_God    :: "rwevent \<Rightarrow> bool"          \<comment> \<open>e is God's doing\<close>
  rwby_effort :: "rwevent \<Rightarrow> bool"          \<comment> \<open>human work is a means by which e comes about\<close>
  rwevil      :: "rwevent \<Rightarrow> bool"
  rwset_right :: "rwevent \<Rightarrow> bool"
  rwexplained :: "rwevent \<Rightarrow> bool"          \<comment> \<open>we can explain e completely\<close>
  rwin_our_place_W :: bool                    \<comment> \<open>he died in our place, in a sense Wright can affirm: read through Israel's temple and its return from exile\<close>
  rwin_our_place_R :: bool                    \<comment> \<open>the same, in a sense Rohr can affirm: an act of unearned love\<close>

definition rwshuts_out :: "wrclaim \<Rightarrow> roob \<Rightarrow> bool" where
  \<comment> \<open>somebody lives by c, and everybody who lives by c shuts x out, now\<close>
  "rwshuts_out c x \<equiv> (\<exists>a. rwlives_by a c) \<and> (\<forall>a. rwlives_by a c \<longrightarrow> excludes (rwself a) x)"

definition rwenduring :: "trad \<Rightarrow> bool" where
  \<comment> \<open>A has rivals, and nobody fully formed in A and in a rival, at any time on any course, prefers the rival.  A draw counts as coming through (ruling 47).  By LO13 every rival is met on some course\<close>
  "rwenduring A \<equiv> (\<exists>B. rival A B) \<and> (\<forall>t p B. rival A B \<and> dual t p A B \<longrightarrow> \<not> prefers t p B A)"

definition rwdefining :: "time \<Rightarrow> trad \<Rightarrow> bool" where
  \<comment> \<open>the circumstances in which fruit decides (ruling 8): by t, A has met every rival in somebody fully formed in both, and has come through.  This may lie on a course not yet taken\<close>
  "rwdefining t A \<equiv> rwenduring A \<and> (\<forall>B. rival A B \<longrightarrow> (\<exists>s p. le s t \<and> dual s p A B))"

definition rwbears_fruit :: "trad \<Rightarrow> wrclaim \<Rightarrow> bool" where
  \<comment> \<open>in those circumstances, which some open course can reach, the mature members of A find everything that comes of living by c good.  Says nothing about its fruit now\<close>
  "rwbears_fruit A c \<equiv> (\<exists>t p. rwdefining t A \<and> mature t p A) \<and> (\<forall>t p. rwdefining t A \<and> mature t p A \<longrightarrow> rwfruit_good t p A c)"

definition rwfruitful :: "wrclaim \<Rightarrow> bool" where
  \<comment> \<open>ruling 8: what counts is the judgment of the mature in a tradition that endures, on the whole of the outcome\<close>
  "rwfruitful c \<equiv> \<exists>A. rwenduring A \<and> rwbears_fruit A c"

definition rwwhole_story :: "wrclaim \<Rightarrow> bool" where
  \<comment> \<open>ruling 7: c is part of the full account given by some tradition that no rival could defeat\<close>
  "rwwhole_story c \<equiv> \<exists>A. rwenduring A \<and> rwpart_of c A"

axiomatization where
  K1:  "rwperson x \<and> knows a c \<and> self_disclosing c \<and> rwabout c x \<longrightarrow> recognizes (rwself a) x" and
  K4:  "rwperson x \<and> correct c \<and> self_disclosing c \<and> rwabout c x \<and> rwlives_by a c \<and> recognizes (rwself a) x \<longrightarrow> knows a c" and
       \<comment> \<open>ruling 4: whoever lives by a right reading of someone knows it as soon as they see the pattern in that person\<close>
  K5:  "consummated \<longleftrightarrow> (\<forall>a. mystic (rwself a))" and
       \<comment> \<open>ruling 5: all knowers.  A person who is not a knower is not covered\<close>
  K7:  "in_context c \<longrightarrow> correct c" and
  K7s: "correct c \<longleftrightarrow> rwwhole_story c" and
       \<comment> \<open>ruling 7: not only a test of rightness, but what rightness consists in\<close>
  K8:  "correct c \<longleftrightarrow> rwfruitful c" and
       \<comment> \<open>ruling 8: the good fruit is what makes c right, and it need not have shown itself yet.  The first draft ran one way only, and asked for good fruit today as well\<close>
  K9:  "rwenduring A \<and> rwbears_fruit A c \<longrightarrow> rwtrue_for A c" and
       \<comment> \<open>ruling 9: lasting good fruit makes c true for A.  Whether c is so for everyone can stay in dispute.  The first draft concluded wrtrue c, which was too strong\<close>
  K10: "resurrection" and
  K11: "faithful_improv a c \<longrightarrow> preserved c" and
       \<comment> \<open>ruling 11: in the present.  That its worth becomes clearer in time is not said: there are no degrees here\<close>
  K13: "rwbelongs x \<longleftrightarrow> bears x" and
  K14: "rwmeets x" and
  K14w: "rwwakes x a \<longrightarrow> awake (rwself a)" and
  K15: "rwhuman a \<longrightarrow> rwmalformed (rwself a)" and
  K16: "rwhuman a \<and> awake (rwself a) \<longrightarrow> reordered (rwself a)" and
  K17: "reordered (rwself a) \<and> rwheld a c \<and> wrtrue c \<longrightarrow> rwlives_by a c" and
  K18: "\<exists>e. rwby_God e \<and> rwby_effort e" and
  K19: "rwevil e \<and> consummated \<longrightarrow> rwset_right e" and
  K20: "rwin_our_place_W \<and> rwin_our_place_R" and
  KX:  "rwshuts_out c x \<longrightarrow> \<not> rwgood_use c"
       \<comment> \<open>the ruling on exclusion: when a reading is used to shut someone out, the fault lies in how it is used and in whoever uses it so.  The reading may still be right\<close>

section \<open>Do the rulings hold together?\<close>

lemma "\<not> consummated \<and> (\<exists>a c x. rwhuman a \<and> rwperson x \<and> knows a c \<and> self_disclosing c \<and> rwabout c x \<and> correct c \<and> rwfruitful c) \<and> (\<exists>b y. excludes (rwself b) y)"
  \<comment> \<open>M1: all of them together, before new creation, with one of us knowing a person by a right and fruitful reading, and somebody still shutting somebody out\<close>
  nitpick[satisfy, user_axioms, card roob = 2, card wrag = 2, card wrclaim = 1, card time = 1, card person = 1, card trad = 2, card doctrine = 1, card lform = 1, card lthing = 1, card lquestion = 1, card rwevent = 1, expect = genuine] oops

lemma "consummated \<and> (\<exists>x. rwperson x \<and> (\<forall>a. rwself a \<noteq> x))"
  \<comment> \<open>M2: in new creation every knower is fully awake, and a person who is not a knower is still possible (ruling 5)\<close>
  nitpick[satisfy, user_axioms, card roob = 2, card wrag = 1, card wrclaim = 1, card time = 1, card person = 1, card trad = 2, card doctrine = 1, card lform = 1, card lthing = 1, card lquestion = 1, card rwevent = 1, expect = genuine] oops

section \<open>Knowing a person\<close>

theorem to_know_them_is_to_see_the_pattern:
  \<comment> \<open>T1.  Rulings 1 and 4 meet: for a right reading of a person that you live by, knowing it and seeing the pattern in them are the same\<close>
  "rwperson x \<and> correct c \<and> self_disclosing c \<and> rwabout c x \<and> rwlives_by a c \<longrightarrow> (knows a c \<longleftrightarrow> recognizes (rwself a) x)"
  using K1 K4 by meson

theorem exclusion_counts_against_the_use_and_the_reader:
  \<comment> \<open>T2.  The ruling on exclusion, now stated outright and not under a premise\<close>
  "rwperson x \<and> rwlives_by a d \<and> rwshuts_out d x \<and> self_disclosing c \<and> rwabout c x \<longrightarrow> \<not> rwgood_use d \<and> \<not> knows a c"
  unfolding rwshuts_out_def using K1 KX RO3 rwshuts_out_def by meson

lemma "\<exists>c x a. rwperson x \<and> correct c \<and> self_disclosing c \<and> rwabout c x \<and> rwlives_by a c \<and> rwshuts_out c x"
  \<comment> \<open>M3: and not against the reading, even a right reading of the very person shut out.  The old RW5 destroyed this model; ruling 4 as worded does not\<close>
  nitpick[satisfy, user_axioms, card roob = 2, card wrag = 1, card wrclaim = 1, card time = 1, card person = 1, card trad = 2, card doctrine = 1, card lform = 1, card lthing = 1, card lquestion = 1, card rwevent = 1, expect = genuine] oops

theorem only_through_the_descent:
  \<comment> \<open>T3.  A strong consequence.  Rulings 1, 2 (the gate) and 16 together: whichever of us knows any person has come through disorder\<close>
  "rwhuman a \<and> rwperson x \<and> knows a c \<and> self_disclosing c \<and> rwabout c x \<longrightarrow> disordered (rwself a) \<and> reordered (rwself a)"
  using K1 K16 RO2 RO5 by meson

theorem the_descent_loses_no_right_reading:
  \<comment> \<open>T4.  Rulings 4, 16, 17: a true and right reading of a person, held before the descent, is known once the pattern in them is seen\<close>
  "rwhuman a \<and> rwheld a c \<and> wrtrue c \<and> rwperson x \<and> correct c \<and> self_disclosing c \<and> rwabout c x \<and> recognizes (rwself a) x \<longrightarrow> knows a c"
  using K4 K16 K17 RO2 by meson

theorem whom_a_sacrament_wakes_has_descended:
  \<comment> \<open>T5.  Rulings 14 and 16: a sacrament that wakes one of us is no way around the descent\<close>
  "rwhuman a \<and> rwwakes x a \<longrightarrow> disordered (rwself a)"
  using K14w K16 RO5 by meson

theorem in_new_creation_nobody_is_shut_out:
  \<comment> \<open>T6.  Ruling 5\<close>
  "consummated \<longrightarrow> \<not> rwshuts_out c x"
  unfolding rwshuts_out_def using K5 RO1 RO3 mystic_def by meson

theorem in_new_creation_right_readings_are_known:
  \<comment> \<open>T7.  Rulings 4 and 5: there, whoever lives by a right reading of a person knows it\<close>
  "consummated \<and> rwperson x \<and> correct c \<and> self_disclosing c \<and> rwabout c x \<and> rwlives_by a c \<longrightarrow> knows a c"
  using K4 K5 RO1 mystic_def by meson

section \<open>What makes a reading right\<close>

theorem fit_and_rightness_are_one:
  \<comment> \<open>T8.  Ruling 7 with WR4\<close>
  "(correct c \<longleftrightarrow> in_context c) \<and> (in_context c \<longleftrightarrow> rwwhole_story c)"
  using K7 K7s WR4 by meson

theorem fruit_and_fit_never_disagree:
  \<comment> \<open>T9.  Rulings 7 and 8: the two courts of the first draft always return the same verdict, because the fruit that counts is fruit after a full exchange with every rival.  Rohr's test and Wright's no longer compete\<close>
  "(rwfruitful c \<longleftrightarrow> in_context c) \<and> (rwfruitful c \<longleftrightarrow> rwwhole_story c)"
  using K7 K7s K8 WR4 by meson

lemma "rwheals c \<longrightarrow> correct c \<or> wrtrue c"
  \<comment> \<open>M4: healing as far as we can see now settles nothing\<close>
  nitpick[user_axioms, card roob = 1, card wrag = 1, card wrclaim = 1, card time = 1, card person = 1, card trad = 2, card doctrine = 1, card lform = 1, card lthing = 1, card lquestion = 1, card rwevent = 1, expect = genuine] oops

theorem once_through_always_through:
  \<comment> \<open>T9a.  Ruling 46 in this setting: having come through, a tradition stays through, on every later course\<close>
  "rwdefining t A \<and> le t u \<longrightarrow> rwdefining u A"
  unfolding rwdefining_def using TI2 by meson

theorem the_fruit_lasts_from_then_on:
  \<comment> \<open>T9b.  So the fruit of a right reading, once its tradition has come through, is judged good from then on, on every course\<close>
  "correct c \<longrightarrow> (\<exists>A t. rwdefining t A \<and> (\<forall>u p. le t u \<and> mature u p A \<longrightarrow> rwfruit_good u p A c))"
  using K8 once_through_always_through unfolding rwfruitful_def rwbears_fruit_def by meson

theorem a_right_reading_needs_a_course_that_meets_every_rival:
  \<comment> \<open>T9c.  Accepted by Tom, 2026-12-23, as a consequence of ruling 8: if any reading is right, some possible course has one tradition meeting all its rivals and surviving.  It follows from K8, so it is a theorem here and no further axiom.  It does not say that any reading is right, nor that this course will be the actual one.  rwdefining t A spells the course out\<close>
  "correct c \<longrightarrow> (\<exists>A t. rwdefining t A)"
  using K8 rwfruitful_def rwbears_fruit_def by meson

lemma "(\<exists>A B. rival A B \<and> rwenduring A) \<longrightarrow> (\<exists>t A. rwdefining t A)"
  \<comment> \<open>M4a: LO13 says that every rival can be met on some course, not that one course meets them all.  So T9c says more than theory Loughran does, and Tom has accepted it as a claim of its own\<close>
  nitpick[user_axioms, card roob = 1, card wrag = 1, card wrclaim = 1, card time = 3, card person = 1, card trad = 3, card doctrine = 1, card lform = 1, card lthing = 1, card lquestion = 1, card rwevent = 1, expect = genuine] oops

lemma "\<exists>c t p A. correct c \<and> rwenduring A \<and> rwbears_fruit A c \<and> mature t p A \<and> \<not> rwfruit_good t p A c"
  \<comment> \<open>M5: a right reading can have poor results today\<close>
  nitpick[satisfy, user_axioms, card roob = 1, card wrag = 1, card wrclaim = 1, card time = 2, card person = 1, card trad = 2, card doctrine = 1, card lform = 1, card lthing = 1, card lquestion = 1, card rwevent = 1, expect = genuine] oops

lemma "\<exists>c x. correct c \<and> rwfruitful c \<and> rwshuts_out c x \<and> \<not> rwgood_use c"
  \<comment> \<open>M6: so the ruling on exclusion is safe.  A right reading can be badly used now, and shut somebody out\<close>
  nitpick[satisfy, user_axioms, card roob = 1, card wrag = 1, card wrclaim = 1, card time = 1, card person = 1, card trad = 2, card doctrine = 1, card lform = 1, card lthing = 1, card lquestion = 1, card rwevent = 1, expect = genuine] oops

definition good_fruit_shuts_nobody_out :: bool where
  \<comment> \<open>PROPOSED, never assumed.  If the mature find the whole outcome good, nobody is being shut out\<close>
  "good_fruit_shuts_nobody_out \<equiv> \<forall>t p A c x. mature t p A \<and> rwfruit_good t p A c \<longrightarrow> \<not> rwwould_shut t c x"

theorem what_shuts_out_even_there_is_not_right:
  \<comment> \<open>T10.  Given that, the exclusion test does reach the reading, but only after a full exchange with every rival: a reading that would shut somebody out in all of them is not right\<close>
  "good_fruit_shuts_nobody_out \<and> (\<forall>A t. rwdefining t A \<longrightarrow> (\<exists>x. rwwould_shut t c x)) \<longrightarrow> \<not> correct c"
  unfolding good_fruit_shuts_nobody_out_def using K8 rwfruitful_def rwbears_fruit_def by meson

lemma "good_fruit_shuts_nobody_out \<and> (\<exists>c x. correct c \<and> rwshuts_out c x)"
  \<comment> \<open>M7: and even then, a right reading can shut somebody out now\<close>
  nitpick[satisfy, user_axioms, card roob = 1, card wrag = 1, card wrclaim = 1, card time = 1, card person = 1, card trad = 2, card doctrine = 1, card lform = 1, card lthing = 1, card lquestion = 1, card rwevent = 1, expect = genuine] oops

section \<open>What happened\<close>

lemma "\<exists>e A. rwenduring A \<and> rwtrue_for A e \<and> rwfruitful e \<and> \<not> wrtrue e"
  \<comment> \<open>M8: true for a tradition that endures, and yet not so for everyone\<close>
  nitpick[satisfy, user_axioms, card roob = 1, card wrag = 1, card wrclaim = 1, card time = 1, card person = 1, card trad = 2, card doctrine = 1, card lform = 1, card lthing = 1, card lquestion = 1, card rwevent = 1, expect = genuine] oops

lemma "\<exists>t p A B c d. rival A B \<and> dual t p A B \<and> rwenduring A \<and> rwenduring B \<and> rwtrue_for A c \<and> rwtrue_for B d
         \<and> rwbears_fruit A c \<and> rwbears_fruit B d \<and> \<not> (wrtrue c \<and> wrtrue d) \<and> (wrtrue c \<or> wrtrue d)"
  \<comment> \<open>M9: one person, mature in two lasting traditions, each with its own truth; the two cannot both be so for everyone, and one of them is\<close>
  nitpick[satisfy, user_axioms, card roob = 1, card wrag = 1, card wrclaim = 2, card time = 1, card person = 1, card trad = 2, card doctrine = 1, card lform = 1, card lthing = 1, card lquestion = 1, card rwevent = 1, expect = genuine] oops

definition hope_of_resolution :: bool where
  \<comment> \<open>PROPOSED, never assumed: in new creation, what is true for a lasting tradition is so for everyone\<close>
  "hope_of_resolution \<equiv> consummated \<longrightarrow> (\<forall>A c. rwenduring A \<and> rwtrue_for A c \<longrightarrow> wrtrue c)"

theorem the_dispute_does_not_last_for_ever:
  \<comment> \<open>T11.  What the first draft claimed for now holds only there, and only given the hope\<close>
  "hope_of_resolution \<and> consummated \<and> rwenduring A \<and> rwenduring B \<and> rwtrue_for A c \<and> rwtrue_for B d \<longrightarrow> wrtrue c \<and> wrtrue d"
  unfolding hope_of_resolution_def by meson

lemma "hope_of_resolution \<and> \<not> consummated \<and> (\<exists>t p A B c d. dual t p A B \<and> rwenduring A \<and> rwenduring B \<and> rwtrue_for A c \<and> rwtrue_for B d \<and> \<not> (wrtrue c \<and> wrtrue d))"
  \<comment> \<open>M10: until then the hope and the dispute live together\<close>
  nitpick[satisfy, user_axioms, card roob = 2, card wrag = 1, card wrclaim = 2, card time = 1, card person = 1, card trad = 2, card doctrine = 1, card lform = 1, card lthing = 1, card lquestion = 1, card rwevent = 1, expect = genuine] oops

theorem new_creation_has_begun: "inaugurated"   \<comment> \<open>T12.  Ruling 10\<close>
  using K10 WR5 by meson

section \<open>Who belongs\<close>

theorem everyone_belongs_as_given: "rwbelongs x"
  \<comment> \<open>T13.  Ruling 13 with RO1.  Wright's boundary then marks only whose belonging is seen, which he may not grant\<close>
  using K13 RO1 by meson

lemma "rwbelongs x \<longrightarrow> (\<exists>a. recognizes (rwself a) x)"   \<comment> \<open>M11: belonging nobody sees yet\<close>
  nitpick[user_axioms, card roob = 1, card wrag = 1, card wrclaim = 1, card time = 1, card person = 1, card trad = 2, card doctrine = 1, card lform = 1, card lthing = 1, card lquestion = 1, card rwevent = 1, expect = genuine] oops

theorem the_malformed_still_bear_the_pattern: "rwhuman a \<longrightarrow> rwmalformed (rwself a) \<and> bears (rwself a)"
  \<comment> \<open>T14.  Ruling 15 beside RO1: original sin, in that sense, takes nothing away that Rohr affirms\<close>
  using K15 RO1 by meson

section \<open>Said by both, and not yet used\<close>

lemma "(\<exists>e. rwby_God e \<and> \<not> rwby_effort e) \<and> (\<exists>e. rwevil e \<and> \<not> rwexplained e) \<and> consummated"
  \<comment> \<open>M12.  Rulings 18, 19: God may also act without our effort, and evil can be put right although we never have the whole explanation\<close>
  nitpick[satisfy, user_axioms, card rwevent = 2, card roob = 1, card wrag = 1, card wrclaim = 1, card time = 1, card person = 1, card trad = 2, card doctrine = 1, card lform = 1, card lthing = 1, card lquestion = 1, expect = genuine] oops

section \<open>Ruling 2, as proposed\<close>

definition awake_is_seeing :: bool where
  \<comment> \<open>PROPOSED, never assumed: being awake and seeing the pattern are one and the same\<close>
  "awake_is_seeing \<equiv> \<forall>a. awake a \<longleftrightarrow> (\<exists>x. recognizes a x)"

lemma "awake_is_seeing \<and> (\<exists>a. awake (rwself a) \<and> \<not> mystic (rwself a))"
  \<comment> \<open>M13: it fits everything here, and leaves room for awake but not fully awake\<close>
  nitpick[satisfy, user_axioms, card roob = 2, card wrag = 1, card wrclaim = 1, card time = 1, card person = 1, card trad = 2, card doctrine = 1, card lform = 1, card lthing = 1, card lquestion = 1, card rwevent = 1, expect = genuine] oops

end
