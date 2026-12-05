/// <reference types="cypress" />

import type { Credencial } from '../../../support/commands';

export {};

const API = () => Cypress.env('apiUrl');

interface CartaoRoteiro {
  numero: string;
  nomeImpresso: string;
  bandeira: string;
  cvv: string;
  preferencial?: boolean;
  final: string;
}

interface ItemRoteiro {
  produto: string;
  titulo: string;
  quantidade: number;
}

/**
 * O roteiro das seções 5 e 6 da entrega final, com a mesma cliente do cadastro à compra
 * com o cupom de troca. É o ensaio do vídeo: os valores batem com
 * bin/entrega-final/ROTEIRO-GRAVACAO.md e com db/cupom-cliente-novo.sql.
 */
// o roteiro passa por todas as telas da loja e da curadoria; com a máquina carregada, uma
// gravação ou uma cotação passa dos 4 s do padrão
describe('Demonstração · Entrega final', { defaultCommandTimeout: 10000 }, () => {
  beforeEach(() => {
    // o ViaCEP é externo; sem resposta o formulário fica com o que o teste digitou
    cy.intercept('GET', 'https://viacep.com.br/ws/**', { body: { erro: true } });
  });

  it('Cadastro, compra com 3 cartões e cupom, status, troca de 1 item e nova compra com o cupom da troca', () => {
    cy.fixture('entrega-final').then(({ cliente, endereco, enderecoAlterado, cartoes, compra, segundaCompra }) => {
      const helena: Credencial = { email: cliente.email, senha: cliente.senha, nome: cliente.nome };
      const [visa, master, elo] = cartoes as CartaoRoteiro[];

      cy.etapa('5.1 RF0021: a Helena cria a conta pela loja');
      cy.visit('/cadastro');
      cy.preencherCadastro(cliente, endereco);
      cy.get('[data-testid="btn-criar-conta"]').click();
      cy.location('pathname').should('eq', '/');
      cy.contains('header', cliente.nome).should('be.visible');

      cy.etapa('5.2 RNF0034: altera o endereço de entrega no perfil');
      cy.visit('/perfil');
      cy.contains('nav[aria-label="Seções da conta"] button', 'Endereços').click();
      cy.contains('button', 'Editar').click();
      cy.selecionar('endereco-tipo-logradouro', enderecoAlterado.tipoLogradouro);
      cy.get('[data-testid="endereco-logradouro"]').clear().type(enderecoAlterado.logradouro);
      cy.get('[data-testid="endereco-numero"]').clear().type(enderecoAlterado.numero);
      cy.get('[data-testid="endereco-bairro"]').clear().type(enderecoAlterado.bairro);
      cy.get('[data-testid="endereco-cep"]').clear().type(enderecoAlterado.cep);
      cy.get('[data-testid="btn-salvar-endereco"]').click();
      cy.contains('Endereço salvo.').should('be.visible');

      cy.etapa('A alteração foi gravada: depois de recarregar, o perfil mostra a Avenida Paulista');
      cy.reload();
      cy.contains('nav[aria-label="Seções da conta"] button', 'Endereços').click();
      cy.contains('Paulista').should('be.visible');
      cy.contains('Augusta').should('not.exist');

      cy.etapa('5.3 RF0027: cadastra os três cartões no perfil');
      cy.contains('nav[aria-label="Seções da conta"] button', 'Cartões').click();
      [visa, master, elo].forEach((cartao) => {
        cy.contains('button', 'Adicionar cartão').click();
        cy.preencherCartao(cartao);
        cy.get('[data-testid="btn-salvar-cartao"]').click();
        cy.contains('strong', cartao.final).should('be.visible');
      });

      cy.etapa('Preparação: db/cupom-cliente-novo.sql dá à Helena o cupom de troca TROCA-HV-155');
      cy.exec('docker compose -f ../docker-compose.yml exec -T db psql -U 33rpm -d 33rpm < ../db/cupom-cliente-novo.sql')
        .its('stdout')
        .should('contain', 'TROCA-HV-155');

      cy.etapa('5.4 RF0031: 4 de A, 2 de B e 1 de C, D e E no carrinho — 9 discos');
      (compra as ItemRoteiro[]).forEach(({ titulo, quantidade }) => {
        cy.adicionarAoCarrinho(titulo, quantidade);
      });
      cy.irParaPagamento('Casa');
      cy.etapa('RF0034: R$ 2.311,00 em discos + R$ 44,00 de frete (Sudeste R$ 20,00 + 3 kg iniciados)');
      cy.conferirValor('resumo-total', 2355);

      cy.etapa('5.5 RN0035: o cupom de troca abate R$ 155,00 e sobram R$ 2.200,00 para os cartões');
      cy.selecionarCupom('TROCA-HV-155');
      [visa, master, elo].forEach((cartao) => cy.marcarCartao(cartao.final));
      // a cotação com o cupom redivide o restante entre os três: digitar antes dela perde o valor
      cy.get(`[data-testid="cartao-opcao"][data-final="${visa.final}"] input[data-testid="cartao-valor"]`).should(
        'have.value',
        'R$ 733,34',
      );

      cy.etapa('5.6 RN0034: R$ 5,00 no Elo é recusado pelo servidor, com a mensagem na tela');
      cy.valorNoCartao(visa.final, '1000');
      cy.valorNoCartao(master.final, '1195');
      cy.valorNoCartao(elo.final, '5');
      cy.get('[data-testid="pendencias-pagamento"]').should(
        'contain',
        'Cada cartão precisa receber ao menos R$ 10,00.',
      );
      cy.get('[data-testid="btn-pagar"]').should('be.disabled');

      cy.etapa('Ajusta: R$ 1.000,00 no Visa, R$ 700,00 no Mastercard e R$ 500,00 no Elo');
      cy.valorNoCartao(master.final, '700');
      cy.valorNoCartao(elo.final, '500');
      cy.get('[data-testid="pendencias-pagamento"]').should('not.exist');

      cy.etapa('5.7 RF0038: finaliza, e a confirmação mostra o número do pedido');
      cy.finalizarPedido().then((id) => {
        cy.get('[data-testid="confirmacao-pedido"]')
          .should('have.attr', 'data-pedido-id', String(id))
          .and('contain', String(id));
        cy.request(`${API()}/pedidos/${id}`)
          .its('body')
          .then((pedido) => {
            expect(pedido.total).to.eq(2355);
            expect(pedido.cupons.map((cupom: { codigo: string }) => cupom.codigo)).to.deep.eq(['TROCA-HV-155']);
            expect(
              pedido.pagamentos.map((pagamento: { finalNumero: string; valor: number }) => [
                pagamento.finalNumero,
                pagamento.valor,
              ]),
            ).to.have.deep.members([
              [visa.final, 1000],
              [master.final, 700],
              [elo.final, 500],
            ]);
          });

        const linhaDoPedido = () => cy.get(`[data-testid="pedido-linha-admin"][data-pedido-id="${id}"]`);

        cy.etapa('Administrador: valida o pagamento (RN0037) — o pedido fica APROVADA');
        cy.entrarComoAdministrador('/curadoria/pedidos');
        cy.get('[data-testid="btn-validar-pagamentos"]').click();
        linhaDoPedido().should('have.attr', 'data-status', 'APROVADA');

        cy.etapa('6.1 RN0039: administrador despacha — EM TRANSPORTE');
        linhaDoPedido().find('[data-testid="btn-proximo-passo"]').should('contain', 'Despachar').click();
        linhaDoPedido().should('have.attr', 'data-status', 'EM TRANSPORTE');

        cy.etapa('6.2 RN0040: administrador confirma a entrega — ENTREGUE');
        linhaDoPedido().find('[data-testid="btn-proximo-passo"]').should('contain', 'Confirmar entrega').click();
        linhaDoPedido().should('have.attr', 'data-status', 'ENTREGUE');

        cy.etapa('6.3 RF0041: a Helena vê o pedido ENTREGUE e pede a troca de 1 dos 4 Thriller');
        cy.entrarComoCliente('/pedidos', helena);
        cy.get(`[data-testid="pedido-linha"][data-pedido-id="${id}"]`).within(() => {
          cy.get('[data-testid="pedido-status"]').should('have.attr', 'data-status', 'ENTREGUE');
          cy.get('button[aria-expanded]').click();
          cy.get('[data-testid="btn-solicitar-troca"]').click();
          cy.contains('label', 'Thriller').click();
          cy.get('[data-testid="quantidade-valor"]').should('have.text', '1');
          cy.get('[data-testid="troca-motivo"]').type('Um dos quatro veio com a capa rasgada');
          cy.get('[data-testid="btn-enviar-troca"]').click();
          cy.get('[data-testid="troca-pedido"]')
            .should('have.attr', 'data-status', 'EM TROCA')
            .and('contain', 'Thriller · 1×');
        });

        const linhaDaTroca = () => cy.get(`[data-testid="troca-linha"][data-pedido-id="${id}"]`);

        cy.etapa('6.4 RF0043 e RF0042: o administrador acha a troca, que pode ser autorizada ou recusada, e autoriza');
        cy.entrarComoAdministrador('/curadoria/pedidos');
        cy.get('[data-testid="filtro-trocas"]').click();
        linhaDaTroca().should('have.attr', 'data-status', 'EM TROCA').find('button[aria-label^="Ver detalhes"]').click();
        cy.get('[data-testid="detalhes-troca"]').within(() => {
          cy.get('[data-testid="btn-recusar-troca"]').should('be.visible');
          cy.get('[data-testid="btn-autorizar-troca"]').click();
        });
        linhaDaTroca().should('have.attr', 'data-status', 'TROCA AUTORIZADA');

        cy.etapa('6.5 RF0044: na mesma gaveta, registra o recebimento do disco, que volta ao estoque');
        cy.get('[data-testid="detalhes-troca"]').within(() => {
          cy.get('[data-testid="retorno-estoque-sim"]').click();
          cy.get('[data-testid="btn-confirmar-recebimento"]').click();
        });
        linhaDaTroca().should('have.attr', 'data-status', 'TROCADO');

        cy.etapa('6.6 RF0045: o cupom de troca de R$ 229,00, o preço de um Thriller, aparece em Meus cupons');
        cy.entrarComoCliente('/cupons', helena);
        cy.get('[data-testid="cupom-cartao"][data-codigo^="TROCA-T"]')
          .should('have.attr', 'data-utilizado', 'false')
          .and('contain', '229,00')
          .invoke('attr', 'data-codigo')
          .then((codigo) => {
            cy.etapa('6.7: nova compra — Purple Rain, R$ 289,00 + R$ 28,00 de frete = R$ 317,00');
            cy.adicionarAoCarrinho(segundaCompra.titulo, segundaCompra.quantidade);
            cy.irParaPagamento('Casa');
            cy.conferirValor('resumo-total', 317);

            cy.etapa('O cupom da troca abate R$ 229,00 e o Visa paga a diferença de R$ 88,00');
            cy.selecionarCupom(String(codigo));
            cy.marcarCartao(visa.final);
            cy.get('[data-testid="btn-pagar"]').should('contain', '88,00');
            cy.finalizarPedido().then((novoId) => {
              cy.request(`${API()}/pedidos/${novoId}`)
                .its('body')
                .then((pedido) => {
                  expect(pedido.cupons.map((cupom: { codigo: string }) => cupom.codigo)).to.deep.eq([codigo]);
                  expect(pedido.pagamentos).to.have.length(1);
                  expect(pedido.pagamentos[0]).to.include({ finalNumero: visa.final, valor: 88 });
                });
            });
          });
      });
    });
  });
});
