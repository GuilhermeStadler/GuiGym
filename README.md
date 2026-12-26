# GuiGym — Meu diário de treinos

Aplicativo pessoal em português, responsivo, desenvolvido em HTML, CSS e JavaScript puro. Sem dependências obrigatórias para uso local. Sincronização opcional com Supabase.

## Recursos

- Fichas editáveis: Push, Pull, Legs e Upper, além de rotinas personalizadas.
- Registro de carga em kg e repetições por série, distinção A/P/V, sessões em andamento e observações.
- Histórico e evolução por exercício, maior carga e volume das séries válidas (carga × repetições).
- Armazenamento local automático e importação/exportação de backup JSON.

As quatro fichas PPL + Upper estão cadastradas com exercícios, grupos musculares, metas de repetições e tipos de série conforme o treino de Guilherme. Em instalações anteriores, rotinas padrão vazias são preenchidas automaticamente uma vez. Para atualizar também fichas já editadas, acesse Minhas rotinas → Aplicar ficha. Isso substitui apenas Push, Pull, Legs e Upper, preservando histórico, cardio e outras rotinas. As cargas e repetições realizadas não são pré-preenchidas. Carga zero pode representar exercícios com peso corporal (o volume calculado nesse caso será zero).

## Rodar no computador

Abra `index.html` ou sirva a pasta:

```bash
python -m http.server 8000
```

Acesse http://localhost:8000.

## Publicar pelo GitHub Pages

1. Crie um repositório no GitHub, por exemplo `GuiGym`.
2. Envie todos os arquivos do ZIP para a raiz da branch `main`.
3. No repositório, abra **Settings → Pages**.
4. Em **Build and deployment**, selecione **Deploy from a branch**, branch `main`, pasta `/(root)`. Salve.
5. Aguarde o endereço do site aparecer em Pages.

Alternativamente, via terminal na pasta do projeto:

```bash
git init
git add .
git commit -m "Meu diário de treinos"
git branch -M main
git remote add origin https://github.com/SEU-USUARIO/GuiGym.git
git push -u origin main
```

## Privacidade e backup

A hospedagem disponibiliza o código, não o histórico: os registros ficam em localStorage, separados por navegador e origem. A sincronização e o login são opcionais e exigem configuração do Supabase (veja abaixo). Não envie os backups pessoais para um repositório público. Exporte backups regularmente, especialmente antes de limpar os dados do navegador ou mudar de aparelho.

O nome da saudação é editável diretamente em `app.js`.

## Versão 2 — novos recursos

- Calendário mensal com marcações separadas de musculação e cardio; clique em uma data para ver atividades.
- Frequência semanal: dias únicos com musculação e/ou cardio (não conta duas vezes o mesmo dia).
- Volume por músculo: número de séries válidas e carga × repetições, por semana. Cada exercício tem **um músculo principal** editável, evitando duplicar as séries.
- Cardio: tipo de atividade (bike ergométrica, bike ao ar livre, caminhada, corrida ou outro), data, duração, distância, velocidade média e observações.
- Recordes pessoais: maior carga válida de cada exercício, usando repetições como desempate. A primeira marca registrada estabelece um recorde.
- Cronômetro de descanso: escolha de 30 a 300 segundos, início automático ao marcar uma série concluída, reinício e parada manual. O tempo usa o relógio e continua contando enquanto a aba estiver em segundo plano; alertas dependem do navegador estar ativo.
- Sincronização opcional entre dispositivos com Supabase Auth e banco privado, mantendo localStorage como fallback. A sincronização não substitui backups.

## Configuração da sincronização (uma única vez)

A sincronização precisa de um projeto Supabase real; nenhum projeto, conta, senha ou chave está incluído no código.

1. Crie sua conta e um projeto em [Supabase](https://supabase.com/).
2. No SQL Editor do projeto, copie e execute todo o conteúdo do arquivo `supabase.sql`. Ele cria a tabela `replog_data` e restringe a leitura, inclusão e atualização ao usuário autenticado dono de cada linha (RLS).
3. No painel do projeto, obtenha a URL do projeto Supabase (`https://...supabase.co`) e a chave **publishable** (ou a chave legada **anon**). Nunca use `service_role` ou uma chave secreta.
4. Você pode preencher esses dois campos em `cloud-config.js` antes de publicar. A URL e chave pública são próprias para clientes web; a política RLS é indispensável. Alternativamente, abra **Nuvem** e informe a URL e a chave no app em cada dispositivo.
5. No painel Authentication, habilite login por e-mail/senha e configure o Site URL e Redirect URLs para o endereço HTTPS do seu GitHub Pages. Crie sua conta pelo botão **Criar conta** do GuiGym e confirme o e-mail se a confirmação estiver habilitada. Você também pode criar o usuário no painel do projeto e entrar no app.
6. Entre com a mesma conta em todos os aparelhos. Caso já exista um backup remoto e dados locais diferentes, escolha uma versão explicitamente (exporte um backup antes).
7. Se quiser que seja exclusivamente seu, após criar e confirmar sua conta, desabilite novas inscrições públicas nas configurações de Authentication.

A sincronização utiliza o SDK JavaScript do Supabase carregado de jsDelivr somente quando a nuvem está configurada; o uso local não exige o SDK nem conexão. Alterações são salvas localmente e enviadas após um curto atraso; o app também verifica atualizações ao voltar para a aba e a cada 30 segundos. Um controle de revisão evita sobrescrever silenciosamente duas edições simultâneas. Caso haja conflito, abra Nuvem para escolher a versão, sem mesclagem automática. Ao sair, os dados locais continuam disponíveis neste navegador; não use em dispositivos compartilhados sem limpar os dados após exportar.

O app não possui credencial de administrador e o arquivo SQL não guarda dados pessoais. Os usuários devem controlar a segurança do projeto Supabase e não enviar os backups JSON pessoais ao GitHub.

Referências: [Autenticação](https://supabase.com/docs/reference/javascript/auth), [Segurança por linha (RLS)](https://supabase.com/docs/guides/database/postgres/row-level-security).

## Atualização de nome

O nome visual mudou para GuiGym. As chaves internas de armazenamento e a tabela Supabase anteriores foram mantidas para preservar registros. Se já publicou em outro endereço, exporte um backup antes de mudar o URL do site ou do repositório e importe no novo endereço, ou sincronize com a mesma conta.

## Ícone na tela inicial do iPhone

O arquivo `logo.png` já está vinculado ao `index.html` como Apple Touch Icon e favicon. Envie ambos para a mesma pasta do repositório GitHub Pages. Se já configurou a nuvem, não sobrescreva seu próprio `cloud-config.js` com o arquivo de exemplo. Antes de remover o atalho antigo, exporte um backup pela opção Backup ou confirme que os dados foram sincronizados; a instalação pode ter armazenamento separado. Depois de publicar a atualização, abra o site no Safari, use Compartilhar → Adicionar à Tela de Início, e confirme se o novo atalho tem a logo e seus dados. Se necessário, importe o backup.


## Acabamento final — interface GuiGym

- Painel com treino programado do dia (ou treino em andamento), anel de progresso de 4 treinos na semana e atalhos para calendário, cardio, volume e recordes.
- Fichas expansíveis que mostram exercícios e séries válidas antes de iniciar. Cores por tipo de ficha.
- Na sessão ativa, o botão de preencher pelo último registro apenas copia os valores das séries correspondentes para campos vazios. Não marca séries como feitas; confira a carga e ajuste conforme necessário. O painel de descanso mostra o cronômetro em formato circular e no resumo inferior.
- Evolução: alterne entre maior carga e volume total da sessão; toque em uma barra para ver o valor daquela data. O histórico oferece busca por treino ou exercício.
- Interface responsiva com áreas de toque maiores, navegação inferior, suporte às margens seguras do iPhone e preferência de movimento reduzido.

Para atualizar o site existente, faça backup dos registros e substitua `index.html`, `style.css`, `app.js` e `extras.js`; mantenha `logo.png` no repositório. Não sobrescreva seu `cloud-config.js` personalizado. O armazenamento e o esquema de sincronização continuam iguais.
