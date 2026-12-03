# Estratégia de domínio e e-mail do Ecossistema Class

**Registro de decisão:** 3 de dezembro de 2026  
**Responsável:** Prof. Rogério Bittencourt · INOVALAB — IFSC  
**Situação:** recomendação documentada; nenhuma compra autorizada ou realizada

## 1. Situação atual

O ClassClavis já envia códigos reais pelo Resend em ambiente de homologação. Enquanto o projeto não possuir um domínio próprio, o remetente permanece `ClassClavis <onboarding@resend.dev>`.

Em 3 de dezembro de 2026:

- o painel do Resend não possuía domínio cadastrado;
- a conta Cloudflare usada pelo projeto não possuía zona DNS;
- o projeto não possuía domínio próprio disponível para verificação;
- `ifsc.edu.br` não foi considerado uma alternativa operacional, pois seu uso exigiria participação da equipe institucional responsável pelo DNS.

Não é necessário comprar um domínio para continuar a homologação. A aquisição passa a ser recomendável quando o ClassClavis for usado por participantes externos ao grupo controlado de testes ou quando o remetente precisar representar publicamente o Ecossistema Class.

## 2. Nome recomendado

### Recomendação principal

`ecossistemaclass.com.br`

O nome representa o conjunto das ferramentas e não vincula o domínio a apenas uma aplicação. ClassClavis, ClassAtrium, ClassPuente, ClassNotlibro, ClassSaga e futuras ferramentas podem compartilhar a mesma raiz por meio de subdomínios.

A disponibilidade deve ser confirmada no momento do registro. Esta recomendação não constitui reserva do nome.

### Alternativas

1. `classaprendizagem.com.br`;
2. `classeducacional.com.br`;
3. `projetoclass.com.br`.

Não se recomenda registrar apenas `classclavis.com.br`, porque isso transformaria uma ferramenta em identidade principal do ecossistema e poderia exigir novas compras para os demais componentes.

## 3. Onde registrar

Para um domínio brasileiro, a recomendação é registrar diretamente no [Registro.br](https://registro.br/dominio/). Em 3 de dezembro de 2026, o valor oficial informado era de **R$ 40,00 por ano**. O registro pode ser feito por pessoa física ou jurídica estabelecida no Brasil, conforme as [regras oficiais](https://registro.br/ajuda/registro-de-novos-dominios/).

Não é necessário contratar hospedagem junto com o domínio. Depois do registro, o DNS pode permanecer no Registro.br ou ser delegado à Cloudflare. Para o Ecossistema Class, a Cloudflare é a opção preferencial de DNS porque o ClassClavis já utiliza Workers e a mesma conta poderá reunir zona DNS, registros de e-mail e serviços publicados.

Se futuramente houver preferência por um domínio internacional, a [Cloudflare Registrar](https://developers.cloudflare.com/registrar/) oferece registro e renovação pelo custo cobrado pelo registro e pela ICANN, sem margem adicional. Para a identidade atual do projeto, entretanto, `.com.br` comunica melhor sua origem brasileira.

## 4. Organização recomendada

O domínio raiz representa a marca:

- `ecossistemaclass.com.br` — página institucional do ecossistema;
- `atrium.ecossistemaclass.com.br` — portal de entrada;
- `clavis.ecossistemaclass.com.br` — identidades, licenças e acessos;
- `auth.ecossistemaclass.com.br` — domínio transacional verificado no Resend.

Para os códigos do ClassClavis, o remetente recomendado é:

`ClassClavis <acessos@auth.ecossistemaclass.com.br>`

O e-mail IFSC do responsável pode permanecer como `Reply-To`. Deve-se evitar um remetente `no-reply`, pois respostas legítimas ajudam a confiança do destinatário e a reputação de entrega.

O Resend recomenda separar e-mail transacional em subdomínio, configurar SPF, DKIM e DMARC e manter tipos diferentes de mensagens em domínios distintos. Consulte as [boas práticas de entregabilidade](https://resend.com/blog/top-10-email-deliverability-tips) e o [guia de aquecimento de domínio](https://resend.com/guides/email/new-domain-emails-going-to-spam).

## 5. Titularidade e uso institucional

Se o domínio for adquirido em CPF, ele será um ativo do projeto sob responsabilidade pessoal do titular. Não deverá ser apresentado como domínio oficial do IFSC.

Se o Ecossistema Class passar a ser mantido formalmente pelo Instituto, a titularidade, os contatos administrativos, a renovação e a recuperação de acesso deverão ser definidos institucionalmente. Nesse cenário, pode ser mais adequado usar um domínio administrado pelo IFSC ou transferir formalmente a responsabilidade pelo domínio do projeto.

Antes da compra, devem ser registrados:

- titular do domínio;
- responsável por renovação e cobrança;
- responsável técnico pelo DNS;
- procedimento de recuperação da conta;
- destino do domínio se o projeto mudar de responsável.

## 6. Roteiro quando a compra for autorizada

1. confirmar a disponibilidade e a grafia do nome no Registro.br;
2. revisar titularidade, prazo e valor antes do pagamento;
3. registrar inicialmente por um ano, salvo decisão diferente do responsável;
4. adicionar o domínio à Cloudflare e delegar os servidores DNS no Registro.br;
5. ativar DNSSEC;
6. cadastrar `auth.ecossistemaclass.com.br` no Resend;
7. publicar os registros SPF, DKIM e DMARC apresentados pelo Resend;
8. aguardar e confirmar a verificação;
9. alterar `EMAIL_FROM` do ClassClavis;
10. enviar códigos para caixas controladas, verificar entrega e registrar o resultado na auditoria;
11. atualizar o Manual Completo e o documento de continuidade do ClassClavis.

Qualquer compra exige nova autorização explícita. O registro é uma transação financeira e a grafia escolhida não pode ser corrigida depois: um nome incorreto exige outro registro.
