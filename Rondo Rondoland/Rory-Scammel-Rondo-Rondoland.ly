 \header {
  \version "2.26.0"
  title = \markup { \with-url #"https://www.youtube.com/watch?v=A25Drcjk_1s" "Rondo Rondoland" }
  composer = "Rory Scammel"
  tagline = \markup {
    Engraved at
    \simple #(strftime "%Y-%m-%d" (localtime (current-time)))
    with \with-url #"http://lilypond.org/"
    \line { LilyPond \simple #(lilypond-version) (http://lilypond.org/) }
  }
}

music = {
  \time 6/8
  \key d \major
  \tempo 4 = 150
  
  fis'4. fis'8 e'8 fis'8 | a'4. a'8 e'8 fis'8 |
  g'4 d''4 cis''8 a'8 | e'4. e'8 d'8 e'8  |
  fis'4. fis'8 e'8 fis'8 | a'4. a'8 e'8 fis'8 |
  g'4 d''4 cis''8 b'8 | e''2 d''8 e'' |

  fis''4 e'' d'' | b'4. b'8 cis'' d'' | e''4 d'' cis'' | a'2 e'8 fis' |
  g'4 d'' cis'' | a'2 e'8 fis' | g'4 d''4 cis''8 a'8 | e'2.

}


\score {
  \music
  \layout {
    \context {
      \Staff \RemoveEmptyStaves
    }
  }
}

% Second score block with unfolded repeats so that they render in midi
\score {
  \unfoldRepeats {  \music }
  \midi {}
}