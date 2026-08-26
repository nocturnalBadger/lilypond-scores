 \header {
  \version "2.26.0"
  title = "The Hole in the Wall 2"
  subtitle = "Kingdom Come Deliverance II Soundtrack"
  composer = "Jan Valta"
  tagline = \markup {
    Engraved at
    \simple #(strftime "%Y-%m-%d" (localtime (current-time)))
    with \with-url #"http://lilypond.org/"
    \line { LilyPond \simple #(lilypond-version) (http://lilypond.org/) }
  }
}

melodyA = { 
  b'^"A" b'8 cis'' a'8. gis'16 fis'8 b'8 | a'8. gis'16 fis'8 e'8 fis'16 a' gis' a' fis'4 |
  b' b'8 cis'' a'8. gis'16 fis'8 b'8 | a'8 a'16 gis' fis'8 e'8 fis'16 gis' a' fis' b'4 |
}

melodyB = {
  \repeat volta 2 {
    a'16^"B" gis' a' gis' fis'8 b' a'16 gis' a' gis' fis'8. gis'16 |
    a'16 gis' a' gis' fis'8 e'8 \alternative { \volta 1 { fis'8 a'16 fis' b'4 } \volta 2 { fis'16 a' fis' a' b'4 }} |
  }
}

melodyC = {
  fis'8.^"C" gis'16 a'8 b' fis'8. gis'16 a'8 b'8 | fis'8 fis'16 gis'16 a'8 b'8 cis''8 r b' r | 
  a'8 a'16 b' a'8 gis' fis'16 gis' a' gis' fis'8 e' | fis'4 a'8 a'16 fis' b'4 b'4 |
}

interlude = {
  \repeat volta 2 {
    fis'8^"Interlude" r fis' r fis' r4 fis'8 |
    \alternative {
      \volta 1 {
        fis'8 gis'16 a' b'8 gis' fis'4 r | 
      }
      \volta 2 {
        fis'8 gis'16 a' b'8 a'8 b'4 r |
      }
    }
  }
  R1*2
}

music = {
  \time 4/4
  \key b \dorian
  \tempo 4 = 115
  
  \repeat volta 2 {
    \melodyA
    \melodyB
    \melodyC
    \melodyB
    \interlude
  }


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