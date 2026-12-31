# Mudanças

Versões do port do Cheip OS para o Moto G5S (`montana`). O número é a versão do Cheip OS seguida da revisão do port.

## 0.6.48-g5s.1

Primeira versão de teste, com o Cheip OS 0.6.48. **Port não oficial e experimental.**

**Funciona no aparelho:** tela, toque, Wi-Fi, aceleração gráfica e rede pelo cabo USB. A câmera de trás abre, com qualidade baixa e sem foco.

**Não funciona:** leitor de digital.

**Falta testar:** som, Bluetooth, chamadas, SMS, dados móveis, câmera da frente, sensores e aplicativos Android.

- Tela: a interface usa o FemtoVG; com o Skia ela ficava preta
- Câmera: peças do libcamera incluídas e imagem na posição certa
- Primeiro início sem reiniciar sozinho
- Som: perfil de saída trocado, ainda sem teste

Os ajustes foram feitos e testados no aparelho em uma montagem anterior. **Esta imagem, já com todos eles juntos, ainda não foi testada do zero.** O passo a passo de instalação ainda será publicado.

Usuário `cheip`, senha inicial `147147`: ela é pública, troque assim que ligar.
