# 9s Extensions

Catálogo independente de extensões para o Mihon 0.20 ou posterior.

## Adicionar ao Mihon

Em **Explorar → Extensões**, abra o menu de lojas de extensões, toque em **+** e cole o endereço abaixo.

```text
https://raw.githubusercontent.com/Erediin/9s-Extensions/main/index.json
```

## Extensões

| Fonte | Idioma | Conteúdo | Versão |
| --- | --- | --- | --- |
| [Bakai](extensions/bakai/bakai-1.6.9.apk) | Português do Brasil | Adulto | 1.6.9 |
| [Hanami Heaven (9s)](extensions/hanami/hanami-1.6.77.apk) | Português do Brasil | Adulto | 1.6.77 |
| [Hitomi](extensions/hitomi/hitomi-1.6.2.apk) | 25 idiomas e opção multilíngue | Adulto | 1.6.2 |

Na Hitomi, **Populares** mostra o ranking anual. Nos filtros, escolha o período, as datas ou a ordem aleatória, selecione tipos e combine termos separados por vírgula. Use um sinal de menos antes de um termo para excluir.

A Hitomi preserva os 26 IDs da [extensão anterior da Yūzōnō](https://github.com/yuzono/tachiyomi-extensions/tree/14980cb6ae15db48d6d539e64fd621e1768fc37d/src/all/hitomi), de onde também vem o ícone. Faça um backup antes de trocar de extensão. Se os IDs coincidirem, abra uma obra salva para testar a leitura antes de migrar manualmente.

A versão 1.6.9 do Bakai está em teste. Abra os filtros para escolher gêneros, tipo e cor ou digitar outras tags. A busca retorna obras com pelo menos uma das tags selecionadas. Também aceita links diretos de obras.

A atualização mantém o ID da fonte da [versão anterior](extensions/bakai/bakai-1.6.7.apk). Identifique o Bakai da 9s pelo selo no canto inferior direito. Para trocar a fonte de uma obra, faça um backup, abra a obra e escolha **⋮ → Migrar**. Selecione a mesma obra em **Bakai** e confira os dados antes de confirmar. Os downloads precisam ser refeitos. [Guia de migração](https://mihon.app/docs/guides/source-migration).

## Manutenção

Crie uma pasta por extensão em `extensions/`. Use o modelo de `metadata.json` da primeira fonte, um `icon.png` e um APK assinado com a mesma chave do catálogo, nomeado `<pasta>-<versão>.apk`. Preserve o pacote e os IDs em atualizações e aumente o código da versão. Execute `pwsh ./gerar.ps1` e publique o índice junto com os arquivos. Nunca envie chaves privadas.

## Créditos

Bakai deriva de [Keiyoushi](https://github.com/keiyoushi/extensions-source/tree/8ca05b73ada878e8619bd9ed342171bffda107f4/src/pt/bakai), sob [Apache 2.0](LICENSE). A adaptação altera a pesquisa, os filtros, o reconhecimento das páginas, o nome, o ícone, o pacote e a versão. Veja o [patch](extensions/bakai/alteracoes.patch). Projeto independente, sem vínculo oficial com Mihon ou Keiyoushi.

Hanami Heaven (9s) usa o [código da Keiyoushi](https://github.com/keiyoushi/extensions-source/tree/8ca05b73ada878e8619bd9ed342171bffda107f4/src/pt/noindexscan) sob [Apache 2.0](LICENSE). Apenas a [configuração de identificação e versão](extensions/hanami/alteracoes.patch) mudou. A fonte é independente da original.
