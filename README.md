# Projeto Flutter

## Requisitos
- **Flutter**: versão estável mais recente  
- **Dart**: compatível com a versão do Flutter usada  
- **Android Studio** ou **VS Code** com extensões Flutter/Dart  
- Dispositivo físico ou emulador configurado

## Configuração do Ambiente
1. [Instale o Flutter](https://docs.flutter.dev/get-started/install) e adicione o SDK ao `PATH`.  
2. Verifique a instalação:
   flutter doctor
Passos para Rodar o Projeto
**Clone este repositório:
**
`git clone <URL_DO_REPOSITORIO>
cd <NOME_DO_PROJETO>
`
**Limpe arquivos de build antigos:
**
`flutter clean
`
**Baixe as dependências:
**
`flutter pub get
`
**Execute em modo debug:
**
flutter run

**Gerenciar Dependências
Verificar pacotes desatualizados:
**
`flutter pub outdated
`
**Atualizar dependências:
**
`flutter pub upgrade
`
**Estrutura de Pastas (Resumo)
**
lib/           # Código principal em Dart
assets/        # Imagens, fontes e outros recursos
test/          # Testes unitários

**Testes
**
Execute os testes:

`flutter test
`
**Build de Produção
Android:
**
`flutter build apk --release
`
**iOS:
**
`flutter build ios --release
`