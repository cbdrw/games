#!/bin/bash
# Star Road: records every voice line with the Mac's built-in voices.
# Run in Terminal:  bash ~/Downloads/make-voices.command
set -e
OUT="$HOME/Desktop/star-road-voices"; rm -rf "$OUT"; mkdir -p "$OUT/pt" "$OUT/en"
# Pick the most natural voice installed: Premium > Enhanced > standard.
best() { # $1 = language code (pt_BR / en_US), $2 = preferred names (space separated)
  local list; list=$(say -v "?" | grep " $1 ")
  for q in "(Premium)" "(Enhanced)" ""; do
    for n in $2; do
      local v; v=$(echo "$list" | grep -E "^$n ${q//(/\\(}" | head -1 | sed -E 's/ +[a-z]{2}_[A-Z]{2} .*//')
      [ -n "$v" ] && { echo "$v"; return; }
    done
    if [ -n "$q" ] && [ -z "$3" ]; then local v; v=$(echo "$list" | grep -F "$q" | head -1 | sed -E 's/ +[a-z]{2}_[A-Z]{2} .*//'); [ -n "$v" ] && { echo "$v"; return; }; fi
  done
}
PT=$(best pt_BR "Luciana Fernanda"); EN=$(best en_US "Ava Zoe Samantha Allison Evan Nathan")
# Santa: a male voice, but only a natural-sounding one; otherwise the main voice, a little slower
SPT=$(best pt_BR "Felipe" strict); SEN=$(best en_US "Evan Nathan Tom Alex" strict)
case "$SPT" in *Premium*|*Enhanced*) ;; *) SPT=$PT;; esac
case "$SEN" in *Premium*|*Enhanced*) ;; *) SEN=$EN;; esac
[ -z "$PT" ] && { echo "No Portuguese (Brazil) voice found. See the steps in the Claude thread to download Luciana (Enhanced)."; exit 1; }
echo "Using: Portuguese = $PT | English = $EN | Santa = $SPT / $SEN"
case "$PT$EN" in *Premium*|*Enhanced*) ;; *) echo "Tip: these are the basic voices. Download the Premium/Enhanced ones first for a natural sound (steps in the Claude thread)."; esac
rec() { say -v "$1" -r "$2" --file-format=WAVE --data-format=LEI16@22050 -o "$OUT/$3/$4.wav" "$5"; printf "."; }
rec "$PT" 185 pt 11a0h4o 'Oi, Matheus! Vamos dar uma volta de carro!'
rec "$PT" 185 pt 1r2fypg 'Pra onde você quer ir? Escolhe uma bandeira!'
rec "$PT" 185 pt 1hbg7ph 'França! Vamos ver a Torre Eiffel!'
rec "$PT" 185 pt 1wy4lsw 'Arábia Saudita! Vamos correr no deserto!'
rec "$PT" 185 pt 1dqwbkc 'Brasil! Vamos pra praia!'
rec "$PT" 185 pt 11s0w8u 'Escolhe o seu carro!'
rec "$PT" 185 pt eam04j 'Carro de corrida do Papai Noel! Vrum vrum!'
rec "$PT" 185 pt vn156x 'Caminhão monstro de rena! Rodas gigantes!'
rec "$PT" 185 pt 17ttert 'Carro da raposa duende!'
rec "$PT" 185 pt tujtbk 'Ah, não! Os presentes do Papai Noel caíram do trenó! Passa por cima dos presentes pra pegar!'
rec "$PT" 185 pt pwfvq2 'Pegou um presente!'
rec "$PT" 185 pt 1vxzax6 'Mais um!'
rec "$PT" 185 pt k46k83 'Ho ho ho!'
rec "$PT" 185 pt 5cvhw2 'Oba, um presente!'
rec "$PT" 185 pt alxq3o 'Muito bem!'
rec "$SPT" 165 pt hqhrbp 'Obrigado, Matheus, por me ajudar a achar os meus presentes! Esse presente especial é só pra você! Toca nele pra abrir!'
rec "$SPT" 165 pt 1psz9x7 'Toca no presente pra abrir!'
rec "$PT" 185 pt g1wxmb 'Uau! Um carrinho de ouro, só pra você! Feliz Natal, Matheus!'
rec "$PT" 185 pt xg1h4q 'Toca no botão verde pra começar!'
rec "$PT" 185 pt 1taulj9 'Preparar... apontar...'
rec "$PT" 185 pt q02sr4 'Já! Vai, vai, vai!'
rec "$PT" 185 pt h0keca 'Vai, vai, vai!'
rec "$PT" 185 pt 2m35e7 'Vamos lá!'
rec "$PT" 185 pt jqgh3y 'Você está indo muito bem, Matheus! Já está na metade!'
rec "$PT" 185 pt cmcan6 'Metade do caminho, Matheus! Que piloto!'
rec "$PT" 185 pt ikesu6 'Quase lá! Continua!'
rec "$PT" 185 pt a2u3nd 'Falta pouquinho, Matheus! Você consegue!'
rec "$PT" 185 pt 1kn1o27 'Parabéns, Matheus! Você conseguiu! Você ganhou!'
rec "$PT" 185 pt 135aj7h 'Eba! Você conseguiu, Matheus! Você ganhou!'
rec "$PT" 185 pt 1wuj5sk 'Toca deste lado, ou daquele lado, pra virar!'
rec "$PT" 185 pt yk4dvq 'Zum!'
rec "$PT" 185 pt 1sa4ea7 'Passou!'
rec "$PT" 185 pt 1kmyiwx 'Tchau, carrinho!'
rec "$PT" 185 pt 3n0061 'Uhuu!'
rec "$PT" 185 pt 1ndctpg 'Que rápido!'
rec "$PT" 185 pt 1ofie8m 'Boing! Opa!'
rec "$PT" 185 pt cv7ni6 'Pof! Carro bobinho!'
rec "$PT" 185 pt 1ckcui0 'Balança, balança!'
rec "$PT" 185 pt 9sohfz 'Magia de Natal! Turbo!'
rec "$PT" 185 pt fcwet4 'Olha, está nevando!'
rec "$PT" 185 pt 10sfv77 'Uuush! Que vento no deserto!'
rec "$PT" 185 pt 19bqse7 'Plic ploc, está chovendo!'
rec "$PT" 185 pt 1pg86l7 'O sol está se pondo. Que lindo!'
rec "$PT" 185 pt t7ezq3 'Quanta neblina! Liga os faróis!'
rec "$PT" 185 pt t79wnh 'Já é noite! Olha as estrelas!'
rec "$PT" 185 pt 1gxw4n5 'Olha a linha de chegada!'
rec "$PT" 185 pt brvy89 'Primeiro lugar! Matheus é o campeão! Olha quantos presentes!'
rec "$PT" 185 pt tswk88 'Toca no botão verde pra correr de novo!'
rec "$SPT" 165 pt s7q8l3 'Ho ho ho! Feliz Natal, Matheus!'
rec "$EN" 185 en 1rkbo68 'Hi Matheus! Let'"'"'s go for a drive!'
rec "$EN" 185 en 1a2oqhl 'Where do you want to drive? Pick a flag!'
rec "$EN" 185 en 18cgxc5 'France! Let'"'"'s see the Eiffel Tower!'
rec "$EN" 185 en 26h3x9 'Saudi Arabia! Let'"'"'s drive in the desert!'
rec "$EN" 185 en 9y9ao5 'Brazil! Let'"'"'s go to the beach!'
rec "$EN" 185 en 10ve0pg 'Pick your car!'
rec "$EN" 185 en 1wx6x5p 'Santa'"'"'s race car! Vroom vroom!'
rec "$EN" 185 en 75zbv5 'Reindeer monster truck! Giant wheels!'
rec "$EN" 185 en qoxqga 'Fox elf car!'
rec "$EN" 185 en 1pnohp0 'Oh no! Santa'"'"'s presents fell out of the sleigh! Drive over the presents to collect them!'
rec "$EN" 185 en 586r1u 'Got a present!'
rec "$EN" 185 en 8xhgkr 'Another one!'
rec "$EN" 185 en k46k83 'Ho ho ho!'
rec "$EN" 185 en kgi6hv 'Yay, a present!'
rec "$EN" 185 en r158km 'Great job!'
rec "$SEN" 165 en 1gwx82j 'Thank you, Matheus, for helping me find my presents! This special present is just for you! Tap it to open it!'
rec "$SEN" 165 en uq1kht 'Tap the present to open it!'
rec "$EN" 185 en jnf5qz 'Wow! A golden car, just for you! Merry Christmas, Matheus!'
rec "$EN" 185 en 171v89y 'Tap the green button to go!'
rec "$EN" 185 en 1ekv4q4 'Ready... set...'
rec "$EN" 185 en ama2vg 'Go! Go! Go!'
rec "$EN" 185 en eghtl8 'Go, go, go!'
rec "$EN" 185 en qbjhz9 'Let'"'"'s go!'
rec "$EN" 185 en 1csfgvq 'You'"'"'re doing great, Matheus! You'"'"'re halfway there!'
rec "$EN" 185 en 18h21e8 'Halfway there, Matheus! Super driving!'
rec "$EN" 185 en 1rwit4g 'Almost there! Keep going!'
rec "$EN" 185 en f57ig0 'Nearly there, Matheus! You can do it!'
rec "$EN" 185 en txr0x6 'Congratulations, Matheus! You did it! You win!'
rec "$EN" 185 en 1298w0t 'Hooray! You did it, Matheus! You win!'
rec "$EN" 185 en 1ii5n99 'Touch this side, or that side, to steer!'
rec "$EN" 185 en 3yfwvn 'Zoom!'
rec "$EN" 185 en 1rk1ucq 'You passed it!'
rec "$EN" 185 en 1jbpmjc 'Bye bye, car!'
rec "$EN" 185 en 105gpi3 'Woo hoo!'
rec "$EN" 185 en vhyooo 'So fast!'
rec "$EN" 185 en 1x52q3r 'Boing! Oopsie!'
rec "$EN" 185 en 13e6wv2 'Bonk! Silly car!'
rec "$EN" 185 en 158ue4k 'Wobble wobble!'
rec "$EN" 185 en 6kazma 'Christmas magic! Turbo!'
rec "$EN" 185 en 1hugfyb 'Look, it'"'"'s snowing!'
rec "$EN" 185 en 1tshjvg 'Whoosh! A windy desert!'
rec "$EN" 185 en bg2kil 'Splish splash, it'"'"'s raining!'
rec "$EN" 185 en 6ri9qx 'The sun is going down. So pretty!'
rec "$EN" 185 en 9ydet 'So foggy! Lights on!'
rec "$EN" 185 en 1d91agw 'Night time! Look at the stars!'
rec "$EN" 185 en 1pfp5e3 'Look, the finish line!'
rec "$EN" 185 en 19ag2he 'First place! Matheus is the winner! Look at all those presents!'
rec "$EN" 185 en 7343eq 'Tap the green button to drive again!'
rec "$SEN" 165 en opa3fm 'Merry Christmas, Matheus!'
echo
cd "$HOME/Desktop" && rm -f star-road-voices.zip && zip -qr star-road-voices.zip star-road-voices
echo "Done: star-road-voices.zip is on your Desktop. Upload it to the Claude thread."
