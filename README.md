# Unpoppable

Unpoppable é um jogo 2D feito em Godot como projeto da cadeira de Programação para Jogos.

O jogador controla Balum, um balão que precisa sobreviver a ondas de macacos inimigos. Conforme elimina inimigos, novas rodadas começam, a dificuldade aumenta e novas armas são liberadas.

## Sobre o jogo

O objetivo é sobreviver pelo maior tempo possível e acumular o maior número de kills.

O jogador começa com 3 vidas. Ao tomar dano, Balum muda de cor para indicar o estado atual de vida.

## Controles

- W / seta para cima: mover para cima
- A / seta para esquerda: mover para esquerda
- S / seta para baixo: mover para baixo
- D / seta para direita: mover para direita
- Mouse esquerdo: atirar
- Esc: pausar

No controle (e no PS Vita):

- Analógico esquerdo ou direcional: mover
- Analógico direito: mirar
- RB / RT (R no Vita): atirar
- Start: pausar
- A (X no Vita): confirmar nos menus

## Como jogar
Vá na aba releases e baixe a versão correspondente ao seu sistema operacional.

**Windows:** Unpoppable.exe
**Linux:** Unpoppable.x86_64

**PS Vita (experimental):** instale o Unpoppable.vpk pelo VitaShell. Requer um Vita desbloqueado (HENkaku/Ensō) com o plugin [kubridge](https://github.com/TheOfficialFloW/kuBridge).

Para gerar o VPK em Linux x86_64, rode `vita/build.sh`. Ele baixa o Godot 4.8-dev7 e o port não oficial [godot4-psvita](https://github.com/WolffsRoom/godot4-psvita), e grava o resultado em `build/Unpoppable.vpk`.
