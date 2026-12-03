\version "2.26.0"

\header {
  title = "Heroes of the Lost Valley"
  composer = "Alex Staropoli"
  tagline = \markup {
    Engraved at
    \simple #(strftime "%Y-%m-%d" (localtime (current-time)))
    with \with-url #"http://lilypond.org/"
    \line { LilyPond \simple #(lilypond-version) (http://lilypond.org/) }
  }
}

global = {
  \key f \minor
  \time 3/4
  \accidentalStyle default

}




music = {
  \global
  \tempo 4 = 125
  % Pickup measure
  \partial 4
  f |

  bes2 des'4 | c'2 d'4 | ees' d' c' | bes2 g4 |
  des' c' bes | c'2 aes4 | f aes f | c' g c' | bes f bes | f2 f4 |
  bes2 des'4 | c'2 d'4 | ees' d' c' | bes2 g4 | % TODO add grace note
  des' c' bes | c'2 aes4 | f8 g aes4 f | c' g  c' | bes f bes | f2 r4      
   
   % 115 BPM in 4/4 == 172.5 in 12/8
  \time 12/8
  \tempo 4 = 173 
  \partial 4 
  bes8 c'  
  
  des'8 c' bes  bes des' bes c'4  a4 bes8 c' |
  des' c' bes bes ees' des' c'2 bes8 c' |
  des'8 c' bes  bes des' bes c'4  a4 ees'8 des' | 
  c' r c' a g a bes2. |
  
%   des'8. c'16 bes8 bes des' bes c' r a4 
%   bes8 c' des' c' bes bes ees' des' c'2 
%   bes8 c' des' c' bes bes des' bes c' r a4 
%   ees'8 des' c' r c' a g a bes2
%   
   \time 5/4
   \tempo 4 = 145
   bes8 f bes c' des' bes c' es'16 des' c'8 bes
   \time 4/4
   \tempo 4 = 150
   a bes16 a g8 a bes4 f |
   bes4 des'4 c'8 bes16 c' des'8 es' |
   c' es'16 des' c'8 bes a g16 a bes8 c' |
   des' bes16 c' des'8 es' c' es'16 des' c'8 bes a bes16 a g8 a bes4 f |
   bes des' c'8 bes16 c' des'8 es' c' es'16 des' c'8 bes a g16 a bes8 c' |
   des' bes16 c' des'8 es' c' es'16 des' c'8 bes a g16 a bes8 c' des'2 |
   c'4 bes a2. des'4 c'8 des' c'4 bes bes2 a2. \startTrillSpan bes4 \stopTrillSpan bes2. 
%   bes8 f bes c' des' bes c' es'16 des' c'8 bes a bes16 a g8 a bes4 f
%   bes4 des'4 c'8 bes16 c' des'8 es' c' es'16 des' c'8 bes a g16 a bes8 c' 
%   des' bes16 c' des'8 es' c' es'16 des' c'8 bes a bes16 a g8 a bes4 f
  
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