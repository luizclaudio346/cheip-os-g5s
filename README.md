<p align="center">
  <img src="docs/banner.png" alt="Cheip OS no Moto G5S: port não oficial, em testes" width="100%">
</p>

<p align="center">
  <a href="https://github.com/luizclaudio346/cheip-os-g5s/releases"><b>Versões de teste</b></a> ·
  <a href="#o-que-funciona"><b>O que funciona</b></a> ·
  <a href="CHANGELOG.md">Mudanças</a> ·
  <a href="devices/motorola-montana/README.md">Detalhes técnicos</a> ·
  <a href="https://github.com/cheipstudio-cmyk/cheip-os"><b>Projeto original</b></a>
</p>

**Vida nova para o Moto G5S.** Este é um port **não oficial** do [Cheip OS](https://github.com/cheipstudio-cmyk/cheip-os), da Cheip Studio, para o Motorola Moto G5S (codinome `montana`). O Cheip OS é um sistema para celular feito em Rust, sobre Linux e postmarketOS, que traz aparelhos antigos de volta ao uso.

> [!WARNING]
> Versão experimental, ainda em testes. Não é uma versão oficial do Cheip OS nem da Motorola. Não use como celular principal.

<p align="center">
  <img src="docs/img/inicio.jpg" width="42%" alt="Tela inicial do Cheip OS em um Moto G5S">
  <img src="docs/img/sobre.jpg" width="42%" alt="Tela Sobre o celular: Cheip OS 0.6.48, Motorola Moto G5S (montana)">
</p>
<p align="center"><i>Fotos do sistema rodando em um Moto G5S de verdade.</i></p>

## O que funciona

| Função | Situação |
|---|---|
| Tela (1080 × 1920) | ✅ Funciona |
| Toque | ✅ Funciona |
| Wi-Fi | ✅ Funciona |
| Aceleração gráfica (Adreno 505) | ✅ Funciona, ainda com um pouco de lentidão |
| Rede pelo cabo USB | ✅ Funciona |
| Câmera de trás | 🟡 Abre, com qualidade baixa e sem foco |
| Leitor de digital | ❌ Não reconhecido |
| Bateria e carregamento | 🔎 O sistema mostra a carga, falta testar melhor |
| Som, fone e microfone | 🔎 Falta testar |
| Bluetooth | 🔎 Falta testar |
| Chamadas, SMS e dados móveis | 🔎 Falta testar |
| Câmera da frente, lanterna, vibração e sensores | 🔎 Falta testar |
| Aplicativos Android (Waydroid) | 🔎 Falta testar |

## Aparelho

| | |
|---|---|
| Modelo | Motorola Moto G5S |
| Codinome | `montana` |
| Processador | Snapdragon 430 (MSM8937), 8 núcleos |
| Memória do aparelho testado | 2 GB, 32 GB de armazenamento |
| Kernel | Linux 7.1.3 (`qcom-msm89x7`, do postmarketOS) |
| Inicialização | [lk2nd](https://github.com/msm8916-mainline/lk2nd) |

## Instalação

As imagens de teste ficam em [Releases](https://github.com/luizclaudio346/cheip-os-g5s/releases). O passo a passo ainda está sendo escrito e será publicado aqui. É preciso ter o bootloader desbloqueado e um backup de tudo.

O usuário é `cheip` e a senha inicial é `147147`. Ela é pública: troque assim que ligar.

## Compilar

A imagem é montada pelo GitHub Actions, sem precisar de um computador com Linux: abra **Actions > Cheip OS G5S > Run workflow**. O resultado fica no fim da página da execução.

A montagem usa versões fixas do Cheip OS e do lk2nd, anotadas em [`cheip-g5s.yml`](.github/workflows/cheip-g5s.yml).

## Como o repositório é organizado

Segue a organização do projeto original:

- [`devices/motorola-montana/`](devices/motorola-montana): tudo o que é próprio do Moto G5S.
- [`.github/workflows/`](.github/workflows): a montagem da imagem.
- [`docs/`](docs): imagens desta página.
- [`CHANGELOG.md`](CHANGELOG.md): o que mudou em cada versão.

## Ajudar

Tem um Moto G5S? [Conte o que funcionou](https://github.com/luizclaudio346/cheip-os-g5s/issues), com o modelo exato (XT17xx) e a versão usada. Problemas do próprio Cheip OS, que acontecem em qualquer aparelho, vão para o [projeto original](https://github.com/cheipstudio-cmyk/cheip-os).

## Créditos

[Cheip Studio](https://cheipstudio.org), pelo Cheip OS e pelo port do Redmi 4A, que serviu de base para este. [postmarketOS](https://nura.eco) (agora Nura) e quem mantém o suporte ao MSM8937 no Linux. [lk2nd](https://github.com/msm8916-mainline/lk2nd), pela inicialização. Port para o Moto G5S por [Luiz Claudio](https://github.com/luizclaudio346), com ajuda do Claude.

## Licença

[GPL-3.0](LICENSE), como o Cheip OS. Sem ligação com a Motorola; os nomes dos aparelhos são marcas de seus donos. Software experimental, use por sua conta e risco.
