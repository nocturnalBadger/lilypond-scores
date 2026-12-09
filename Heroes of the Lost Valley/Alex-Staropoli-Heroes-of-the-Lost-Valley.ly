\version "2.26.0"

\header {
  title = "Heroes of the Lost Valley"
  composer = "Alex Staropoli, Rhapsody (of Fire)"
  tagline = \markup {
    Engraved at
    \simple #(strftime "%Y-%m-%d" (localtime (current-time)))
    with \with-url #"http://lilypond.org/"
    \line { LilyPond \simple #(lilypond-version) (http://lilypond.org/) }
  }
}

global = {
  \key f \minor
  \accidentalStyle default
  \tempo 4 = 125
  \numericTimeSignature
}


pickup = {
  \time 3/4
  \partial 4
  f |
}

% The way Lilypond does partials doesn't actually insert measures into the midi output
% So we still want to display the pickup in the conventional way but for the midi export, we'll export a single 1/4 measure
midiFriendlyPickup = {
  \time 1/4
  f |
  \time 3/4
}


main = {
  \time 3/4
  \partial 4
  f |
  %bes2 des'4 | c'2 d'4 | ees' d' c' | bes2 g4 |
  %des' c' bes | c'2 aes4 | f aes f | c' g c' | bes f bes | f2 f4 |
  
  
  bes2 des'4 | c'2 d'4 | ees' d' c'8 d'16 c' | bes2 g4 |
  des' c' bes | c'2 aes4 | f8 g aes4 f | c' g  c' | bes f bes |
  
  % Switch to 4/4 now to insert 1 beat during the transition
  \time 4/4
  f2. 
  r8 bes16 c' |

  \tempo 4 = 115  
  \tuplet 3/2 { des'8 c' bes } \tuplet 3/2 { bes des' bes }  c'8 r16  a8. bes16 c' | 
  \tuplet 3/2 { des'8 c' bes } \tuplet 3/2 { bes ees' des' } c'4. bes16 c' |
  \tuplet 3/2 { des'8 c' bes } \tuplet 3/2 { bes des' bes } c'8 r16  a8. ees'16 des' |
  \tuplet 3/2 { c'8 r c' } \tuplet 3/2 { a g a } bes2 |  


  % Switch to Bb harmonic minor (Bb, Eb, Db, but A nat)
  \time 5/4 
  \tempo 4 = 145
  bes8 f bes c' des' bes c' es'16 des' c'8 bes
  \time 4/4
  \tempo 4 = 150
  \repeat volta 2 {
    a bes16 a g8 a bes4 f |
    bes4 des'4 c'8 bes16 c' des'8 es' |
    c' es'16 des' c'8 bes a g16 a bes8 c' |
    des' bes16 c' des'8 es' c' es'16 des' c'8 bes |
  }
  
  a g16 a bes8 c' des'2 |
  c'4 bes a2. des'4 c'8 des' c'4 bes bes2 a2. \startTrillSpan bes4 \stopTrillSpan bes2.

}

counterpoint = {
  \time 3/4
  \partial 4
  %r4 |
  %R2.*9 |
  bes4 | 
  des'4. c'8 bes4 |
  a4. bes8 c'4 |
  f2 c'4 | bes2 bes4 |
  des'4 c' bes | as8 g f g aes4 |
  f8 as f g f4 | g2 bes4 | bes2. | c'2 r2 | 
  
   
}

music = {
  <<
  \new Staff = "Recorder" {
    \set Staff.instrumentName = "Sopranino"
    \set Staff.shortInstrumentName = "sop."
    \new Voice = "Recorder"  {
      \transpose c c' {
      \global
      \main
      }
    }
  }
  \new Staff = "Oboe" {
   \set Staff.instrumentName = "Oboe"
   \new Voice = "Oboe" {
       \global
       \counterpoint 
   }
  }
  >>
}


\score { 
  \music
  \layout {
    
    \context {
      \Staff \RemoveAllEmptyStaves
    }
  }
}

% Second score block with unfolded repeats so that they render in midi
\score {
  \unfoldRepeats { \music }
  \midi {}
}