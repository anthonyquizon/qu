
e←@+27 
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
