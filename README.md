# Meninin Extensions

Catálogo independente de extensões para o Mihon 0.20 ou posterior.

## Adicionar ao Mihon

Em **Explorar → Extensões**, abra o menu de lojas de extensões, toque em **+** e cole o endereço abaixo.

```text
https://raw.githubusercontent.com/Erediin/mihon-extensions/main/index.json
```

## Extensões

| Fonte | Idioma | Conteúdo | Versão |
| --- | --- | --- | --- |
| [Bakai Teste](extensions/bakaiteste/bakaiteste-1.6.6.apk) | Português do Brasil | Adulto | 1.6.6 |

Se já instalou o APK de teste 1.6.6, mantenha-o instalado. Para trocar a fonte de uma obra, faça um backup, abra a obra e escolha **⋮ → Migrar**. Selecione a mesma obra em **Bakai Teste** e confira os dados antes de confirmar. Os downloads precisam ser refeitos. [Guia de migração](https://mihon.app/docs/guides/source-migration).

## Manutenção

Crie uma pasta por extensão em `extensions/`. Use o modelo de `metadata.json` da primeira fonte, um `icon.png` e um APK assinado com a mesma chave do catálogo, nomeado `<pasta>-<versão>.apk`. Preserve o pacote e os IDs em atualizações e aumente o código da versão. Execute `pwsh ./gerar.ps1` e publique o índice junto com os arquivos. Nunca envie chaves privadas.

## Créditos

Bakai Teste deriva de [Keiyoushi](https://github.com/keiyoushi/extensions-source/tree/8ca05b73ada878e8619bd9ed342171bffda107f4/src/pt/bakai), sob [Apache 2.0](LICENSE). A adaptação altera o reconhecimento das páginas, o nome, o pacote e a versão. Veja o [patch](extensions/bakaiteste/alteracoes.patch). Projeto independente, sem vínculo oficial com Mihon ou Keiyoushi.
