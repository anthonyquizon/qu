#!/usr/bin/env bqn
⟨F,vm,code⟩←•Import "lib.bqn"
⟨rs,shade,red,blue,grey,Gradient⟩←code
e←@+27 ⋄ fr←1÷30 ⋄ nl←@+10                                        # fr: frames per second
# BQN primitive glyphs: functions, 1-modifiers, 2-modifiers
gl←⟨
  "+-×÷⋆√⌊⌈|¬∧∨<>≠=≤≥≡≢⊣⊢⥊∾≍⋈↑↓↕«»⌽⍉/⍋⍒⊏⊑⊐⊒∊⍷⊔!"
  "˙˜˘¨⌜⁼´˝`"
  "∘○⊸⟜⌾⊘◶⎉⚇⍟⎊"
⟩

# max 
Repr←{𝕊: ⋈𝕩⊑shade }

Fmt‿· ← F ⟨
  •Type
  •Decompose
  gl
  Repr                        # Format number
⟩

Out←{
  n←1-˜≠shade
  •Out Fmt ⌊0.5+n×𝕩÷(⌈´-⌊´)⥊𝕩
}

⟨Range⟩←•MakeRand 0
#z←2‿2‿3‿9⥊10 Range 100
#•SHOW z
#Out z
#•Out rs


Input⇐{
   𝕊@:𝕊•term.CharN@
;  𝕊𝕩:𝕩=e?𝕩∾e𝕊•term.CharN@
;  𝕊𝕩:𝕩<@+128?⟨𝕩⟩
;  𝕊𝕩:𝕩<@+224?•FromUTF8𝕩∾⟨•term.CharN@⟩
;  𝕊𝕩:𝕩<@+240?•FromUTF8𝕩∾⟨•term.CharN@,•term.CharN@⟩
;  𝕊𝕩:        •FromUTF8𝕩∾⟨•term.CharN@,•term.CharN@,•term.CharN@⟩
; e𝕊0:@
; e𝕊𝕩:⊑𝕩∊∾'~'∾+⟜(↕26)¨"Aa"?𝕩
; e𝕊𝕩:𝕩⋄𝕩∾e𝕊•term.CharN@
}

Write←{
  •SHOW 𝕨
  𝕩
}



#Postcompile←{
  #bc‿const‿blk‿bdy‿(s‿e)‿tok ← 𝕩
  #ba‿·‿·‿· ← vm.inst
  #Se←≠(>/⊢)∾⟜≠{(⊏˜𝕨)𝕊⍟(≠○(¯1⊸⊑))𝕩∾𝕩⊏𝕨}⟨0⟩˙
  #m←(≠↑·/⁼Se) (↕≠bc)+1+ba(⊣⊏˜≠⊸>×⊢)bc

  ## Patch all assignments and sets

  ##•SHOW [b,m, m∧⟨varm⟩∊˜b, m∧⟨setn,setu⟩∊˜b]
  ## starts bdy indices ⊑¨bdy
  #starts←⊑¨bdy
  #n←⊑const⊐@

  ## NOTE pop is reversed 
  #p←/m∧bc∊setn‿setu                                                         # offset by setn and setu args

  ## TODO find position and shift by arg numbers
  ## fn1c takes current top as input and should return the same as output like •SHOW  
  #in←⟨push, ≠const, fn1c⟩¨p                                                 # build insertion inclusive of current opcode and args
  
  ## TODO assign location and run with fn2c
  #{
    #c←1+(≠¨in)⌾(p⊸⊏) 0¨bc                                                   # expand values eg 1 1 1 1 5 1 1
    #o←(+`c)-c                                                               # offset positions of every old word
    #m←∧⟜»c/1≠c
    #bc↩(∾in)⌾((/m)⊸⊏) c/bc
    #bdy↩(⊑⟜o)⌾⊑¨bdy
    #s‿e↩c⊸/¨s‿e

    ## TODO fix tok
  #}
  
  #⟨bc, const∾⟨Write⟩, blk, bdy, s‿e, tok⟩
#}

#re←•ReBQN {Postcompile⇐Postcompile}
