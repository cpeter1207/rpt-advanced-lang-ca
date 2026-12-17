no-links =
    .text = CAP ENLLAÇ
    .tts = Cap enllaç
    .morse = CAP ENLLAC

incoming-text =
    .text = { $source } diu: { $body }
    .tts = { $kind ->
        [node] El node { $source } diu: { $body }
       *[callsign] { $source } diu: { $body }
        }
    .morse = { $source } DIU { $body }

peer-connected-local =
    .text = { $peer } s’ha connectat
    .tts = { $peer } s’ha connectat
    .morse = { $peer } CONNECTAT

peer-disconnected-local =
    .text = { $peer } s’ha desconnectat
    .tts = { $peer } s’ha desconnectat
    .morse = { $peer } DESCONNECTAT

link-status =
    .text = { $count ->
        [1] ENLLAÇ { $peer } { $mode ->
            [transceive] TRANSMISSIÓ I RECEPCIÓ
            [monitor] ESCOLTA
           *[local] LOCAL
        }
       *[other] { $count } ENLLAÇOS { $peer } { $mode ->
            [transceive] TRANSMISSIÓ I RECEPCIÓ
            [monitor] ESCOLTA
           *[local] LOCAL
        }
    }
    .tts = { $count ->
        [1] Enllaç { $peer } { $mode ->
            [transceive] transmissió i recepció
            [monitor] escolta
           *[local] local
        }
       *[other] { $count } enllaços { $peer } { $mode ->
            [transceive] transmissió i recepció
            [monitor] escolta
           *[local] local
        }
    }
    .morse = { $count ->
        [1] ENLLAC { $peer } { $mode ->
            [transceive] TX RX
            [monitor] ESCOLTA
           *[local] LOCAL
        }
       *[other] { $count } ENLLACOS { $peer } { $mode ->
            [transceive] TX RX
            [monitor] ESCOLTA
           *[local] LOCAL
        }
    }

last-keyed-none =
    .text = CAP TRANSMISSIÓ ANTERIOR
    .tts = Encara no ha transmès cap estació
    .morse = CAP TX ANTERIOR

last-keyed =
    .text = ÚLTIMA TRANSMISSIÓ: { $peer }
    .tts = Últim node que ha transmès: { $peer }
    .morse = ULTIMA TX { $peer }

peer-connected-third-party =
    .text = { $first } S’HA CONNECTAT A { $second }
    .tts = { $first } s’ha connectat a { $second }
    .morse = { $first } CONNECTAT A { $second }

peer-disconnected-third-party =
    .text = { $first } S’HA DESCONNECTAT DE { $second }
    .tts = { $first } s’ha desconnectat de { $second }
    .morse = { $first } DESCONNECTAT DE { $second }

day-of-week =
    .text = { $day ->
        [sunday] diumenge
        [monday] dilluns
        [tuesday] dimarts
        [wednesday] dimecres
        [thursday] dijous
        [friday] divendres
        *[saturday] dissabte
    }
    .tts = { $day ->
        [sunday] diumenge
        [monday] dilluns
        [tuesday] dimarts
        [wednesday] dimecres
        [thursday] dijous
        [friday] divendres
        *[saturday] dissabte
    }
    .morse = { $day ->
        [sunday] DIUMENGE
        [monday] DILLUNS
        [tuesday] DIMARTS
        [wednesday] DIMECRES
        [thursday] DIJOUS
        [friday] DIVENDRES
        *[saturday] DISSABTE
    }

greeting-morning =
    .text = Bon dia
    .tts = Bon dia
    .morse = BON DIA

greeting-afternoon =
    .text = Bona tarda
    .tts = Bona tarda
    .morse = BONA TARDA

greeting-evening =
    .text = Bona nit
    .tts = Bona nit
    .morse = BONA NIT

time-announcement =
    .text = { $greeting_text }. Hora: { $time }.
    .tts = { $greeting_tts }. Hora: { $time }.
    .morse = { $time }

# The renderer supplies distinct written and spoken clock components. The join
# argument keeps the locale's component order when the controller assembles PCM.
clock-twelve-hour =
    .text = { $clock }
    .tts = { $exact_hour ->
        [yes] { $hour ->
            [dotze] { $period ->
                [am] mitjanit
               *[pm] migdia
            }
           *[other] { $hour }{ $join }en punt{ $join }{ $period ->
                [am] del matí
               *[pm] de la tarda
            }
        }
       *[no] { $hour }{ $join }{ $minute }{ $include_seconds ->
            [yes] { $join }i{ $join }{ $second }{ $join }{ $second_number ->
                [1] segon
               *[other] segons
            }
           *[no] { "" }
        }{ $join }{ $period ->
            [am] del matí
           *[pm] de la tarda
        }
    }
    .morse = { $clock }

clock-twenty-four-hour =
    .text = { $clock }
    .tts = { $exact_hour ->
        [yes] { $hour ->
            [zero] mitjanit
            [dotze] migdia
           *[other] { $hour }{ $join }en{ $join }punt
        }
       *[no] { $hour }{ $join }{ $minute }{ $include_seconds ->
            [yes] { $join }i{ $join }{ $second }{ $join }{ $second_number ->
                [1] segon
               *[other] segons
            }
           *[no] { "" }
        }
    }
    .morse = { $clock }

clock-padded =
    .text = { $number }
    .tts = zero{ $join }{ $number ->
        [0] zero
       *[other] { clock-cardinal.tts }
    }
    .morse = { $number }

clock-cardinal =
    .text = { $number }
    .tts = { $number ->
        [0] zero
        [1] u
        [2] dos
        [3] tres
        [4] quatre
        [5] cinc
        [6] sis
        [7] set
        [8] vuit
        [9] nou
        [10] deu
        [11] onze
        [12] dotze
        [13] tretze
        [14] catorze
        [15] quinze
        [16] setze
        [17] disset
        [18] divuit
        [19] dinou
        [20] vint
        [21] vint-i-u
        [22] vint-i-dos
        [23] vint-i-tres
        [24] vint-i-quatre
        [25] vint-i-cinc
        [26] vint-i-sis
        [27] vint-i-set
        [28] vint-i-vuit
        [29] vint-i-nou
        [30] trenta
        [31] trenta-u
        [32] trenta-dos
        [33] trenta-tres
        [34] trenta-quatre
        [35] trenta-cinc
        [36] trenta-sis
        [37] trenta-set
        [38] trenta-vuit
        [39] trenta-nou
        [40] quaranta
        [41] quaranta-u
        [42] quaranta-dos
        [43] quaranta-tres
        [44] quaranta-quatre
        [45] quaranta-cinc
        [46] quaranta-sis
        [47] quaranta-set
        [48] quaranta-vuit
        [49] quaranta-nou
        [50] cinquanta
        [51] cinquanta-u
        [52] cinquanta-dos
        [53] cinquanta-tres
        [54] cinquanta-quatre
        [55] cinquanta-cinc
        [56] cinquanta-sis
        [57] cinquanta-set
        [58] cinquanta-vuit
        [59] cinquanta-nou
       *[other] { $number }
    }
    .morse = { $number }

binding-node =
    .text = { $node }
    .tts = node,{ $digits }
    .morse = { $node }

binding-date =
    .text = { $date }
    .tts = { $date }
    .morse = { $date }

binding-time =
    .text = { $clock }
    .tts = { $clock }
    .morse = { $clock }

site-time =
    .text = { $time }
    .tts = Hora: { $time }.
    .morse = { $time }

site-temperature =
    .text = Temperatura: { $temperature }
    .tts = La temperatura és de { $temperature }.
    .morse = TEMP { $temperature }

site-link-status =
    .text = { $links }
    .tts = { $links }
    .morse = { $links }

site-value-unavailable =
    .text = { $label }: no disponible
    .tts = { $label }: no disponible.
    .morse = { $label } NO DISP

site-query-unavailable =
    .text = Lectura sol·licitada no disponible
    .tts = La lectura demanada del lloc no està disponible.
    .morse = LECTURA NO DISP

site-meter-report =
    .text = { $label }: { $value }{ $unit }
    .tts = { $label }: { $value }{ $unit }.
    .morse = { $label } { $value }{ $unit }

site-input-active =
    .text = { $label }: actiu
    .tts = { $label }: actiu.
    .morse = { $label } ACTIU

site-input-inactive =
    .text = { $label }: inactiu
    .tts = { $label }: inactiu.
    .morse = { $label } INACTIU

site-unit-volts =
    .text = volts
    .tts = volts
    .morse = V

site-unit-amps =
    .text = amperes
    .tts = amperes
    .morse = A

site-unit-celsius =
    .text = graus Celsius
    .tts = graus Celsius
    .morse = C

site-unit-watts =
    .text = watts
    .tts = watts
    .morse = W

site-unit-joules =
    .text = joules
    .tts = joules
    .morse = J

site-unit-rpm =
    .text = RPM
    .tts = revolucions per minut
    .morse = RPM

site-unit-percent =
    .text = per cent
    .tts = per cent
    .morse = PER CENT

loop-rejected =
    .text = ENLLAÇ AL NODE { $node } REBUTJAT: CREARIA UN BUCLE
    .tts = S’ha rebutjat la connexió a { $node } per evitar un bucle d’enllaços
    .morse = ENLLAC A { $node } REBUTJAT PER BUCLE

remote-command-unsupported =
    .text = EL NODE { $node } NO ADMET ORDRES REMOTES
    .tts = { $node } no admet ordres remotes
    .morse = NODE { $node } SENSE ORDRES REMOTES

echo-peer-identity =
    .text = { $mode ->
        [callsign] { $callsign }
        [both] node { $node } { $callsign }
       *[node] node { $node }
    }
    .tts = { $mode ->
        [callsign] { $callsign }
        [both] node { $node } { $callsign }
       *[node] node { $node }
    }
    .morse = { $mode ->
        [callsign] { $callsign }
        [both] NODE { $node } { $callsign }
       *[node] NODE { $node }
    }

priority-group-selected =
    .text = { $group }: NODE { $peer } CONNECTAT
    .tts = { $group }. { $peer } s’ha connectat
    .morse = { $group } NODE { $peer } CONNECTAT

priority-group-unavailable =
    .text = { $group } NO DISPONIBLE
    .tts = { $group } no està disponible
    .morse = { $group } NO DISP

scheduled-link-change =
    .text = { $direction ->
        [connect] Connexió a { $target } en { $time_remaining }
       *[disconnect] Desconnexió de { $target } en { $time_remaining }
        }
    .tts = { scheduled-link-change.text }
    .morse = { $direction ->
        [connect] CONNEXIO A { $target } EN { $time_remaining }
       *[disconnect] DESCONNEXIO DE { $target } EN { $time_remaining }
        }

repeater-timed-out =
    .text = El repetidor ha arribat al límit de transmissió al cap de { $duration }.
    .tts = El repetidor ha arribat al límit de transmissió al cap de { $duration }.
    .morse = LIMIT TX EN { $duration }

repeater-timeout-cleared =
    .text = S’ha restablert el temporitzador del repetidor.
    .tts = S’ha restablert el temporitzador del repetidor.
    .morse = LIMIT TX RESTABLERT

duration-unit =
    .text = { $unit ->
        [month] { $count ->
            [one] { $count } mes
           *[other] { $count } mesos
            }
        [week] { $count ->
            [one] { $count } setmana
           *[other] { $count } setmanes
            }
        [day] { $count ->
            [one] { $count } dia
           *[other] { $count } dies
            }
        [hour] { $count ->
            [one] { $count } hora
           *[other] { $count } hores
            }
        [minute] { $count ->
            [one] { $count } minut
           *[other] { $count } minuts
            }
       *[second] { $count ->
            [one] { $count } segon
           *[other] { $count } segons
            }
        }
    .tts = { duration-unit.text }
    .morse = { $count }{ $unit ->
        [month] M
        [week] W
        [day] D
        [hour] H
        [minute] M
       *[second] S
        }

duration-join =
    .text = { $position ->
        [last] { $head } i { $tail }
       *[more] { $head }, { $tail }
        }
    .tts = { duration-join.text }
    .morse = { $head } { $tail }

parrot-levels =
    .text = Nivell de pic: { $peak_dbfs } dBFS. Nivell eficaç: { $rms_dbfs } dBFS.
    .tts = Nivell de pic: { $peak_dbfs } dBFS. Nivell eficaç: { $rms_dbfs } dBFS.
    .morse = PIC { $peak_dbfs } DBFS RMS { $rms_dbfs } DBFS
pad-test-empty =
    .text = cap dígit
    .tts = cap dígit
    .morse = CAP DIGIT
pad-test-overflow =
    .text = massa dígits
    .tts = massa dígits
    .morse = MASSA DIGITS
dtmf-symbol =
    .text = { $symbol }
    .tts = { $kind ->
        [star] asterisc
        [pound] coixinet
       *[other] { $symbol }
        }
    .morse = { $kind ->
        [star] ASTERISC
        [pound] COIXINET
       *[other] { $symbol }
        }

# Remote-base results. Selector numbers are stable machine identifiers.
remote-applied =
    .text = { remote-applied.tts }
    .tts = Ordre de la ràdio remota executada.
    .morse = REMOT OK
remote-error =
    .text = { remote-error.tts }
    .tts = { $reason ->
        [busy] La ràdio remota està ocupada. Torneu-ho a provar.
        [stopped] La ràdio remota no està disponible.
        [stale_source] Ordre de la ràdio remota cancel·lada.
       *[rejected] Ha fallat l’ordre de la ràdio remota. Error { $code }.
        }
    .morse = REMOTE { $reason ->
        [busy] OCUPAT
        [stopped] NO DISP
        [stale_source] CANCEL-LAT
       *[rejected] ERR { $code }
        }
remote-unit =
    .text = { remote-unit.tts }
    .tts = { $units ->
        [1] hertzs
        [2] mil·liwatts
        [3] D C S
        [4] decibels
        [5] paraules per minut
        [6] relació
       *[0] { "" }
        }
    .morse = { $units ->
        [1] HZ
        [2] MW
        [3] DCS
        [4] DB
        [5] PPM
        [6] RELACIO
       *[0] { "" }
        }
remote-setting-name =
    .text = { remote-setting-name.tts }
    .tts = { $selector ->
        [1] Freqüència de recepció
        [2] Freqüència de transmissió
        [3] Mode
        [4] Amplada de la banda de pas
        [5] V F O de recepció
        [6] V F O de transmissió
        [7] Freqüències separades
        [8] Desplaçament del repetidor
        [9] Sintonia incremental de recepció
        [10] Sintonia incremental de transmissió
        [11] Potència de transmissió
        [12] C T C S S de transmissió
        [13] C T C S S de recepció
        [14] D C S de transmissió
        [15] D C S de recepció
        [16] Codificació C T C S S
        [17] Descodificació C T C S S
        [20] Polsador de transmissió
        [21] Detecció de portadora
        [100] Guany d’àudio
        [101] Guany de radiofreqüència
        [102] Guany del micròfon
        [103] Silenciador
        [104] Compressió
        [105] Control automàtic de guany
        [106] Desplaçament de freqüència intermèdia
        [107] Preamplificador
        [108] Atenuador
        [109] Reducció de soroll
        [110] Filtre de rebuig estret
        [111] Velocitat del manipulador
        [200] Antena
        [300] Supressor de soroll impulsiu
        [301] Reducció de soroll activada
        [302] Filtre de rebuig automàtic
        [303] Filtre de rebuig manual
        [304] Compressor activat
        [305] Acoblador d’antena activat
        [306] Escolta
        [307] Sintonia incremental de recepció activada
        [308] Sintonia incremental de transmissió activada
        [400] Font de codificació
        [401] Font del senyal de descodificació
        [402] Font de programació de la descodificació
        [403] D C S de transmissió invertit
        [404] D C S de recepció invertit
       *[other] Ajust { $selector }
        }
    .morse = AJ { $selector }
remote-value =
    .text = { remote-value.tts }
    .tts = { remote-setting-name.tts }: { $value } { remote-unit.tts }.
    .morse = { remote-setting-name.morse } { $value } { remote-unit.morse }
remote-state =
    .text = { remote-state.tts }
    .tts = { $state ->
        [requested] Ajustos sol·licitats.
        [applied] Ajustos aplicats.
        [observed] Ajustos observats.
       *[memory] Ajustos de la memòria.
        } { $available ->
        [0] No disponible.
       *[1] { "" }
        }
    .morse = { $state ->
        [requested] SOL
        [applied] APL
        [observed] OBS
       *[memory] MEM
        } { $available ->
        [0] N D
       *[1] { "" }
        }
remote-field-name =
    .text = { remote-field-name.tts }
    .tts = { $field ->
        [rx_hz] Recepció en hertzs
        [tx_hz] Transmissió en hertzs
        [mode] Mode
        [bandwidth_hz] Banda de pas en hertzs
        [rx_vfo] V F O de recepció
        [tx_vfo] V F O de transmissió
        [split] Freqüències separades activades
        [offset_hz] Desplaçament en hertzs
        [rit_hz] Sintonia incremental de recepció en hertzs
        [rit_enabled] Sintonia incremental de recepció activada
        [xit_hz] Sintonia incremental de transmissió en hertzs
        [xit_enabled] Sintonia incremental de transmissió activada
        [power_mw] Potència en mil·liwatts
        [channel] Canal
        [encode_source] Font del codificador
        [encode_control_source] Font de control del codificador
        [encode_enabled] Codificador activat
        [encode_ctcss_tenths_hz] Codificació C T C S S en hertzs
        [encode_dcs_bits] Codi D C S de codificació
        [encode_inverted] Codificació invertida
        [decode_source] Font del descodificador
        [decode_control_source] Font de control del descodificador
        [decode_enabled] Descodificador activat
        [decode_ctcss_tenths_hz] Descodificació C T C S S en hertzs
        [decode_dcs_bits] Codi D C S de descodificació
        [decode_inverted] Descodificació invertida
        [tx_inhibited] Transmissió inhibida
        [receive_permitted] Recepció permesa
        [serviced_ptt] P T T aplicat
        [running] Exploració en curs
        [paused] Exploració en pausa
        [list] Llista d’exploració
        [activity_hold] Retenció per activitat
        [direction] Direcció d’exploració
        [priority] Memòria prioritària
        [failed_memory] Memòria amb error
        [last_error] Últim error d’exploració
        [deadline_ms] Acció següent en mil·lisegons
        [skipped] Elements omesos
        [dwell_ms] Temps de permanència en mil·lisegons
        [resume_delay_ms] Retard de represa en mil·lisegons
       *[memory] Memòria actual
        }
    .morse = { $field ->
        [rx_hz] RX HZ
        [tx_hz] TX HZ
        [mode] MODE
        [bandwidth_hz] BANDA HZ
        [rx_vfo] RX VFO
        [tx_vfo] TX VFO
        [split] SEP
        [offset_hz] DESP HZ
        [rit_hz] RIT HZ
        [rit_enabled] RIT
        [xit_hz] XIT HZ
        [xit_enabled] XIT
        [power_mw] POT MW
        [channel] CAN
        [encode_source] COD FONT
        [encode_control_source] COD CTRL
        [encode_enabled] COD
        [encode_ctcss_tenths_hz] COD HZ
        [encode_dcs_bits] COD DCS
        [encode_inverted] COD INV
        [decode_source] DEC FONT
        [decode_control_source] DEC CTRL
        [decode_enabled] DEC
        [decode_ctcss_tenths_hz] DEC HZ
        [decode_dcs_bits] DEC DCS
        [decode_inverted] DEC INV
        [tx_inhibited] TX INH
        [receive_permitted] RX OK
        [serviced_ptt] PTT APL
        [running] EXPL
        [paused] PAUSA
        [list] LLISTA
        [activity_hold] RET
        [direction] DIR
        [priority] PRI
        [failed_memory] MEM ERROR
        [last_error] ERR EXPL
        [deadline_ms] SEG MS
        [skipped] OMES
        [dwell_ms] PERM MS
        [resume_delay_ms] REP MS
       *[memory] MEM
        }
remote-field-value =
    .text = { remote-field-value.tts }
    .tts = { $field ->
        [mode] { $enum ->
            [1] F M
            [2] A M
            [3] Banda lateral superior
            [4] Banda lateral inferior
           *[other] { $value }
            }
        [encode_source] { $enum ->
            [1] D S P del controlador
            [2] Externa
            [3] Ràdio
           *[other] { $value }
            }
        [decode_source] { $enum ->
            [1] D S P del controlador
            [2] Externa
            [3] Ràdio
           *[other] { $value }
            }
       *[other] { $value }
        }
    .morse = { $field ->
        [mode] { $enum ->
            [1] FM
            [2] AM
            [3] USB
            [4] LSB
           *[other] { $value }
            }
       *[other] { $value }
        }
remote-field =
    .text = { remote-field.tts }
    .tts = { remote-field-name.tts } { $available ->
        [0] no disponible
       *[1] { remote-field-value.tts }
        }.
    .morse = { remote-field-name.morse } { $available ->
        [0] N D
       *[1] { remote-field-value.morse }
        }
remote-entry =
    .text = { remote-entry.tts }
    .tts = { $catalog ->
        [memories] Memòria
       *[scans] Llista d’exploració
        } { $selector }, { $name }.
    .morse = { $catalog ->
        [memories] MEM
       *[scans] EXPL
        } { $selector } { $name }
remote-capability =
    .text = { remote-capability.tts }
    .tts = { remote-setting-name.tts }, { $selector }. Lectura { $read }, escriptura { $write }. De { $minimum } a { $maximum } { remote-unit.tts }, { $places } decimals.
    .morse = AJ { $selector } L { $read } E { $write } MIN { $minimum } MAX { $maximum } { remote-unit.morse } DEC { $places }
remote-choice =
    .text = { remote-choice.tts }
    .tts = Selector { $selector }, opció { $value }.
    .morse = AJ { $selector } VAL { $value }
remote-empty =
    .text = { remote-empty.tts }
    .tts = No hi ha més { $catalog ->
        [capabilities] ajustos
        [memories] memòries
       *[scans] llistes d’exploració
        }.
    .morse = FI { $catalog ->
        [capabilities] AJ
        [memories] MEM
       *[scans] EXPL
        }

dtmf-macro-stopped =
    .text = Macro d’ordres aturada
    .tts = Macro d’ordres aturada
    .morse = MACRO ATURADA

phone-authentication =
    .text = { $state ->
        [login] Marqueu el número de bústia i després el coixinet
        [password] Introduïu la contrasenya i premeu el coixinet
        [authenticated] Bústia autenticada
        [unavailable] L’operació demanada no està disponible
        [failed] L’ordre ha fallat
       *[retry] Accés fallit. Marqueu el número de bústia i després el coixinet
        }
    .tts = { $state ->
        [login] Marqueu el vostre número de bústia i després el coixinet
        [password] Introduïu el codi d’accés i premeu el coixinet
        [authenticated] Bústia autenticada
        [unavailable] L’operació demanada no està disponible
        [failed] L’ordre ha fallat
       *[retry] Accés fallit. Marqueu el número de bústia i després el coixinet
        }
    .morse = { $state ->
        [login] BUSTIA COIXINET
        [password] CODI COIXINET
        [authenticated] ACCES OK
        [unavailable] OPERACIO NO DISP
        [failed] FALLADA ORDRE
       *[retry] FALLADA ACCES BUSTIA COIXINET
        }

operation-result =
    .text = { operation-result.tts }
    .tts = { $result ->
        [unavailable] L’operació demanada no està disponible
        [muted] Silenciat
        [unmuted] Silenci desactivat
        [failed] L’ordre ha fallat
       *[completed] Ordre executada
        }
    .morse = { $result ->
        [unavailable] OPERACIO NO DISP
        [muted] SILENCIAT
        [unmuted] AUDIO ACTIU
        [failed] FALLADA ORDRE
       *[completed] ORDRE EXECUTADA
        }

phone-dial-failure =
    .text = { phone-dial-failure.tts }
    .tts = { $reason ->
        [busy] La línia està ocupada.
        [unanswered] No s’ha respost a la trucada.
        [declined] S’ha rebutjat la trucada.
       *[failed] No s’ha pogut completar la trucada.
        }
    .morse = FALLADA TRUCADA

voice-menu =
    .text = { voice-menu.tts }
    .tts = { $state ->
        [mailbox] Número de bústia, seguit de { $terminator }.
        [pin] Codi d’accés i després { $terminator }. { voice-menu-back.tts }
        [retry] Accés fallit. Número de bústia i després { $terminator }.
        [menu] { $voice ->
                [shown] 1 escoltar missatges. 2 deixar un missatge.
               *[hidden] { "" }
            } { $phone ->
                [shown] 3 telèfon cap a ràdio.
               *[hidden] { "" }
            } { $announcement ->
                [shown] 4 avisos.
               *[hidden] { "" }
            } Acabeu amb { $terminator }.
        [folders] 1 rebuts, 2 desats. { voice-menu-back.tts }
        [inbox] 1 escoltar, 2 saltar, 3 desar, 4 esborrar. { voice-menu-back.tts }
        [empty] No hi ha més missatges. { voice-menu-back.tts }
        [destination] Número de la bústia de destinació i després { $terminator }. { voice-menu-back.tts }
        [record-rf] Premeu el P T T per gravar. Deixeu-lo anar per acabar. { voice-menu-back.tts }
        [record-phone] Graveu després del senyal. Acabeu amb { $terminator }. { voice-menu-back.tts }
        [review] Gravació preparada. 1 escoltar, 2 repetir, 3 { $review_action ->
                [send] enviar
               *[save] desar
            }. { voice-menu-back.tts }
        [saved] Desat.
        [full] La bústia és plena.
        [interval] Interval en minuts i després { $terminator }. { voice-menu-back.tts }
        [announcement] 0 avís nou. 1 avisos existents. { voice-menu-back.tts }
       *[unavailable] L’operació demanada no està disponible.
        }
    .morse = { $state ->
        [mailbox] BUSTIA { $terminator }
        [pin] CODI { $terminator } { voice-menu-back.morse }
        [retry] FALLADA ACCES BUSTIA { $terminator }
        [menu] { $voice ->
                [shown] 1 ESCOLTAR 2 DEIXAR MISSATGE
               *[hidden] { "" }
            } { $phone ->
                [shown] 3 TELEFON RADIO
               *[hidden] { "" }
            } { $announcement ->
                [shown] 4 AVISOS
               *[hidden] { "" }
            } ACABEU AMB { $terminator }
        [folders] 1 REBUTS 2 DESATS { voice-menu-back.morse }
        [inbox] 1 ESCOLTAR 2 SALTAR 3 DESAR 4 ESBORRAR { voice-menu-back.morse }
        [empty] NO HI HA MES MISSATGES { voice-menu-back.morse }
        [destination] BUSTIA DESTINACIO { $terminator } { voice-menu-back.morse }
        [record-rf] PREMEU PTT PER GRAVAR DEIXEU ANAR PER ACABAR { voice-menu-back.morse }
        [record-phone] GRAVEU DESPRES DEL SENYAL ACABEU { $terminator } { voice-menu-back.morse }
        [review] 1 ESCOLTAR 2 REPETIR 3 { $review_action ->
                [send] ENVIAR
               *[save] DESAR
            } { voice-menu-back.morse }
        [saved] DESAT
        [full] BUSTIA PLENA
        [interval] INTERVAL MINUTS { $terminator } { voice-menu-back.morse }
        [announcement] 0 NOU 1 EXISTENTS { voice-menu-back.morse }
       *[unavailable] OPERACIO NO DISP
        }

voice-menu-back =
    .text = { voice-menu-back.tts }
    .tts = Tornar: { $back } zero, seguit de { $terminator }.
    .morse = TORNAR { $back } ZERO { $terminator }

voice-unread =
    .text = { voice-unread.tts }
    .tts = { $count ->
        [one] { $callsign } té un missatge nou.
       *[other] { $callsign } té { $count } missatges nous.
        }
    .morse = { $count ->
        [one] { $callsign } TE UN MISSATGE NOU
       *[other] { $callsign } TE { $count } MISSATGES NOUS
        }


voice-announcement-choice =
    .text = { voice-announcement-choice.tts }
    .tts = { $name }. 1 següent. 2 interval. 3 substituir. { voice-menu-back.tts }
    .morse = { $name } 1 SEGUENT 2 INTERVAL 3 SUBSTITUIR { voice-menu-back.morse }
