; Guilty Gear Xrd REV 2 - Sol Badguy - Left Position
; Movement: Arrow keys
; P=J, K=U, S=I, H=O, D= L
; Taunt=M, SP=P, PKS=K, HS+D=N

#NoEnv
;SendMode Input
SetWorkingDir %A_ScriptDir%
SetKeyDelay, 50, 50

HotkeyText := "Sol Badguy - Left Position`n"
. "Numpad9 ~ Gun Flame [236P]`n"
. "Numpad8 ~ Gun Flame Feint [214P]`n"
. "Numpad7 ~ Volcanic Viper [623S] (ground S version)`n"
. "Numpad6 ~ Knockdown [214K] (follow-up after Volcanic Viper)`n"
. "Numpad5 ~ Bandit Revolver [236K] (ground version)`n"
. "Numpad4 ~ Bandit Bringer [236[K]] (hold K)`n"
. "Numpad3 ~ Riot Stamp [214K]`n"
. "Numpad2 ~ Break [j.214K] (jumping special)`n"
. "Numpad1 ~ Ground Viper [214S] (mash during move to extend)`n"
. "Numpad0 ~ Fafnir [41236H]`n"
. "F1 ~ Tyrant Rave ver. beta [632146H]`n"
. "F2 ~ Dragon Install [214214H]`n"
. "F3 ~ DI Tyrant Rave ver. beta [632146H] (during Dragon Install)`n"
. "F11 ~ Activate Instant Kill Mode [P+K+S+H] (grounded neutral)`n"
. "F12 ~ Branding Breach [236236H] (after Instant Kill Mode)`n"
. "`nDuring Dragon Install, the matching specials above use their DI-enhanced versions.`n"

HotkeyFile := A_ScriptDir . "\hotkeys_list.txt"
FileDelete, %HotkeyFile%
FileAppend, %HotkeyText%, %HotkeyFile%

Return

;=======================================================================================
;SPECIAL MOVES
;=======================================================================================

; Gun Flame - 236P (P=J)
Numpad9::
Send {Down down}
Send {Right down}
Send {Down up}J{Right up}
return

; Gun Flame (Feint) - 214P (P=J)
Numpad8::
Send {Down down}
Send {Left down}
Send {Down up}J{Left up}
return

; Volcanic Viper - 623S (first listed button alternative; ground version)
; The Air OK version is not separately bound. DI has an enhanced version on this input.
Numpad7::
Send {Right}
Send {Down down}
Send {Right down}I{Down up}{Right up}
return

; Knockdown - 214K (input after Volcanic Viper connects/cancels)
Numpad6::
Send {Down down}
Send {Left down}
Send {Down up}U{Left up}
return

; Bandit Revolver - 236K (ground version)
; The Air OK version is not separately bound. DI has an enhanced version on this input.
Numpad5::
Send {Down down}
Send {Right down}
Send {Down up}U{Right up}
return

; Bandit Bringer - 236[K] (held K, maps to U)
Numpad4::
Send {Down down}
Send {Right down}
Send {Down up}
Send {U down}
Sleep, 300
Send {U up}{Right up}
return

; Riot Stamp - 214K
; DI has an enhanced version on this input.
Numpad3::
Send {Down down}
Send {Left down}
Send {Down up}U{Left up}
return

; Break - j.214K (jumping special; start with a neutral jump)
; DI has an enhanced version on this input.
Numpad2::
Send {Up}
Sleep, 100
Send {Down down}
Send {Left down}
Send {Down up}U{Left up}
return

; Ground Viper - 214S
; Dustloop recommends rapidly mashing directions/buttons during the move to extend it.
; This binding sends the initial motion and S attack only.
Numpad1::
Send {Down down}
Send {Left down}
Send {Down up}I{Left up}
return

; Fafnir - 41236H (H=O)
; DI has an enhanced version on this input.
Numpad0::
Send {Left down}
Send {Down down}
Send {Left up}
Send {Right down}
Send {Down up}O{Right up}
return

;=======================================================================================
;OVERDRIVES - COMMON FUNCTION KEYS
;=======================================================================================

; Tyrant Rave ver. beta - 632146H (first listed alternative; H=O)
F1::
Send {Right down}
Send {Down down}
Send {Right up}
Send {Left down}
Send {Down up}
Send {Right down}
Send {Left up}O{Right up}
return

; Dragon Install - 214214H (H=O)
; Dustloop notes the move is Air OK; this binding uses the ground activation.
F2::
Send {Down down}
Send {Left down}
Send {Down up}
Send {Left up}
Send {Down down}
Send {Left down}
Send {Down up}O{Left up}
return

; DI Tyrant Rave ver. beta - 632146H (requires Dragon Install)
F3::
Send {Right down}
Send {Down down}
Send {Right up}
Send {Left down}
Send {Down up}
Send {Right down}
Send {Left up}O{Right up}
return

;=======================================================================================
;INSTANT KILL - COMMON FUNCTION KEYS
;=======================================================================================

; Activate Instant Kill Mode - P+K+S+H while grounded and neutral.
; P=J, K=U, S=I, H=O. Dust is not part of this input.
F11::
SetKeyDelay, 0
Send {J down}{U down}{I down}{O down}
Sleep, 50
Send {J up}{U up}{I up}{O up}
SetKeyDelay, 50, 50
return

; Branding Breach - 236236H (requires Instant Kill Mode; H=O)
F12::
Send {Down down}
Send {Right down}
Send {Down up}
Send {Right up}
Send {Down down}
Send {Right down}
Send {Down up}O{Right up}
return
