-- =====================================================================
-- 33rpm — cupom de troca da cliente nova da apresentação final
--
-- Não roda no initdb. A cliente (Helena Duarte Vasconcelos) é cadastrada pela
-- tela, durante o vídeo, e o cupom só pode ser dela depois do cadastro
-- (cupom.cliente_id é obrigatório). Rode logo depois do cadastro, da raiz do
-- repositório:
--
--   docker compose exec -T db psql -U 33rpm -d 33rpm < db/cupom-cliente-novo.sql
--
-- É carga direta, como db/cupons.sql, a única liberada pelo professor. Os
-- cupons de troca que nascem das operações (RF0045 e RN0036) não passam por aqui.
--
-- O valor fecha a primeira compra do roteiro, entregue em São Paulo: R$ 2.311,00
-- em discos + R$ 44,00 de frete = R$ 2.355,00; o cupom abate R$ 155,00 e os três
-- cartões pagam R$ 1.000,00 + R$ 700,00 + R$ 500,00.
--
-- Rodar de novo não duplica: o código do cupom é único.
-- =====================================================================

INSERT INTO cupom (cliente_id, tipo_cupom_id, codigo, valor)
SELECT c.id, t.id, 'TROCA-HV-155', 155.00
FROM cliente c
JOIN tipo_cupom t ON t.desc_tipo = 'TROCA'
WHERE c.email = 'helena.vasconcelos@email.com'
ON CONFLICT (codigo) DO NOTHING;

-- sem linha aqui, a cliente ainda não foi cadastrada com este e-mail
SELECT c.nome, cp.codigo, cp.valor, cp.is_utilizado
FROM cupom cp
JOIN cliente c ON c.id = cp.cliente_id
WHERE c.email = 'helena.vasconcelos@email.com';
