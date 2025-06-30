# CRID - Certificado de Registro de Inscrição em Disciplinas

Este projeto implementa um contrato inteligente em Solidity para gerenciar certificados de registro de inscrição em disciplinas (CRID) de uma instituição de ensino. Inclui testes automatizados com Hardhat, Chai e Waffle, além de pipeline CI/CD no GitHub Actions.

## Requisitos
- Node.js >= 16
- npm

## Instalação
```bash
npm install
```

## Compilação
```bash
npm run compile
```

## Testes
```bash
npm test
```

## Pipeline CI/CD
O GitHub Actions está configurado em `.github/workflows/ci.yml` para:
1. Fazer checkout do código
2. Instalar dependências
3. Compilar contratos
4. Executar testes

## Estrutura
- `contracts/CRID.sol`: Smart contract principal
- `tests/`: Testes automatizados
- `.github/workflows/ci.yml`: Pipeline CI/CD
- `hardhat.config.js`: Configuração do Hardhat
